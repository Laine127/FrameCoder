<?php

namespace component\extend\oauth\gitee;

use component\extend\Ioauth;
use Yurun\OAuthLogin\Gitee\OAuth2;
use Noodlehaus\Config;

class Index implements Ioauth
{

    private $oauth;
    public function __construct()
    {
        $config = Config::load(__DIR__ .  '/config.ini');
        $config = $config['value'];

        $this->oauth = new OAuth2(
            $config['Client_ID'],
            $config['Client_Secret'],
            'http://' . request()->host() . '/uc/Logreg/index?type=oauth',
        );
    }
    /**
     * 获取授权地址
     */
    public function getAuthUrl()
    {
        $session = request()->session();
        $session->set('gitee_state', $this->oauth->state);
        return $this->oauth->getAuthUrl();
    }

    /**
     * 获取用户信息
     */
    public function getUserInfo()
    {
        $userInfo = $this->oauth->getUserInfo(
            $this->oauth->getAccessToken(
                request()->session()->get('gitee_state'),
                request()->get('code'),
                request()->get('state'),
            ),
        );

        request()->session()->forget('gitee_state');
    }
}
