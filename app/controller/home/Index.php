<?php

namespace app\controller\home;

use core\controller\HomeBase;
use support\View;

class Index extends HomeBase
{

    public function index()
    { 
        return $this->view();
    }
}
