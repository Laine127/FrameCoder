<?php

namespace app\controller\admin\cnf;

use core\controller\AdminBase;

class Pay extends AdminBase
{
    public function channels()
    {
        return $this->view();
    }


    public function addChannel()
    {
        if (request()->isPost()) {
        } else {
            return $this->view();
        }
    }

    public function edit() {}
}
