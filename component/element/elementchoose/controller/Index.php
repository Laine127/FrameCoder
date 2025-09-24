<?php

namespace component\element\elementchoose\controller;

use app\bll\ComponentElement as BllComponentElement;
use core\traits\ElementView as TraitsElementView;
use app\bll\Datadict as BllDatadict;
use core\component\ElementBase;
use core\lib\schema\Schema;
use core\lib\schema\Table;
use core\traits\Response as TraitsResponse;
use support\View;

class Index extends ElementBase
{


    public function index(...$param)
    {
        $bllDatadict         = new BllDatadict();
        $dicts               = $bllDatadict->select();
        $bllComponentElement = new BllComponentElement();
        $elements            = $bllComponentElement->cascader('id,name,title,pid,polymorphic,source');

        //获取所有的表
        $tables = Schema::tables();


        return $this->view(array_merge($param, [
            'dicts'    => $dicts,
            'elements' => $elements,
            'tables'   => $tables,
        ]));
    }


    /**
     * 获取所有的字段
     *
     * @return void
     */
    public function getColumns()
    {
        $tablename   = request()->input('tablename');
        $tableSchema = new Table(substr($tablename, strlen(getDatabasePrefix())));
        $columns     = $tableSchema->getColumns();
        return $this->success($columns);
    }
}
