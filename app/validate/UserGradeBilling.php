<?php

namespace app\validate;

use core\validate\ValidateBase;

class UserGradeBilling extends ValidateBase
{
    protected $rule = [
        'type' => 'require|in:1,2',
    ];

    protected $message  =   [
        'type.require' => '计费类型必填',
        'type.in'      => '计费类型错误',
    ];
}
