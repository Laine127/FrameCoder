<?php

namespace app\validate;

use core\validate\ValidateBase;

class UserIntegralTopup extends ValidateBase
{
    protected $rule = [
        'integral' => 'require|number|egt:1',
        'fee'      => 'require|number|egt:1',
        'open'     => 'require|number',
    ];

    protected $message  =   [
        'integral.require' => '兑换积分必填',
        'integral.number'  => '兑换积分必须为整数',
        'integral.egt'     => '兑换积分不能小于1分',
        'fee.require'      => '充值金额必填',
        'fee.number'       => '充值金额必须为整数',
        'fee.egt'          => '充值金额不能小于1元',
        'open.require'     => '是否开启必填',
        'open.number'      => '是否开启必须为整数',

    ];
}
