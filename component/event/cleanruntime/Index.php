<?php

namespace component\event\cleanruntime;

use hulang\tool\FileHelper;

class Index
{
    public function index($param = [])
    {
        // 升级文件目录
        $path = runtime_path() . '/upgrade/';

        echo '开始删除...';
        FileHelper::delDir($path);
        echo '删除成功...';
    }
}
