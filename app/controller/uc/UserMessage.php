<?php

namespace app\controller\uc;

use core\controller\UcBase;

class UserMessage extends UcBase
{
    /**
     * 系统消息
     *
     * @return mixed
     */
    public function system()
    {
        return $this->view();
    }
}
