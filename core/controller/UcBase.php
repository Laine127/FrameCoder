<?php

namespace core\controller;

use core\traits\Response as TraitsResponse;
use core\traits\UcView as TraitsUcView;
use app\bll\UcenterIndexLayout as BllUcenterIndexLayout;
use support\View;

class UcBase
{
    use TraitsResponse;
    use TraitsUcView;

    public function __construct()
    {
        $this->assignLayout();
        $this->assignUserInfomation();
    }

    /**
     * 渲染布局
     *
     * @return void
     */
    private function assignLayout()
    {
        $bllUcenterIndexLayout = new  BllUcenterIndexLayout();
        $layouts               = $bllUcenterIndexLayout->getLayout();
        View::assign('layouts', $layouts);
    }

    private function assignUserInfomation()
    {
        dump(request()->userinfo);
    }
}
