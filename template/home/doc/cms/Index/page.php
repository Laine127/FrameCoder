<?php


$cms_crumb = cms_crumb();
?>
<!doctype html>
<html>

<head>
    <?php include $templatepath . 'head.php' ?>
    <title>
        <?php foreach ($cms_crumb as $crumb) {
            echo $crumb['title'] . ' ';
        } ?>
        <?php echo $content['title'] ?> | <?php echo $siteinfo['title'] ?></title>
    <link href="/component/element/aieditor/static/style.css" rel="stylesheet">
    <link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/highlight.js/11.6.0/styles/default.min.css">
    <script src="//cdnjs.cloudflare.com/ajax/libs/highlight.js/11.6.0/highlight.min.js"></script>

    <script>
        hljs.highlightAll();
    </script>

    <style>
        .documentation_info {
            padding: 0;
            padding-right: 60px;
        }

        .aie-container {
            border: 0;
        }

        .documentation_body .container-wrapper {
            padding: 15px !important;
            border-radius: 5px;
        }

        .documentation_body table th {
            background-color: #efefef;
            font-weight: 700;
            text-align: left;
        }

        .documentation_body table th p,
        .documentation_body table td p {
            margin-bottom: 0;
        }

        .documentation_body table td,
        .documentation_body table th {
            border: 2px solid #efefef;
            box-sizing: border-box;
            min-width: 1em;
            padding: 3px 5px;
            position: relative;
            vertical-align: top;


        }

        .nav-sidebar .nav-item .nav-link img {
            width: 32px;
            height: 16px;
        }

        h5 {
            font-size: 16px;
            font-weight: 600 !important;
        }
    </style>
</head>

<body data-scroll-animation="true">


    <div class="body_wrapper">

        <?php include $templatepath . 'header.php' ?>


        <section class="breadcrumb_area">
            <img class="p_absolute bl_left" src="<?php echo $staticpath ?>img/v.svg" alt="">
            <img class="p_absolute bl_right" src="<?php echo $staticpath ?>img/home_one/b_leaf.svg" alt="">
            <img class="p_absolute star" src="<?php echo $staticpath ?>img/home_one/banner_bg.png" alt="">
            <img class="p_absolute wave_shap_one" src="<?php echo $staticpath ?>img/blog-classic/shap_01.png" alt="">
            <img class="p_absolute wave_shap_two" src="<?php echo $staticpath ?>img/blog-classic/shap_02.png" alt="">
            <img class="p_absolute one wow fadeInRight" src="<?php echo $staticpath ?>img/home_one/b_man_two.png" alt="">
            <img class="p_absolute two wow fadeInUp" data-wow-delay="0.2s" src="img/home_one/flower.png" alt="">
            <?php include $templatepath . 'searchbar.php'; ?>
        </section>
        <section class="page_breadcrumb">
            <div class="container custom_container">
                <div class="row">
                    <div class="col-sm-7">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">

                                <li class="breadcrumb-item"><a href="/">首页</a></li>
                                <?php

                                foreach ($cms_crumb as $crumb) {
                                ?>
                                    <li class="breadcrumb-item"><a href="<?php echo cms_cate_url($crumb['id']) ?>"><?php echo $crumb['title'] ?></a></li>
                                <?php
                                }
                                ?>
                            </ol>
                        </nav>
                    </div>
                    <div class="col-sm-5">
                        <a href="javascript:;" class="date"><i class="icon_clock_alt"></i><?php echo $content['updatetime'] ?></a>
                    </div>
                </div>
            </div>
        </section>
        <section class="doc_documentation_area" id="sticky_doc">
            <div class="overlay_bg"></div>
            <div class="container custom_container">
                <div class="row">
                    <?php include $templatepath . 'cms/common/leftsilder.php' ?>
                    <div class="col-lg-7 col-md-8">
                        <div id="post" class="documentation_info">
                            <article class="documentation_body " id="documentation">
                                <div class="shortcode_title">
                                    <h1> <?php echo $content['title']; ?></h1>
                                    <p><?php echo $content['desc']; ?></p>
                                </div>
                                <div class="aie-container">
                                    <!--处理内容--->
                                    <?php
                                    $mlinks = [];
                                    if ($content['content'] != '') {
                                        $dom = new DOMDocument();
                                        @$dom->loadHTML(mb_convert_encoding($content['content'], 'HTML-ENTITIES', 'utf-8'));
                                        $anchors = $dom->getElementsByTagName('h5');

                                        foreach ($anchors as $key => $a) {
                                            $a->setAttribute('id', 'paragraph' . $key);
                                            $mlinks[] = [
                                                'link' => '#paragraph' . $key,
                                                'title' => $a->nodeValue,
                                            ];
                                        }
                                    }
                                    echo $dom->saveHTML();
                                    ?>
                                </div>

                            </article>
                        </div>
                    </div>
                    <div class="col-lg-2 col-md-4 doc_right_mobile_menu">
                        <div class="open_icon" id="right">
                            <i class="arrow_carrot-left"></i>
                            <i class="arrow_carrot-right"></i>
                        </div>
                        <div class="doc_rightsidebar scroll">


                            <h6>本文目录:</h6>
                            <nav class="list-unstyled doc_menu" id="navbar-example3">

                                <?php
                                foreach ($mlinks as $link) {
                                ?>
                                    <a href="<?php echo $link['link'] ?>" class="nav-link plink"><?php echo $link['title'] ?></a>
                                <?php
                                }
                                ?>

                            </nav>
                        </div>
                    </div>
                </div>
            </div>

            <?php
            $result = fc(
                app: 'cms:Content:nextContent',
                id: $content['id'],
                cid: request()->get('cid'),
                siteid: now_site()['id']
            );

            ?>
        </section>




        <?php include $templatepath . 'footer.php' ?>

    </div>

    <?php include $templatepath . 'foot.php' ?>
    <script>
        $('.plink').click(function() {
            $(this).addClass('active').siblings().removeClass('active');
        });
    </script>
</body>

</html>