<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">




        <div class=" rc-pannel ">
            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">

                    </div>
                    <div>


                        <a href="/admin/cnf/UserGrade/add" class="layui-btn layui-btn-primary layui-btn-sm" id="managefield"><i class="iconfont">&#xe60e;</i> 添加等级</a>

                    </div>
                </div>


            </div>


            <div class="rc-pannel-body layui-form rc-pagepadding">
                <table class="layui-table" id="sort">
                    <colgroup>
                        <col>
                        <col>
                        <col>
                        <col style="width: 180px;">
                    </colgroup>
                    <thead>
                        <tr>
                            <th>等级名</th>
                            <th>等级图标</th>
                            <th>所需积分</th>
                            <th>
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        foreach ($grades as $grade) {
                        ?>
                            <tr>
                                <td><?php echo $grade['title']; ?></td>
                                <td> <img src=" <?php echo $grade['icon']; ?>"  style="max-width: 30px;"/></td>
                                <td><?php echo $grade['points']; ?></td>
                                <td>
                                    <div class=" rc-opbar">
                                        <a class="info" href="/admin/cnf/UserGrade/edit?id=<?php echo $grade['id'] ?>"><i class="iconfont">&#xe606;</i> 编辑</a>
                                        <a class="error delete" gradeid="<?php echo $grade['id'] ?>"><i class="iconfont">&#xe786;</i> 删除 </a>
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
        $('.delete').click(function() {
            var id = $(this).attr('gradeid');
            layer.confirm('确定要删除么？', {
                icon: 3
            }, function() {
                $.ajax({
                    url: '/admin/cnf/UserGrade/delete?id=' + id, //请求路径
                    type: "POST", //请求方式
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