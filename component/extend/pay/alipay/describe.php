<?php
return [
    'title'   => '支付宝支付扩展',
    'desc'    => '基于支付宝支付接口实现支付功能',
    'group'   => 'Ipay',
    'author'  => 'RoveCoder',
    'wx'      => 'daimaiyongyi',
    'email'   => '3359964266@qq.com',
    'qq'      => '3359964266',
    'version' => '1.0.0',
    'url'     => '//fc.rovecoder.com/app_cms_page/13/7',
    'upgrade' => '',
    'method'  => [
        [
            'title' => '网页支付',
            'path'  => 'Index/Webpay',
            'desc'  => '',
        ],
        [
            'title' => 'H5支付',
            'path'  => 'Index/H5pay',
            'desc'  => '',
        ],
        [
            'title' => '退款',
            'path'  => 'Index/refund',
            'desc'  => '',
        ],
        [
            'title' => '交易查询',
            'path'  => 'Index/query',
            'desc'  => '',
        ],
        [
            'title' => '退款查询',
            'path'  => 'Index/refundQuery',
            'desc'  => '',
        ]
    ],

];
