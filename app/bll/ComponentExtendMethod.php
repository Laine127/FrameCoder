<?php

namespace app\bll;

use Exception;
use support\Db;

class ComponentExtendMethod
{
    /**
     * 获取单个信息
     *
     * @param integer $id
     * @return array
     */
    public function find(int $id): array
    {
        $data =  Db::table('frame_component_extend_method')
            ->where('id', '=', $id)
            ->first();
        return $data === null ? [] : get_object_vars($data);
    }

    /**
     * 查询
     *
     * @param integer|null $extendid
     * @return array
     */
    public function select(?int $extendid = null): array
    {
        return Db::table('frame_component_extend_method')
            ->when($extendid, function ($query) use ($extendid) {
                $query->where('extendid', '=', $extendid);
            })
            ->get()
            ->map(function ($value) {
                return (array)$value;
            })
            ->toArray();
    }


    /**
     * 根据一组组件ID和扩展方法查询
     *
     * @param array $extendids
     * @return array
     */
    public function selWithMethod(array $extendids, string $method): array
    {
        return Db::table('frame_component_extend_method')
            ->whereIn('extendid', $extendids)
            ->where('path', 'like', '%/' . $method)
            ->get()
            ->map(function ($value) {
                return (array)$value;
            })->toArray();
    }

    /**
     * 根据扩展分组ID、扩展名称和方法名称获取扩展类名
     *
     * @param integer $groupid
     * @param string $extend
     * @param string $method
     * @return string
     */
    public function getClassNameWithExtendAndMethod(int $groupid, string $extend, string $method): string
    {
        $bllComponentExtend = new ComponentExtend();
        $extend             = $bllComponentExtend->findWithGroupidAndExtend($groupid, $extend);
        if (!$extend) {
            throw new Exception('扩展不存在');
        }

        $data =  Db::table('frame_component_extend_method')
            ->where('extendid', '=', $extend['id'])
            ->where('path', 'like', '%/' . $method)
            ->first();

        if (!$data) {
            throw new Exception('扩展方法不存在');
        }
        return  explode('/', $data['path'])[0];
    }
    /**
     * 获取某扩展分组下的某方法的扩展信息
     *
     * @param integer $groupid
     * @param string $method
     * @return array
     */
    public function selWithGroupidAndMethod(int $groupid, string $method): array
    {

        //获取分组下的扩展
        $bllComponentExtend = new ComponentExtend();
        $extends            = $bllComponentExtend->select($groupid);

        if (!$extends) {
            return [];
        }

        //所有扩展ID
        $extendids  = array_column($extends, 'id');
        //扩展ID=>扩展信息
        $extends = array_column($extends, null, 'id');

        //查询具体扩展方法信息
        $methods = $this->selWithMethod($extendids, $method);
        if (!$methods) {
            return [];
        }

        $methods = array_column($methods, null, 'extendid');
        //合并扩展信息和方法信息
        foreach ($extends as $extendid => $extend) {
            $extends[$extendid]['methods'] = $methods[$extendid] ?? [];
        }
        return array_values($extends);
    }
}
