<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class=" rc-pannel ">
            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">

                    </div>
                    <div>
                        <a href="/admin/HomeMenu/addcate" class="layui-btn layui-btn-primary layui-btn-sm"><i class="iconfont">&#xe60e;</i> 添加分类</a>

                    </div>
                </div>


            </div>


            <div class="rc-pannel-body layui-form rc-pagepadding">

                <table class="layui-table">
                    <colgroup>
                        <col style="width: 80px;">
                        <col>
                        <col style="width: 240px;">

                    </colgroup>
                    <thead>
                        <tr>
                            <th>编号</th>
                            <th>分类名</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        foreach ($cates as $cate) {
                        ?>
                            <tr>
                                <td><?php echo $cate['id'] ?></td>
                                <td><?php echo $cate['title'] ?></td>
                                <td>
                                    <div class="rc-opbar">
                                        <a class="info" href="/admin/HomeMenu/editcate?id=<?php echo $cate['id'] ?>"><i class="iconfont">&#xe606;</i> 编辑</a>
                                        <a class="error delete" cateid="<?php echo $cate['id'] ?>"><i class="iconfont">&#xe607;</i> 删除 </a>
                                    </div>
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

        $(".delete").click(function() {
            var cateid = $(this).attr('cateid');
            layer.confirm('删除栏目会连同菜单一同删除，确定要删除么？', {
                icon: 3
            }, function() {
                $.ajax({
                    url: '/admin/HomeMenu/delcate?id=' + cateid, //请求路径
                    type: "POST", //请求方式
                    success: function(data) {
                        if (data.code == 0) {
                            window.location.reload();
                        } else {
                            toastr_error(data.message);
                        }
                        layer.closeAll();
                    },
                    error: function() {
                        layer.closeAll();
                    },

                });


            }, function() {



            });
        })

    });
</script>