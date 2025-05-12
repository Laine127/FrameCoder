<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class=" rc-pannel ">
            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">

                    </div>
                    <div>


                        <a href="/app/cms/admin/Model/add" class="layui-btn layui-btn-primary layui-btn-sm"><i class="iconfont">&#xe60e;</i> 添加模型</a>

                    </div>
                </div>


            </div>


            <div class="rc-pannel-body layui-form rc-pagepadding">

                <table class="layui-table">
                    <colgroup>
                        <col>
                        <col>
                        <col style="width: 280px;">
                    </colgroup>
                    <thead>
                        <tr>
                            <th>模型名称</th>
                            <th>表名</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>

                        <?php
                        foreach ($models as $model) {
                        ?>
                            <tr>
                                <td><?php echo $model['title'] ?></td>
                                <td><?php echo getDatabasePrefix() .  $model['tablename'] ?></td>

                                <td>
                                    <?php if ($model['siteid'] != 0) {
                                    ?>
                                        <div class="rc-opbar">
                                            <a class="info fieldmanage" modelid="<?php echo $model['id'] ?>"><i class="iconfont">&#xe612;</i> 字段</a>
                                            <a class="info" href="/app/cms/admin/Model/edit?modelid=<?php echo $model['id'] ?>"><i class="iconfont">&#xe606;</i> 编辑</a>
                                            <a class="error delete" modelid="<?php echo $model['id'] ?>"><i class="iconfont">&#xe607;</i> 删除 </a>
                                        </div>
                                    <?php
                                    } ?>


                                </td>
                            </tr>
                        <?php
                        }
                        ?>


                    </tbody>
                </table>


            </div>
        </div>
    </div>
</div>

<script>
    layui.use(function() {

        var layer = layui.layer;


        $('.delete').click(function() {
            var modelid = $(this).attr('modelid');
            layer.confirm('确定要删除么？', {
                btn: ['确定', '关闭'] //按钮
            }, function() {
                $.ajax({
                    url: '/app/cms/admin/Model/delete?modelid=' + modelid, //请求路径
                    type: "POST", //请求方式
                    success: function(data) {
                        // datadicbox
                        if (data.code != 0) {
                            toastr_error(data.message);
                        } else {
                            window.location.reload();
                        }
                    },
                    error: function() {},
                    complete: function() {
                        layer.closeAll();
                    }
                });
            }, function() {


            });
        });

        $('.fieldmanage').click(function() {
            var modelid = $(this).attr('modelid');
            layer.open({
                type: 2, // page 层类型
                area: ['100%', '100%'],
                title: '字段管理',
                shade: 0.6, // 遮罩透明度
                shadeClose: false, // 点击遮罩区域，关闭弹层
                maxmin: false, // 允许全屏最小化
                anim: 0, // 0-6 的动画形式，-1 不开启
                content: '/app/cms/admin/Model/fieldmanage?modelid=' + modelid,
                success: function(layero, index) {
                    layer.full(index); // 最大化
                }
            });
        });

    });
</script>