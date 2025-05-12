<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">
    <title><?php echo $siteinfo['title'] ?></title>
    <meta name="theme-color" content="#088178">
    <meta name="keyword" content="<?php echo $siteinfo['keyword'] ?>">
    <meta name="description" content="<?php echo $siteinfo['desc'] ?>">
    <meta name="author" content="RoveCoder">

    <?php include $templatepath . 'head.php' ?>


</head>

<body>

    <div class="cr-wrapper">

        <?php include $templatepath . 'header.php' ?>
        <!-- *** Start Home Banner *** -->
        <div class="cr-hero-banner">
            <div class="container">
                <div class="row">
                    <!-- col -->
                    <div class="col-lg-12">
                        <div class="text-wrap my-auto">
                            <h1><?php echo $siteinfo['title'] ?></h1>
                            <h2><?php echo $siteinfo['desc'] ?> </h2>

                            <!-- Categories Elements -->
                            <div class="categories-elements">
                                <div class="row">
                                    <!-- col -->
                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                        <div class="card">
                                            <div class="category-icon">
                                                <img src="<?php echo $staticpath ?>assets/images/category/icons/graphics.png" class="img-fluid"
                                                    alt="Category">
                                            </div>
                                            <div class="category-info">
                                                <span>应用插件</span>
                                                <h6>2 Plugins</h6>
                                            </div>
                                            <div class="category-button">
                                                <a href="#" class="btn btn-primary">查看全部</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- //col -->

                                    <!-- col -->
                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                        <div class="card">
                                            <div class="category-icon">
                                                <img src="<?php echo $staticpath ?>assets/images/category/icons/themes.png" class="img-fluid"
                                                    alt="Category">
                                            </div>
                                            <div class="category-info">
                                                <span>控件元素</span>
                                                <h6>15 Elements</h6>
                                            </div>
                                            <div class="category-button">
                                                <a href="#" class="btn btn-primary">查看全部</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- //col -->

                                    <!-- col -->
                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                        <div class="card">
                                            <div class="category-icon">
                                                <img src="<?php echo $staticpath ?>assets/images/category/icons/mobile-app.png" class="img-fluid"
                                                    alt="Category">
                                            </div>
                                            <div class="category-info">
                                                <span>扩展组件</span>
                                                <h6>2 Extends</h6>
                                            </div>
                                            <div class="category-button">
                                                <a href="#" class="btn btn-primary">查看全部</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- //col -->

                                    <!-- col -->
                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                        <div class="card">
                                            <div class="category-icon">
                                                <img src="<?php echo $staticpath ?>assets/images/category/icons/code.png" class="img-fluid"
                                                    alt="Category">
                                            </div>
                                            <div class="category-info">
                                                <span>页面挂件</span>
                                                <h6>1 Weidgets</h6>
                                            </div>
                                            <div class="category-button">
                                                <a href="#" class="btn btn-primary">查看全部</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- //col -->
                                    <!-- col -->
                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                        <div class="card">
                                            <div class="category-icon">
                                                <img src="<?php echo $staticpath ?>assets/images/category/icons/extension.png" class="img-fluid"
                                                    alt="Category">
                                            </div>
                                            <div class="category-info">
                                                <span>事件扩展</span>
                                                <h6>2 Events</h6>
                                            </div>
                                            <div class="category-button">
                                                <a href="#" class="btn btn-primary">查看全部</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- //col -->
                                    <!-- col -->
                                    <div class="col-lg-2 col-md-3 col-sm-4 col-6">
                                        <div class="card">
                                            <div class="category-icon">
                                                <img src="<?php echo $staticpath ?>assets/images/category/icons/agent.png" class="img-fluid"
                                                    alt="Category">
                                            </div>
                                            <div class="category-info">
                                                <span>AI智能体</span>
                                                <h6>AI智能体</h6>
                                            </div>
                                            <div class="category-button">
                                                <a href="#" class="btn btn-primary">即将开放</a>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- //col -->


                                </div>
                            </div>
                            <!-- //Categories Elements -->

                            <div class="cr-search-form">
                                <div class="row">
                                    <div class="col-lg-6 offset-lg-3">
                                        <form action="<?php echo cms_search_url(); ?>" method="get">
                                            <div class="form-element-wrapper">
                                                <input type="text" class="form-control" name="keyword" placeholder="输入关键词搜索">
                                                <input type="hidden" value="11" name="cid">
                                                <button type="submit" class="btn btn-primary">
                                                    <i class="fa fa-search" aria-hidden="true"></i> 搜索
                                                </button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- //col -->
                </div>
            </div>
        </div>
        <!-- *** End Home Banner *** -->

        <!-- *** Category Wrapper *** -->
        <div class="product-category-wrapper">
            <div class="container-fluid">
                <!-- Product Category -->
                <div class="cr-products-cr-type">
                    <!-- row -->
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="cr-product-headings">
                                <a href="<?php echo cms_cate_url(11); ?>" target="_blank" class="my-auto cr-heading">精选应用和组件</a>
                                <a href="<?php echo cms_cate_url(11); ?>" target="_blank" class="btn btn-primary my-auto">查看全部</a>
                            </div>
                        </div>
                    </div>
                    <!-- //row -->

                    <!-- row -->

                    <?php
                    $hotcomponents = fc('cms:TagContent:selByTags', cid: 11, tagids: '3', siteid: $siteinfo['id']);

                    ?>
                    <div class="cr-products-info">
                        <div class="row">
                            <?php
                            foreach ($hotcomponents as $hotcomponent) {
                                $contenturl = cms_content_url($hotcomponent);
                            ?>
                                <!-- Item -->
                                <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                                    <div class="card">
                                        <div class="card-body p-0 m-0">
                                            <a href="<?php echo $contenturl ?>" target="_blank"><img src="<?php echo pic_crop($hotcomponent['thumb'], 425, 265) ?>" class="img-fluid" alt="Image"></a>
                                        </div>
                                        <div class="card-footer">
                                            <div class="pr-name">
                                                <a href="<?php echo $contenturl ?>" target="_blank"> <?php echo $hotcomponent['title'] ?> </a>
                                            </div>
                                            <div class="pr-author">
                                                <span><?php echo $hotcomponent['desc']; ?></span>
                                            </div>
                                            <div class="pr-price">
                                                <span class="original-pr"><?php echo $hotcomponent['nosalepoints'] ?>积分</span>
                                                <span class="discount-pr"><?php echo $hotcomponent['points'] <= 0 ? '免费' : $hotcomponent['points'] ?></span>
                                            </div>
                                            <div class="pr-actions">
                                                <div class="pr-rating">
                                                    <div class="star-ratings">
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>

                                                    </div>
                                                    <div class="pr-sales">
                                                        <span><?php echo number_format($hotcomponent['viewscount']) ?> 查看</span>
                                                    </div>
                                                </div>
                                                <div class="pr-buttons my-auto">
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-preview my-auto">介绍</a>
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-cart my-auto"><i
                                                            class="fa fa-shopping-cart" aria-hidden="true"></i></a>
                                                </div>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                                <!-- //Item -->
                            <?php
                            }
                            ?>


                        </div>
                    </div>
                    <!-- //row -->
                </div>
                <!-- //Product Category -->


                <!-- Cr Action Area -->
                <div class="cr-action-wrapper" style="padding:0">
                    <div class="container">
                        <img src="<?php echo $staticpath ?>assets/pic/zzs1.png" class="img-fluid" alt="" />
                    </div>
                </div>
                <!-- //Cr Action Area -->



                <!-- Product Category -->
                <div class="cr-products-cr-type">
                    <!-- row -->
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="cr-product-headings">
                                <a href="<?php echo cms_cate_url(12) ?>" target="_blank" class="my-auto cr-heading">应用插件</a>
                                <a href="<?php echo cms_cate_url(12) ?>" target="_blank" class="btn btn-primary my-auto">查看全部</a>
                            </div>
                        </div>
                    </div>
                    <!-- //row -->

                    <!-- row -->
                    <div class="cr-products-info">
                        <div class="row">
                            <?php
                            $plugins = fc('cms:Content:paginate',  cid: 12, siteid: $siteinfo['id'], pagesize: 4);
                            $plugins = $plugins['items'];
                            ?>
                            <!-- Item -->

                            <?php
                            foreach ($plugins as $plugin) {
                                $contenturl = cms_content_url($plugin);
                            ?>
                                <!-- Item -->
                                <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                                    <div class="card">
                                        <div class="card-body p-0 m-0">
                                            <a href="<?php echo $contenturl ?>" target="_blank"><img src="<?php echo pic_crop($plugin['thumb'], 425, 265) ?>" class="img-fluid" alt="Image"></a>
                                        </div>
                                        <div class="card-footer">
                                            <div class="pr-name">
                                                <a href="<?php echo $contenturl ?>" target="_blank"> <?php echo $plugin['title'] ?> </a>
                                            </div>
                                            <div class="pr-author">
                                                <span><?php echo $plugin['desc']; ?></span>
                                            </div>
                                            <div class="pr-price">
                                                <span class="original-pr"><?php echo $plugin['nosalepoints'] ?>积分</span>
                                                <span class="discount-pr"><?php echo $plugin['points'] <= 0 ? '免费' : $plugin['points'] ?></span>
                                            </div>
                                            <div class="pr-actions">
                                                <div class="pr-rating">
                                                    <div class="star-ratings">
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>

                                                    </div>
                                                    <div class="pr-sales">
                                                        <span><?php echo number_format($plugin['viewscount']) ?> 查看</span>
                                                    </div>
                                                </div>
                                                <div class="pr-buttons my-auto">
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-preview my-auto">介绍</a>
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-cart my-auto"><i
                                                            class="fa fa-shopping-cart" aria-hidden="true"></i></a>
                                                </div>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                                <!-- //Item -->
                            <?php
                            }
                            ?>

                        </div>
                    </div>
                    <!-- //row -->
                </div>
                <!-- //Product Category -->
            </div>
        </div>

        <!-- Cr Action Area -->
        <div class="cr-action-wrapper">
            <div class="container">
                <div class="row">
                    <!-- col -->
                    <div class="col-lg-6">
                        <div class="card">
                            <div class="card-img">
                                <img src="<?php echo $staticpath ?>assets/images/template/icons/cash.png" class="img-fluid" alt="Affiliates">
                            </div>
                            <div class="card-info">
                                <h5>广告赞助计划</h5>
                                <p>网站内一些应用组件和文章需要通过积分购买，如何获取？点击查看</p>
                                <a href="#" class="btn btn-primary">投放广告</a>
                            </div>
                        </div>
                    </div>
                    <!-- //col -->

                    <!-- col -->
                    <div class="col-lg-6">
                        <div class="card">
                            <div class="card-img">
                                <img src="<?php echo $staticpath ?>assets/images/template/icons/trade.png" class="img-fluid" alt="Affiliates">
                            </div>
                            <div class="card-info">
                                <h5>定制开发</h5>
                                <p>需要定制化的应用或组件可以联系我们</p>
                                <a href="#" class="btn btn-primary">立即联系</a>
                            </div>
                        </div>
                    </div>
                    <!-- //col -->
                </div>
            </div>
        </div>
        <!-- //Cr Action Area -->

        <!-- *** Category Wrapper *** -->
        <div class="product-category-wrapper">
            <div class="container-fluid">
                <!-- Product Category -->
                <div class="cr-products-cr-type">
                    <!-- row -->
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="cr-product-headings">
                                <a href="<?php echo cms_cate_url(14) ?>" target="_blank" class="my-auto cr-heading">元素控件</a>
                                <a href="<?php echo cms_cate_url(14) ?>" target="_blank" class="btn btn-primary my-auto">查看全部</a>
                            </div>
                        </div>
                    </div>
                    <!-- //row -->

                    <!-- row -->
                    <div class="cr-products-info">
                        <div class="row">
                            <?php
                            $elements = fc('cms:Content:paginate',  cid: 14, siteid: $siteinfo['id'], pagesize: 4);
                            $elements = $elements['items'];

                            ?>
                            <!-- Item -->

                            <?php
                            foreach ($elements as $element) {
                                $element = (array) $element;
                                $contenturl = cms_content_url($element);
                            ?>
                                <!-- Item -->
                                <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                                    <div class="card">
                                        <div class="card-body p-0 m-0">
                                            <a href="<?php echo $contenturl ?>" target="_blank"><img src="<?php echo pic_crop($element['thumb'], 425, 265) ?>" class="img-fluid" alt="Image"></a>
                                        </div>
                                        <div class="card-footer">
                                            <div class="pr-name">
                                                <a href="<?php echo $contenturl ?>" target="_blank"> <?php echo $element['title'] ?> </a>
                                            </div>
                                            <div class="pr-author">
                                                <span><?php echo $element['desc']; ?></span>
                                            </div>
                                            <div class="pr-price">
                                                <span class="original-pr"><?php echo $element['nosalepoints'] ?>积分</span>
                                                <span class="discount-pr"><?php echo $element['points'] <= 0 ? '免费' : $element['points'] ?></span>
                                            </div>
                                            <div class="pr-actions">
                                                <div class="pr-rating">
                                                    <div class="star-ratings">
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>

                                                    </div>
                                                    <div class="pr-sales">
                                                        <span><?php echo number_format($element['viewscount']) ?> 查看</span>
                                                    </div>
                                                </div>
                                                <div class="pr-buttons my-auto">
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-preview my-auto">介绍</a>
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-cart my-auto"><i
                                                            class="fa fa-shopping-cart" aria-hidden="true"></i></a>
                                                </div>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                                <!-- //Item -->
                            <?php
                            }
                            ?>

                        </div>
                    </div>
                    <!-- //row -->
                </div>
                <!-- //Product Category -->

                <!-- Product Category -->
                <div class="cr-products-cr-type">
                    <!-- row -->
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="cr-product-headings">
                                <a href="#" class="my-auto cr-heading">扩展组件</a>
                                <a href="#" class="btn btn-primary my-auto">查看全部</a>
                            </div>
                        </div>
                    </div>
                    <!-- //row -->

                    <!-- row -->
                    <div class="cr-products-info">
                        <div class="row">
                            <?php

                            $extends = fc('cms:Content:paginate',  cid: 13, siteid: $siteinfo['id'], pagesize: 4);
                            foreach ($extends['items'] as $extend) {
                                $contenturl = cms_content_url($extend);
                            ?>

                                <!-- Item -->
                                <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                                    <div class="card">
                                        <div class="card-body p-0 m-0">
                                            <a target="_blank" href="<?php echo $contenturl ?>">
                                                <img src="<?php echo pic_crop($extend['thumb'], 425, 265) ?>" class="img-fluid" alt="Image">
                                            </a>
                                        </div>
                                        <div class="card-footer">
                                            <div class="pr-name">
                                                <a target="_blank" href="<?php echo $contenturl ?>"><?php echo $extend['title'] ?></a>
                                            </div>
                                            <div class="pr-author">
                                                <span><?php echo $extend['title'] ?></span>
                                            </div>
                                            <div class="pr-price">
                                                <span class="original-pr"><?php echo $extend['nosalepoints'] ?>积分</span>
                                                <span class="discount-pr"><?php echo $extend['points'] <= 0 ? '免费' : $extend['points'] ?></span>
                                            </div>
                                            <div class="pr-actions">
                                                <div class="pr-rating">
                                                    <div class="star-ratings">
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>
                                                        <i class="fa fa-star" aria-hidden="true"></i>

                                                    </div>
                                                    <div class="pr-sales">
                                                        <span><?php echo number_format($extend['viewscount']) ?></span>
                                                    </div>
                                                </div>
                                                <div class="pr-buttons">
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-preview my-auto">介绍</a>
                                                    <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-cart my-auto">
                                                        <i class="fa fa-shopping-cart" aria-hidden="true"></i>
                                                    </a>
                                                </div>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                                <!-- //Item -->

                            <?php
                            }
                            ?>

                        </div>
                    </div>
                    <!-- //row -->
                </div>
                <!-- //Product Category -->
            </div>
        </div>

        <!-- Why Choose Us -->
        <div class="why-choose-us">
            <div class="container">
                <!-- row -->
                <div class="row qualities">
                    <div class="col-lg-12">
                        <h5>相关问题</h5>
                        <p> related issues </p>
                    </div>


                    <?php
                    $questions = fc('cms:Content:paginate', cid: '26', siteid: $siteinfo['id'], pagesize: 4);
                    $questionitems = $questions['items'];
                    foreach ($questionitems as $question) {
                    ?>

                        <div class="col-lg-3">
                            <div class="card">
                                <a href="<?php echo cms_content_url($question); ?>">
                                    <div class="card-content" style="min-height: 142px;">
                                        <img src="<?php echo $question['thumb'] ?>" alt="Cash Back">
                                        <h6 class="mt-3"><?php echo $question['title'] ?></h6>
                                    </div>
                                </a>

                            </div>
                        </div>

                    <?php
                    }
                    ?>




                </div>
                <!-- //row -->
            </div>
        </div>
        <!-- //Why Choose Us -->

        <!-- Blog Area -->
        <div class="blog-content-wrapper">
            <div class="container-fluid">
                <div class="blog-header">
                    <div class="row">
                        <!-- col -->
                        <div class="col-lg-12">
                            <h4>框架特点</h4>
                            <p>Framework features</p>
                        </div>
                        <!-- //col -->
                    </div>
                </div>

                <div class="blog-content">
                    <div class="row">

                        <?php
                        $tedians = fc('cms:Content:paginate', cid: '27', siteid: $siteinfo['id'], pagesize: 4);
                        $tedianitems = $tedians['items'];
                        foreach ($tedianitems as $tedian) {
                        ?>
                            <!-- .col -->
                            <div class="col-lg-3 col-md-4 col-sm-6">
                                <div class="card">
                                    <img src="<?php echo pic_crop($tedian['thumb'], 450, 300); ?>" class="img-fluid" alt="Blog Article">
                                    <div class="blog-info">
                                        <span class="blog-category">Business</span>
                                        <h6 class="blog-heading"><a target="_blank" href="<?php echo cms_content_url($tedian); ?>"><?php echo $tedian['title']; ?></a></h6>
                                        <p class="blog-description"><?php echo $tedian['desc'] ?></p>
                                        <span class="blog-date"><?php echo $tedian['updatetime'] ?></span>
                                    </div>
                                </div>
                            </div>
                            <!-- .col -->
                        <?php
                        }

                        ?>



                    </div>
                </div>
            </div>
        </div>
        <!-- //Blog Area -->

        <?php include $templatepath . 'footer.php' ?>
    </div>


    <?php include $templatepath . 'foot.php' ?>

</body>

</html>