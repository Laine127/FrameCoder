<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding">
        <div class=" rc-pannel " style="min-height: calc( 100vh - 90px);">
            <div class="rc-pannel-body layui-form">
                <div class="rc-flex ">
                    <div style="width: 300px;border-right:1px solid #ccc;height:calc( 100vh - 120px) " class="rc-pagepadding">
                        <div id="ID-tree-demo-showCheckbox"></div>
                    </div>
                    <div class="rc-flex1">

                        <div class="layui-tab layui-tab-brief">

                            <ul class="layui-tab-title">

                                <li class="layui-this">会员 </li>
                                <li>管理员 <i class="layui-icon layui-icon-question rc-tips rc-pointer" message="只包含本站点下的管理员"></i></li>

                            </ul>

                            <div class="layui-tab-content">

                                <div class="layui-tab-item layui-show">内容-1


                                </div>
                                <div class="layui-tab-item">内容-2</div>
                            </div>

                        </div>

                    </div>
                </div>
            </div>
        </div>

    </div>
</div>

<script>
    /* layui.config({
        base: '/static/admin/lib/layui/modules/' // 配置 Layui 第三方扩展模块存放的基础目录
    }).extend({

        rctree: 'rctree', // 定义模块名和模块文件路径，继承 layui.config 的 base 路径

    });
*/
    layui.use(function() {

        var tree = layui.tree;
        var layer = layui.layer;

        <?php
        if ($siteinfo['orgid'] && $siteinfo['orgid'] != 0) {
        ?>
            var tree_data = '<?php echo $orgs ?>';
            var tree_data_obj = eval("(" + tree_data + ")");
            // 渲染
            tree.render({
                elem: '#ID-tree-demo-showCheckbox',
                id: 'test',
                data: tree_data_obj,
                showCheckbox: false,
                edit: ['add', 'update', 'del'] // 开启节点的右侧操作图标
                    ,
                operate: function(obj) {
                    var type = obj.type; // 得到操作类型：add、edit、del
                    var data = obj.data; // 得到当前节点的数据
                    var elem = obj.elem; // 得到当前节点元素


                    console.log(type);
                    // Ajax 操作

                    var id = data.id; // 得到节点索引
                    if (type === 'add') { // 增加节点

                        //返回 key 值

                        layer.open({
                            type: 2, // page 层类型
                            area: ['800px', '330px'],
                            title: '添加组织架构',
                            shade: 0.6, // 遮罩透明度
                            shadeClose: true, // 点击遮罩区域，关闭弹层
                            maxmin: true, // 允许全屏最小化
                            anim: 0, // 0-6 的动画形式，-1 不开启
                            content: '/admin/cnf/Organ/add'
                        });


                        return false;

                    } else if (type === 'update') { // 修改节点
                        return false;

                        console.log(elem.find('.layui-tree-txt').html()); // 得到修改后的内容

                    } else if (type === 'del') { // 删除节点

                        // …

                    };

                }
            });


        <?php
        }
        ?>


    });
</script>