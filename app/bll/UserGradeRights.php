<?php

namespace app\bll;

use app\validate\UserGradeRights as ValidateUserGradeRights;
use Exception;
use support\Db;

/**
 * 用户等级权益
 */
class UserGradeRights
{
    /**
     * 根据ID查询
     *
     * @param int $id
     * @return array
     */
    public function find(int $id)
    {
        $data = Db::table('frame_user_grade_rights')
            ->where('id', '=', $id)
            ->first();
        return $data === null ? [] : get_object_vars($data);
    }

    /**
     * 查询所有
     *
     * @param int $gradeid
     * @return array
     */
    public function select(int $gradeid)
    {
        return  Db::table('frame_user_grade_rights')
            ->where('gradeid', '=', $gradeid)
            ->get()
            ->map(function ($value) {
                return (array)$value;
            })
            ->toArray();
    }

    /**
     * 添加权益
     *
     * @param array $data
     * @return int
     */
    public function add(array $data): int
    {
        $validateUserGradeRights = new ValidateUserGradeRights();
        if (!$validateUserGradeRights->check($data)) {
            throw new Exception($validateUserGradeRights->getSimpleError());
        }

        return Db::table('frame_user_grade_rights')
            ->insertGetId($data);
    }

    /**
     * 更新权益
     *
     * @param int $id
     * @param array $data
     * @return int
     */
    public function edit(int $id, array $data): int
    {
        $validateUserGradeRights = new ValidateUserGradeRights();
        if (!$validateUserGradeRights->check($data)) {
            throw new Exception($validateUserGradeRights->getSimpleError());
        }
        return Db::table('frame_user_grade_rights')
            ->where('id', '=', $id)
            ->update($data);
    }

    /**
     * 删除权益
     *
     * @param int $id
     * @return int
     */
    public function delete(int $id): int
    {
        return Db::table('frame_user_grade_rights')
            ->where('id', '=', $id)
            ->delete();
    }
}
