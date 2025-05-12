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
                        <label class="layui-form-label">挂件标识</label>
                        <div class="layui-input-inline ">
                            <input type="text" name="ident" placeholder="" value="<?php echo request()->get('ident', ''); ?>" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-inline ">
                        <label class="layui-form-label">挂件名称</label>
                        <div class="layui-input-inline ">
                            <input type="text" name="title" placeholder="" value="<?php echo request()->get('title', ''); ?>" autocomplete="off" class="layui-input">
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
                        <a href="javascript:;" class="layui-btn layui-btn-primary layui-btn-sm" id="install"><i class="iconfont">&#xe75f;</i> 安装挂件</a>

                    </div>
                </div>


            </div>

            <div class="rc-pannel-body layui-form rc-pagepadding ">

                <?php foreach ($widgets as $widget) {
                ?>

                    <div class="rc-flex rc-flex-justify-between rc-flex-vertical-center elist">
                        <div class="rc-flex rc-flex-vertical-center rc-flex1">
                            <div class="extendimg">
                                <img src="<?php echo $widget->logo ? $widget->logo : '/static/admin/images/logo.png' ?>" />
                            </div>
                            <div class="extendinfo">
                                <div class="rc-text-color-primary title "> <?php echo $widget->title ?>（<?php echo $widget->version ?>） </div>
                                <div class="biaoshi">挂件目录/标识：<?php echo $widget->ident ?></div>
                                <div class="desc">描述：<?php echo $widget->desc ?></div>
                                <div class="author">作者：<?php echo $widget->author ?> <?php echo $widget->contact ?></div>
                            </div>
                        </div>
                        <div class="rc-opbar" style="width: 280px;margin-left:15px;text-align:right">

                            <?php if ($widget->nextversion) {
                            ?>
                                <a class="info onlineUpgrade" widgetid="<?php echo $widget->id ?>" href="javascript:;">
                                    <i class="iconfont icon-gengxin"></i> 在线升级

                                    <span class="layui-badge-dot"></span>
                                </a>
                            <?php
                            } ?>


                            <a class="info handleUpgrade" widgetid="<?php echo $widget->id ?>" href="javascript:;"> <i class="iconfont">&#xe643;</i> 升级</a>
                            <a class="error uninstall" widgetid="<?php echo $widget->id ?>"><i class="iconfont">&#xe622;</i> 卸载</a>
                        </div>
                    </div>
                <?php
                } ?>

            </div>

            <div class="rc-pannel-footer">
                <div class="pagebar" style="text-align: right;">
                    <?php echo paginator($widgets->total(), 20); ?>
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
                title: '安装页面挂件',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentWidget/install'
            });
        });

        $('.handleUpgrade').click(function() {
            var widgetid = $(this).attr('widgetid');
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['400px', '100%'],
                shade: 0.1,
                title: '升级挂件',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentWidget/handleUpgrade?id=' + widgetid
            });
        });


        //在线升级
        $('.onlineUpgrade').click(function() {
            var widgetid = $(this).attr('widgetid');
            var loadIndex = layer.load(2);
            var that = $(this);
            $(this).html('<i class="iconfont icon-gengxin"></i> 正在升级...');

            $.ajax({
                url: '/admin/cnf/ComponentWidget/onlineUpgrade?id=' + widgetid, //请求路径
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



        $('.uninstall').click(function() {
            var widgetid = $(this).attr('widgetid');
            layer.confirm('卸载后连该元素文件夹一同删掉，确定要卸载么？', {
                btn: ['确定', '关闭'] //按钮
            }, function() {
                $.ajax({
                    url: '/admin/cnf/ComponentWidget/uninstall', //请求路径
                    type: "POST", //请求方式
                    data: {
                        id: widgetid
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