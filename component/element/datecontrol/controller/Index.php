<?php

namespace component\element\datecontrol\controller;

use core\component\ElementBase;
use core\traits\ElementView as TraitsElementView;

class index extends ElementBase
{
    public function index(...$param)
    {
        return $this->view($param);
    }
}
