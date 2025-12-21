<?php

namespace app\validate;

use core\validate\ValidateBase;

class UserGrade extends ValidateBase
{
    protected $rule =   [

        'title'       => 'require',
        'icon'        => 'require',
        'points'      => 'require|number|egt:0',
        'week'        => 'require|number|egt:0',
        'month'       => 'require|number|egt:0',
        'season'      => 'require|number|egt:0',
        'year'        => 'require|number|egt:0',
        'renewmonth'  => 'require|number|egt:0',
        'renewseason' => 'require|number|egt:0',
        'renewyear'   => 'require|number|egt:0',
    ];

    protected $message  =   [
        'title.require'       => '等级名必填',
        'icon.require'        => '等级图标必填',
        'points.require'      => '积分必填',
        'points.number'       => '积分格式错误',
        'points.egt'          => '积分不能小于0',
        'week.require'        => '7天体验价必填',
        'week.number'         => '7天体验价不能小于0',
        'week.egt'            => '7天体验价不能小于0',
        'month.require'       => '包月价必填',
        'month.number'        => '包月价不能小于0',
        'month.egt'           => '包月价不能小于0',
        'season.require'      => '包季价必填',
        'season.number'       => '包季价不能小于0',
        'season.egt'          => '包季价不能小于0',
        'year.require'        => '包年价必填',
        'year.number'         => '包年价不能小于0',
        'year.egt'            => '包年价不能小于0',
        'renewmonth.require'  => '连续包月价必填',
        'renewmonth.number'   => '连续包月价不能小于0',
        'renewmonth.egt'      => '连续包月价不能小于0',
        'renewseason.require' => '连续包季价必填',
        'renewseason.number'  => '连续包季价不能小于0',
        'renewseason.egt'     => '连续包季价不能小于0',
        'renewyear.require'   => '连续包年价必填',
        'renewyear.number'    => '连续包年价不能小于0',
        'renewyear.egt'       => '连续包年价不能小于0',
    ];

    /**
     * 验证场景
     *
     * @var array
     */
    protected $scene = [
        'points' => ['title', 'icon', 'points'],
        'annual' => ['title', 'icon', 'week', 'month', 'season', 'year', 'renewmonth', 'renewseason', 'renewyear'],
    ];
}
