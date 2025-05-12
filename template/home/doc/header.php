<?php
$menus = fc(app: "frame:HomeMenu:cascader",  cid: 2, siteid: $siteinfo['id'], tojson: false);
?>

<nav class="navbar navbar-expand-lg menu_one" id="sticky">
    <div class="container">
        <a class="navbar-brand sticky_logo" href="/" style="color:#fff">
            <!-- <img src="<?php echo $staticpath ?>img/logo-w.png" srcset="<?php echo $staticpath ?>img/logo-w2x.png 2x" alt="logo">
                    <img src="<?php echo $staticpath ?>img/logo.png" srcset="<?php echo $staticpath ?>img/logo-2x.png 2x" alt="logo">-->
            DOCCODER 知识库
        </a>
        <button class="navbar-toggler collapsed" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="menu_toggle">
                <span class="hamburger">
                    <span></span>
                    <span></span>
                    <span></span>
                </span>
                <span class="hamburger-cross">
                    <span></span>
                    <span></span>
                </span>
            </span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav menu ml-auto">
                <?php

                foreach ($menus->getRootNodes() as $firstkey => $firstmenu) {
                ?>
                    <li class="nav-item dropdown submenu <?php echo $firstkey == 0 ? 'active' : '' ?> mega_menu tab-demo">
                        <a href="#" class="nav-link dropdown-toggle" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><?php echo $firstmenu->title ?></a>
                        <?php
                        if ($firstmenu->hasChildren()) {
                        ?>
                            <i class="arrow_carrot-down_alt2 mobile_dropdown_icon" aria-hidden="true" data-toggle="dropdown"></i>
                            <ul class="dropdown-menu scroll">
                                <?php
                                $secmenus = $firstmenu->getChildren();
                                ?>
                                <li>
                                    <div class="row">
                                        <div class="col-lg-5 tabHeader">
                                            <ul class="nav flex-column nav-pills" id="<?php echo $firstmenu->id ?>-tab" role="tablist" aria-orientation="vertical">

                                                <?php
                                                foreach ($secmenus as $seckey => $secmenu) {
                                                ?>
                                                    <li class="nav-item <?php echo $seckey == 0 ? 'active' : '' ?>">
                                                        <a class="nav-link  <?php echo $seckey == 0 ? 'active' : '' ?>" id="<?php echo $secmenu->id ?>-tab" href="<?php echo $secmenu->url ?>" role="tab" aria-controls="<?php echo $secmenu->id ?>-tablist" aria-selected="true"><?php echo $secmenu->title; ?></a>
                                                    </li>
                                                <?php
                                                }
                                                ?>

                                            </ul>
                                        </div>

                                        <div class="col-lg-7">
                                            <?php
                                            foreach ($secmenus as $seckey => $secmenu) {
                                                if ($secmenu->hasChildren()) {
                                            ?>
                                                    <div class="tab-content tabContent" id="<?php echo $secmenu->id ?>-tabContent">
                                                        <div class="tab-pane fade  <?php echo $seckey == 0 ? 'active show' : '' ?>" id="<?php echo $secmenu->id ?>-tablist" role="tabpanel" aria-labelledby="<?php echo $secmenu->id ?>-tab">
                                                            <div class="d-flex">
                                                                <ul class="list-unstyled tab_list">
                                                                    <?php
                                                                    $thirdmenus = $secmenu->getChildren();
                                                                    foreach ($thirdmenus as $thirdmenu) {
                                                                    ?>
                                                                        <li>
                                                                            <a href="doc-archive.html"><?php echo $thirdmenu->title; ?></a>
                                                                        </li>
                                                                    <?php
                                                                    }
                                                                    ?>
                                                                </ul>
                                                            </div>

                                                            <div class="text">
                                                                <a href="#">
                                                                    <p>More Categories</p>
                                                                </a>
                                                                <a href="doclist.html">
                                                                    <p>更多</p>
                                                                </a>
                                                            </div>

                                                        </div>
                                                <?php
                                                }
                                            }
                                                ?>
                                                    </div>
                                        </div>
                                </li>
                            </ul>
                        <?php
                        }
                        ?>

                    </li>

                <?php
                }
                ?>

                <?php
                if (is_login()) {
                ?>
                    <li class="nav-item dropdown submenu">
                        <a class="nav-link dropdown-toggle" href="javascript" role="button" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <?php echo get_login_user()['username'] ?>，欢迎再次登录
                        </a>
                        <i class="arrow_carrot-down_alt2 mobile_dropdown_icon" aria-hidden="false" data-toggle="dropdown"></i>
                        <ul class="dropdown-menu">
                            <li class="nav-item"><a  href="/uc/personal/index" target="_blank"class="nav-link">用户中心</a></li>
                            <?php
                            if (is_admin() && $admininfo = get_login_admin()) {
                            ?>
                                <li class="nav-item"><a target="_blank" href="<?php echo $admininfo['firsturl'] ?>" class="nav-link">后台管理</a></li>
                            <?php
                            }
                            ?>
                            <li class="nav-item"><a href="/uc/Logreg/logout" class="nav-link">退出登录</a></li>
                        </ul>
                    </li>

                <?php
                }
                ?>


            </ul>

            <?php
            if (!is_login()) {
            ?>
                <a class="nav_btn" style="border:0;padding:2px 10px" href="/uc/Logreg/index">登录</a>
                <a class="nav_btn" style="border:0;padding:2px 10px ;margin-left: 20px;" href="/uc/Logreg/register">注册</a>
            <?php
            }
            ?>



        </div>
    </div>
</nav>