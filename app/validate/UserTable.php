<?php

namespace app\validate;

use core\validate\ValidateBase;

class UserTable extends ValidateBase
{
    protected $rule =   [
        'title' => 'require',
        'name'  => 'require'
    ];

    protected $message  =   [
        'title.require' => '名称必填',
        'name.require'  => '表名必填',
    ];

}
