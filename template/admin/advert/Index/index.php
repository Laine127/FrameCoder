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

        <div class="rc-pannel rc-searchbox">
            <form class="layui-form " method="get">
                <div class="rc-flex-vertical-center rc-searchbox">
                    <div class="layui-inline ">
                        <label class="layui-form-label">广告位</label>
                        <div class="layui-input-inline ">
                            <input type="text" id="title" placeholder="" value="<?php echo request()->get('title', ''); ?>" autocomplete="off" class="layui-input">
                        </div>
                    </div>



                    <div class="layui-inline">
                        <div class="layui-form-label">
                            <button type="button" id="search" class="layui-btn layui-btn-sm layui-btn-primary"><i class="iconfont">&#xeafe;</i> 搜索</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>


        <div class=" rc-pannel layui-form  rc-margin-top-default">

            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">

                    </div>
                    <div>
                        <a href="/app/advert/admin/Position/add" class="layui-btn layui-btn-primary layui-btn-sm"><i class="iconfont">&#xe60e;</i> 添加广告位</a>

                    </div>
                </div>


            </div>
            <div class="rc-pannel-body  rc-pagepadding" id="positions">

                <table class="layui-hide"></table>

            </div>



        </div>

    </div>
</div>

<script type="text/html" id="op-tools">
    <div class="rc-opbar">

        <a class="info" lay-event="advlist"><i class="iconfont icon-guanggaoguanli"></i> 广告</a>

        <a class="info" lay-event="edit"><i class="iconfont">&#xe606;</i> 编辑</a>
        <a class="error delete" lay-event="delete"><i class="iconfont">&#xe607;</i> 删除 </a>



    </div>
</script>


<script>
    layui.use(function() {

        var treeTable = layui.treeTable;
        var form = layui.form;


        var inst = treeTable.render({
            elem: '#positions',
            treeColIndex: 1,
            url: '/app/advert/admin/Index/index?type=selposition', // 此处为静态模拟数据，实际使用时需换成真实接口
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
                        title: '广告位',
                        fixed: 'left',
                        templet: function(d) {
                            return '<span class="positiontitle">' + d.title + '</span>';
                        }
                    },
                    {
                        fixed: "right",
                        title: "操作",
                        width: 280,
                        align: "center",
                        toolbar: "#op-tools"
                    }

                ]
            ],

            page: false,


        });

        treeTable.on('tool(' + inst.config.id + ')', function(obj) {

            var layEvent = obj.event; // 获得 lay-event 对应的值
            if (layEvent === "advlist") {
                window.location.href = '/app/advert/admin/AdvertList/index?positionid=' + obj.data.id;

            }
            if (layEvent === 'edit') {
                window.location.href = '/app/advert/admin/Position/edit?id=' + obj.data.id;
            }
            if (layEvent === "delete") {
                layer.confirm('删除会连同子级和广告一同删除，确定要删除么？', {
                    icon: 3
                }, function() {
                    $.ajax({
                        url: '/app/advert/admin/Position/delete?id=' + obj.data.id, //请求路径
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


        $('#search').click(function() {
            $(".positiontitle").parent().parent().removeClass('layui-bg-blue');
            var title = $('#title').val().trim();
            if (title == '') {
                return;
            }
            $(".positiontitle").filter(function() {

                $(this).text().trim().toUpperCase().indexOf(title) > -1 ?
                    $(this).parent().parent().addClass('layui-bg-blue') : ''

            });
        });

        form.on('submit(submit)', function(data) {
            var fielddata = data.field;
            delete fielddata['logo_file'];
            $.ajax({
                url: '/admin/Site/basicinfo', //请求路径
                type: "POST", //请求方式
                data: data.field, // 默认写法
                success: function(data) {
                    if (data.code == 0) {
                        toastr_success("设置成功");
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