<!doctype html>
<html lang="en">

<head>
    <?php include $templatepath . 'head.php' ?>
    <title><?php echo $siteinfo['title']; ?></title>
</head>

<body data-scroll-animation="false">


    <div class="body_wrapper">

        <?php include $templatepath . 'header.php' ?>
        <section class="doc_banner_area_one">
            <img class="dark" src="<?php echo $staticpath ?>img/home_one/wave_one.svg" alt="">
            <img class="dark_two" src="<?php echo $staticpath ?>img/home_one/wave_two.svg" alt="">
            <img class="p_absolute star_one" src="<?php echo $staticpath ?>img/home_one/star.png" alt="">
            <img class="p_absolute star_two" src="<?php echo $staticpath ?>img/home_one/star.png" alt="">
            <img class="p_absolute star_three" src="<?php echo $staticpath ?>img/home_one/star.png" alt="">
            <img class="p_absolute one wow fadeInLeft" data-wow-delay="0.1s" src="<?php echo $staticpath ?>img/home_one/b_man.png" alt="">
            <img class="p_absolute two wow fadeInRight" data-wow-delay="0.2s" src="<?php echo $staticpath ?>img/home_one/b_man_two.png" alt="">
            <img class="p_absolute three wow fadeInUp" data-wow-delay="0.3s" src="<?php echo $staticpath ?>img/home_one/flower.png" alt="">
            <img class="p_absolute four wow fadeInRight" data-wow-delay="0.4s" src="<?php echo $staticpath ?>img/home_one/girl_img.png" alt="">
            <img class="p_absolute five wow fadeIn" data-wow-delay="0.5s" src="<?php echo $staticpath ?>img/home_one/file.png" alt="">
            <img class="p_absolute bl_left" src="<?php echo $staticpath ?>img/v.svg" alt="">
            <img class="p_absolute bl_right" src="<?php echo $staticpath ?>img/home_one/b_leaf.svg" alt="">
            <div class="container">
                <div class="doc_banner_text">
                    <h2 class="wow fadeInUp" data-wow-delay="0.3s">你好，我们能帮你找到什么？?</h2>
                    <p class="wow fadeInUp" data-wow-delay="0.5s">在这里充分利用我们的文档检索工具，快速帮助找你查找文章、手册、知识库等详细资料</p>
                    <form action="#" class="banner_search_form">
                        <input type="search" class="form-control" placeholder='输入关键词进行检索'>
                        <button type="submit" onclick="javascript:alert('暂未开放')"><i class="icon_search"></i></button>
                    </form>
                    <h6><span>热门搜索词条：</span> <a href="#">FrameCoder模板标签</a> <a href="#">如何用FrameCoder快速搭建企业站</a></h6>
                </div>
            </div>
        </section>
        <section class="doc_features_area_one">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-sm-6">
                        <div class="media doc_features_item_one wow fadeInLeft" data-wow-delay="0.2s">
                            <img src="img/home_one/Lamp_idea.png" alt="">
                            <div class="media-body">
                                <a href="#">
                                    <h3>RoveCoder集约化平台使用手册</h3>
                                </a>
                                <p>从安装到使用，让你快速搭建一个网站。</p>
                                <a href="/app_cms_page/9/1" class="learn_btn">更多 <i class="arrow_right"></i></a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 col-sm-6">
                        <div class="media doc_features_item_one wow fadeInLeft" data-wow-delay="0.5s">
                            <img src="img/home_one/chat.png" alt="">
                            <div class="media-body">
                                <a href="#">
                                    <h3>RoveCoder集约化平台二次开发</h3>
                                </a>
                                <p>如何开发自己的应用插件，让系统丰富起来。</p>
                                <a href="#" class="learn_btn">更多 <i class="arrow_right"></i></a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 col-sm-6">
                        <div class="media doc_features_item_one wow fadeInLeft" data-wow-delay="0.7s">
                            <img src="img/home_one/Duplicate.png" alt="">
                            <div class="media-body">
                                <a href="#">
                                    <h3>RoveCoder多门店预约系统手册</h3>
                                </a>
                                <p>  RoveCoder多门店预约系统主要面向中小商户，实现线下预约到店消费。 </p>
                                <a href="#" class="learn_btn">更多 <i class="arrow_right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <section class="doc_tag_area">
            <div class="container">
                <div class="section_title text-center">
                    <h2 class="h_title wow fadeInUp">热门文档 </h2>
                </div>
                <ul class="nav nav-tabs doc_tag" id="myTab" role="tablist">
                    <li class="nav-item wow fadeInLeft">
                        <a class="nav-link active" id="or-tab" data-toggle="tab" href="#or" role="tab" aria-controls="or" aria-selected="true">RoveCoder集约化平台使用手册</a>
                    </li>
                    <li class="nav-item wow fadeInLeft" data-wow-delay="0.1s">
                        <a class="nav-link" id="doc-tab" data-toggle="tab" href="#doc" role="tab" aria-controls="doc" aria-selected="false">RoveCoder集约化平台二次开发文档</a>
                    </li>
                    <li class="nav-item wow fadeInLeft" data-wow-delay="0.2s">
                        <a class="nav-link" id="forum-tab" data-toggle="tab" href="#forum" role="tab" aria-controls="forum" aria-selected="false">RoveCoder多门店预约系统使用手册</a>
                    </li>
                </ul>
                <div class="tab-content" id="myTabContent">
                    <div class="tab-pane doc_tab_pane fade show active" id="or" role="tabpanel" aria-labelledby="or-tab">
                        <div class="row">
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp">
                                    <div class="doc_tag_title">
                                        <h4>快速开始</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                        <?php
                                        $articles = fc('cms:Content:paginate', cid: 9, pagesize: 5, siteid: $siteinfo['id']);

                                        foreach ($articles['items'] as $artice) :
                                        ?>
                                            <li><a href="<?php echo  cms_content_url($artice); ?>" target="_blank"><i class="icon_document_alt"></i><?php echo $artice['title'] ?></a></li>
                                        <?php
                                        endforeach;
                                        ?>
                                    </ul>
                                    <a href="#" class="learn_btn">更多<i class="arrow_right"></i></a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.1s">
                                    <div class="doc_tag_title">
                                        <h4>快速制作一个企业站</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                        <?php $articles = fc('cms:Content:paginate', cid: 10, pagesize: 5, siteid: $siteinfo['id']); ?>
                                        <?php
                                        foreach ($articles['items'] as $artice) :
                                        ?>
                                            <li><a href="<?php echo  cms_content_url($artice); ?>" target="_blank"><i class="icon_document_alt"></i><?php echo $artice['title'] ?></a></li>
                                        <?php
                                        endforeach;
                                        ?>
                                    </ul>
                                    <a href="#" class="learn_btn">更多<i class="arrow_right"></i></a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.2s">
                                    <div class="doc_tag_title">
                                        <h4>模板标签[原生标签]</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                        <?php $articles = fc('cms:Content:paginate', cid: 28, pagesize: 5, siteid: $siteinfo['id']); ?>
                                        <?php
                                        foreach ($articles['items'] as $artice) :
                                        ?>
                                            <li><a href="<?php echo  cms_content_url($artice); ?>" target="_blank"><i class="icon_document_alt"></i><?php echo $artice['title'] ?></a></li>
                                        <?php
                                        endforeach;
                                        ?>
                                    </ul>
                                    <a href="#" class="learn_btn">更多<i class="arrow_right"></i></a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.1s">
                                    <div class="doc_tag_title">
                                        <h4>模板标签[thinkphp标签]</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                        <?php $articles = fc('cms:Content:paginate', cid: 29, pagesize: 5, siteid: $siteinfo['id']); ?>
                                        <?php
                                        foreach ($articles['items'] as $artice) :
                                        ?>
                                            <li><a href="<?php echo  cms_content_url($artice); ?>" target="_blank"><i class="icon_document_alt"></i><?php echo $artice['title'] ?></a></li>
                                        <?php
                                        endforeach;
                                        ?>
                                    </ul>
                                    <a href="#" class="learn_btn">更多<i class="arrow_right"></i></a>
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.2s">
                                    <div class="doc_tag_title">
                                        <h4>CMS开源版使用教程</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">

                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.3s">
                                    <div class="doc_tag_title">
                                        <h4>其他</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">

                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="tab-pane fade" id="doc" role="tabpanel" aria-labelledby="doc-tab">
                        <div class="row">
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp">
                                    <div class="doc_tag_title">
                                        <h4>二次开发基础</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">

                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.2s">
                                    <div class="doc_tag_title">
                                        <h4>插件应用开发</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">

                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.4s">
                                    <div class="doc_tag_title">
                                        <h4>表单元素</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                        
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp">
                                    <div class="doc_tag_title">
                                        <h4>扩展开发</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                     
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.2s">
                                    <div class="doc_tag_title">
                                        <h4>挂件开发</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                      
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item wow fadeInUp" data-wow-delay="0.4s">
                                    <div class="doc_tag_title">
                                        <h4>钩子与事件</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                     
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="tab-pane fade" id="forum" role="tabpanel" aria-labelledby="forum-tab">
                        <div class="row">
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item">
                                    <div class="doc_tag_title">
                                        <h4>会员端手册</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                       
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item">
                                    <div class="doc_tag_title">
                                        <h4>员工的手册</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                      
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>
                            <div class="col-lg-4 col-sm-6">
                                <div class="doc_tag_item">
                                    <div class="doc_tag_title">
                                        <h4>BOSS端手册</h4>
                                        <div class="line"></div>
                                    </div>
                                    <ul class="list-unstyled tag_list">
                                      
                                    </ul>
                                    <!-- <a href="#" class="learn_btn">View All<i class="arrow_right"></i></a> -->
                                </div>
                            </div>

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