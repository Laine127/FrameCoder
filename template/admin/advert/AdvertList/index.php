<style>
    .layui-form-label {
        width: 100px;
    }

    .layui-input-block {
        margin-left: 130px;
    }

    .reviewimg,
    .reviewvideo {
        cursor: pointer;
    }
</style>
<div class="rightcontent rc-bg-grey">
    <div class="rc-pagepadding ">




        <div class=" rc-pannel layui-form  rc-margin-top-default">

            <div class=" rc-pannel-header">
                <div class="rc-flex layui-form toolbar rc-flex-justify-between">
                    <div class=" rc-flex rc-flex-vertical-center ">
                        <div class="layui-btn-group">

                            <a href="/app/advert/admin/AdvertList/index?positionid=<?php echo request()->get('positionid') ?>" class="layui-btn layui-btn-sm <?php echo request()->get('expired', '') == '' ? 'layui-btn-primary' : '' ?>">全部</a>

                            <a href="/app/advert/admin/AdvertList/index?positionid=<?php echo request()->get('positionid') ?>&expired=0" class="layui-btn layui-btn-sm <?php echo  is_numeric(request()->get('expired')) && request()->get('expired') == 0 ? 'layui-btn-primary' : '' ?>">未生效</a>

                            <a href="/app/advert/admin/AdvertList/index?positionid=<?php echo request()->get('positionid') ?>&expired=1" class="layui-btn  layui-btn-sm <?php echo  request()->get('expired') == 1 ? 'layui-btn-primary' : '' ?>">正常</a>

                            <a href="/app/advert/admin/AdvertList/index?positionid=<?php echo request()->get('positionid') ?>&expired=-1" class="layui-btn  layui-btn-sm <?php echo  request()->get('expired') == -1 ? 'layui-btn-primary' : '' ?>">已过期</a>
                    
                        </div>
                        <span style="margin-left: 20px;">当前广告位：<a href="javascript:;" class="primary "><?php echo $position['title'];?></a></span>
                    </div>
                    <div>
                        <a id="add" link="/app/advert/admin/AdvertList/add?positionid=<?php echo request()->get('positionid') ?>" class="layui-btn layui-btn-primary layui-btn-sm"><i class="iconfont">&#xe60e;</i> 添加广告</a>
                    </div>
                </div>


            </div>
            <div class="rc-pannel-body  rc-pagepadding" id="positions">

                <table class="layui-table">
                    <colgroup>
                        <col>
                        <col>
                        <col>
                        <col>
                        <col style="width: 240px;">

                    </colgroup>
                    <thead>
                        <tr>
                            <th>广告名称</th>
                            <th>广告类型</th>
                            <th>广告内容</th>
                            <th>投放时间</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        foreach ($advs as $key => $adv) {
                        ?>
                            <tr>
                                <td><?php echo $adv['title'] ?></td>
                                <td>
                                    <?php switch ($adv['type']) {
                                        case 1:
                                            echo '<span style="color:#16baaa">文字</span>';
                                            break;
                                        case 2:
                                            echo '<span style="color:#ff5722">图文</span>';
                                            break;
                                        case 3:
                                            echo '<span style="color:#1e9fff">视频</span>';
                                            break;
                                        case 4:
                                            echo '<span style="color:#31bdec">自定义</span>';
                                            break;
                                    } ?>
                                </td>
                                <td>
                                    <?php switch ($adv['type']) {
                                        case 1:;

                                        case 4:
                                            echo $adv['content'];
                                            break;
                                        case 2:

                                            echo '<span class="reviewimg" img="' . $adv['pic'] . '"  style="color:#1e9fff">预览</span>';
                                            break;
                                        case 3:
                                            $video = json_decode($adv['video'], true);
                                            echo '<span class="reviewvideo"  video="' . $video['path'] . '" style="color:#31bdec">预览</span>';
                                            break;
                                    } ?>

                                </td>
                                <td><?php echo date('Y-m-d', $adv['starttime']) ?> - <?php echo date('Y-m-d', $adv['endtime']) ?></td>
                                <td class="rc-opbar">
                                    <a class="info edit" link="/app/advert/admin/AdvertList/edit?id=<?php echo $adv['id'] ?>"><i class="iconfont">&#xe606;</i> 编辑</a>
                                    <a class="error delete" advertid="<?php echo $adv['id'] ?>"><i class="iconfont">&#xe607;</i> 删除 </a>
                                </td>
                            </tr>
                        <?php
                        }
                        ?>

                    </tbody>
                </table>

            </div>



        </div>

    </div>
</div>



<script>
    layui.use(function() {

        var form = layui.form;




        $('#add').click(function() {
            var link = $(this).attr('link');
            layer.open({
                type: 2,
                offset: 'r',
                anim: 'slideLeft', // 从右往左
                title: '添加广告',
                area: ['800px', '100%'],
                shade: 0.1,
                id: 'ID-demo-layer-direction-r',
                content: link
            });
        });

        $('.edit').click(function() {
            var link = $(this).attr('link');
            layer.open({
                type: 2,
                offset: 'r',
                anim: 'slideLeft', // 从右往左
                title: '编辑广告',
                area: ['800px', '100%'],
                shade: 0.1,
                id: 'ID-demo-layer-direction-r',
                content: link
            });
        });

        $('.reviewimg').click(function() {
            var img = $(this).attr('img');
            layer.open({
                type: 1,
                title: '图片预览',
                area: ['800px', '600px'],
                shade: 0.1,
                id: 'ID-demo-layer-direction-r',
                content: '<img src="' + img + '" style="width:100%;height:100%;">'
            });
        })


        $('.reviewvideo').click(function() {
            var video = $(this).attr('video');
            layer.open({
                type: 1,
                title: '视频预览',
                area: ['800px', '600px'],
                shade: 0.1,
                content: '<video width="800" height="600" autoplay><source src="' + video + '" ></video>'
            });
        })


        $('.delete').click(function() {
            var id = $(this).attr('advertid');
            layer.confirm('确定要删除么？', {
                icon: 3
            }, function() {
                $.ajax({
                    url: '/app/advert/admin/AdvertList/delete?id=' + id, //请求路径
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
        });

    });
</script>