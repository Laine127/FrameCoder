<?php

namespace app\validate;

use core\validate\ValidateBase;

class HookEvent extends ValidateBase
{
    protected $rule = [
        'hook'  => 'require',
        'event' => 'require',
    ];

    protected $message  =   [
        'hook.require'  => '钩子必填',
        'event.require' => '事件必填',
    ];
}
