<?php

namespace component\extend\pay\alipay;

use component\extend\Ipay;
use Exception;
use Illuminate\Database\Console\DumpCommand;
use Noodlehaus\Config;
use Yansongda\Pay\Pay;
use Yansongda\Pay\Plugin\Alipay\V2\Pay\Agreement\Sign\SignPlugin;
use Yansongda\Pay\Plugin\Alipay\V2\ResponseHtmlPlugin;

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

        $configIni                               = Config::load(base_path() . '/component/extend/alipay/config.ini');
        $config                                  = $configIni['value'];
        $this->config['app_id']                  = $config['app_id'];
        $this->config['app_secret_cert']         = $config['app_secret_cert'];
        $this->config['app_public_cert_path']    = base_path() . $config['app_public_cert_path'];
        $this->config['alipay_public_cert_path'] = base_path() . $config['alipay_public_cert_path'];
        $this->config['alipay_root_cert_path']   = base_path() . $config['alipay_root_cert_path'];
        $this->config['mode']                    = Pay::MODE_SANDBOX;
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
    public function webPay(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    ) {
        try {
            $this->_initPay([
                'return_url' => $return_url,
                'notify_url' => $notify_url,
            ]);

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
    public function h5Pay(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    ) {
        try {
            $this->_initPay([
                'return_url' => $return_url,
                'notify_url' => $notify_url,
            ]);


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
        $this->_initPay([
            'return_url' => $return_url,
            'notify_url' => $notify_url,
        ]);
        $result = Pay::alipay()->scan([
            'out_trade_no' => $out_trade_no,
            'total_amount' => $total_amount,
            'subject'      => $subject,
        ]);
        $resultArray = $result->toArray();
        dump($resultArray);
        if ($resultArray['code'] == 10000) {
            return $resultArray['qr_code']; // 二维码 url
        }

        throw new Exception($result['msg'] . $resultArray['sub_msg']);
    }

    // 退款
    public function refund(
        string $out_trade_no,
        float|int $total_amount,
        string $action = 'web'
    ) {
        // 支付宝退款实现
        // TODO: 实现具体的退款逻辑

        $this->_initPay();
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
        $this->_initPay();
        return Ipay::PAY_STATUS_SUCCESS;
    }

    // 退款查询
    public function refundQuery()
    {
        // 支付宝退款查询实现
        // TODO: 实现具体的退款查询逻辑
    }


    //签约扣款
    public function signDeduction(string $access_params = '', string $personal_product_code = 'GENERAL_WITHHOLDING_P')
    {
        $allPlugins = Pay::alipay()->mergeCommonPlugins([SignPlugin::class, ResponseHtmlPlugin::class]);
        $result = Pay::alipay()->pay($allPlugins, []);
        dump($result);
    }


    /**
     * 通知回调
     *
     * @return mixed
     */
    public function callBack()
    {
        $this->_initPay();
        $result = Pay::alipay()->callBack();
    }


    /**
     * 获取支付宝配置
     *
     * @return array
     */
    private function _getConfig(): array
    {

        return $this->config;
    }

    /**
     * 设置支付宝配置
     *
     * @param array $config
     * @return void
     */
    private function _setConfig(array $config)
    {
        $this->config = array_merge($this->config, $config);
    }

    /**
     * 初始化支付宝支付
     *
     * @param array $config 额外配置项
     * @return void
     */
    private function _initPay(array $config = [])
    {
        if ($config) {
            $this->_setConfig($config);
            $this->config = array_merge($this->_getConfig(), $config);
        }

        Pay::config(['alipay' => ['default' => $this->_getConfig()]]);
    }
}
