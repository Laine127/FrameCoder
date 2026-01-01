<style>
    .extendimg img {
        width: 60px;
        height: 60px;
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
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class="rc-pannel rc-searchbox">
            <form class="layui-form " method="get">
                <div class="rc-flex-vertical-center rc-searchbox">
                    <div class="layui-inline ">
                        <label class="layui-form-label">扩展名</label>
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
                        <div class="layui-btn-group">
                            <a type="button"
                                href="/admin/cnf/ComponentExtend/index"
                                class="layui-btn layui-btn-sm  <?php echo '' == request()->get('groupid', '') ? 'layui-btn-primary' : '' ?>">全部</a>
                            <?php
                            foreach ($groups as $group) {
                            ?>
                                <a type="button" class="layui-btn layui-btn-sm <?php echo $group['id'] == request()->get('groupid') ? 'layui-btn-primary' : '' ?> "
                                    href="/admin/cnf/ComponentExtend/index?groupid=<?php echo $group['id'] ?>">
                                    <?php echo $group['title'] ?>
                                </a>

                            <?php
                            }
                            ?>


                        </div>
                    </div>
                    <div>
                        <a href="javascript:;" class="layui-btn layui-btn-primary layui-btn-sm" id="install"><i class="iconfont">&#xe75f;</i> 安装扩展</a>

                    </div>
                </div>


            </div>

            <div class="rc-pannel-body layui-form rc-pagepadding ">


                <?php
                foreach ($extends as $extend) {
                ?>
                    <div class="rc-flex rc-flex-justify-between rc-flex-vertical-center " style="margin-bottom: 20px;">
                        <div class="rc-flex rc-flex-vertical-center rc-flex1">
                            <div class="extendimg">
                                <img src="<?php echo $extend->logo ? $extend->logo : '/static/admin/images/logo.png' ?>" />
                            </div>
                            <div class="extendinfo">
                                <div class="rc-text-color-primary title "> <?php echo $extend->title ?>（<?php echo $extend->version ?>） </div>
                                <div class="biaoshi">扩展标识：<?php echo $extend->ident ?></div>
                                <div class="desc"><?php echo $extend->desc ?></div>
                                <div class="author"><?php echo $extend->author ?> Email:<?php echo $extend->email ?> 微信：<?php echo $extend->wx ?></div>
                            </div>
                        </div>
                        <div class="rc-opbar" style="width: 340px;margin-left:15px;text-align:right">

                            <?php if ($extend->nextversion) {
                            ?>
                                <a class="info onlineUpgrade" extendid="<?php echo $extend->id ?>" href="javascript:;">
                                    <i class="iconfont icon-gengxin"></i> 在线升级

                                    <span class="layui-badge-dot"></span>
                                </a>
                            <?php
                            } ?>


                            <a class="info handleUpgrade" extendid="<?php echo $extend->id ?>" href="javascript:;"> <i class="iconfont  icon-update"></i> 手动升级</a>
                            <?php if (file_exists(get_extend_path() . '/' . $extend->extendgroup['foldername'] . '/' . $extend->ident . '/config.ini')) {
                            ?>
                                <a class="info setter " extendid="<?php echo $extend->id ?>" href="javascript:;"> <i class="iconfont icon-xitong"></i> 设置</a>
                            <?php
                            }
                            ?>
                            <a class="error uninstall" extendid="<?php echo $extend->id ?>" href=" javascript:;"> <i class="iconfont">&#xe622;</i> 卸载</a>
                        </div>
                    </div>
                <?php
                }
                ?>


            </div>

            <div class="rc-pannel-footer">
                <div class="pagebar" style="text-align: right;">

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
                title: '安装扩展',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentExtend/install'
            });
        });



        $('.setter').click(function() {
            var extendid = $(this).attr('extendid');
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['600px', '100%'],
                shade: 0.1,
                title: '扩展配置',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentExtend/setExtend?id=' + extendid
            });
        });

        $('.handleUpgrade').click(function() {
            var extendid = $(this).attr('extendid');
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['400px', '100%'],
                shade: 0.1,
                title: '升级扩展',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/ComponentExtend/handleUpgrade?id=' + extendid
            });
        });


        //在线升级
        $('.onlineUpgrade').click(function() {
            var extendid = $(this).attr('extendid');
            var loadIndex = layer.load(2);
            var that = $(this);
            $(this).html('<i class="iconfont icon-gengxin"></i> 正在升级...');

            $.ajax({
                url: '/admin/cnf/ComponentExtend/onlineUpgrade?id=' + extendid, //请求路径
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
            var extendid = $(this).attr('extendid');
            layer.confirm('卸载后连该扩展文件夹一同删掉，确定要卸载么？', {
                btn: ['确定', '关闭'] //按钮
            }, function() {
                $.ajax({
                    url: '/admin/cnf/ComponentExtend/unInstall', //请求路径
                    type: "POST", //请求方式
                    data: {
                        id: extendid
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