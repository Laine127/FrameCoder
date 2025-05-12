<?php

namespace app\controller\admin\cnf;

use app\bll\Admin as BllAdmin;
use core\controller\AdminBase;
use support\View;

class Admin extends AdminBase
{
    public function index()
    {
        $bllAdmin = new BllAdmin();
        $admins = $bllAdmin->paginator();
        View::assign('admins', $admins);
        return $this->view();
    }
}
