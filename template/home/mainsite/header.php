<!-- Start Header Area -->
<style>
    .login_info li:not(:last-child) a {
        border-right: 1px solid #ccc;
        padding-right: 15px;
    }
</style>
<div class="header-area">
    <!-- Topbar -->
    <div class="topbar">
        <div class="container-fluid">
            <div class="row">
                <!-- col -->
                <div class="col-lg-6">
                    <div class="text-left my-auto">
                        <?php
                        $menus = fc('frame:HomeMenu:cascader', cid: 4, siteid: $siteinfo['id']);
                        ?>
                        <ul>
                            <?php
                            foreach ($menus as $menu) {
                            ?>
                                <li>
                                    <a href="<?php echo $menu['url'] ?>" target="<?php echo $menu['target'] ?>">
                                        <?php echo $menu['title'] ?>
                                    </a>
                                </li>
                            <?php
                            } ?>
                        </ul>
                    </div>
                </div>
                <!-- //col -->
                <!-- col -->
                <div class="col-lg-6">
                    <div class="text-lg-right auth-btns my-auto">

                        <?php
                        if (is_login()) {
                        ?>
                            <ul class="login_info">
                                <li><a href="/uc/personal/index" target="_blank"><?php echo get_login_user()['username'] ?>，欢迎再次登录</a></li>
                                <li><a href="/uc/personal/index" target="_blank">用户中心</a></li>
                                <?php
                                if (is_admin() && $admininfo = get_login_admin()) {
                                ?>
                                    <li><a href="<?php echo $admininfo['firsturl'] ?>" target="_blank">后台管理</a></li>
                                <?php
                                } ?>

                                <li><a href="/uc/Logreg/logout">退出登录</a></li>
                            </ul>

                        <?php
                        } else {
                        ?>
                            <ul>
                                <li><a href="/uc/Logreg/index" class="btn-login">登录</a></li>
                                <li><a href="/uc/Logreg/register" class="btn-signup">注册</a></li>
                            </ul>
                        <?php
                        }
                        ?>


                    </div>
                </div>
                <!-- //col -->
            </div>
        </div>
    </div>
    <!-- //Topbar -->

    <!-- Navbar -->

    <div class="navigation">
        <nav class="navbar navbar-expand-lg">
            <a class="navbar-brand" href="/">FrameCoder</a>
            <button class="navbar-toggler d-lg-none" type="button" data-toggle="collapse"
                data-target="#collapsibleNavId" aria-controls="collapsibleNavId" aria-expanded="false"
                aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"><i class="fa fa-bars" aria-hidden="true"></i></span>
            </button>



            <div class="collapse navbar-collapse" id="collapsibleNavId">
                <ul class="navbar-nav mr-auto mt-2 mt-lg-0">

                    <?php
                    $mainmenus = fc('frame:HomeMenu:cascader', cid: 1, siteid: $siteinfo['id']);
                    foreach ($mainmenus as $mainmenu) {
                    ?>
                        <li class="nav-item <?php echo isset($mainmenu['children']) && $mainmenu['children'] ? 'dropdown' : '' ?>">
                            <a class="nav-link <?php echo isset($mainmenu['children']) && $mainmenu['children'] ? 'dropdown-toggle' : '' ?>"
                                id="dropdown<?php echo $mainmenu['id'] ?>"
                                <?php echo isset($mainmenu['children']) && $mainmenu['children'] ? ' data-toggle="dropdown"  aria-haspopup="true" aria-expanded="false" ' : '' ?>
                                target="<?php echo $mainmenu['target']; ?>"
                                href="<?php echo $mainmenu['url']; ?>"><?php echo $mainmenu['title'] ?></a>

                            <?php
                            if (isset($mainmenu['children']) && $mainmenu['children']) {
                            ?>
                                <div class="dropdown-menu" aria-labelledby="dropdown<?php echo $mainmenu['id'] ?>">
                                    <?php

                                    foreach ($mainmenu['children'] as $mchildren) {
                                    ?>
                                        <a class="dropdown-item" href="<?php echo $mchildren['url']; ?>"><?php echo $mchildren['title'] ?></a>
                                    <?php
                                    }

                                    ?>
                                </div>
                            <?php
                            }
                            ?>
                        </li>
                    <?php
                    } ?>
                </ul>
                <form class="form-inline my-2 my-lg-0" action="<?php echo cms_search_url(); ?>">
                    <input class="form-control mr-sm-2" type="text" name="keyword" value="<?php echo request()->get('keyword'); ?>" placeholder="搜索">
                    <input type="hidden" name="cid" value="11">
                    <button class="btn btn-primary" type="submit">
                        <i class="fa fa-search" aria-hidden="true"></i>
                    </button>
                </form>
            </div>
        </nav>
    </div>
    <!-- //Navbar -->

    <!-- Mobile Menu -->
    <div class="mobile-menu d-lg-none d-md-block">
        <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12 d-flex justify-content-between">
                    <div class="mobile-toggler">
                        <i class="fa fa-bars fa-2x" aria-hidden="true"></i>
                    </div>

                    <div class="user-icons">
                        <a href="#"><i class="fa fa-shopping-bag mr-3" aria-hidden="true"></i></a>
                        <a href="#"><i class="fa fa-user" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
            <div class="row mt-4">
                <div class="col-12 mobile-form">
                    <form method="post">
                        <div class="form-group">
                            <input type="text" id="search" class="form-control" placeholder="搜索">
                            <button class="btn"><i class="fa fa-search" aria-hidden="true"></i></button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <!-- //Mobile Menu -->
</div>

<!-- off-canvas menu start -->
<aside class="off-canvas-wrapper">
    <div class="off-canvas-overlay"></div>
    <div class="off-canvas-inner-content">
        <div class="btn-close-off-canvas">
            <i class="fas fa-times"></i>
        </div>

        <div class="off-canvas-inner">
            <!-- Auth -->
            <div class="auth-links-offcanvas">
                <ul>
                    <li><a href="/uc/Logreg/index" class="login-btn">登录</a></li>
                    <li><a href="/uc/Logreg/register" class="signup-btn">注册</a></li>

                </ul>
            </div>
            <!-- //Auth -->

            <!-- search box start -->
            <div class="search-box-offcanvas">
                <form>
                    <input type="text" placeholder="搜索">
                    <button class="search-btn"><i class="fas fa-search"></i></button>

                </form>
            </div>
            <!-- search box end -->

            <!-- mobile menu start -->
            <div class="mobile-navigation">
                <!-- mobile menu navigation start -->
                <nav>
                    <ul class="mobile-menu">
                        <?php
                        foreach ($mainmenus as $mainmenu) {
                        ?>
                            <li class=" <?php echo isset($mainmenu['children']) && $mainmenu['children'] ? 'menu-item-has-children' : 'menu-item' ?>">
                                <a href="<?php echo $mainmenu['url'] ?>">
                                    <?php echo $mainmenu['title'] ?>
                                </a>

                                <?php
                                if (isset($mainmenu['children']) && $mainmenu['children']) {
                                ?>
                                    <ul class="dropdown">
                                        <?php
                                        foreach ($mainmenu['children'] as $mchildren) {
                                        ?>
                                            <li><a href="<?php echo $mchildren['url'] ?>"><?php echo $mchildren['title'] ?></a></li>
                                        <?php
                                        }
                                        ?>
                                    </ul>
                                <?php

                                }
                                ?>
                            </li>
                        <?php
                        }

                        ?>

                        <!-- //preview pages -->
                    </ul>
                </nav>
                <!-- mobile menu navigation end -->
            </div>
            <!-- mobile menu end -->

        </div>
    </div>
</aside>
<!-- off-canvas menu end -->