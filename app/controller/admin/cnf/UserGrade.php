<?php

namespace app\controller\admin\cnf;

use app\bll\UserGrade as BllUserGrade;
use app\bll\UserGradeBilling as BllUserGradeBilling;
use core\controller\AdminBase;
use Exception;
use support\View;

/**
 * 用户等级
 */
class UserGrade extends AdminBase
{
    public function index()
    {

        $bllUserGrade        = new BllUserGrade();
        $grades              = $bllUserGrade->select();
        $bllUserGradeBilling = new BllUserGradeBilling();
        $billing             = $bllUserGradeBilling->find();

        View::assign('billing', $billing);
        View::assign('grades', $grades);
        return $this->view();
    }

    /**
     * 设置计费类型
     *
     * @return mixed
     */
    public function saveGradeBilling()
    {
        if (is_post()) {
            try {
                $data = request()->post();
                $bllUserGradeBilling = new BllUserGradeBilling();
                $bllUserGradeBilling->save($data);
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        }
    }

    public function add()
    {
        if (is_post()) {
            try {
                $bllUserGrade = new BllUserGrade();
                $bllUserGrade->add(request()->post());
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {
            $bllUserGradeBilling = new BllUserGradeBilling();
            $billing             = $bllUserGradeBilling->find();
            View::assign('billing', $billing);
            return $this->view();
        }
    }


    public function edit()
    {
        $id           = request()->get('id');
        $bllUserGrade = new BllUserGrade();
        if (is_post()) {

            try {
                $bllUserGrade->edit($id, request()->post());
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {
            $bllUserGradeBilling = new BllUserGradeBilling();
            $billing             = $bllUserGradeBilling->find();
            $gradeinfo           = $bllUserGrade->find($id);
            View::assign('billing', $billing);
            View::assign('gradeinfo', $gradeinfo);
            return $this->view();
        }
    }


    public function delete()
    {

        try {
            $id           = request()->get('id');
            $bllUserGrade = new BllUserGrade();
            $bllUserGrade->delete($id);
        } catch (Exception $ex) {

            return $this->error($ex->getMessage());
        }
        return $this->success();
    }
}
