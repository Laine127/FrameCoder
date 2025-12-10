<?php

namespace app\controller;

use component\extend\alipay\Index as Alipay;

/**
 * 积分充值回调
 */
class PointsTopupNotice
{
    public function index()
    {
        $paytype = request()->get('paytype');
        switch ($paytype) {
            case 'alipay':
                $ipay = new Alipay();
                $result = $ipay->callBack();
                dump($result);
                break;
        }
    }

    public function return() {}

    public function notify() {}
}
