<style>
    .layui-form-label {
        width: 100px;
    }

    .layui-input-block {
        margin-left: 130px;
    }

    .layui-elem-quote {
        padding: 5px;
        margin-bottom: 15px;
        border-left: 5px solid var(--primary-color);
        font-weight: 600;
    }

    .delthumb {
        position: absolute;
        right: 0;
        z-index: 999;
        cursor: pointer;
        display: none;
    }

    .thumb_control {
        display: block;
    }

    .el-input__inner {
        height: 30px !important;
    }

    .layui-form .el-cascader {
        line-height: 30px;
        ;
    }
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding ">
        <div class=" rc-pannel ">
            <div class=" rc-pannel-header rc-pagepadding rc-bold"> <i class="iconfont goback rc-pointer">&#xe62b;</i> 编辑栏目</div>
            <div class="rc-pannel-body rc-pagepadding">
                <form class="layui-form" action="" id="addform">

                    <div class="layui-tab layui-tab-brief">
                        <ul class="layui-tab-title">
                            <li class="layui-this">基础信息</li>
                            <li>扩展信息</li>
                        </ul>

                        <div class="layui-tab-content">
                            <div class="layui-tab-item layui-show">


                                <div class="layui-form-item">
                                    <label class="layui-form-label">选择模型</label>
                                    <div class="layui-input-block">
                                        <select name="mid" autocomplete="off">
                                            <?php
                                            foreach ($models as $model) {
                                            ?>
                                                <option value="<?php echo $model['id'] ?>" <?php echo $cateinfo['mid'] == $model['id'] ? 'selected' : '' ?>><?php echo $model['title'] ?></option>
                                            <?php
                                            } ?>
                                        </select>
                                    </div>
                                </div>
                                <div class="layui-form-item">
                                    <label class="layui-form-label">父级栏目</label>
                                    <div class="layui-input-block">
                                        <input type="text" name="pid" id="pid" autocomplete="off" value="<?php echo $cateinfo['pid'] ?>" lay-verify="required" class="layui-input" title="分类名称" />
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">栏目名称</label>
                                    <div class="layui-input-block">
                                        <input type="text" name="title" id="title" value="<?php echo $cateinfo['title'] ?>" lay-verify="required" placeholder="请输入栏目名称 " autocomplete="off" class="layui-input">
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">栏目英文名</label>
                                    <div class="layui-input-block">
                                        <input type="text" name="entitle" id="entitle" value="<?php echo $cateinfo['entitle'] ?>" placeholder="请输入栏目英文名 " autocomplete="off" class="layui-input">
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">栏目图片</label>
                                    <div class="layui-input-block">
                                        <div class="layui-upload-drag" id="ID-upload-demo-drag" style="position: relative;">

                                            <a style="position: absolute;right:0 ;top:0;font-size:18px;color:#882424; <?php echo $cateinfo['pic'] ? '' : 'display:none' ?>" id="del_pic">
                                                <i class="iconfont">&#xe607;</i>
                                            </a>


                                            <i class="layui-icon layui-icon-upload nouploaded <?php echo $cateinfo['pic'] != '' ? 'layui-hide' : '' ?>"></i>
                                            <div class="nouploaded <?php echo $cateinfo['pic'] != '' ? 'layui-hide' : '' ?>">点击上传，或将文件拖拽到此处</div>
                                            <div id="ID-upload-demo-preview">
                                                <?php
                                                if ($cateinfo['pic']) {

                                                ?>
                                                    <img src="<?php echo $cateinfo['pic'] ?>" style="max-width:100px; max-height:100px" />
                                                    <input type="hidden" value="<?php echo $cateinfo['pic'] ?>" name="pic" />
                                                <?php
                                                }
                                                ?>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">栏目模板</label>
                                    <div class="layui-input-block">
                                        <select name="catetemp">
                                            <?php
                                            foreach ($catetemps as $catetemp) {
                                            ?>
                                                <option value="<?php echo $catetemp ?>" <?php echo $catetemp==$cateinfo['catetemp']?'selected':'' ?>><?php echo $catetemp ?></option>
                                            <?php
                                            }
                                            ?>

                                        </select>
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">内容页模板</label>
                                    <div class="layui-input-block">
                                        <select name="pagetemp">
                                            <?php
                                            foreach ($pagetemps as $pagetemp) {
                                            ?>
                                                <option value="<?php echo $pagetemp ?>" <?php echo $pagetemp==$cateinfo['pagetemp']?'selected':'' ?>><?php echo $pagetemp ?></option>
                                            <?php
                                            }
                                            ?>
                                        </select>
                                    </div>
                                </div>


                            </div>
                            <div class="layui-tab-item">

                                <div class="layui-form-item">
                                    <label class="layui-form-label">关键词</label>
                                    <div class="layui-input-block">
                                        <input type="text" name="keyword" value="<?php echo $cateinfo['keyword'] ?>" placeholder="请输入关键词 " autocomplete="off" class="layui-input">
                                    </div>
                                </div>
                                <div class="layui-form-item">
                                    <label class="layui-form-label">描述</label>
                                    <div class="layui-input-block">
                                        <textarea class="layui-textarea" name="desc"><?php echo $cateinfo['desc'] ?></textarea>
                                    </div>
                                </div>
                                <div class="layui-form-item">
                                    <label class="layui-form-label">栏目内容</label>
                                    <div class="layui-input-block">
                                        <?php
                                        echo element('ueditor', name: 'content', value: $cateinfo['content']);
                                        ?>
                                    </div>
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
    <script src="/static/admin/lib/layui/modules/cascader/cascader.js"></script>
    <link href="/static/admin/lib/layui/modules/cascader/cascader.css" rel="stylesheet">
    <script type='text/javascript'>
        layui.use(function() {

            var form = layui.form;
            var upload = layui.upload;

            var layCascader = layui.layCascader;
            var el_cascaderdata = '<?php echo $cates ?>';
            var el_cascaderdata_obj = eval("(" + el_cascaderdata + ")");

            var el_cascader_ = layCascader({
                elem: '#pid',
                value: <?php echo $cateinfo['pid'] ?>,
                filterable: true,
                options: el_cascaderdata_obj,
                clearable: true,
                props: {
                    value: 'id',
                    label: 'title',
                    checkStrictly: true,
                }
            });


            /**上传图片开始 */

            var defimg = 'data:image/png;base64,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';

            //pic 上传
            upload.render({
                elem: '#ID-upload-demo-drag',
                url: '/app/cms/admin/Cate/edit?submit_type=uploadimg',
                done: function(res) {
                    $('.nouploaded').hide();
                    $('#ID-upload-demo-preview').html(`
                        <img src="` + res.data.path + `" style="max-width:100px; max-height:100px" />
                        <input type="hidden" value="` + res.data.path + `"  name="pic" />
                    `);

                    $('#del_pic').show();

                }
            });

            //删除pic
            $('#del_pic').click(function(event) {
                event.stopPropagation()
                $('.nouploaded').show();
                $(this).hide();
                $('#ID-upload-demo-preview').html('');
            });

            /**上传图片结束 */


            form.on('submit(submit)', function(data) {

                var postdata = data.field;
                delete postdata['file'];

                $.ajax({
                    url: '/app/cms/admin/Cate/edit?id=<?php echo request()->get('id') ?>', //请求路径
                    type: "POST", //请求方式
                    data: postdata, // 默认写法
                    success: function(data) {
                        if (data.code == 0) {
                            toastr_success("编辑成功", function() {
                                window.location.href = '/app/cms/admin/Cate/index';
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