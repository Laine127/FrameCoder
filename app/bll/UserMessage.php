<?php

namespace app\bll;

use app\validate\UserMessage as ValidateUserMessage;
use Exception;
use support\Db;

class UserMessage
{

    /**
     * 添加信件
     *
     * @param array $data
     * @return integer
     */
    public function add(array $data): int
    {
        //验证
        $validateUserMessage = new ValidateUserMessage();
        if (!$validateUserMessage->check($data)) {
            throw new Exception($validateUserMessage->getSimpleError());
        }
        $data['sendtime'] = time();
        return Db::table('frame_user_message')->insert($data);
    }
}
