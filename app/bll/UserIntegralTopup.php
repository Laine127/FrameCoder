<?php

namespace app\bll;

use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use support\Db;

/**
 * 用户积分充值
 */
class UserIntegralTopup
{

    /**
     * 根据ID查询积分充值订单
     *
     * @param integer $id
     * @return array
     */
    public function find(int $id): array
    {
        $data = Db::table('frame_user_integral_topup')
            ->where('id', '=', $id)
            ->first();
        return $data === null ? [] : get_object_vars($data);
    }

    /**
     * 根据订单号查询积分充值订单
     *
     * @param string $orderno
     * @return array
     */
    public function findByOrderno(string $orderno): array
    {
        $data = Db::table('frame_user_integral_topup')
            ->where('orderno', '=', $orderno)
            ->first();
        return $data === null ? [] : get_object_vars($data);
    }




    /**
     * 创建积分充值订单
     *
     * @param integer $uid 用户ID
     * @param integer $fee 充值金额
     * @param integer $integral 充值积分
     * @param string $paytype 支付类型
     * @param string $paychannle 支付渠道
     * @return string 
     */
    public function createOrder(
        int $uid,
        int $fee,
        int $integral,
        string $paytype,
        string $paychannle
    ): string {

        //创建订单号
        $orderno = date('YmdHis') . '-' . rand(1000, 9999) . '-' . $uid;
        Db::table('frame_user_integral_topup')
            ->insert([
                'uid'        => $uid,
                'fee'        => $fee,
                'integral'   => $integral,
                'paytype'    => $paytype,
                'paychannle' => $paychannle,
                'orderno'    => $orderno,
            ]);

        //返回订单号
        return $orderno;
    }


    /**
     * 验证订单状态
     *
     * @param string|array $order 订单号 或者订单信息
     * @return boolean
     */
    public function verifyStatus(string|array $order): bool
    {
        if (is_string($order)) {
            $order = Db::table('frame_user_integral_topup')
                ->where('orderno', '=', $order['orderno'])
                ->first();
            if (!$order) {
                return false;
            }
            $order = get_object_vars($order);
        }

        //调用各个支付渠道的接口验证订单状态
        
        return true;
    }

    /**
     * 批量验证订单状态
     *
     * @return void
     */
    public function batchVerifyStatus()
    {
        //获取状态为待处理的订单并且订单创建时间在10分钟之前的订单
        $topups = Db::table('frame_user_integral_topup')
            ->where('status', '=', 0)
            ->where('createtime', '<', date('Y-m-d H:i:s', strtotime('-10 minutes')))
            ->get();
        //遍历订单
        foreach ($topups as $topup) {
            //验证订单状态
            $this->verifyStatus($topup->orderno);
        }
    }


    /**
     * 分页查询
     *
     * @param integer|null $uid
     * @param integer|null $status
     * @return LengthAwarePaginator
     */
    public function paginator(
        ?int $uid = null,
        ?int $status = null,
        int $pagesize = 20
    ): LengthAwarePaginator {
        $items = Db::table('frame_user_integral_topup')
            ->when($status !== $uid, function ($query) use ($uid) {
                return $query->where('uid', '=', $uid);
            })
            ->when($status !== null, function ($query) use ($status) {
                return $query->where('status', '=', $status);
            })
            ->paginate($pagesize);
        return $items;
    }
}
