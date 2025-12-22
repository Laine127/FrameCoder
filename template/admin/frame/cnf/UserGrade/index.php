<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">

        <div class=" rc-pannel">


            <div class=" rc-pannel-header rc-pagepadding rc-bold">
                会员计费方式
            </div>

            <div class="rc-pannel-body layui-form rc-pagepadding">
                <form class="layui-form" action="">

                    <div class="layui-form-item">
                        <label class="layui-form-label">计费方式 <i class="layui-icon layui-icon-question rc-tips rc-pointer" message="1.积分到达：用户积分到达指定值后，自动升级为该等级。<br>2.包年包月：用户需要购买指定时间的套餐，才能升级为该等级。" style=" color: #7D8388;"></i> </label>
                        <div class="layui-input-block">
                            <input type="radio" autocomplete="off" lay-filter="grade_billing" checked name="type" <?php echo isset($billing['type']) && $billing['type'] == 1 ? 'checked' : '' ?> lay-verify="required" value="1" class="layui-input" title="积分到达">
                            <input type="radio" autocomplete="off" lay-filter="grade_billing" name="type" <?php echo isset($billing['type']) && $billing['type'] == 2 ? 'checked' : '' ?> lay-verify="required" value="2" class="layui-input" title="包年包月">
                        </div>


                    </div>

                </form>

            </div>


        </div>



        <div class=" rc-pannel rc-margin-top-default">

            <div class=" rc-pannel-header rc-pagepadding rc-bold">
                会员等级
            </div>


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
                        <?php if ($billing['type'] == 1) {
                        ?>
                            <col>
                        <?php
                        } else {
                        ?>
                            <col>
                            <col>
                            <col>
                            <col>
                            <col>
                            <col>
                            <col>
                        <?php
                        } ?>
                        <col style="width: 280px;">
                    </colgroup>
                    <thead>
                        <tr>
                            <th>等级名</th>
                            <th>等级图标</th>
                            <?php if ($billing['type'] == 1) { ?>
                                <th>所需积分</th>
                            <?php } else {
                            ?>
                                <th>7天体验</th>
                                <th>包月</th>
                                <th>包季</th>
                                <th>包年</th>
                                <th>连续包月</th>
                                <th>连续包季</th>
                                <th>连续包年</th>
                            <?php
                            }
                            ?>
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
                                <td> <img src=" <?php echo $grade['icon']; ?>" style="max-width: 30px;" /></td>
                                <?php
                                if ($billing['type'] == 1) {
                                ?>
                                    <td><?php echo $grade['points']; ?></td>
                                <?php
                                } else {
                                ?>
                                    <td><?php echo $grade['week'] > 0 ? $grade['week'] . '元' : ''; ?></td>
                                    <td><?php echo $grade['month'] > 0 ? $grade['month'] . '元' : ''; ?></td>
                                    <td><?php echo $grade['season'] > 0 ? $grade['season'] . '元' : ''; ?></td>
                                    <td><?php echo $grade['year'] > 0 ? $grade['year'] . '元' : ''; ?></td>
                                    <td><?php echo $grade['renewmonth'] > 0 ? $grade['renewmonth'] . '元' : ''; ?></td>
                                    <td><?php echo $grade['renewseason'] > 0 ? $grade['renewseason'] . '元' : ''; ?></td>
                                    <td><?php echo $grade['renewyear'] > 0 ? $grade['renewyear'] . '元' : ''; ?></td>
                                <?php
                                } ?>

                                <td>
                                    <div class=" rc-opbar">
                                        <a class="info" href="/admin/cnf/UserGradeRights/index?id=<?php echo $grade['id'] ?>"><i class="iconfont icon-jifen "></i> 会员权益</a>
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
        var form = layui.form;

        var oldBillingType = <?php echo isset($billing['type']) ? $billing['type'] : 1; ?>;

        form.on('radio(grade_billing)', function(data) {
            var elem = data.elem; // 获得 radio 原始 DOM 对象
            var value = elem.value; // 获得 radio 值
            if (oldBillingType != value) {
                layer.confirm('确定要切换计费类型么？', {
                    icon: 3
                }, function() {
                    layer.closeAll();
                    layer.load(2);
                    $.ajax({
                        url: '/admin/cnf/UserGrade/saveGradeBilling', //请求路径
                        type: "POST", //请求方式
                        data: {
                            type: value
                        },
                        success: function(data) {
                            if (data.code == 0) {
                                window.location.reload();
                            } else {
                                toastr_error(data.message);
                            }
                        },
                        error: function() {

                        },
                        complete: function() {
                            layer.closeAll();
                        }

                    });
                }, function() {
                    document.querySelector('input[name="type"][value="' + oldBillingType + '"]').checked = true;
                    // 重新渲染表单以应用更改
                    form.render('radio');
                });
            }



        });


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