<?php

namespace component\element\input\controller;

use app\attribute\MethodAuth;
use core\component\ElementBase;
use core\traits\ElementView as TraitsElementView;

class Index extends ElementBase
{
    public function index(...$param)
    {
        return $this->view($param);
    }
}
