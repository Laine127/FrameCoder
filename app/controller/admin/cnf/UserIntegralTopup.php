<?php

namespace app\controller\admin\cnf;

use app\bll\UserIntegralTopup as BllUserIntegralTopup;
use core\controller\AdminBase;
use Exception;
use support\View;

class UserIntegralTopup extends AdminBase
{
    public function index()
    {
        if (is_post()) {
            try {
                $bllUserIntegralTopup = new BllUserIntegralTopup();
                $bllUserIntegralTopup->save(request()->post());
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {
            $bllUserIntegralTopup = new BllUserIntegralTopup();
            $config               = $bllUserIntegralTopup->find();
            View::assign('config', $config);
            return $this->view();
        }
    }
}
