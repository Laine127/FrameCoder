<style>
    .layui-form-label {
        width: 100px;
    }

    .layui-input-block {
        margin-left: 130px;
    }

    .el-input__inner,
    .el-cascader {
        line-height: 30px !important;
        height: 30px !important;

    }
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding ">
        <div class=" rc-pannel layui-form">
            <div class=" rc-pannel-header rc-pagepadding rc-bold">
                <i class="iconfont goback rc-pointer">&#xe62b;</i> 添加广告位
            </div>
            <div class="rc-pannel-body  rc-pagepadding">

                <div class="layui-form-item">
                    <label class="layui-form-label">选择父级</label>
                    <div class="layui-input-block">
                        <input type="text" name="pid" id="pid" autocomplete="off" value="0" class="layui-input" title="" />

                    </div>
                </div>

                <div class="layui-form-item">
                    <label class="layui-form-label">广告位名</label>
                    <div class="layui-input-block">
                        <input type="text" name="title" autocomplete="off" value="<?php echo $info['title'] ?>" lay-verify="required" class="layui-input" title="用户" />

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
<script src="/static/admin/lib/layui/modules/cascader/cascader.js"></script>
<script>
    layui.use(function() {

        var form = layui.form;

        var layCascader = layui.layCascader;
        var cascaderdata = '<?php echo $positions ?>';
        var cascaderdata_obj = $.parseJSON(cascaderdata);

        var layCascader = layui.layCascader;
        var menuCascader = layCascader({
            elem: '#pid',
            filterable: true,
            options: cascaderdata_obj,
            clearable: true,
            value: <?php echo $info['pid'] ?>,
            props: {
                value: 'id',
                label: 'title',
                checkStrictly: true
            }

        });

        form.on('submit(submit)', function(data) {

            var postdata = data.field;

            $.ajax({
                url: '/app/advert/admin/Position/edit?id=<?php echo request()->get('id') ?>', //请求路径
                type: "POST", //请求方式
                data: postdata, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("编辑成功", function() {
                            window.location.href = '/app/advert/admin/Index/index';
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