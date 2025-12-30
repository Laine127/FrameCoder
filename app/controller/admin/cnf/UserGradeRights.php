<?php

namespace app\controller\admin\cnf;

use app\bll\UserGrade;
use app\bll\UserGradeRights as BllUserGradeRights;
use core\controller\AdminBase;
use Exception;
use support\View;

/**
 * 会员等级权益
 */
class UserGradeRights extends AdminBase
{

    public function index()
    {
        $bllUserGrade       = new UserGrade();
        $grade              = $bllUserGrade->find(request()->get('id'));
        $bllUserGradeRights = new BllUserGradeRights();
        $rights             = $bllUserGradeRights->select(request()->get('id'));

        View::assign('grade', $grade);
        View::assign('rights', $rights);
        return $this->view();
    }

    /**
     * 添加权益
     *
     * @return mixed
     */
    public function add()
    {

        if (is_post()) {
            try {
                $data               = request()->post();
                $data['gradeid']    = request()->get('id');
                $bllUserGradeRights = new BllUserGradeRights();
                $bllUserGradeRights->add($data);
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {
            return $this->view(frame: false);
        }
    }

    /**
     * 编辑权益
     *
     * @return mixed
     */
    public function edit()
    {
        $bllUserGradeRights = new BllUserGradeRights();
        $id                 = request()->get('id');
        $rightsinfo         = $bllUserGradeRights->find($id);

        if (is_post()) {
            try {
                $data            = request()->post();
                $data['gradeid'] = $rightsinfo['gradeid'];
                $bllUserGradeRights->edit($id, $data);
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {
            View::assign('rightsinfo', $rightsinfo);
            return $this->view(frame: false);
        }
    }

    /**
     * 删除
     *
     * @return mixed
     */
    public function delete()
    {
        try {
            $bllUserGradeRights = new BllUserGradeRights();
            $bllUserGradeRights->delete(request()->post('id'));
        } catch (Exception $ex) {
            return $this->error($ex->getMessage());
        }
        return $this->success();
    }
}
