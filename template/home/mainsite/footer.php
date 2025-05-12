 <!-- Footer Section -->
 <?php

    use core\Tpl; ?>
 <footer>
     <div class="container-fluid">
         <div class="row">
             <!-- col -->
             <div class="col-lg-3 col-md-4 col-sm-6">
                 <div class="about-us">
                     <p>FrameCoder集约化、站群、多门户平台框架
                         以框架为骨，用户为魂，应用为体，设计为貌。以搭积木的方式搭建面向政企，大型集团，高校等多应用、多站点系统。</p>
                 </div>
                 <div class="footer-links" style="display: flex;justify-content: space-around;text-align:center">
                     <div>
                         <img style="width: 150px;" src="https://doc.rovecoder.com/media/202310/wechartimg_1697855704.jpg" />
                         <p>微信群</p>
                     </div>

                     <div> <img style="width: 150px;" src="https://doc.rovecoder.com/media/202310/wechartimg_1697855704.jpg" />
                         <p>QQ群</p>
                     </div>
                 </div>
             </div>
             <!-- //col -->

             <!-- col -->
             <div class="col-lg-3 col-md-4 col-sm-6 content-top">
                 <div class="footer-links">
                     <h2>框架特点</h2>
                     <ul>
                         <?php
                            $tedians = fc(app: 'cms:content:paginate', cid: '27', siteid: $siteinfo['id'], pagesize: 6);
                            foreach ($tedians['items'] as $tedian) {
                                $tedian = (array) $tedian;
                            ?>
                             <li><a href="<?php echo cms_content_url($tedian); ?>" target="_blank"><?php echo $tedian['title']; ?></a></li>
                         <?php
                            }
                            ?>
                     </ul>
                 </div>
             </div>
             <!-- //col -->

             <!-- col -->
             <div class="col-lg-3 col-md-4 col-sm-6 content-top">
                 <div class="footer-links">
                     <h2>相关问题</h2>
                     <ul>
                         <?php
                            $questions = fc(app: 'cms:content:paginate', cid: '26', siteid: $siteinfo['id'], pagesize: 6);

                            foreach ($questions['items'] as $question) {
                            ?>
                             <li><a href="<?php echo cms_content_url($question); ?>" target="_blank"><?php echo $question['title']; ?></a></li>
                         <?php
                            }
                            ?>
                     </ul>
                 </div>
             </div>
             <!-- //col -->

             <!-- col -->
             <div class="col-lg-3 col-md-4 col-sm-6 content-top">
                 <div class="footer-links">
                     <h2>友情链接</h2>
                     <ul>
                         <?php

                            $menus = fc(app: 'frame:HomeMenu:cascader', cid: 5, siteid: $siteinfo['id']);

                            foreach ($menus as $menu) :
                            ?>

                             <li><a href="<?php echo $menu['url'] ?>" target="_blank"><?php echo $menu['title'] ?></a></li>
                         <?php endforeach; ?>

                     </ul>
                 </div>
             </div>
             <!-- //col -->
         </div>
         <hr class="border-line">
         <div class="row">
             <div class="col-lg-4">

             </div>
             <div class="col-lg-4">
                 <span>
                     © <script>
                         document.write(new Date().getFullYear());
                     </script> RoveCoder 集约化、站群、多门户平台框架. All rights By <a target="_blank" href="http://www.RoveCoder.com/">RoveCoder</a>.</span>
             </div>
             <div class="col-lg-4">

             </div>
         </div>
     </div>
 </footer>