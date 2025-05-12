<!DOCTYPE html>
<html lang="zh-cn">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, minimum-scale=1">
    <title><?php echo $content['title'] ?>| <?php echo $siteinfo['title'] ?></title>
    <meta name="theme-color" content="#088178">
    <meta name="description"
        content="<?php echo $content['desc']; ?>">

    <?php include $templatepath . 'head.php' ?>

    <style>
        .product-purchase-data .license-coverage ul li {
            line-height: 31px;
        }
    </style>
    <script src="<?php echo $staticpath ?>assets/js/wavesurfer.js"></script>


</head>

<body>

    <div class="cr-wrapper">

    


        <?php include $templatepath . 'header.php' ?>


        <div class="products-wrapper">
            <!-- *** Start Home Banner *** -->
            <div class="product-details-hero">
                <div class="container">
                    <!-- row -->
                    <div class="row pt-4">
                        <!-- col -->
                        <div class="col-lg-12 my-auto">
                            <div class="breadcrumb-list">
                                <span><?php echo cms_crumb_quick(separate: ' > ') ?></span>
                                <h4 class="mt-3"><?php echo $content['title']; ?></h4>
                            </div>
                        </div>
                        <!-- //col -->
                    </div>
                    <!-- //row -->

                    <!-- row -->
                    <div class="row mt-3">
                        <div class="col-lg-12">
                            <div class="product-tabs">
                                <ul class="nav nav-tabs nav-stacked" id="myTab" role="tablist">
                                    <li class="nav-item">
                                        <a href="#pr-details" class="nav-link active" id="pr-details-tab"
                                            data-toggle="tab" role="tab" aria-controls="pr-details"
                                            aria-selected="true">详情</a>
                                    </li>

                                </ul>
                            </div>

                        </div>
                    </div>
                    <!-- //row -->
                </div>
            </div>
            <!-- *** End Home Banner *** -->

            <!-- *** Start Main *** -->
            <div class="cr-product-wrapper" style="margin-bottom: 250px;">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-8 left">
                            <!-- Tab Content -->
                            <div class="tab-content" id="productTabContent">
                                <!-- Tab Item -->
                                <div class="tab-pane fade show active" id="pr-details" role="tabpanel"
                                    aria-labelledby="pr-details-tab">
                                    <!-- card -->

                                    <?php $pics = $content['pics'] ? json_decode($content['pics'], true) : []; ?>
                                    <div class="slider mt-4">
                                        <div id="aniimated-thumbnials"
                                            class="slider-for slick-slider-single arrows-main">
                                            <?php
                                            foreach ($pics as $pic) {
                                            ?>
                                                <a href="javascript:;">
                                                    <img class="img-fluid" src="<?php echo $pic['path']; ?>" alt="Proposal" />
                                                </a>
                                            <?php
                                            } ?>


                                        </div>
                                        <div class="slider-nav slick-slider-single arrows-sub">

                                            <?php
                                            foreach ($pics as $pic) {
                                            ?>
                                                <div class="item-slick">
                                                    <img class="img-fluid" src="<?php echo $pic['path']; ?>"
                                                        alt="Alt">
                                                </div>
                                            <?php
                                            } ?>


                                        </div>
                                    </div>

                                    <div class="product-card-buttons justify-content-center mb-4">
                                        <div class="preview-button my-auto">
                                            <a href="#" class="btn btn-primary btn-live-preview">Live Preview
                                                &nbsp;<i class="fa fa-window-maximize" aria-hidden="true"></i></a>

                                            <a href="#" class="btn btn-primary-outline btn-live-preview"> + Favourites
                                                &nbsp;<i class="fa fa-heart" aria-hidden="true"></i></a>
                                        </div>
                                        <div class="share-buttons my-auto">
                                            <a href="#" class="btn btn-secondary">Share</a>
                                            <a href="#" class="btn btn-secondary"><i class="fab fa-facebook"
                                                    aria-hidden="true"></i></a>
                                            <a href="#" class="btn btn-secondary"><i class="fab fa-twitter"
                                                    aria-hidden="true"></i></a>
                                            <a href="#" class="btn btn-secondary"><i class="fab fa-pinterest"
                                                    aria-hidden="true"></i></a>
                                        </div>
                                    </div>

                                    <!-- Product Details -->
                                    <div class="product-details">
                                        <div class="card">
                                            <h5>介绍</h5>
                                            <hr>
                                            <p><?php echo $content['content']; ?></p>
                                        </div>

                                        <div class="card">
                                            <h5>更新日志</h5>
                                            <hr>
                                            <ul>
                                                <li>HTML5</li>
                                                <li>CSS3</li>
                                                <li>Bootstrap4</li>
                                                <li>Mobile First</li>
                                                <li>100% Responsive</li>
                                                <li>Retina Ready</li>
                                                <li>Google fonts</li>
                                                <li>Valid HTML and CSS</li>
                                                <li>Fully Documented</li>
                                                <li>Compatible with major Browsers</li>
                                                <li>i>Quick load speeds</li>
                                            </ul>
                                        </div>

                                        <div class="card">
                                            <h5>历史版本下载</h5>
                                            <hr>
                                            <ul>
                                                <li>Web Browser</li>
                                                <li>PHP Server (e.g Xampp, Wampp or live Hosting)</li>
                                                <li>Code Editor</li>
                                                <li>PHP version 7.3 or greater</li>
                                                <li>PHP Curl extension</li>
                                                <li>PHP FileInfo extension</li>
                                                <li>PHP Intl extension</li>
                                                <li>PHP Json extension</li>
                                                <li>PHP MbString extension</li>
                                                <li>PHP OpenSSL extension</li>
                                                <li>PHP Pdo_mysql extension</li>
                                                <li>Mysql version 5.6 or greater</li>
                                            </ul>
                                        </div>
                                    </div>
                                    <!-- //Product Details -->
                                </div>
                                <!-- //Tab Item -->


                            </div>
                        </div>
                        <!-- //col -->

                        <!-- col -->
                        <div class="col-lg-4">
                            <!-- card -->
                            <div class="card product-purchase-data">
                                <div class="license-details my-auto">
                                    <span class="my-auto" style="font-size: 24px;text-decoration:line-through"> <?php echo $content['nosalepoints'] ?> 积分</span>
                                </div>
                                <div class="license-details my-auto ">
                                    <a href="javascript:;" class="discount-pr " style="font-size: 24px;"> <?php echo $content['points'] > 0 ? $content['points'] . ' 积分' : '免费' ?></a>

                                </div>
                                <hr>
                                <div class="license-coverage">
                                    <ul>
                                        <li>只需购买一次，后续版本升级将不再扣除积分</li>
                                        <li>购买前，请仔细查看介绍。</li>
                                        <li>虚拟产品不支持退货</li>
                                        <li>如遇问题，请联系开发者修复</li>
                                    </ul>
                                </div>

                                <div class="action-buttons">

                                    <input type="hidden" value="/app/cms/home/Index/download?cid=<?php echo $content['cid'] ?>&id=<?php echo $content['id'] ?>&siteid=&field=softfiles&idx=0" id="downurl" />

                                    <?php
                                    $modalcss = '';
                                    if (!is_login()) {
                                        $modalcss = ' data-toggle="modal"  data-target="#normalmodal" ';
                                    } else {

                                        if (!fc(
                                            app: 'cms:Content:userReachReadlimitation',
                                            uid: get_login_user()['id'],
                                            id: $content['id'],
                                            cid: $content['cid'],
                                            siteid: $siteinfo['id']
                                        )) {
                                            $modalcss = ' data-toggle="modal"  data-target="#usergrademodal" ';
                                        } else {


                                            if (!fc(
                                                app: 'cms:Content:userPointsExchange',
                                                uid: get_login_user()['id'],
                                                id: $content['id'],
                                                cid: $content['cid'],
                                                siteid: $siteinfo['id']
                                            )) {
                                                $modalcss = ' data-toggle="modal"  data-target="#pointemodal" ';
                                            }
                                        }
                                    }
                                    ?>


                                    <a href="<?php echo $modalcss == '' ? 'javascript:todownload()' : 'javascript:;' ?>" class="btn btn-add-cart btn-primary btn-block" id="pay" <?php echo $modalcss ?>>
                                        <i class="fas fa-shopping-cart"></i>
                                        购买（下载最新版本）
                                    </a>
                                    <a href="#" class="btn btn-buy btn-secondary btn-block">
                                        如何获取积分？
                                    </a>
                                </div>
                            </div>
                            <!-- //card -->

                            <!-- card -->
                            <div class="card author-details">

                            </div>
                            <!-- //card -->




                            <!-- card -->
                            <div class="card product-features">
                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>Last Update</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>6 March 22</span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>Created</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>6 March 22</span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>High Resolution</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>Yes</span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>Compatible Browsers</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>IE11, </span>
                                        <span>Firefox, </span>
                                        <span>Safari, </span>
                                        <span>Opera, </span>
                                        <span>Chrome </span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>Osipo Codeclub Files</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>PHP, </span>
                                        <span>CSS, </span>
                                        <span>HTML, </span>
                                        <span>Layered PNG, </span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>开发者：</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>RoveCoder(官方)</span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>开发者Email：</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>购买后查看</span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>开发者QQ：</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>购买后查看</span>
                                    </div>
                                </div>
                                <!-- //row -->

                                <!-- row -->
                                <div class="row">
                                    <div class="col-lg-6">
                                        <span>开发者微信：</span>
                                    </div>
                                    <div class="col-lg-6 text-primary">
                                        <span>购买后查看</span>
                                    </div>
                                </div>
                                <!-- //row -->
                            </div>
                            <!-- //card -->


                        </div>
                        <!-- //col -->
                    </div>
                    <!-- //row -->

                </div>
            </div>
        </div>

        <?php include $templatepath . 'footer.php' ?>
    </div>

    <?php include $templatepath . 'foot.php' ?>



    <div class="modal fade" id="normalmodal" tabindex="-1" role="dialog"
        aria-labelledby="normalmodalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="normalmodalLabel">消息提示</h5>
                    <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    请登录后操作
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                        data-dismiss="modal">关闭</button>
                    <button type="button" onclick="javascript:window.location.href='/uc/Logreg/index'" class="btn btn-primary">立即登录</button>
                </div>
            </div>
        </div>
    </div>


    <div class="modal fade" id="usergrademodal" tabindex="-1" role="dialog"
        aria-labelledby="normalmodalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="normalmodalLabel">消息提示</h5>
                    <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    会员等级不够
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                        data-dismiss="modal">关闭</button>
                    <button type="button" onclick="javascript:window.location.href='/uc/Logreg/index'" class="btn btn-primary">如何提示等级</button>
                </div>
            </div>
        </div>
    </div>



    <div class="modal fade" id="pointemodal" tabindex="-1" role="dialog"
        aria-labelledby="normalmodalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="normalmodalLabel">消息提示</h5>
                    <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    需要支付 <?php echo $content['points'] ?> 积分才能下载
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary"
                        data-dismiss="modal">关闭</button>
                    <button type="button" onclick="javascript:payPoints('<?php echo $content['id'] ?>','<?php echo $content['cid'] ?>','<?php echo $siteinfo['id'] ?>')" class="btn btn-primary">支付</button>
                </div>
            </div>
        </div>
    </div>
    <link rel="stylesheet" href="<?php echo $staticpath ?>assets/lib/toastr/toastr.min.css">
    <script src="<?php echo $staticpath ?>assets/lib/toastr/toastr.min.js"></script>
    <script>
        //轻量级提示框配置
        var toastr;
        toastr.options = {
            closeButton: true, //显示关闭按钮
            debug: false,
            progressBar: true, //显示进度条
            positionClass: "toast-bottom-right", //位置
            onclick: null, //点击消息框自定义事件
            showDuration: "300", //显示动作时间
            hideDuration: "3000", //隐藏动作时间
            timeOut: "2000", //显示时间,0为永久显示
            extendedTimeOut: "1000", //鼠标移动过后显示显示时间
            showEasing: "swing",
            hideEasing: "linear",
            showMethod: "fadeIn", //显示方式
            hideMethod: "fadeOut" //隐藏方式
        };


        function toastr_success(message, callback) {
            toastr.success(message, "消息", {
                onHidden: callback
            });
        }

        function toastr_error(message) {
            toastr.error(message, "错误", {
                timeOut: 6000,
            });
        }
        //支付积分购买



        function payPoints(id, cid, siteid) {
            $.ajax({
                url: '/app/cms/uc/PointsExchange/exchange', //请求路径
                type: "POST", //请求方式
                data: {
                    id: id,
                    cid: cid,
                    siteid: siteid,
                }, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success('购买成功', function() {

                        });
                        todownload();
                    } else {
                        $('#pointemodal').modal('hide')
                        toastr_error(data.message);
                    }
                },
                error: function() {

                },

            });
        }

        function todownload() {
            window.open($('#downurl').val());
        }
    </script>
</body>

</html>