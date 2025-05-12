<?php

namespace component\extend\wechartpay;

use Yansongda\Pay\Pay;

class Index
{
    public function index(array $param)
    {
        Pay::config([]);
    }

    public function h5Pay() {}

    /**
     * 小程序支付
     */
    public function miniPay() {}


}
