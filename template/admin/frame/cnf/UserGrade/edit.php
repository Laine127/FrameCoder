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
                <i class="iconfont goback rc-pointer">&#xe62b;</i> 编辑会员等级
            </div>
            <div class="rc-pannel-body  rc-pagepadding">


                <div class="layui-form-item">
                    <label class="layui-form-label">等级名称</label>
                    <div class="layui-input-block">
                        <input type="text" name="title" autocomplete="off" value="<?php echo $gradeinfo['title']; ?>" lay-verify="required" class="layui-input" title="等级名称" />

                    </div>
                </div>



                <div class="layui-form-item">
                    <label class="layui-form-label">等级图标</label>
                    <div class="layui-input-block">
                        <?php
                        echo element('singleimage', name: 'icon', value: $gradeinfo['icon']);
                        ?>
                    </div>
                </div>

                <?php
                if ($billing['type'] == 1) {
                ?>
                    <div class="layui-form-item">
                        <label class="layui-form-label">所需积分</label>
                        <div class="layui-input-block">
                            <input type="text" name="points" autocomplete="off" value="<?php echo $gradeinfo['points']; ?>" lay-verify="required" class="layui-input" title="所需积分" />
                        </div>
                    </div>
                <?php
                } else {
                ?>
                    <div class="layui-form-item">
                        <label class="layui-form-label">包年包月</label>
                        <div class="layui-input-block">
                            <table class="layui-table" id="sort">
                                <colgroup>
                                    <col width="100">
                                    <col>
                                    <col>
                                    <col>
                                    <col>
                                    <col width="100">
                                </colgroup>
                                <thead>
                                    <tr>
                                        <th>时长</th>
                                        <th>原价</th>
                                        <th>折扣价</th>
                                        <th>新人价</th>
                                        <th>连续续费价</th>
                                        <th>是否启用</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            包周
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[week][original]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[week][discount]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[week][newcomer]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[week][renew]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <input type="checkbox" name="price[week][enable]" title="启用|禁用" lay-skin="switch" checked autocomplete="off" value="1">
                                        </td>
                                    </tr>

                                    <tr>
                                        <td>
                                            包月
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[month][original]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[month][discount]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[month][newcomer]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[month][renew]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>

                                        <td>
                                            <input type="checkbox" name="price[month][enable]" title="启用|禁用" lay-skin="switch" checked autocomplete="off" value="1">
                                        </td>
                                    </tr>



                                    <tr>
                                        <td>
                                            包季
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[quarter][original]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[quarter][discount]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[quarter][newcomer]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[quarter][renew]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <input type="checkbox" name="price[quarter][enable]" title="启用|禁用" lay-skin="switch" checked autocomplete="off" value="1">
                                        </td>
                                    </tr>



                                    <tr>
                                        <td>
                                            包年
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[year][original]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[year][discount]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[year][newcomer]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <div class="layui-input-group">
                                                <input type="text" placeholder="" class="layui-input" name="price[year][renew]">
                                                <div class="layui-input-split layui-input-suffix">
                                                    元
                                                </div>

                                            </div>
                                        </td>
                                        <td>
                                            <input type="checkbox" name="price[year][enable]" title="启用|禁用" lay-skin="switch" checked autocomplete="off" value="1">
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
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
                url: '/admin/cnf/UserGrade/edit?id=<?php echo request()->get('id') ?>', //请求路径
                type: "POST", //请求方式
                data: postdata, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("编辑成功", function() {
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