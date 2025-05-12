<?php

namespace component\element\singleimage\controller;

use core\component\ElementBase;
use core\lib\upload\UploadImage;

class Index extends ElementBase
{
    public function index(...$param)
    {
        return $this->view($param);
    }

    public function upload()
    {
        $uploadImage = new UploadImage(
            path: (get_plugin() == '' ? 'frame' : get_plugin()),
        );
        $result = $uploadImage->upload();
        return $this->success($result);
    }
}
