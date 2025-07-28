<?php

namespace app\controller\uc;

use app\bll\ComponentWidget as BllComponentWidget;
use core\controller\UcBase;

class Index extends UcBase
{
    public function index()
    {
        $optype = request()->get('optype');

        switch ($optype) {
            case 'selWidget': //获取挂件
                $bllComponentWidget = new BllComponentWidget();
                $widgets = $bllComponentWidget->paginator(type: null);
                return $this->success(['widgets' => $widgets]);
                break;
            case 'chooseWidget':
                return $this->success(['widget' => widget('admin/logininfo')]);
                break;
        }

        return $this->view();
    }
}
