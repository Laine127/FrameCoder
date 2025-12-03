<?php

namespace component\extend\alipay;

use component\extend\Ipay;
use Exception;
use Noodlehaus\Config;
use Yansongda\Pay\Pay;

class Index implements Ipay
{


    /**
     * 支付宝配置文件
     *
     * @var array
     */
    private $config = [];

    public function __construct()
    {
        $this->config = $this->_getConfig();
        Pay::config(['alipay' => ['default' => $this->config]]);
    }

    /**
     * 网页支付
     *
     * @param string $out_trade_no  订单号
     * @param float|integer $total_amount  订单金额
     * @param string $subject  订单标题
     * @param string $return_url  支付成功回调地址
     * @param string $notify_url  支付通知回调地址
     * @param array $orderParam  订单参数
     * @param array $otherconfig  其他配置
     * @return mixed
     */
    public function Webpay(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    ) {
        try {

            return Pay::alipay()->web([
                'out_trade_no' => $out_trade_no,
                'total_amount' => $total_amount,
                'subject'      => $subject,
            ])->getBody()->getContents();
        } catch (Exception $ex) {
            throw $ex;
        }
    }

    /**
     * H5支付
     *
     * @param string $out_trade_no  订单号
     * @param float|integer $total_amount  订单金额
     * @param string $subject  订单标题
     * @param string $return_url  支付成功回调地址
     * @param string $notify_url  支付通知回调地址
     * @param array $orderParam  订单参数
     * @param array $otherconfig  其他配置
     * @return void
     */
    public function H5pay(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    ) {
        try {
            return Pay::alipay()->web([
                'out_trade_no' => $out_trade_no,
                'total_amount' => $total_amount,
                'subject'      => $subject,
            ])->getBody()->getContents();
        } catch (Exception $ex) {
            throw $ex;
        }
    }
    public function scan(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    ) {
        $result = Pay::alipay()->scan([
            'out_trade_no' => $out_trade_no,
            'total_amount' => $total_amount,
            'subject'      => $subject,
        ]);
        dump($result);
        return $result->qr_code; // 二维码 url
    }

    // 退款
    public function refund(
        string $out_trade_no,
        float|int $total_amount,
        string $action = 'web'
    ) {
        // 支付宝退款实现
        // TODO: 实现具体的退款逻辑

        $result = Pay::alipay()->refund([
            'out_trade_no'  => $out_trade_no,
            'refund_amount' => $total_amount,
            '_action'       => $action,        // 默认值，退款网页订单
        ]);
    }

    // 交易查询
    public function query()
    {
        // 支付宝交易查询实现
        // TODO: 实现具体的交易查询逻辑
    }

    // 退款查询
    public function refundQuery()
    {
        // 支付宝退款查询实现
        // TODO: 实现具体的退款查询逻辑
    }

    private function _getConfig()
    {
        $configIni                         = Config::load(base_path() . '/component/extend/alipay/config.ini');
        $config                            = $configIni['value'];
        $config['app_public_cert_path']    = base_path() . $config['app_public_cert_path'];
        $config['alipay_public_cert_path'] = base_path() . $config['alipay_public_cert_path'];
        $config['alipay_root_cert_path']   = base_path() . $config['alipay_root_cert_path'];
        return $config;
    }
}
