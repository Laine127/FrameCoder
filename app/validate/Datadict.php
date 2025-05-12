<?php

namespace app\validate;

use core\validate\ValidateBase;
use think\Validate;

class Datadict extends ValidateBase
{
    protected $rule =   [
        'title'  => 'require',
        'values' => 'require'
    ];

    protected $message  =   [
        'title.require'  => '字典名必填',
        'values.require' => '字典值必填',

    ];
}
