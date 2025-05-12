<?php

namespace core\component;

use core\traits\ElementView as TraitsElementView;
use core\traits\Response as TraitsResponse;

class ElementBase
{
    use TraitsElementView;
    use TraitsResponse;

    public function __construct()
    {
        
    }
}
