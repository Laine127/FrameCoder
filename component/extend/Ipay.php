<?php

namespace component\extend;

interface Ipay
{
    /**
     *  网页支付
     *
     * @param string $out_trade_no 订单号
     * @param float|integer $total_amount 金额
     * @param string $subject 订单名称
     * @param string $return_url 回调地址
     * @param string $notify_url 通知地址
     * @param array $orderParam 订单参数
     * @param array $otherconfig 其他配置   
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
    );

    /**
     * H5支付
     *
     * @param string $out_trade_no
     * @param float|integer $total_amount
     * @param string $subject
     * @param string $return_url
     * @param string $notify_url
     * @param array $orderParam
     * @param array $otherconfig
     * @return mixed
     */
    public function H5pay(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    );

    /**
     * 扫码支付
     *
     * @param string $out_trade_no
     * @param float|integer $total_amount
     * @param string $subject
     * @param string $return_url
     * @param string $notify_url
     * @param array $orderParam
     * @param array $otherconfig
     * @return mixed
     */
    public function scan(
        string $out_trade_no,
        float|int $total_amount,
        string $subject,
        string $return_url,
        string $notify_url,
        array $orderParam = [],
        array $otherconfig = []
    );


    // 退款
    public function refund(
        string $out_trade_no,
        float|int $total_amount,
        string $action = 'web'
    );

    // 交易查询
    public function query();

    // 退款查询
    public function refundQuery();
}
