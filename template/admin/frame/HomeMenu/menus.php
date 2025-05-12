<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">


        <div class=" rc-pannel ">
            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">
                        <select lay-filter="choosecate" autocomplete="off">
                            <?php

                            foreach ($cates as $cate) {
                            ?> <option value="<?php echo $cate['id'] ?>" <?php echo request()->get('cid', 0) == $cate['id'] ? 'selected' : '' ?>>
                                    <?php echo $cate['title'] ?>
                                </option>
                            <?php
                            }
                            ?>

                        </select>
                    </div>
                    <div>
                        <?php
                        if ($cates) {
                        ?>
                            <a href="/admin/HomeMenu/addmenu?cid=<?php echo request()->get('cid',  $cates[0]['id']); ?>" class="layui-btn layui-btn-primary layui-btn-sm"><i class="iconfont">&#xe60e;</i> 添加导航</a>
                        <?php
                        } else {
                        ?>
                            <a href="JavaScript:;" message="请先添加导航分类" class=" rc-tips layui-btn layui-btn-primary layui-btn-sm"><i class="iconfont">&#xe60e;</i> 添加导航</a>
                        <?php
                        }
                        ?>


                    </div>
                </div>
            </div>

            <input type="hidden" id="cid" value="<?php echo request()->get('cid', $cates ? $cates[0]['id'] : 0) ?>" />

            <div class="rc-pannel-body layui-form rc-pagepadding">

                <table class="layui-hide" id="menus"></table>



            </div>
        </div>
    </div>
</div>

<script type="text/html" id="op-tools">
    <div class="rc-opbar">

        <a class="info" lay-event="edit"><i class="iconfont">&#xe606;</i> 编辑</a>
        <a class="error delete" lay-event="delete"><i class="iconfont">&#xe607;</i> 删除 </a>



    </div>
</script>


<script type="text/html" id="sorttpl">
    <input type="text" class="layui-input menusort" menuid="{{=d.id}}" style="width: 100px;" value="{{= d.sort }}" />
</script>

<script>
    layui.use(function() {
        var layer = layui.layer;
        var form = layui.form;
        var treeTable = layui.treeTable;

        form.on('select(choosecate)', function(data) {
            var value = data.value; // 获得被选中的值
            window.location.href = '/admin/HomeMenu/menus?cid=' + value;

        });



        var inst = treeTable.render({
            elem: '#menus',
            treeColIndex: 1,
            url: '/admin/HomeMenu/menus?type=selmenus&cid=' + $('#cid').val(), // 此处为静态模拟数据，实际使用时需换成真实接口
            tree: {
                view: {
                    expandAllDefault: true,
                    iconLeaf: '<i class="layui-icon layui-icon-file"></i>'
                },
                customName: {
                    name: 'title'
                }
            },
            cols: [
                [{
                        field: 'title',
                        title: '导航名',
                        width: 280,
                        fixed: 'left'
                    },

                    {
                        field: 'url',
                        title: '跳转地址',
                    },
                    {
                        field: 'sort',
                        title: '排序',
                        templet: '#sorttpl'
                    },
                    {
                        field: 'target',
                        title: '打开方式',
                        templet: function(d) {

                            if (d.target === '_blank') {
                                return '<span style="color: blue">新窗口</span>';

                            } else {

                                return '<span >本窗口</span>';

                            }
                        },
                        width: 120,
                    },

                    {
                        fixed: "right",
                        title: "操作",
                        width: 190,
                        align: "center",
                        toolbar: "#op-tools"
                    }

                ]
            ],

            page: false,


        });

        treeTable.on('tool(' + inst.config.id + ')', function(obj) {

            var layEvent = obj.event; // 获得 lay-event 对应的值
            if (layEvent === "edit") {
                window.location.href = '/admin/HomeMenu/editemenu?id=' + obj.data.id;

            }
            if (layEvent === "delete") {
                layer.confirm('删除会连同子级一同删除，确定要删除么？', {
                    icon: 3
                }, function() {
                    $.ajax({
                        url: '/admin/HomeMenu/delmenu?id=' + obj.data.id, //请求路径
                        type: "POST", //请求方式
                        success: function(data) {
                            if (data.code == 0) {
                                window.location.reload();
                            } else {
                                toastr_error(data.message);
                            }
                            layer.closeAll();
                        },
                        error: function() {
                            layer.closeAll();
                        },

                    });


                }, function() {



                });

            }
        })


        $('body').on('blur', '.menusort', function() {
            var id = $(this).attr('menuid');
            var sort = $(this).val();

            $.ajax({
                url: '/admin/HomeMenu/sort', //请求路径
                type: "POST", //请求方式
                data: {
                    id: id,
                    sort: sort
                }, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("排序成功");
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