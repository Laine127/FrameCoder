<?php

namespace app\validate;

use core\validate\ValidateBase;

class HomeMenuCate extends ValidateBase
{

    protected $rule =   [
        'title'  => 'require',
    ];

    protected $message  =   [
        'title.require'  => '分类名必填',

    ];
}
