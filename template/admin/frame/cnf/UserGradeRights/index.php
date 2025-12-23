<style>
    .layui-form-label {
        width: 100px;
    }

    .layui-input-block {
        margin-left: 130px;
    }
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding ">
        <div class=" rc-pannel layui-form">
            <div class=" rc-pannel-header rc-pagepadding rc-bold">
                <i class="iconfont goback rc-pointer">&#xe62b;</i> <?php echo $grade['title'] ?>等级权益
            </div>

            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">
                    </div>
                    <div>
                        <a href="javascript:;" id="add" class="layui-btn layui-btn-primary layui-btn-sm" id="managefield"><i class="iconfont">&#xe60e;</i> 添加权益</a>

                    </div>
                </div>
            </div>


            <div class="rc-pannel-body  rc-pagepadding">

                <table class="layui-table">
                    <colgroup>
                        <col width="100">
                        <col width="240">
                        <col>
                        <col width="180">
                    </colgroup>
                    <thead>
                        <tr>
                            <th>权益图片</th>
                            <th>权益名称</th>
                            <th>权益描述</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($rights as $item) : ?>
                            <tr>
                                <td>
                                    <?php
                                    if ($item['icon'] != '') {
                                    ?>
                                        <img style="max-width: 50px; max-height: 50px;" src="<?php echo  $item['icon'] ?>" alt="" style="width: 50px; height: 50px;">

                                    <?php
                                    }
                                    ?>

                                </td>
                                <td><?php echo $item['title'] ?></td>
                                <td><?php echo $item['desc'] ?></td>
                                <td>
                                    <div class=" rc-opbar">

                                        <a class="info edit" rightsid="<?php echo $item['id'] ?>" href="javascript:;"><i class="iconfont">&#xe606;</i> 编辑</a>
                                        <a class="error delete" rightsid="<?php echo $item['id'] ?>"><i class="iconfont">&#xe786;</i> 删除 </a>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>

            </div>

        </div>

    </div>
</div>

<script>
    layui.use(function() {

        var form = layui.form;

        $('#add').click(function() {
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['600px', '100%'],
                shade: 0.1,
                title: '添加会员等级权益',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/UserGradeRights/add?id=' + <?php echo $grade['id'] ?>
            });
        });

        $('.edit').click(function() {
            var rightsid = $(this).attr('rightsid');
            layer.open({
                type: 2,
                offset: 'r',
                move: false,
                anim: 'slideLeft', // 从右往左
                area: ['600px', '100%'],
                shade: 0.1,
                title: '编辑会员等级权益',
                id: 'ID-demo-layer-direction-r',
                content: '/admin/cnf/UserGradeRights/edit?id=' + rightsid
            });
        });


        $('.delete').click(function() {
            var rightsid = $(this).attr('rightsid');
            layer.confirm('确定删除权益吗？', function(index) {
                layer.closeAll();
                layer.load(2);
                $.post('/admin/cnf/UserGradeRights/delete', {
                    id: rightsid
                }, function(data) {
                    layer.closeAll();
                    if (data.code == 0) {
                        toastr_success("删除成功", function() {
                            window.location.reload();
                        });
                    } else {
                        toastr_error(data.msg);
                    }
                });
            });
        });


    });
</script>