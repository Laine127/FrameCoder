<?php

/**
 * This file is part of webman.
 *
 * Licensed under The MIT License
 * For full copyright and license information, please see the MIT-LICENSE.txt
 * Redistributions of files must retain the above copyright notice.
 *
 * @author    walkor<walkor@workerman.net>
 * @copyright walkor<walkor@workerman.net>
 * @link      http://www.workerman.net/
 * @license   http://www.opensource.org/licenses/mit-license.php MIT License
 */

use core\middleware\admin\AuthIntercept as AdminAuthIntercept;
use core\middleware\CheckSite;
use core\middleware\admin\SaveIntercept as AdminSaveIntercept;
use core\middleware\element\AuthIntercept as ElementAuthIntercept;
use core\middleware\uc\AuthIntercept as UcAuthIntercept;

return [
    '@' => [
        CheckSite::class,
        UcAuthIntercept::class,
        AdminAuthIntercept::class,
        AdminSaveIntercept::class,
        ElementAuthIntercept::class
    ]
];
