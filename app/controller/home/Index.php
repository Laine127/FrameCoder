<?php

namespace app\controller\home;

use core\controller\HomeBase;

class Index extends HomeBase
{
    
    public function index()
    {
        dump(pathinfo('a.b.c-1.0.1.zip'));
        return $this->view();
    }
}
