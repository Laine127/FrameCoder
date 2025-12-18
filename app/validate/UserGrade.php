<?php

namespace app\validate;

use core\validate\ValidateBase;

class UserGrade extends ValidateBase
{
    protected $rule =   [
        'price'  => 'checkAnnual',
        'title'  => 'require',
        'icon'   => 'require',
        'points' => 'number',

    ];

    protected $message  =   [
        'title.require' => '等级名必填',
        'icon.require'  => '等级图标必填',
        'points.number' => '积分格式错误',
    ];

    /**
     * 检查包年包月价格
     *
     * @param mixed $value
     * @param mixed $rule
     * @param array $data
     * @return void
     */
    protected function checkAnnual($value, $rule, $data = [])
    {
        if (!isset($data['price'])) {
            return true;
        }
        $period = ['week' => '包周', 'month' => '包月', 'quarter' => '包季', 'year' => '包年']; //周期
        $priceitem = ['original' => '原价', 'discount' => '折扣价', 'newcomer' => '新用户价', 'renew' => '续费价']; //价格项
        foreach ($value as $key => $item) {
            if (isset($item['enable']) && $item['enable'] == 1) {  //启用判断价格
                foreach ($priceitem as  $pricekey => $pricetitle) {
                    if (
                        !isset($item[$pricekey]) ||
                        !$item[$pricekey]
                        || !is_numeric($item[$pricekey])
                        || $item[$pricekey] <= 0

                    ) {
                        return  $period[$key]  . $pricetitle . '价格必须大于0';
                    }
                }
            }
        }
        return true;
    }
}
