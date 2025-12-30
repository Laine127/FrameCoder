<?php

namespace component\extend;

/**
 * 智能体模型接口
 */
interface IaiModel
{
    /**
     * 对话
     * @param array $params
     * @return mixed
     */
    public function talk(string $content, string $userrole);

    
    public function createImage();

}
