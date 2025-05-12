<?php

namespace component\element\checkbox\controller;

use app\attribute\MethodAuth;
use app\bll\Datadict as BllDatadict;
use core\component\ElementBase;
use core\traits\ElementView as TraitsElementView;
use support\Db;
use support\View;

class Index extends ElementBase
{
    public function index(...$param)
    {
        $datasource   = [];
        $displayvalue = [];
        $realvalue    = [];
        switch ($param['sourcetype']) {
            case 1:
                $blDatadict   = new BllDatadict();
                $dict         = $blDatadict->find($param['sourceval']);
                $datasource   = $dict['values'];
                $displayvalue = 'displayname';
                $realvalue    = 'realvalue';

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


                $datasource   = $datasource;
                $displayvalue = $sourceval[2];
                $realvalue    = $sourceval[1];

                break;
        }

        return $this->view(array_merge($param, [
            'datasource'   => $datasource,
            'displayvalue' => $displayvalue,
            'realvalue'    => $realvalue,
        ]));
    }



    public function display(...$param)
    {
        $datasource   = [];
        $displayvalue = [];
        $realvalue    = [];

        switch ($param['sourcetype']) {

            case 1:
                $blDatadict   = new BllDatadict();
                $dict         = $blDatadict->find($param['sourceval']);
                $datasource   = $dict['value'];
                $displayvalue = 'displayvalue';
                $realvalue    = 'realvalue';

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
                $datasource   = $datasource;
                $displayvalue = $sourceval[2];
                $realvalue    = $sourceval[1];

                break;
        }

        return $this->view(array_merge($param, [
            'datasource'   => $datasource,
            'displayvalue' => $displayvalue,
            'realvalue'    => $realvalue,
        ]));
    }
}
