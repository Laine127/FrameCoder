<?php

namespace app\validate;

use core\validate\ValidateBase;

class Site extends ValidateBase
{
    protected $rule =   [
        'ident'  => 'require',
        'title'  => 'require',
        'domain' => 'require',
    ];

    protected $message  =   [
        'ident.require'  => '站点标识必填',
        'title.require' => '站点名必填',
        'domain.require'  => '站点域名必填',

    ];
}
