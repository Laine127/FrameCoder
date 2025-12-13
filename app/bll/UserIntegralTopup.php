<?php

namespace app\bll;

use app\validate\UserIntegralTopup as ValidateUserIntegralTopup;
use Exception;
use support\Db;

/**
 * 积分充值策略配置
 */
class UserIntegralTopup
{
    /**
     * 查询积分充值策略配置
     *
     * @return array
     */
    public function find(): array
    {
        $data = Db::table('frame_user_integral_topup')
            ->first();
        return $data === null ? [] : get_object_vars($data);
    }

    /**
     * 添加积分充值策略配置
     *
     * @param array $data
     * @return int
     */
    public function add(array $data): int
    {
        $validateUserIntegralTopup = new ValidateUserIntegralTopup();
        if (!$validateUserIntegralTopup->check($data)) {
            throw new Exception($validateUserIntegralTopup->getSimpleError());
        }
        return Db::table('frame_user_integral_topup')
            ->insertGetId($data);
    }

    /**
     * 更新积分充值策略配置
     *
     * @param int $id
     * @param array $data
     * @return int
     */
    public function edit(int $id, array $data): int
    {
        $validateUserIntegralTopup = new ValidateUserIntegralTopup();
        if (!$validateUserIntegralTopup->check($data)) {
            throw new Exception($validateUserIntegralTopup->getSimpleError());
        }
        return Db::table('frame_user_integral_topup')
            ->where('id', '=', $id)
            ->update($data);
    }

    /**
     * 保存积分充值策略配置
     *
     * @param array $data
     * @return int
     */
    public function save(array $data)
    {
        try {
            $topup = $this->find();
            if ($topup) {
                $this->edit($topup['id'], $data);
            } else {
                $this->add($data);
            }
        } catch (Exception $ex) {
            throw $ex;
        }
    }
}
