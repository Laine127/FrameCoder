<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding ">
        <div class=" rc-pannel ">
            <div class=" rc-pannel-header rc-pagepadding rc-bold"> <i class="iconfont goback rc-pointer">&#xe62b;</i> 编辑内容模型</div>
            <div class="rc-pannel-body rc-pagepadding">
                <form class="layui-form" action="" id="addform">



                    <div class="layui-form-item">
                        <label class="layui-form-label">模型名称</label>
                        <div class="layui-input-block">
                            <input type="text" name="title" id="title" value="<?php echo $modelinfo['title'] ?>" lay-verify="required" placeholder="请输入模型名称 " autocomplete="off" class="layui-input">
                        </div>
                    </div>

                    <div class="layui-form-item">
                        <label class="layui-form-label">请输入表名</label>
                        <div class="layui-input-block">
                            <div class="layui-input-group" style="width: 100%;">
                                <div class="layui-input-split layui-input-prefix" style="width:100px" id="tablepretitle">
                                    <?php echo getDatabasePrefix() ?>cms_
                                </div>
                                <input type="text" name="tablename" placeholder="输入表名" class="layui-input" value="<?php echo  substr($modelinfo['tablename'],4)  ?>">

                            </div>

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
    <script type='text/javascript'>
        layui.use(function() {

            var $ = layui.$;

            var form = layui.form;

            var layer = layui.layer;

            // 提交事件

            form.on('submit(submit)', function(data) {
                $.ajax({
                    url: '/app/cms/admin/cnf/Model/edit?modelid=<?php echo request()->get('modelid') ?>', //请求路径
                    type: "POST", //请求方式
                    data: data.field, // 默认写法
                    success: function(data) {
                        if (data.code == 0) {
                            toastr_success("编辑成功", function() {
                                window.location.href='/app/cms/admin/cnf/Model/index'
                            });
                        } else {
                            toastr_error(data.message);
                        }
                    },
                    error: function() {

                    },

                });

                return false; // 阻止默认 form 跳转

            });

        });
    </script>