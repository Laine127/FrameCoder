<?php

namespace app\validate;

use core\validate\ValidateBase;

class OrganPost extends ValidateBase
{
    protected $rule =   [
        'title' => 'require',
    ];

    protected $message  =   [
        'title.require'    => '岗位必填',
    ];
}
