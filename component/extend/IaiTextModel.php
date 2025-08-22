<?php

namespace component\extend;

interface IaiTextModel
{
    /**
     * 对话
     * @param array $params
     * @return mixed
     */
    public function talk(string $content, string $userrole);
}
