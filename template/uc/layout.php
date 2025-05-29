<!doctype html>
<html lang="zh" translate="no">

<head>
    <title>
        <?php echo isset($SyscnfUcenterinfo) && $SyscnfUcenterinfo && $SyscnfUcenterinfo['ucentertitle'] ? $SyscnfUcenterinfo['ucentertitle'] : '用户中心' ?>
    </title>
    <meta charset="utf-8">
    <script src="/static/uc/lib/jquery/jquery.min.js"></script>
    <link href="/static/uc/css/theme.css" rel="stylesheet">
    <link href="/static/uc/css/rovecoder.css" rel="stylesheet" />
    <link href="/static/uc/lib/layui/css/layui.css" rel="stylesheet">
    <script src="/static/uc/lib/layui/layui.js"></script>
    <script src="/static/uc/lib/toastr/toastr.min.js"></script>
    <link href="/static/uc/lib/toastr/toastr.min.css" rel="stylesheet">
    <script src="/static/uc/js/rovecoder.js"></script>
    <style>
        html {
            background-color: #F3F3F7;
        }

        .layui-nav {
            background-color: #F3F3F7;

        }

        .layui-nav-tree .layui-nav-child {
            background-color: #F3F3F7;
        }

        .layui-nav-tree .layui-nav-child a {
            color: #333;
        }

        .layui-nav .layui-this a,
        .layui-nav .layui-nav-item a,
        .layui-nav .layui-nav-item a:hover {
            color: #333;
        }

        .layui-nav .layui-nav-item a {
            font-size: 14px;
            font-weight: 600;
        }

        .layui-nav-itemed>a {
            color: #333 !important;
        }

        .layui-nav-tree .layui-this {
            background-color: unset !important;
        }

        .layui-this a {
            border-radius: 8px;
        }

        .layui-nav-tree .layui-nav-item>a {
            padding-top: 0;
            padding-bottom: 0;
        }

        .layui-nav-tree .layui-this>a,
        .layui-nav-tree .layui-this>a:hover {
            background-color: var(--primary-color) !important;
            color: #fff;
        }

        .layui-nav-tree .layui-nav-child dd a {
            font-weight: normal;
            padding-left: 40px;
        }

        .layui-nav-tree .layui-nav-item>a .layui-nav-more {
            padding: 0;
        }
    </style>
</head>

<body>
    <div class="rc-flex" style="height: 100%;">
        <div style="width: 200px;  border-right: 1px solid #eee;box-shadow: 3px 3px 7px rgba(0, 0, 0, 0.1);min-height:100%">
            <div style="text-align: center;margin-top:15px;margin-bottom:15px">

                <?php if (isset($SyscnfUcenterinfo) && $SyscnfUcenterinfo && $SyscnfUcenterinfo['ucenterlogo']) {
                ?>
                    <img src="<?php echo $SyscnfUcenterinfo['ucenterlogo'] ?>" style="margin: 0 auto;max-height:60px" />
                <?php
                } else {
                ?>
                    <img src="/static/uc/images/logo.png" style="margin: 0 auto;max-height:60px" />
                <?php
                } ?>


            </div>


            <ul class="layui-nav layui-nav-tree" style="padding: 0 10px;">
                <?php
                $nowurl = strtolower(get_now_url());
                foreach ($firstMenuNode->getSiblingsAndSelf() as $sibling) {
                    $secmenusurls = [];
                    $url = $sibling->url == '' ? 'javascript:;' : $sibling->url;
                    if ($sibling->hasChildren()) {
                        $secmenus = $sibling->getChildren();
                        foreach ($secmenus as $secmenu) {
                            $secmenusurls[] = strtolower($secmenu->url);
                        }
                    }
                ?>
                    <li class="layui-nav-item 
                    <?php echo in_array($nowurl, $secmenusurls) ? 'layui-nav-itemed' : '' ?>
                     <?php echo !$sibling->hasChildren() && $sibling->id == $crumb[0]['id'] ? ' layui-this ' : '' ?>">

                        <a href="<?php echo $url ?>">
                            <i class="iconfont">&#xe640; </i> <?php echo $sibling->title ?>
                        </a>

                        <?php
                        if ($sibling->hasChildren()) {

                        ?>
                            <dl class="layui-nav-child ">
                                <?php
                                foreach ($secmenus as $secmenu) {
                                ?>
                                    <dd class="<?php echo $nowurl == strtolower($secmenu->url) ? 'layui-this' : ''; ?>"><a href="<?php echo $secmenu->url == '' ? 'javascript:;' : $secmenu->url ?>"><?php echo $secmenu->title ?></a></dd>
                                <?php
                                }
                                ?>
                            </dl>
                        <?php
                        }
                        ?>
                    </li>

                <?php
                }
                ?>



            </ul>

        </div>
        <div class="rc-flex1 rc-pagepadding rightcontent">
            <?php include $template ?>


        </div>
    </div>

</body>

</html>