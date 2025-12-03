<?php

namespace app\controller\home;

use core\controller\HomeBase;

class Index extends HomeBase
{
    
    public function index()
    {
        return $this->view();
    }
}
