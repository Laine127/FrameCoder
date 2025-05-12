<?php

namespace component\extend\alipay;

use Exception;
use Noodlehaus\Config;
use Yansongda\Pay\Pay;

class Index
{
    public function  webPay()
    {
        try {
            $config = Config::load(base_path() . '/component/extend/alipay/config.ini');
            $config = $config['value'];
            $config['app_public_cert_path'] = base_path() . $config['app_public_cert_path'];
            $config['alipay_public_cert_path'] = base_path() . $config['alipay_public_cert_path'];
            $config['alipay_root_cert_path'] = base_path() . $config['alipay_root_cert_path'];

            $config['mode'] = \Yansongda\Pay\Pay::MODE_SANDBOX;
            Pay::config(['alipay' => ['default' => $config]]);

            return Pay::alipay()->web([
                'out_trade_no' => '' . time(),
                'total_amount' => '0.01',
                'subject' => 'yansongda 测试 - 1',
            ])->getBody()->getContents();;
        } catch (Exception $ex) {
        }
    }
}
