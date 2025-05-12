<?php

namespace core\event;


use ReflectionClass;

class Event
{
    /**
     * 系统发消息（全局）
     *
     * @return void
     */
    public function dispatch($data)
    {
   
        //获取事件所有的挂载事件并执行

        //获取普通事件
        /*  $reflectionClass = new ReflectionClass(
            'component\\event\\CmsXsFullText'
        );

        $method = $reflectionClass->getMethod('insert');
        if ($method->isPublic()) {
            $instance = $reflectionClass->newInstance();
            $method->invoke($instance, $data);
        }*/
    }
}
