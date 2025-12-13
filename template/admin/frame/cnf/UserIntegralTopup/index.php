<?php

use app\enum\LogRegType;
?>
<style>
    .layui-form-label {
        width: 120px;
    }

    .layui-input-block {
        margin-left: 150px;
    }
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class=" rc-pannel ">
            <div class=" rc-pannel-header rc-pagepadding rc-bold">
                积分充值策略
            </div>

            <div class="rc-pannel-body layui-form rc-pagepadding">


                <form class="layui-form" action="">

                    <div class="layui-form-item">
                        <label class="layui-form-label">启用积分充值 </label>
                        <div class="layui-input-block">
                            <input type="radio" autocomplete="off" checked name="open" <?php echo isset($config['open']) && $config['open'] == 1 ? 'checked' : '' ?> lay-verify="required" value="1" class="layui-input" title="开放" lay-filter="required">
                            <input type="radio" autocomplete="off" name="open" <?php echo isset($config['open']) && $config['open'] == -1 ? 'checked' : '' ?> lay-verify="required" value="0" class="layui-input" title="关闭" lay-filter="required">
                        </div>


                    </div>



                    <div class="layui-form-item">

                        <div class="layui-inline">

                            <label class="layui-form-label">充值比例</label>

                            <div class="layui-input-inline layui-input-wrap">

                                <input type="text" class="layui-input" value="<?php echo isset($config['fee']) ? $config['fee'] : '1' ?>" lay-verify="required|number" autocomplete="off" name="fee">

                            </div>
                            <div class="layui-form-mid layui-text-em"> 元 <span style="color: var(--primary-color);">兑换</span> </div>

                            <div class="layui-input-inline layui-input-wrap">

                                <input type="text" class="layui-input" value="<?php echo isset($config['integral']) ? $config['integral'] : '10' ?>" lay-verify="required|number" autocomplete="off" name="integral">

                            </div>
                            <div class="layui-form-mid layui-text-em"> 积分</div>
                        </div>
                    </div>




                    <div class="layui-form-item rc-margin-bottom0">
                        <div class="layui-input-block">
                            <button type="button" class="layui-btn layui-btn-primary layui-btn-sm" lay-submit lay-filter="submit">提交</button>
                            <button type="reset" class="layui-btn layui-btn-sm">重置</button>
                        </div>
                    </div>
                </form>

            </div>
        </div>
    </div>
</div>
<script>
    layui.use(function() {
        var form = layui.form;

        form.on('submit(submit)', function(data) {
            $.ajax({
                url: '/admin/cnf/UserIntegralTopup/index', //请求路径
                type: "POST", //请求方式
                data: data.field, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("设置成功", function() {});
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