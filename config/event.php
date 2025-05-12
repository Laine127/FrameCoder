<?php

use core\event\Integral;
use core\event\Message;
use core\event\Event;

return [
    /**事件调用 */
    'framecoder.hook' => [
        [
            Event::class,  //自定义事件
            'dispatch'
        ],
        [
            Message::class,  //消息事件
            'dispatch'
        ],
        [
            Integral::class, //积分事件
            'dispatch'
        ]

    ]
];
