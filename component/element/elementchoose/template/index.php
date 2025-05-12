<style>
    .el-scrollbar__wrap {
        margin-bottom: 0 !important;
    }
</style>
<script src="/component/element/elementchoose/public/static/js/cascader.js"></script>
<div class="">
    <div class="" style="padding-bottom: 10px;">
        <div style="font-weight: 600;margin-bottom:15px">选择元素</div>
        <div>
            <input type="text" id="<?php echo $id ?? $name ?>" name="<?php echo $name ?>" lay-verify="required" autocomplete="off" class="layui-input" submit_before="getdata_<?php echo $name ?>">

        </div>
    </div>

    <div class="" id="sourcediv" style="display: none;">
        <div style="font-weight: 600;margin-bottom:15px;margin-top:15px">数据源</div>
        <div>
            <div class="layui-row layui-col-space5" id="datadicbox" style="margin-bottom: 15px;">


                <div class="layui-tab layui-tab-brief" lay-filter="sourcetab">

                    <ul class="layui-tab-title">
                        <li class="layui-this" lay-id="zd">从数据字典中选择</li>
                        <li lay-id="tb" style="display: none;">从表中选择</li>
                    </ul>

                    <div class="layui-tab-content">

                        <div class="layui-tab-item layui-show">

                            <?php
                            foreach ($dicts as $key => $dict) {
                            ?>
                                <div class="layui-col-md3">
                                    <div class="">
                                        <input class="check" lay-filter="filter_<?php echo $name; ?>" name="<?php echo $name ?>_source" type="radio" value="<?php echo $dict['id'] ?>" title="<?php echo $dict['title'] ?>" />
                                    </div>
                                </div>
                            <?php
                            }
                            ?>

                        </div>

                        <div class="layui-tab-item">
                            <div class="layui-form">
                                <div class="layui-form-item">
                                    <label class="layui-form-label">选择表</label>
                                    <div class="layui-input-block">
                                        <select lay-filter="table-filter" id="tablename" autocomplete="off">

                                            <?php foreach ($tables as $key => $table) {
                                            ?>
                                                <option value="<?php echo $table['name'] ?>"><?php echo $table['name'] ?>[<?php echo $table['comment'] ?>]</option>
                                            <?php
                                            } ?>
                                        </select>
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">实际值</label>
                                    <div class="layui-input-block">
                                        <select id="realval" lay-filter="realval-filter">
                                        </select>
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">显示值</label>
                                    <div class="layui-input-block">
                                        <select id="displayval" lay-filter="displayval-filter">
                                        </select>
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">区分站点
                                        <i class="layui-icon layui-icon-question rc-tips rc-pointer" message="选择后会仅显示当前站点的相关信息" style=" color: #7D8388;"></i>
                                    </label>
                                    <div class="layui-input-block">
                                        <input type="checkbox" lay-filter="dissite-filter" title="是" id="dissite" value="1" />
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>






                </div>
            </div>
        </div>
    </div>
    <!-- 元素title -->
    <input type="hidden" id="<?php echo $name ?>_title" name="<?php echo $name ?>_title" />
    <!-- 元素name -->
    <input type="hidden" id="<?php echo $name ?>_ident" name="<?php echo $name ?>_ident" />
    <!-- 元素多态值 -->
    <input type="hidden" id="<?php echo $name ?>_polymorphic" name="<?php echo $name ?>_polymorphic" />

    <!-- 数据源ID和 -->
    <input type="hidden" id="<?php echo $name ?>_sourcetype" name="<?php echo $name ?>_sourcetype" value="0" />
    <input type="hidden" id="<?php echo $name ?>_source" name="<?php echo $name ?>_source" value="" />
    <input type="hidden" id="<?php echo $name ?>_source_title" name="<?php echo $name ?>_source_title" value="" />
</div>


<script>
    layui.use(function() {
        var form = layui.form;
        var element = layui.element;
        var layCascader = layui.layCascader;
        var el_cascaderdata_<?php echo $name ?> = '<?php echo $elements ?>';
        var el_cascaderdata_<?php echo $name ?>_obj = eval("(" + el_cascaderdata_<?php echo $name ?> + ")");
        var layCascader_<?php echo $name ?> = layui.layCascader;
        var el_cascader_<?php echo $name ?> = layCascader({
            elem: '#<?php echo $id ?? $name ?>',
            filterable: true,
            options: el_cascaderdata_<?php echo $name ?>_obj,
            props: {
                strictMode: true,
                value: 'id',
                label: 'title',
                checkStrictly: true,
            }
        });

        el_cascader_<?php echo $name ?>.changeEvent(function(value, node) {

            if (node.parentNode != null) {
                $('#<?php echo $name ?>_title').val(node.parentNode.data.title + ' / ' + node.data.title);
                $('#<?php echo $name ?>_ident').val(node.parentNode.data.ident);
                $('#<?php echo $name ?>_polymorphic').val(node.data.id.split('_')[1]);
            } else {
                $('#<?php echo $name ?>_title').val(node.data.title);
                $('#<?php echo $name ?>_ident').val(node.data.ident);
                $('#<?php echo $name ?>_polymorphic').val('');
            }
            if (node.data.source != 0) {

                element.tabChange('sourcetab', 'zd');



                $('#<?php echo $name ?>_sourcetype').val(1);
                $(".check").each(function(index, el) {
                    el.checked = false;
                })
                form.render('radio');
                $('#sourcediv').show();
            } else {
                $('#<?php echo $name ?>_sourcetype').val(0);
                $('#<?php echo $name ?>_source').val(0);
                $('#<?php echo $name ?>_source_title').val('');
                $('#sourcediv').hide();
            }
        });


        // tab 切换事件
        var tabindex = 0;
        element.on('tab(sourcetab)', function(data) {

            $('#<?php echo $name ?>_sourcetype').val(data.index + 1);
            $('#<?php echo $name ?>_source').val('');
            $('#<?php echo $name ?>_source_title').val('');

            tabindex = data.index; // 得到当前 tab 项的所在下标
            if (tabindex == 1) {
                setTableSource();
            }

        });

        getColumn($('#tablename').val());
        // select 事件
        form.on('select(table-filter)', function(data) {
            var tablename = data.value; // 获得被选中的值
            getColumn(tablename);
        });

        form.on('select(realval-filter)', function(data) {
            setTableSource();
        });

        form.on('select(displayval-filter)', function(data) {

            setTableSource();
        });

        form.on('radio(filter_<?php echo $name ?>)', function(data) {
            var elem = data.elem; // 获得 radio 原始 DOM 对象
            var value = elem.value; // 获得 radio 值
            $('#<?php echo $name ?>_source').val(value);
            $('#<?php echo $name ?>_source_title').val($(elem).attr('title'));
        });


        function getColumn(tablename) {
            $.ajax({
                url: '/element/elementchoose/Index/getColumns?token=<?php echo element_safe_token('ueconfig'); ?>', //请求路径
                type: "POST", //请求方式
                data: {
                    tablename: tablename
                }, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        var options = '';
                        $.each(data.data, function(i, v) {
                            options += '<option value="' + v.name + '">' + v.name + '[' + v.comment + ']</option>'
                        })
                        $('#realval').html(options);
                        $('#displayval').html(options);
                        form.render();
                        setTableSource();
                    } else {
                        toastr_error(data.message);
                    }
                },
                error: function() {

                },

            });
        }

        //勾选站点区分
        form.on('checkbox(dissite-filter)', function(data) {
            setTableSource();
        });



        //设置表的数据源
        function setTableSource() {
            var tablename = $('#tablename').val();
            tablename = tablename.substr(3);
            var source = tablename + '|' + $('#realval').val() + '|' + $('#displayval').val();
            var source_title = '表：' + $('#tablename').val() + '|' + '实际字段：' + $('#realval').val() + '|' + '显示字段：' + $('#displayval').val();
            if ($('#dissite').is(':checked')) {
                source += '|1';
            } else {
                source += '|0';
            }
            $('#<?php echo $name ?>_sourcetype').val(1);
            $('#<?php echo $name ?>_source').val(source);
            $('#<?php echo $name ?>_source_title').val(source_title);

        }


    });
</script>