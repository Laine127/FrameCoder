<?php

namespace component\element\password\controller;

use core\component\ElementBase;

class Index extends ElementBase
{
    public function index(...$param)
    {
        return $this->view($param);
    }
}
