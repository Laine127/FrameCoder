<!DOCTYPE html>
<html lang="zh-cn">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">
    <title><?php echo $cateinfo['title'] ?> | <?php echo $siteinfo['title'] ?></title>
    <meta name="theme-color" content="#088178">
    <meta name="description"
        content="<?php echo $cateinfo['desc']; ?>">
    <?php include $templatepath . 'head.php' ?>

</head>

<body>

    <div class="cr-wrapper">
        <?php include $templatepath . 'header.php' ?>

        <div class="page-breadcrumb">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 my-auto">
                        <div class="text-wrap">
                            <h1><?php echo $cateinfo['title'];?></h1>
                            <h2>Find Out what's happening around us
                            </h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="blog-wrapper">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-lg-9">
                        <div class="blog-content">
                            <div class="row">
                                <!-- .col -->
                                <div class="col-lg-4 col-md-4 col-sm-6">
                                    <div class="card">
                                        <img src="assets/images/blog/blog-1.jpg" class="img-fluid" alt="Blog Article">
                                        <div class="blog-info">
                                            <span class="blog-category">Business</span>
                                            <h6 class="blog-heading"><a href="#">How to start your first Business</a></h6>
                                            <p class="blog-description">Lorem ipsum, dolor sit amet consectetur
                                                adipisicing elit. Fugiat itaque expedita quisquam quo id quis</p>
                                            <span class="blog-date">04 April, 2022</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- .col -->

                                <!-- .col -->
                                <div class="col-lg-4 col-md-4 col-sm-6">
                                    <div class="card">
                                        <img src="assets/images/blog/blog-2.jpg" class="img-fluid" alt="Blog Article">
                                        <div class="blog-info">
                                            <span class="blog-category">Graphics Design</span>
                                            <h6 class="blog-heading"><a href="#">How to do creative Graphics</a></h6>
                                            <p class="blog-description">Lorem ipsum, dolor sit amet consectetur
                                                adipisicing elit. Fugiat itaque expedita quisquam quo id quis</p>
                                            <span class="blog-date">04 April, 2022</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- .col -->

                                <!-- .col -->
                                <div class="col-lg-4 col-md-4 col-sm-6">
                                    <div class="card">
                                        <img src="assets/images/blog/blog-3.jpg" class="img-fluid" alt="Blog Article">
                                        <div class="blog-info">
                                            <span class="blog-category">Theme Development</span>
                                            <h6 class="blog-heading"><a href="#">How to Package your theme files</a></h6>
                                            <p class="blog-description">Lorem ipsum, dolor sit amet consectetur
                                                adipisicing elit. Fugiat itaque expedita quisquam quo id quis</p>
                                            <span class="blog-date">04 April, 2022</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- .col -->

                                <!-- .col -->
                                <div class="col-lg-4 col-md-4 col-sm-6">
                                    <div class="card">
                                        <img src="assets/images/blog/blog-4.jpg" class="img-fluid" alt="Blog Article">
                                        <div class="blog-info">
                                            <span class="blog-category">Business</span>
                                            <h6 class="blog-heading"><a href="#">How to start your first Business</a></h6>
                                            <p class="blog-description">Lorem ipsum, dolor sit amet consectetur
                                                adipisicing elit. Fugiat itaque expedita quisquam quo id quis</p>
                                            <span class="blog-date">04 April, 2022</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- .col -->

                                <!-- .col -->
                                <div class="col-lg-4 col-md-4 col-sm-6">
                                    <div class="card">
                                        <img src="assets/images/blog/blog-1.jpg" class="img-fluid" alt="Blog Article">
                                        <div class="blog-info">
                                            <span class="blog-category">Business</span>
                                            <h6 class="blog-heading"><a href="#">How to start your first Business</a></h6>
                                            <p class="blog-description">Lorem ipsum, dolor sit amet consectetur
                                                adipisicing elit. Fugiat itaque expedita quisquam quo id quis</p>
                                            <span class="blog-date">04 April, 2022</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- .col -->

                                <!-- .col -->
                                <div class="col-lg-4 col-md-4 col-sm-6">
                                    <div class="card">
                                        <img src="assets/images/blog/blog-2.jpg" class="img-fluid" alt="Blog Article">
                                        <div class="blog-info">
                                            <span class="blog-category">Business</span>
                                            <h6 class="blog-heading"><a href="#">How to start your first Business</a></h6>
                                            <p class="blog-description">Lorem ipsum, dolor sit amet consectetur
                                                adipisicing elit. Fugiat itaque expedita quisquam quo id quis</p>
                                            <span class="blog-date">04 April, 2022</span>
                                        </div>
                                    </div>
                                </div>
                                <!-- .col -->
                            </div>

                            <!-- row -->
                            <div class="row">
                                <div class="col-12">
                                    <nav aria-label="Page navigation">
                                        <ul class="pagination justify-content-center">
                                            <li class="page-item disabled">
                                                <a class="page-link" href="#" aria-label="Previous">
                                                    <span aria-hidden="true">&laquo;</span>
                                                    <span class="sr-only">Previous</span>
                                                </a>
                                            </li>
                                            <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                            <li class="page-item"><a class="page-link" href="#">2</a></li>
                                            <li class="page-item"><a class="page-link" href="#">3</a></li>
                                            <li class="page-item"><a class="page-link" href="#">4</a></li>
                                            <li class="page-item">
                                                <a class="page-link" href="#" aria-label="Next">
                                                    <span aria-hidden="true">&raquo;</span>
                                                    <span class="sr-only">Next</span>
                                                </a>
                                            </li>
                                        </ul>
                                    </nav>
                                </div>
                            </div>
                            <!-- //row -->
                        </div>
                    </div>
                    <div class="col-lg-3">
                        <div class="blog-sidebar">
                            <!-- Item -->
                            <div class="item ui dropdown categories">
                                <div class="toggler">
                                    <h5>Categories</h5>
                                </div>
                                <div class="menu">
                                    <a href="#" class="item capitalize">
                                        Mobile Apps
                                    </a>
                                    <a href="#" class="item capitalize">
                                        Themes
                                    </a>
                                    <a href="#" class="item capitalize">
                                        Plugins
                                    </a>
                                    <a href="#" class="item capitalize">
                                        Graphics
                                    </a>
                                    <a href="#" class="item capitalize">
                                        Scripts &amp; Code
                                    </a>
                                    <a href="#" class="item capitalize">
                                        Ebooks
                                    </a>
                                    <a href="#" class="item capitalize">
                                        Music &amp; Audio
                                    </a>
                                </div>
                            </div>
                            <!-- //Item -->

                            <!-- Item -->
                            <div class="item ui dropdown categories">
                                <div class="toggler">
                                    <h5>Latest Blog</h5>
                                </div>
                                <div class="menu">
                                    <div class="media">
                                        <img src="assets/images/blog/blog-1.jpg" class="mr-3" alt="Blog">
                                        <div class="media-body">
                                            <h5 class="mt-0"><a href="#">How to start creative journey</a></h5>
                                            <i class="fas fa-clock"></i> 04 April, 2022
                                        </div>
                                    </div>

                                    <div class="media">
                                        <img src="assets/images/blog/blog-2.jpg" class="mr-3" alt="Blog">
                                        <div class="media-body">
                                            <h5 class="mt-0"><a href="#">How to start creative journey</a></h5>
                                            <i class="fas fa-clock"></i> 04 April, 2022
                                        </div>
                                    </div>

                                    <div class="media">
                                        <img src="assets/images/blog/blog-3.jpg" class="mr-3" alt="Blog">
                                        <div class="media-body">
                                            <h5 class="mt-0"><a href="#">How to start creative journey</a></h5>
                                            <i class="fas fa-clock"></i> 04 April, 2022
                                        </div>
                                    </div>

                                    <div class="media">
                                        <img src="assets/images/blog/blog-4.jpg" class="mr-3" alt="Blog">
                                        <div class="media-body">
                                            <h5 class="mt-0"><a href="#">How to start creative journey</a></h5>
                                            <i class="fas fa-clock"></i> 04 April, 2022
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- //Item -->
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <?php include $templatepath . 'footer.php' ?>
    </div>



    <?php include $templatepath . 'foot.php' ?>
</body>

</html>