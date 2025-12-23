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
                <i class="iconfont goback rc-pointer">&#xe62b;</i> 添加会员等级
            </div>
            <div class="rc-pannel-body  rc-pagepadding">

                <div class="layui-form-item">
                    <label class="layui-form-label">
                        等级序号
                        <i class="layui-icon layui-icon-question rc-tips rc-pointer" message="序号越大表示等级越高"></i>
                    </label>
                    <div class="layui-input-block">
                        <input type="text" name="title" autocomplete="off" value="" lay-verify="required" class="layui-input" title="等级名称" />

                    </div>
                </div>

                <div class="layui-form-item">
                    <label class="layui-form-label">等级名称</label>
                    <div class="layui-input-block">
                        <input type="text" name="title" autocomplete="off" value="" lay-verify="required" class="layui-input" title="等级名称" />

                    </div>
                </div>

                <div class="layui-form-item">
                    <label class="layui-form-label">等级图标</label>
                    <div class="layui-input-block">
                        <?php
                        echo element('singleimage', name: 'icon');
                        ?>
                    </div>
                </div>



                <?php
                if ($billing['type'] == 1) {
                ?>
                    <div class="layui-form-item">
                        <label class="layui-form-label">所需积分</label>
                        <div class="layui-input-block">
                            <input type="text" name="points" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                <?php
                } else {
                    $feetips = '<i class="layui-icon layui-icon-question rc-tips rc-pointer" message="单位：元；如果为0，表示不提供购买"></i>';
                ?>

                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            7天体验价
                            <?php echo $feetips; ?>
                        </label>
                        <div class=" layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="week" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            包月价
                            <?php echo $feetips; ?>
                        </label>
                        <div class="layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="month" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            包季价
                            <?php echo $feetips; ?>
                        </label>
                        <div class="layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="season" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            包年价
                            <?php echo $feetips; ?>
                        </label>
                        <div class="layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="year" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>

                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            连续包月价
                            <?php echo $feetips; ?>
                        </label>
                        <div class="layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="renewmonth" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            连续包季价
                            <?php echo $feetips; ?>
                        </label>
                        <div class="layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="renewseason" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                    <div class="layui-form-item">
                        <label class="layui-form-label">
                            连续包年价
                            <?php echo $feetips; ?>
                        </label>
                        <div class="layui-input-block">
                            <input type="text" placeholder="单位：元；如果为0，表示不提供购买" name="renewyear" autocomplete="off" value="0" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                <?php
                }

                ?>



                <div class="layui-form-item rc-margin-bottom0">
                    <div class="layui-input-block">
                        <button type="button" class="layui-btn layui-btn-primary layui-btn-sm" lay-submit lay-filter="submit">提交</button>
                        <button type="reset" class="layui-btn layui-btn-sm">重置</button>
                    </div>
                </div>

            </div>



        </div>

    </div>
</div>

<script>
    layui.use(function() {

        var form = layui.form;
        form.on('submit(submit)', function(data) {
            var postdata = data.field;
            delete postdata.icon_file;
            $.ajax({
                url: '/admin/cnf/UserGrade/add', //请求路径
                type: "POST", //请求方式
                data: postdata, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("添加成功", function() {
                            window.location.href = '/admin/cnf/UserGrade/index';
                        });
                    } else {
                        toastr_error(data.message);
                    }
                },
                error: function() {

                },

            });
        });



    });
</script>