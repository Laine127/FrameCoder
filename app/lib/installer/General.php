<?php

namespace app\lib\installer;

use core\lib\tool\File;
use core\lib\upload\UploadFile as LibUploadFile;
use Exception;
use PhpZip\ZipFile;

/**
 * 通用安装器
 * 
 * 手动安装包升级包格式 命名规则 组件名称-版本号.zip
 * cms-1.0.0.zip
 * 
 * 升级包格式 多版本 换行    升级版本号|升级地址
 * 1.0.0-1.0.1|http://frameupgrade.rovecoder.com/plugin/upgrade/cms/cms-1.0.0~1.0.1.zip
 * 1.0.1-1.0.2|http://frameupgrade.rovecoder.com/plugin/upgrade/cms/cms-1.0.1~1.0.2.zip
 */
class General
{

    /**
     * 安装包是否支持多目录升级
     */
    private $multidir = false;

    /**
     * 多目录升级时 升级目录的路径
     * 压缩包名格式为：sms.email-1.0.1.zip 表示sms文件夹下的email扩展
     */
    private $multidirPath = '';

    /**
     * 安装包完整名称
     */
    private $name = '';

    /**
     * 安装包名称 不含版本号
     */
    private $nameNoVersion = '';

    /**
     * 安装路径
     */
    private $installPath = '';

    /**
     * 安装包版本号
     */
    private $version = '';

    /**
     * 升级包起始版本号
     */
    private $fromversion = '';
    /**
     * 构造函数
     *
     * @param bool $multidir 是否支持多目录升级 默认false
     */

    /**
     * 检查安装包是否包含必要文件
     */
    private $requireFiles = [];

    public function __construct(string $installPath)
    {
        $this->installPath = $installPath;
    }


    /**
     * 获取软件的名称 不含版本号
     *
     * @param string $url 升级或安装URL地址 获取压缩包名称 然后解析出组件名称
     * @return string
     */
    private function getNameNoVersion(string $url): string
    {
        $pathinfo   = pathinfo($url);
        $spacenames = explode('-', $pathinfo['filename']);
        unset($spacenames[count($spacenames) - 1]);
        return  implode('-', $spacenames);
    }

    /**
     * 获取软件的名称 含 版本号
     *
     * @param string $url 升级或安装URL地址 获取压缩包名称 然后解析出组件名称 和 版本号
     * @return array
     */
    private function getNameAndVersion(string $url): array
    {
        $pathinfo      = pathinfo($url);

        $spacenames    = explode('-', $pathinfo['filename']);
        $versionAndExt = end($spacenames); //版本（包含后缀）
        unset($spacenames[count($spacenames) - 1]);
        $name = implode('-', $spacenames); //软件名

        $versionarr = explode('~', $versionAndExt);
        return [
            'name'        => $name,
            'fromversion' => $versionarr[0],
            'toversion'   => isset($versionarr[1]) ? $versionarr[1] : ''
        ];
    }

    /**
     * 解析安装包名称和版本等信息
     * 
     * @param string $packname 安装包名称
     */
    private function parsePackNameVersion(string $packname)
    {
        $packname_arr = explode('-', $packname); //[0]组件名称 [1]版本号
        if (count($packname_arr) < 2) {
            throw new Exception('安装包名称格式错误');
        }

        $versionAndExt = end($packname_arr);  //版本（包含后缀）1.0.1.zip 或1.0.0-1.0.1-zip
        unset($packname_arr[count($packname_arr) - 1]);
        $fullpathname = implode('-', $packname_arr);  //完整路径软件名

        //解析组件名称 不含版本号 自动判断是否是多级安装目录
        $name_no_version_arr = explode('.', $fullpathname);
        if (count($name_no_version_arr) > 1) {
            $this->multidir = true;
        } else {
            $this->multidir = false;
        }

        if ($this->multidir) {
            foreach ($name_no_version_arr as $key => $value) {
                if ($key == count($name_no_version_arr) - 1) {
                    $this->name          = $value . '.' . $versionAndExt;
                    $this->nameNoVersion = $value;
                    break;
                }
                $this->multidirPath .= $value . '/';
            }
        } else {
            $this->name          = $packname;
            $this->nameNoVersion = $fullpathname;
        }

        $versionarr        = explode('~', $versionAndExt);
        $this->fromversion = $versionarr[0];
        $this->version     = isset($versionarr[1]) ? $versionarr[1] : '';
    }

    /**
     * 上传安装/升级压缩包
     *
     * @param string $path 上传路径 在 runtime/storage 目录下 只需要写入插件名即可
     * @return array
     */
    private function uploadZip(string $path): array
    {

        //压缩包上传
        $libUploadFile = new LibUploadFile(
            ispublic: false,
            path: $path
        );

        $fileinfo = $libUploadFile->upload();
        return $fileinfo;
    }

    /**
     * 获取远程升级列表
     *
     * @return array
     */
    private function getUpgradeList(string $upgradeurl): array
    {
        $upgradeContent = file_get_contents($upgradeurl);

        // 处理不同的换行符 兼容问题
        return  explode("\n", str_replace(["\r\n", "\r"], ["\n", "\n"], $upgradeContent));
    }


    /**
     * 获取下一个版本
     *
     * @param string $upgradeurl 升级文件地址
     * @param string $nowVersion 当前版本
     * @return array 下一个版本号,升级地址 ,组件插件名称
     */
    private function getNextUpgradeVersion(string $upgradeurl, string $nowVersion): array
    {
        $upgradeList = $this->getUpgradeList($upgradeurl);
        foreach ($upgradeList as $upgradeItem) {
            if (trim($upgradeItem) == '') {
                continue;
            }
            list($versions, $url) = explode('|', $upgradeItem);
            list($fromVersion, $toVersion) = explode('~', $versions);
            if ($fromVersion == $nowVersion && $toVersion != '') {
                $name = $this->getNameNoVersion($url);
                return [
                    'nextVersion' => $toVersion,
                    'upgradeUrl'  => $url,
                    'name'        => $name
                ];
            }
        }
        return [];
    }

    /**
     * 下载升级压缩包
     * @param string $url 升级地址
     * @param string $savepath 保存路径
     * @return string
     */
    private function downloadUpgradeZip(string $url, string $savepath): string
    {
        return File::downloadRemoteFile($url, $savepath);
    }

    /**
     * 释放压缩包
     * 释放到指定目录下 并返回目录路径
     *
     * @param string $zippath 压缩包路径
     * @param string $extractpath 释放路径
     * @param array $requirefiles 压缩包内必备文件
     * @return string
     */
    private function extractZip(
        string $zippath,
        string $extractpath,
        array $requirefiles = []
    ): string {

        if (!$requirefiles) {
            $requirefiles = $this->requireFiles;
        }
        $zipFile = new ZipFile();
        $zipFile->openFile($zippath);
        $filelists = $zipFile->getListFiles();


        //检查压缩包内是否有必备文件
        foreach ($requirefiles as $requirefile) {
            if (!in_array($requirefile, $filelists)) {
                throw new Exception('压缩包错误，缺少必要文件');
            }
        }

        if (!file_exists($extractpath)) {
            mkdir($extractpath, 0777, true);
        }

        $zipFile->extractTo($extractpath);
        $zipFile->close();
        return $extractpath;
    }


    /**
     * 检查安装包是否包含必要文件
     *
     * @param array $requireFiles 必要文件数组
     * @return self
     */
    public function setCheckRequireFiles(array $requireFiles = [])
    {
        $this->requireFiles = $requireFiles;
        return $this;
    }


    /**
     * 从上传文件中安装
     */
    public function install()
    {
        $spl_file = array_values(request()->file());
        $this->parsePackNameVersion($spl_file[0]->getUploadName());

        //实际安装路径
        $realInstallPath = rtrim($this->installPath, '/') . '/' . $this->multidirPath  . $this->nameNoVersion;

        // 检查是否安装
        if (file_exists($realInstallPath)) {
            throw new Exception('软件已安装');
        }

        // 上传安装包
        $uploadfileinfo = $this->uploadZip('install');

        // 解压安装包
        $this->extractZip(
            base_path() . $uploadfileinfo['path'],
            $realInstallPath,

        );


        // 清理压缩包
        $this->clearInstallFile(base_path() . $uploadfileinfo['path']);


        return [
            'installpath' => $realInstallPath,
            'foldername'  => $this->nameNoVersion,
        ];
    }


    /**
     * 检查是否安装
     *
     * @param string $installpath 安装路径
     * @param string $name 组件名称
     * @param bool $fullname 是否完整名称
     * @param bool $fromuploadgetname 是否上传文件中获取文件名
     * @return bool
     */
    public function isInstalled(
        string $installpath,
        string $name = '',
        bool $fullname = true,
        bool $fromuploadgetname = true,
    ): bool {

        //得到软件最终的名称 不含版本号和后缀
        if ($name == '' && $fromuploadgetname) {
            $spl_file = array_values(request()->file());
            $name = $this->getNameNoVersion($spl_file[0]->getUploadName());
        } else {
            if ($fullname) {
                $name = $this->getNameNoVersion($name);
            }
        }
        return file_exists(rtrim($installpath, '/') . '/' . $name);
    }


    /**
     * 在线升级
     *
     * @param string $upgradeurl 升级远程地址
     * @param string $nowversion 当前版本
     * @param string $upgradepath 升级解压路径 
     * @param array $requirefiles 压缩包内必备文件
     * @return array 解压路径,下一个版本号
     * @throws Exception
     */
    public function onlineUpgrade(
        string $upgradeurl,
        string $nowversion,
        string $upgradepath,
        array $requirefiles = []
    ) {
        $nextVersion = $this->getNextUpgradeVersion($upgradeurl, $nowversion);
        if (!$nextVersion) {
            throw new Exception('没有找到升级包');
        }

        //下载升级包
        $downpath = File::downloadRemoteFile($nextVersion['upgradeUrl'], 'upgrade');

        //解析升级包信息
        $this->parsePackNameVersion($downpath);

        //实际安装路径
        $realInstallPath = rtrim($this->installPath, '/') . '/' . $this->multidirPath  . $this->nameNoVersion;

        //解压升级包
        $extractpath = $this->extractZip(
            $downpath,
            $realInstallPath,
        );

        //清理升级包
        $this->clearInstallFile($downpath);
        return [
            'extractpath' => $extractpath,
            'nextVersion' => $nextVersion['nextVersion']
        ];
    }

    /**
     * 离线升级
     *
     * @param string $name 要升级的软件名称
     * @param string $nowversion 当前版本
     * @param string $upgradepath 升级解压路径
     * @param array $requirefiles 压缩包内必备文件
     * @return array 解压路径,下一个版本号
     * @throws Exception
     */
    public function offlineUpgrade(
        string $name,
        string $nowversion,
        $upgradepath,
        $requirefiles = []
    ) {

        $uploadfileinfo = $this->uploadZip('upgrade');

        //解压升级包
        $nameAndVersion = $this->getNameAndVersion($uploadfileinfo['orgname']);

        if ($nameAndVersion['name'] != $name) {
            throw new Exception('软件名错误');
        }

        if ($nameAndVersion['fromversion'] != $nowversion) {
            throw new Exception('版本号错误');
        }

        $extractpath = $this->extractZip(
            base_path() . $uploadfileinfo['path'],
            rtrim($upgradepath, '/') . '/' . $nameAndVersion['name'],
            $requirefiles
        );

        //清理升级包
        $this->clearInstallFile(base_path() . $uploadfileinfo['path']);
        return [
            'extractpath' => $extractpath,
            'nextVersion' => $nameAndVersion['toversion']
        ];
    }



    /**
     * 清理安装文件
     *
     * @param string $zippath
     * @return void
     */
    public function clearInstallFile(string $path)
    {
        try {
            if (file_exists($path)) {
                unlink($path);
            }
        } catch (Exception $ex) {
        }
    }
}
