<!doctype html>
<html lang="zh" translate="no">

<head>
    <title>
        非可用户中心
    </title>
    <meta charset="utf-8">
    <link href="/static/uc/css/theme.css" rel="stylesheet">
    <link href="/static/uc/lib/layui/css/layui.css" rel="stylesheet">
    <link href="/static/uc/css/rovecoder.css" rel="stylesheet">
    <script src="/static/uc/lib/toastr/toastr.min.js"></script>
    <link href="/static/uc/lib/toastr/toastr.min.css" rel="stylesheet">
    <script href="/static/uc/lib/jquery/jquery.min.js"></script>
    <script src="/static/uc/lib/layui/layui.js"></script>
    <script src="/static/uc/js/rovecoder.js"></script>

    <?php
    if (is_sys_admin() && request()->get('layout', '') == 'layout') {
    ?>
        <link href="/static/uc/css/indexlayout.css" rel="stylesheet">
        <script src="/static/uc/js/indexlayout.js"></script>
    <?php

    }
    ?>


</head>

<body>
    <div>
        <img style="width: 100%;height: 40px; max-width: 100%;-o-object-fit: cover; object-fit: cover;"
            src="https://p9-piu.byteimg.com/tos-cn-i-8jisjyls3a/8c759ddb57d0440986f4768fc644f879~tplv-8jisjyls3a-2:0:0:q75.image" />
    </div>
    <div class="widgets" area="1"></div>

    <header>
        <div class="rc-container">
            <div class="rc-flex rc-flex-between">
                <div class="logo">
                    <img src="/static/uc/images/logo.jpg" />
                </div>

                <div class="rc-flex personal_bar">
                    <div class="rc-dropdown">
                        <a class="notice rc-dropbtn personal_bar_menu" id="notice">
                            <img src="/static/uc/images/notice.png" />
                        </a>

                        <div class="rc-dropdown-content  layui-anim layui-anim-downbit layui-panel message">

                            <ul>
                                <li>系统消息 <span class="layui-badge">2</span></li>
                                <li>赞和收藏 <span class="layui-badge">99+</span></li>
                                <li>评论</li>
                            </ul>
                            <div class="widgets" area="2">

                            </div>


                        </div>


                    </div>

                    <div class=" rc-dropdown">
                        <a class="rc-dropbtn personal_bar_menu" id="notice">
                            <img src="/static/uc/images/avatar.png" />
                        </a>

                        <div class="rc-dropdown-content personal_tool_box  layui-anim layui-anim-downbit layui-panel">
                            <div class="  personal_info">
                                <div class="rc-flex rc-flex-item-center ">
                                    <div class="avatar">
                                        <img src="/static/uc/images/avatar.png" />
                                    </div>
                                    <div class="username">
                                        流浪码农
                                    </div>
                                </div>

                                <div class="vipgrade">
                                    <div class="rc-flex rc-flex-between rc-flex-item-center ">
                                        <div>会员等级：<span><img class="vipicon" src="/static/uc/images/vip1.png" /></span>
                                        </div>

                                        <div>12/1000</div>

                                    </div>

                                    <div class="progress_box">
                                        <div class="layui-progress">
                                            <div class="layui-progress-bar" lay-percent="50%"></div>
                                        </div>
                                    </div>


                                </div>
                            </div>

                            <div class="widgets" area="2"></div>

                            <div class="rc-flex rc-flex-between logout">
                                <div><a>我的资料</a></div>
                                <div><a href="/uc/Logreg/logout">退出登录</a></div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </header>

    <main>
        <div class="rc-container">
            <div class="layui-row layui-col-space15">
                <div class="layui-col-md2">
                    <div class="menu">
                        <?php $nowurl = strtolower(get_now_url()); ?>

                        <div class="widgets" area="3">


                            <?php
                            if (isset($layouts[3])) {
                                foreach ($layouts[3] as $layout) {
                                    if ($layout['type'] == 2) {
                            ?>
                                        <div class="widget" type="2"><?php echo $layout['html'] ?></div>
                            <?php
                                    }
                                }
                            }
                            ?>


                        </div>

                        <?php
                        foreach ($firstMenuNode->getSiblingsAndSelf() as $sibling) {
                        ?>

                            <div>
                                <a class="item firstmenu  <?php echo $nowurl == strtolower($sibling->url) ? 'current' : ''; ?>"
                                    href="<?php echo $sibling->url == '' ? 'javascript:;' : $sibling->url; ?>">
                                    <i class="iconfont icon-tiku"></i> <?php echo $sibling->title ?>
                                    <?php
                                    if ($sibling->hasChildren()) {
                                    ?>
                                        <i class="iconfont icon-xiala" style="float: right;"></i>
                                    <?php
                                    }
                                    ?>

                                </a>
                                <?php
                                if ($sibling->hasChildren()) {
                                ?>
                                    <div class="sec_menu_box">
                                        <?php
                                        $secmenus = $sibling->getChildren();
                                        foreach ($secmenus as $secmenu) {
                                        ?>
                                            <a href="<?php echo $secmenu->url == '' ? 'javascript:;' : $secmenu->url ?>"
                                                class="item secmenu <?php echo $nowurl == strtolower($secmenu->url) ? 'current' : ''; ?> ">
                                                <?php echo $secmenu->title ?>
                                            </a>
                                        <?php
                                        }
                                        ?>

                                    </div>
                                <?php
                                }
                                ?>

                            </div>

                        <?php
                        }

                        ?>

                        <div>
                            <a class="item firstmenu current"><i class="iconfont icon-gongzuotai"></i>首页</a>
                        </div>

                        <div>
                            <a class="item firstmenu">
                                <i class="iconfont icon-tiku"></i>内容管理
                                <i class="iconfont icon-xiala" style="float: right;"></i>
                            </a>

                            <div class="sec_menu_box">
                                <a class="item secmenu ">我的投稿</a>
                                <a class="item secmenu ">我的收藏</a>
                                <a class="item secmenu ">沸点管理</a>
                                <a class="item secmenu ">文章管理</a>
                            </div>
                        </div>


                        <div>
                            <a class="item firstmenu">
                                <i class="iconfont icon-jiacuweixuanzhong"></i>内容管理
                                <i class="iconfont icon-xiala" style="float: right;"></i>
                            </a>

                            <div class="sec_menu_box">
                                <a class="item secmenu ">文章管理</a>
                                <a class="item secmenu ">专栏管理</a>
                                <a class="item secmenu ">沸点管理</a>
                                <a class="item secmenu ">文章管理</a>
                            </div>
                        </div>


                        <div>
                            <a class="item firstmenu">
                                <i class="iconfont icon-tiku"></i>内容管理
                                <i class="iconfont icon-xiala" style="float: right;"></i>
                            </a>

                            <div class="sec_menu_box">
                                <a class="item secmenu ">文章管理</a>
                                <a class="item secmenu ">专栏管理</a>
                                <a class="item secmenu ">沸点管理</a>
                                <a class="item secmenu ">文章管理</a>
                            </div>
                        </div>


                    </div>

                </div>

                <div class="layui-col-md10">
                    <div class="rightbody">
                        <?php include $template ?>
                    </div>
                </div>

            </div>
        </div>


    </main>

    <?php
    if (is_sys_admin() && request()->get('layout', '') == 'layout') {
    ?>
        <div class="save-layout-bar">
            <button class="layui-btn layui-btn-primary" id="save-layout">保存布局</button>
            <a class="layui-btn " href="/uc/Index/index">完成布局</a>
            <a class="layui-btn " href="/uc/Index/index" id="" target="_blank">预览</a>
        </div>
    <?php
    }
    ?>



</body>

</html>