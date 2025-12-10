<?php

namespace component\extend;

interface Ipay
{
    /**
     * 支付状态
     */

    /**
     * 未支付
     */
    const PAY_STATUS_NOPAY   = 'nopay';

    /**
     * 支付失败
     */
    const PAY_STATUS_FAILED  = 'failed';

    /**
     * 支付中
     */
    const PAY_STATUS_PAYING  = 'paying';

    /**
     * 支付成功
     */
    const PAY_STATUS_SUCCESS = 'success';

    /**
     * 支付过期
     */
    const PAY_STATUS_EXPIRED = 'expired';

    /**
     * 支付关闭
     */
    const PAY_STATUS_CLOSED  = 'closed';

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
    public function webPay(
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
    public function h5Pay(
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

    /**
     * 通知回调
     *
     * @return mixed
     */
    public function callBack();
}
