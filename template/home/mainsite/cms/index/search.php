<!DOCTYPE html>
<html lang="zh-cn">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">
    <title><?php echo request()->get('keyword', '') ?> | <?php echo $siteinfo['title'] ?></title>
    <meta name="theme-color" content="#088178">

    <?php include $templatepath . 'head.php' ?>

</head>

<body>

    <div class="cr-wrapper">

        <?php include $templatepath . 'header.php' ?>

        <div class="category-wrapper">
            <!-- *** Start Home Banner *** -->
            <div class="page-breadcrumb">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-12 my-auto">
                            <div class="text-wrap">
                                <h1>
                                    <?php echo request()->get('keyword', '') == '' ? '全部搜索结果' :
                                        '“ ' . request()->get('keyword', '') . ' ”的相关搜索结果' ?>
                                </h1>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- *** End Home Banner *** -->

            <!-- *** Start div *** -->
            <div class="product-category-wrapper py-3">
                <div class="container-fluid">

                    <!-- Product Category -->
                    <div class="cr-products-cr-type">

                        <div class="row py-5">
                            <div class="col-lg-12">
                                <div class="cr-products-info">
                                    <div class="row">
                                        <?php
                                        $plugin_components = fc(
                                            'cms:Content:paginate',
                                            cid: request()->get('cid'),
                                            siteid: $siteinfo['id'],
                                            keyword: request()->get('keyword'),
                                            pagesize: 12
                                        );
                                        $items = $plugin_components['items'];
                                        foreach ($items as $item) {
                                            $contenturl = cms_content_url($item);
                                        ?>
                                            <div class="col-lg-3 col-md-3 col-sm-6 mb-4">
                                                <div class="card">
                                                    <div class="card-body p-0 m-0">
                                                        <a target="_blank" href="<?php echo $contenturl ?>">
                                                            <img src="<?php echo pic_crop($item['thumb'], 420, 263) ?>" class="img-fluid"
                                                                alt="<?php echo $item['title'] ?>">
                                                        </a>
                                                    </div>
                                                    <div class="card-footer">
                                                        <div class="pr-name">
                                                            <a target="_blank" href="<?php echo $contenturl ?>"><?php echo $item['title'] ?></a>
                                                        </div>
                                                        <div class="pr-author">
                                                            <span><?php echo $item['desc'] ?></span>
                                                        </div>
                                                        <div class="pr-price">
                                                            <span class="original-pr"><?php echo $item['nosalepoints'] ?>积分</span>
                                                            <span class="discount-pr"><?php echo $item['points'] <= 0 ? '免费' : $extend['points'] ?></span>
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
                                                                    <span><?php echo number_format($item['viewscount']) ?></span>
                                                                </div>
                                                            </div>
                                                            <div class="pr-buttons my-auto">
                                                                <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-preview my-auto">介绍</a>
                                                                <a target="_blank" href="<?php echo $contenturl ?>" class="btn btn-icon btn-cart my-auto">
                                                                    <i class="fa fa-shopping-cart" aria-hidden="true"></i>
                                                                </a>
                                                            </div>
                                                        </div>


                                                    </div>
                                                </div>
                                            </div>
                                        <?php
                                        }
                                        ?>


                                    </div>
                                </div>

                                <!-- pagination -->
                                <div class="row">
                                    <div class="col-12">
                                        <nav aria-label="Page navigation example">

                                            <?php echo $plugin_components['paginator']; ?>


                                            <ul class="pagination">




                                                <li class="page-item">
                                                    <a class="page-link" href="#" aria-label="Previous">
                                                        <span aria-hidden="true">&laquo;</span>
                                                    </a>
                                                </li>
                                                <li class="page-item"><a class="page-link" href="#">1</a></li>
                                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                                <li class="page-item"><a class="page-link" href="#">3</a></li>
                                                <li class="page-item">
                                                    <a class="page-link" href="#" aria-label="Next">
                                                        <span aria-hidden="true">&raquo;</span>
                                                    </a>
                                                </li>
                                            </ul>
                                        </nav>
                                    </div>
                                </div>
                                <!-- //pagination -->
                            </div>
                            <!-- //col -->
                        </div>
                        <!-- //row -->
                    </div>
                    <!-- //Product Category -->
                </div>
            </div>



        </div>

        <!-- Footer Section -->
        <?php include $templatepath . 'footer.php' ?>
    </div>



    <?php include $templatepath . 'foot.php' ?>

</body>

</html>