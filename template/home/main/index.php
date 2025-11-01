<!DOCTYPE html>
<html lang="zh-cn">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">
    <title>FrameCoder(非可) 集约化、站群、多门户平台框架</title>
    <meta name="keyword" content="集约化 | 集约化平台框架 | 多站点 | 站群 |免费开发框架">
    <meta name="description" content="以框架为骨，用户为魂，应用为体，设计为貌。以搭积木的方式搭建面向政企，大型集团，高校等多应用、多站点系统。">
    <meta name="author" content="RoveCoder">


</head>

<body>

    <p>感谢使用FrameCoder(非可) 集约化、站群、多门户平台框架，框架默认不带前台模板和其他应用如：CMS，请自行前往官方下载安装和查看手册</p>

    <a href="//fc.rovecoder.com" target="_blank">官方网站</a>,<a target="_blank" href="//docx.rovecoder.com">使用开发手册</a>

    <?php
    if (is_login() && is_admin()) {
    ?>
        <a href="/admin/Index/index" target="_blank">管理员后台</a>
    <?php
    }

    if (!is_login()) {
    ?>
        <a href="/uc/Logreg/index" target="_blank">登录</a>
    <?php
    }
    ?>

</body>

</html>