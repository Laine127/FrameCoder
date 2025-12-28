<?php

namespace app\controller\uc;

use app\bll\ComponentExtend as BllComponentExtend;
use app\bll\UserGrade as BllUserGrade;
use app\bll\UserGradeBilling as BllUserGradeBilling;
use app\bll\UserGradeOrder as BllUserGradeOrder;
use app\bll\UserGradeRights as BllUserGradeRights;
use core\controller\UcBase;
use Exception;
use support\View;

/**
 * 会员等级购买订单
 */
class UserGradeOrder extends UcBase
{
    /**
     * 购买会员等级页面
     */
    public function buy()
    {

        //判断会员计费类型
        $bllUserGradeBilling = new BllUserGradeBilling();
        $billing             = $bllUserGradeBilling->find();

        if ($billing['type'] != 2) {
            throw new Exception('当前系统不支持购买会员');
        }
        //获取所有会员等级
        $bllUserGrade = new BllUserGrade();
        $grades       = $bllUserGrade->select();

        //获取支付通道
        $bllComponentExtend = new BllComponentExtend();
        $allpayextends      = $bllComponentExtend->select(2);

        //获取操作类型 根据不同的类型进行操作
        $optype = request()->get('optype', '');
        switch ($optype) {
            case 'getRights': //获取权益
                $gradeid            = request()->post('gradeid', 0);
                $bllUserGradeRights = new BllUserGradeRights();
                $rights             = $bllUserGradeRights->select($gradeid);
                return $this->success($rights);
                break;
            case 'getPrice': //获取会员价格
                $gradeid            = request()->post('gradeid', 0);
                $bllUserGrade       = new BllUserGrade();
                $price              = $bllUserGrade->find($gradeid);
                return $this->success($price);
                break;
            case 'preOrder': //预下单
                //获取会员等级
                //获取购买周期
                //获取支付通道
                //获取支付方式
                $bllUserGradeOrder = new BllUserGradeOrder();
                $orderid            = $bllUserGradeOrder->createPreOrder(
                    uid: '',
                    gradeid: '',
                    cycle: '',
                    paychannel: '',
                    paytype: '',
                );

                break;
        }

        //将数据赋值到模板中
        View::assign('grades', $grades);
        View::assign('allpayextends', $allpayextends);
        return $this->view(frame: false);
    }
}
