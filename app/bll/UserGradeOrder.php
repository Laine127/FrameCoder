<?php

namespace app\bll;

use Exception;
use support\Db;

/**
 * 用户会员等级购买订单
 */
class UserGradeOrder
{

    /**
     * 创建预下单订单
     * @param int $uid 用户ID
     * @param int $gradeid 会员等级ID
     * @param string $cycle 购买周期
     * @param string $paychannel 支付通道
     * @param string $paytype 支付类型
     * @return int 订单ID
     */
    public function createPreOrder(
        int $uid,
        int $gradeid,
        string $cycle,
        string $paychannel,
        string $paytype
    ): int {

        //获取会员计费方式
        $bllUserGradeBilling = new UserGradeBilling();
        $billing = $bllUserGradeBilling->find();
        if ($billing['type'] != 2) {
            throw new Exception('当前系统不支持购买会员');
        }

        //获取会员等级
        $bllUserGrade = new UserGrade();
        $grade = $bllUserGrade->find($gradeid);
        if (!$grade) {
            throw new Exception('会员等级不存在');
        }

        if (!isset($grade[$cycle])) {
            throw new Exception('会员等级周期不存在');
        }

        $data = [
            'uid'        => $uid,
            'gradeid'    => $gradeid,
            'cycle'      => $cycle,
            'paychannel' => $paychannel,
            'paytype'    => $paytype,
            'price'      => $grade[$cycle],
            'starttime'  => date('Y-m-d H:i:s'),
            'endtime'    => date('Y-m-d H:i:s', strtotime('+' . $cycle)),
        ];

        return Db::table('user_grade_order')
            ->insert($data);
    }
}
