<?php

namespace app\bll;

use app\validate\UserGradeBilling as ValidateUserGradeBilling;
use Exception;
use support\Db;

class UserGradeBilling
{
    /**
     * 查找会员等级计费策略
     *
     * @return array
     */
    public function find(): array
    {
        $data = Db::table('frame_user_grade_billing')
            ->first();
        return $data === null ? [] : get_object_vars($data);
    }


    /**
     * 添加会员等级计费策略
     *
     * @param array $data
     * @throws Exception
     * @return int
     */
    public function add(array $data): int
    {
        $ValidateUserGradeBilling = new ValidateUserGradeBilling();
        if (!$ValidateUserGradeBilling->check($data)) {
            throw new Exception($ValidateUserGradeBilling->getSimpleError());
        }


        return Db::table('frame_user_grade_billing')
            ->insert($data);
    }

    /**
     * 更新会员等级计费策略
     *
     * @param int $id
     * @param array $data
     * @throws Exception
     * @return int
     */
    public function edit(int $id, array $data): int
    {
        $ValidateUserGradeBilling = new ValidateUserGradeBilling();
        if (!$ValidateUserGradeBilling->check($data)) {
            throw new Exception($ValidateUserGradeBilling->getSimpleError());
        }

        return Db::table('frame_user_grade_billing')
            ->where('id', $id)
            ->update($data);
    }


    /**
     * 保存计费策略
     *
     * @param array $data
     * @return void
     */
    public function save(array $data)
    {
        try {
            $billingData = $this->find();
            if (!$billingData) {
                $this->add($data);
            } else {
                $this->edit($billingData['id'], $data);
            }
        } catch (Exception $ex) {
            throw $ex;
        }
    }
}
