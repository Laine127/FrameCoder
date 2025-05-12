<!doctype html>
<html lang="zh" translate="no">

<head>
    <title>
        Rovecoder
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
    </style>
</head>

<body>


    <div class=" rc-pagepadding ">
        <?php include $template ?>


    </div>


</body>

</html>