<?php

namespace app\validate;

use core\validate\ValidateBase;

class MsgChannel extends ValidateBase
{
    protected $rule =   [
        'title'  => 'require',
        'extend' => 'require',
    ];

    protected $message  =   [
        'title.require'  => '通道名必填',
        'extend.require' => '扩展必填',

    ];
}
