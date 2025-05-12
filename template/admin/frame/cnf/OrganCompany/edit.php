<?php

use app\enum\OrganizationType;
?>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <form class="layui-form" action="">
            <div class=" rc-pannel layui-form">
                <div class=" rc-pannel-header rc-pagepadding rc-bold">
                    <i class="iconfont goback rc-pointer">&#xe62b;</i> 编辑单位部门
                </div>

                <div class="rc-pannel-body rc-pagepadding">

                    <div class="layui-form-item">
                        <label class="layui-form-label">上级机构</label>
                        <div class="layui-input-block">
                            <?php echo element('organcascader', name: 'pid', value: $info['pid']) ?>
                        </div>
                    </div>


                    <div class="layui-form-item">
                        <label class="layui-form-label">机构名</label>
                        <div class="layui-input-block">
                            <input type="text" name="title" id="title" lay-verify="required" class="layui-input" title="机构名" value="<?php echo $info['title'] ?>">
                        </div>
                    </div>

                    <div class="layui-form-item">
                        <label class="layui-form-label">机构类型</label>
                        <div class="layui-input-block">
                            <input type="radio" name="type" lay-verify="required" <?php echo $info['type'] ==  OrganizationType::TYPE_COMPANY->value ? 'checked' : '' ?> value="<?php echo OrganizationType::TYPE_COMPANY->value ?>" class="layui-input" title="单位">
                            <input type="radio" name="type" lay-verify="required" <?php echo $info['type'] ==  OrganizationType::TYPE_DEPARTMENT->value ? 'checked' : '' ?> value="<?php echo OrganizationType::TYPE_DEPARTMENT->value ?>" class="layui-input" title="部门">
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
        </form>
    </div>
</div>
<script>
    layui.use(function() {

        var form = layui.form;
        form.on('submit(submit)', function(data) {



            $.ajax({
                url: '/admin/cnf/OrganCompany/edit?id=<?php echo request()->get('id'); ?>', //请求路径
                type: "POST", //请求方式
                data: data.field, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("编辑成功", function() {
                            window.location.href = '/admin/cnf/OrganCompany/index';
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