<?php

namespace component\element\select\controller;

use app\attribute\MethodAuth;
use app\bll\Datadict as BllDatadict;
use core\component\ElementBase;
use support\Db;
use support\View;

class Index extends ElementBase
{
    public function index(...$param)
    {
        switch ($param['sourcetype']) {
            case 1:
                $blDatadict = new BllDatadict();
                $dict = $blDatadict->find($param['sourceval']);
                View::assign('datasource', $dict['values']);
                View::assign('displayvalue', 'displayname');
                View::assign('realvalue', 'realvalue');
                break;
            case 2:
                $sourceval = explode('|', $param['sourceval']);

                $datasource = Db::table($sourceval[0])
                    ->when($sourceval[3] == 1, function ($query) use ($sourceval) {
                        return $query->where('siteid', '=', now_site()['id']);
                    })
                    ->get()
                    ->map(function ($value) {
                        return (array)$value;
                    })
                    ->toArray();


                View::assign('datasource', $datasource);
                View::assign('displayvalue', $sourceval[2]);
                View::assign('realvalue', $sourceval[1]);

                break;
        }
        return $this->view($param);
    }
}
