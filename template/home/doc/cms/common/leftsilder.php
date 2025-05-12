<div class="col-lg-3 doc_mobile_menu display_none">
    <aside class="doc_left_sidebarlist">
        <div class="open_icon" id="left">
            <i class="arrow_carrot-right"></i>
            <i class="arrow_carrot-left"></i>
        </div>
        <div class="scroll">
            <ul class="list-unstyled nav-sidebar">
                <li class="nav-item active">
                    <a href="/" class="nav-link"><img src="<?php echo $staticpath ?>img/side-nav/home.png" alt="">文档首页</a>
                </li>

                <?php
                $siblingcates = fc(
                    app: 'cms:Category:getDescendantsSiblings',
                    id: request()->get('cid', 0),
                    siteid: $siteinfo['id']
                );
                foreach ($siblingcates as $cate) {
                ?>
                    <li class="nav-item active">
                        <a href="javascript:;" class="nav-link downloadmenu "><img src="<?php echo $cate['pic']; ?>" alt="<?php echo $cate['title']; ?>"><?php echo $cate['title']; ?></a>
                        <span class="icon"><i class="arrow_carrot-down"></i></span>
                        <ul class="list-unstyled dropdown_nav">

                            <?php
                            $artices = fc(
                                app: 'cms:content:paginate',
                                cid: $cate['id'],
                                siteid: $siteinfo['id'],
                                pagesize: PHP_INT_MAX
                            );
                            foreach ($artices['items'] as $artice) {
                            ?>
                                <li><a style='<?php echo $artice['id'] == request()->get('id') ? 'color:#10b3d6' : '' ?>;' href="<?php echo cms_content_url($artice) ?>"><?php echo $artice['title'] ?></a></li>
                            <?php
                            }
                            ?>

                        </ul>
                    </li>
                <?php
                }
                ?>


            </ul>
          
        </div>
    </aside>
</div>

<script>

</script>