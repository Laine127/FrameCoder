<?php

namespace app\attribute;

use Attribute;

#[Attribute(Attribute::TARGET_METHOD)]
class MethodAuth
{
    public function __construct(
        public array $role = []
    ) {}
}
