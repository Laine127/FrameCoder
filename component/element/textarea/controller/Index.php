<?php

namespace component\element\textarea\controller;

use core\component\ElementBase;

class Index extends ElementBase
{
    public function index(...$param)
    {
        return $this->view($param);
    }
}
