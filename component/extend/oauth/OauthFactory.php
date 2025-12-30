<?php
namespace FrameCoder\Extend\Oauth;
class OauthFactory
{
    /**
     * 创建oauth实例.
     *
     * @param string $type  登录类型
     * @param array  $config 配置参数
     *
     * @return OauthBase
     */
    public static function create($type, $config = [])
    {
        $class = __NAMESPACE__ . '\\' . ucfirst($type);
        if (!class_exists($class))
        {
            throw new \InvalidArgumentException("oauth类型{$type}不存在");
        }
        return new $class($config);
    }
}