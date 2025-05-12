<?php

/**
 * 描述文件
 */

return [
    'title'    => 'RunTime文件夹清理',
    'desc'     => '对RunTime文件夹进行清理,包含临时上传文件清理，安装文件清理。',
    'author'   => '流浪码农',
    'wx'       => 'daimayongyi',
    'email'    => 'hot12121212@163.com',
    'qq'       => '',
    'version'  => '1.0.0',
    'url' => '//framecoder.rovecoder.com/app_cms_page/30/20',
    'upgrade' => 'http://frameupgrade.rovecoder.com/event/upgrade/cleanruntime.txt',
    'method' => [
        [
            'path' => 'Index/index',
            'title' => '清理框架升级文件',
            'desc'  => '框架升级后一般会自动清理升级包，但是如果升级包损坏，或者升级包没有被清理，调用此事件会自动清理。',
        ],
    ],

];
