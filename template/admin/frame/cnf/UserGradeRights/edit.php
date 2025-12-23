<style>

</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class=" rc-pannel ">
            <div class="rc-pannel-body layui-form rc-pagepadding layui-form">

                <div class="layui-form-item">
                    <label class="layui-form-label">权益名称</label>
                    <div class="layui-input-block">
                        <input type="text" name="title" value="<?php echo $rightsinfo['title']; ?>" autocomplete="off" value="" lay-verify="required" class="layui-input" title="等级名称" />

                    </div>
                </div>


                <div class="layui-form-item">
                    <label class="layui-form-label">权益图标</label>
                    <div class="layui-input-block">
                        <?php echo element('singleimage', name: 'icon', value: $rightsinfo['icon']); ?>

                    </div>
                </div>


                <div class="layui-form-item">
                    <label class="layui-form-label">权益描述</label>
                    <div class="layui-input-block">
                        <textarea class="layui-textarea" name="desc"><?php echo $rightsinfo['desc']; ?></textarea>

                    </div>
                </div>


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
<script type='text/javascript'>
    layui.use(function() {
        var form = layui.form;
        form.on('submit(submit)', function(data) {
            var postdata = data.field;
            delete postdata.icon_file;
            $.ajax({
                url: '/admin/cnf/UserGradeRights/edit?id=<?php echo request()->get('id'); ?>', //请求路径
                type: "POST", //请求方式
                data: postdata, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("编辑成功", function() {
                            window.parent.location.reload();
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