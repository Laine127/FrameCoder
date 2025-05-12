<!doctype html>
<html lang="en">

<head>
    <?php include $templatepath . 'head.php' ?>
    <title><?php echo $cateinfo['title'] ?></title>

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
                                $cms_crumb = cms_crumb();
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

                    </div>
                </div>
            </div>
        </section>
        <section class="doc_documentation_area" id="sticky_doc">
            <div class="overlay_bg"></div>
            <div class="container custom_container">
                <div class="row">
                    <?php include $templatepath . 'cms/common/leftsilder.php' ?>
                    <div class="col-lg-9 col-md-8">
                        <div id="post" class="documentation_info">
                            <article class="documentation_body" id="documentation">
                                <div class="shortcode_title">
                                    <h1><?php echo $cateinfo['title'] ?></h1>
                                    <p><?php echo $cateinfo['desc'] ?></p>
                                </div>
                                <div class="row">


                                    <?php
                                    $descendants = fc(
                                        'cms:Category:getDescendants',
                                        id: request()->get('cid'),
                                        siteid: $siteinfo['id']
                                    );
                                    foreach ($descendants as $descendant) {
                                    ?>

                                        <div class="col-lg-6 col-sm-6">
                                            <div class="media documentation_item">
                                                <div class="icon">
                                                    <img src="<?php echo $descendant['pic'] ?>" alt="">
                                                </div>
                                                <div class="media-body">
                                                    <a href="#">
                                                        <h5><?php echo $descendant['title'] ?></h5>
                                                    </a>
                                                    <p><?php echo $descendant['desc'] ?></p>
                                                </div>
                                            </div>
                                        </div>

                                    <?php
                                    }
                                    ?>


                                </div>
                            </article>
                            <div class="border_bottom"></div>
                            <article class="get_started" id="getting">
                                <?php echo $cateinfo['content'] ?>
                            </article>



                        </div>
                    </div>

                </div>
            </div>
        </section>




        <?php include $templatepath . 'footer.php' ?>

    </div>

    <?php include $templatepath . 'foot.php' ?>

</body>

</html>