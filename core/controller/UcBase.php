<?php

namespace core\controller;

use core\middleware\uc\UcClosedIntercept;
use core\traits\Response as TraitsResponse;
use core\traits\UcView as TraitsUcView;
use support\annotation\Middleware;


class UcBase
{
    use TraitsResponse;
    use TraitsUcView;
}
