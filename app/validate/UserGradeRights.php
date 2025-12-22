<?php

namespace app\validate;

use core\validate\ValidateBase;

/**
 * 用户等级权益验证器
 */
class UserGradeRights extends ValidateBase
{
    protected $rule = [
        'gradeid' => 'require|number',
        'title'   => 'require',
    ];

    protected $message = [
        'gradeid.require' => '用户等级ID不能为空',
        'gradeid.number'  => '用户等级ID必须是数字',
        'title.require'   => '权益名称不能为空',
    ];
}
