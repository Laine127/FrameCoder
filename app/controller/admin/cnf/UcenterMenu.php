<?php

namespace app\controller\admin\cnf;

use app\bll\UcenterMenu as BllUcenterMenu;
use core\controller\AdminBase;
use Exception;
use app\bll\Plugin as BllPlugin;
use support\View;

class UcenterMenu extends AdminBase
{

    public function index()
    {
        if (request()->get('type', '') == 'selmenus') {

            $bllUcenterMenu = new BllUcenterMenu();
            $menus = $bllUcenterMenu->cascader(
                fields: ['id as iid', 'ident', 'target', 'pident', 'title', 'url', 'type', 'sort', 'plugin']
            );
            return $this->success(json_decode($menus, true));
        }

        return $this->view();
    }

    public function add()
    {
        $bllUcenterMenu = new BllUcenterMenu();
        if (is_post()) {
            try {
                $bllUcenterMenu->add(request()->post());
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {


            $bllPlugin = new BllPlugin();
            $plugins = $bllPlugin->select();

            if (request()->get('type', '') == 'selmenus') {

                $menus = $bllUcenterMenu->cascader();
                return $this->success(json_decode($menus, true));
            }

            View::assign('plugins', $plugins);
            return $this->view();
        }
    }


    public function edit()
    {
        $bllUcenterMenu = new BllUcenterMenu();
        if (is_post()) {
            try {
                $bllUcenterMenu->edit(request()->get('id'), request()->post());
            } catch (Exception $ex) {
                return $this->error($ex->getMessage());
            }
            return $this->success();
        } else {
            $bllPlugin = new BllPlugin();
            $plugins = $bllPlugin->select();

            if (request()->get('type', '') == 'selmenus') {

                $menus = $bllUcenterMenu->cascader();
                return $this->success(json_decode($menus, true));
            }


            $menuinfo = $bllUcenterMenu->find(request()->get('id'));
            View::assign('plugins', $plugins);
            View::assign('menuinfo', $menuinfo);
            return $this->view();
        }
    }


    public function delete()
    {
        $bllUcenterMenu = new BllUcenterMenu();
        try {
            $bllUcenterMenu->delete(request()->get('id'));
        } catch (Exception $ex) {
            return $this->error($ex->getMessage());
        }
        return $this->success();
    }
}
