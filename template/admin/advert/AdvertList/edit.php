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

            <div class="rc-pannel-body  rc-pagepadding">


                <div class="layui-form-item">
                    <label class="layui-form-label">类型</label>
                    <div class="layui-input-block">
                        <input type="radio" name="type" autocomplete="off" value="1" title="文字" <?php echo $adv['type'] == 1 ? 'checked' : '' ?> lay-filter="type" />
                        <input type="radio" name="type" autocomplete="off" value="2" title="图文" <?php echo $adv['type'] == 2 ? 'checked' : '' ?> lay-filter="type" />
                        <input type="radio" name="type" autocomplete="off" value="3" title="视频" <?php echo $adv['type'] == 3 ? 'checked' : '' ?> lay-filter="type" />
                        <input type="radio" name="type" autocomplete="off" value="4" title="自定义" <?php echo $adv['type'] == 4 ? 'checked' : '' ?> lay-filter="type" />
                    </div>
                </div>

                <div class="layui-form-item" id="titlediv">
                    <label class="layui-form-label">标题</label>
                    <div class="layui-input-block">
                        <input type="text" name="title" autocomplete="off" value="<?php echo $adv['title'] ?>" lay-verify="required" class="layui-input" />

                    </div>
                </div>

                <div class="layui-form-item" id="contentdiv">
                    <label class="layui-form-label">内容</label>
                    <div class="layui-input-block">
                        <textarea class="layui-textarea" name="content"><?php echo $adv['content'] ?></textarea>
                    </div>
                </div>

                <div class="layui-form-item" id="imgdiv">
                    <label class="layui-form-label">图片</label>
                    <div class="layui-input-block">
                        <?php
                        echo element('singleimage', name: 'pic', value: $adv['pic']);
                        ?>

                    </div>
                </div>

                <div class="layui-form-item" style="display: none;" id="videodiv">
                    <label class="layui-form-label">视频</label>
                    <div class="layui-input-block">
                        <?php
                        echo element('singlefile', name: 'video', value: $adv['video']);
                        ?>

                    </div>
                </div>

                <div class="layui-form-item">
                    <label class="layui-form-label">链接地址</label>
                    <div class="layui-input-block">
                        <input type="text" name="link" autocomplete="off" value="<?php echo $adv['link'] ?>" lay-verify="required" class="layui-input" title="用户" />

                    </div>
                </div>

                <div class="layui-form-item">
                    <label class="layui-form-label">投放时间</label>
                    <div class="layui-inline" id="ID-laydate-rangeLinked">

                        <div class="layui-input-inline">

                            <input type="text" autocomplete="off" name="starttime" value="<?php echo date('Y-m-d', $adv['starttime']) ?>" id="ID-laydate-start-date-1" class="layui-input" placeholder="开始日期">

                        </div>

                        <div class="layui-form-mid">-</div>

                        <div class="layui-input-inline">

                            <input type="text" autocomplete="off" name="endtime" id="ID-laydate-end-date-1" value="<?php echo date('Y-m-d', $adv['endtime']) ?>" class="layui-input" placeholder="结束日期">

                        </div>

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
<script>
    layui.use(function() {

        var form = layui.form;

        var laydate = layui.laydate;

        // 日期范围 - 左右面板联动选择模式
        laydate.render({
            elem: '#ID-laydate-rangeLinked',
            range: ['#ID-laydate-start-date-1', '#ID-laydate-end-date-1'],
            rangeLinked: true // 开启日期范围选择时的区间联动标注模式 ---  2.8+ 新增

        });


        function changetype(value) {
            $('#imgdiv').hide();
            $('#videodiv').hide();
            $('#titlediv').hide();
            switch (parseInt(value)) {
                case 1:
                    $('#titlediv').show();
                    break;
                case 2:
                    $('#titlediv').show();
                    $('#imgdiv').show();
                    break;
                case 3:
                    $('#titlediv').show();
                    $('#videodiv').show();
                    uploader_video.refresh();
                    break;
                case 4:

                    break;
            }
        }

        form.on('radio(type)', function(data) {

            var elem = data.elem; // 获得 radio 原始 DOM 对象
            var checked = elem.checked; // 获得 radio 选中状态
            var value = elem.value; // 获得 radio 值
            var othis = data.othis; // 获得 radio 元素被替换后的 jQuery 对象
            changetype(value);


        });

        changetype('<?php echo $adv['type'] ?>');



        form.on('submit(submit)', function(data) {

            var postdata = data.field;
            delete postdata['pic_file'];
            delete postdata['file'];
            $.ajax({
                url: '/app/advert/admin/AdvertList/edit?id=<?php echo request()->get('id') ?>', //请求路径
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