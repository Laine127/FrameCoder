<style>
    .extendimg img {
        width: 60px;
    }

    .extendinfo {
        margin-left: 15px;
        font-size: 13px;
    }

    .extendinfo div {
        margin-top: 2px;
        color: #666;
    }

    .extendinfo .title {
        font-size: 14px;
        font-weight: 600;
    }

    .elist {
        padding-top: 20px;
        padding-bottom: 20px;
        border-bottom: 1px dashed #ccc;
    }
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class="rc-pannel rc-searchbox">
            <form class="layui-form " method="get">
                <div class="rc-flex-vertical-center rc-searchbox">
                    <div class="layui-inline ">
                        <label class="layui-form-label">元素名称</label>
                        <div class="layui-input-inline ">
                            <input type="text" name="title" placeholder="" value="<?php echo request()->get('title', ''); ?>" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-inline ">
                        <label class="layui-form-label">扩展标识</label>
                        <div class="layui-input-inline ">
                            <input type="text" name="ident" placeholder="" value="<?php echo request()->get('ident', ''); ?>" autocomplete="off" class="layui-input">
                        </div>
                    </div>


                    <div class="layui-inline">
                        <div class="layui-form-label">
                            <button type="submit" class="layui-btn layui-btn-sm layui-btn-primary"><i class="iconfont">&#xeafe;</i> 搜索</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>


        <div class=" rc-pannel rc-margin-top-default">
            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">

                    </div>
                    <div>
                        <a href="javascript:;" class="layui-btn layui-btn-primary layui-btn-sm" id="install"><i class="iconfont">&#xe75f;</i> 安装元素</a>

                    </div>
                </div>


            </div>

            <div class="rc-pannel-body layui-form rc-pagepadding ">

                <?php foreach ($elements as $element) {
                ?>

                    <div class="rc-flex rc-flex-justify-between rc-flex-vertical-center elist">
                        <div class="rc-flex rc-flex-vertical-center rc-flex1">
                            <div class="extendimg">
                                <img src="<?php echo $element->logo ? $element->logo : '/static/admin/images/logo.png' ?>" />
                            </div>
                            <div class="extendinfo">
                                <div class="rc-text-color-primary title "> <?php echo $element->title ?> (<?php echo $element->version; ?>)</div>
                                <div class="biaoshi">元素目录/标识：<?php echo $element->ident ?> | <a class="primary" target="_blank" href="<?php echo  $element->url==''?'javascrip:;':$element->url?>"> 元素介绍 </a> </div>
                                <div class="desc">描述：<?php echo $element->desc ?></div>
                                <div class="author">作者：<?php echo $element->author ?> Email:<?php echo $element->email ?></div>
                            </div>
                        </div>
                        <div class="rc-opbar" style="width: 280px;margin-left:15px;text-align:right">
                            <?php if ($element->nextversion) {
                            ?>
                                <a class="info onlineUpgrade" elementid="<?php echo $element->id ?>" href="javascript:;">
                                    <i class="iconfont icon-gengxin"></i> 在线升级

                                    <span class="layui-badge-dot"></span>
                                </a>
                            <?php
                            } ?>
                            <a class="info handleUpgrade" elementid="<?php echo $element->id ?>" href="javascript:;"> <i class="iconfont icon-update"></i> 手动升级</a>
                            <?php if (file_exists(get_element_path() . '/' . $element->ident . '/config.ini')) {
                            ?>
                                <a class="configelement" href-url="/admin/cnf/ComponentElement/setConfig?id=<?php echo $element->id ?>"><i class="iconfont icon-xitong">&#xe622;</i> 配置</a>
                            <?php
                            } ?>

                            <a class="error uninstall" elementid="<?php echo $element->id ?>"><i class="iconfont">&#xe622;</i> 卸载</a>
                        </div>
                    </div>
                <?php
                } ?>


            </div>

            <div class="rc-pannel-footer">
                <div class="pagebar" style="text-align: right;">
                    <?php echo paginator($elements->total(), 20); ?>
                </div>

            </div>


        </div>

    </div>
</div>
<script type='text/javascript'>
    layui.use(function() {


        $('#install').click(function() {
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['400px', '100%'],
                shade: 0.1,
                title: '安装元素',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentElement/install'
            });
        });

        $('.handleUpgrade').click(function() {
            var elementid = $(this).attr('elementid');
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['400px', '100%'],
                shade: 0.1,
                title: '升级元素',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentElement/handleUpgrade?id=' + elementid
            });
        });


        //在线升级
        $('.onlineUpgrade').click(function() {
            var elementid = $(this).attr('elementid');
            var loadIndex = layer.load(2);
            var that = $(this);
            $(this).html('<i class="iconfont icon-gengxin"></i> 正在升级...');

            $.ajax({
                url: '/admin/cnf/ComponentElement/onlineUpgrade?id=' + elementid, //请求路径
                type: "POST", //请求方式
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success('升级成功', function() {
                            window.location.reload();
                        });

                    } else {
                        toastr_error(data.message);
                        that.html('<i class="iconfont icon-gengxin"></i>在线升级 <span class="layui-badge-dot"></span>');
                    }
                },
                error: function() {
                    that.html('<i class="iconfont icon-gengxin"></i>在线升级 <span class="layui-badge-dot"></span>');
                },
                complete: function() {
                    layer.closeAll();
                }

            });
        });

        $('.configelement').click(function() {
            var url=$(this).attr('href-url');
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['600px', '100%'],
                shade: 0.1,
                title: '升级元素',
                id: 'ID-demo-layer-direction-r',
                content: url
            });
        });



        $('.uninstall').click(function() {
            var elementid = $(this).attr('elementid');
            layer.confirm('卸载后连该元素文件夹一同删掉，确定要卸载么？', {
                btn: ['确定', '关闭'] //按钮
            }, function() {
                $.ajax({
                    url: '/admin/cnf/ComponentElement/uninstall', //请求路径
                    type: "POST", //请求方式
                    data: {
                        id: elementid
                    }, // 默认写法
                    success: function(data) {
                        if (data.code == 0) {
                            window.location.reload();
                        } else {
                            toastr_error(data.message);
                        }
                    },
                    error: function() {

                    },

                });
            }, function() {



            });

        });


    });
</script>