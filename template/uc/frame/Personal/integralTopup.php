<style>
    .formdesc {
        line-height: 38px;
    }

    .paytype {
        border: 1px solid #e6e6e6;
        padding: 0 10px;
        cursor: pointer;
    }

    .paytype.current {
        border-color: var(--primary-color);
    }

    .qrcode {
        width: 100%;

    }

    .qrcode img {
        width: 180px;
        border: 1px solid #e6e6e6;
        padding: 10px;
        margin-bottom: 15px;
    }
</style>
<div class=" rc-pannel rc-pagepadding">
    <div class="rc-pannel-body">
        <div class="layui-row layui-col-space15">
            <form class="layui-form">
                <div class="layui-form-item">
                    <label class="layui-form-label">充值比例</label>
                    <div class="layui-input-block formdesc">
                        1元 = 100分
                    </div>
                </div>


                <div class="layui-form-item">
                    <label class="layui-form-label">充值金额</label>
                    <div class="layui-input-block">
                        <input type="text" name="fee" id="fee" onkeyup="this.value=this.value.replace(/[^\d]/g,'') " onafterpaste="this.value=this.value.replace(/[^\d]/g,'') " required lay-verify="required" placeholder="请输入充值金额" autocomplete="off" class="layui-input">
                    </div>
                </div>


                <div class="layui-form-item">
                    <label class="layui-form-label">获得积分</label>
                    <div class="layui-input-block formdesc">
                        10000
                    </div>
                </div>



                <div class="layui-form-item">
                    <label class="layui-form-label">充值方式</label>
                    <div class="layui-input-block formdesc">
                        <div class="rc-flex rc-flex-item-center">
                            <?php
                            foreach ($extends as $key => $extend) {
                            ?>
                                <div class="<?php echo $key == 0 ? 'current' : '' ?> rc-flex rc-flex-item-center paytype" paytype="<?php echo $extend['ident']; ?>" paychannel="webPay">
                                    <img src="<?php echo $extend['logo']; ?>" alt="" style="width: 16px;" />
                                    <span style="margin-left: 5px;"><?php echo $extend['title']; ?></span>

                                </div>
                            <?php
                            }
                            ?>

                        </div>
                    </div>
                </div>


                <div class="layui-form-item" style="display: none;">
                    <div class="layui-input-block formdesc">
                        <div class="qrcode">
                            <img src="<?php // echo $qrCode; 
                                        ?>" />
                            <div> 手机扫码支付</div>
                        </div>

                    </div>
                </div>

                <div class="layui-form-item">
                    <div class="layui-input-block">
                        <button type="button" id="topup" class="layui-btn layui-btn-primary" lay-submit lay-filter="submit">充值</button>
                    </div>
                </div>
            </form>


        </div>





    </div>
</div>


<script src="https://cdn.staticfile.org/jquery.qrcode/1.0/jquery.qrcode.min.js"></script>
<script>
    layui.use(function() {
        var form = layui.form;

        //监听充值金额
        // $('#fee').b


        form.on('submit(submit)', function(data) {
            var postdata = data.field;
            $.ajax({
                url: '/uc/Personal/integralTopup', //请求路径
                type: "POST", //请求方式
                data: postdata, // 默认写法
                success: function(res) {
                    $('body').html(res.data.form);
                },
                error: function() {

                },

            });

        });
        return;
        var layer = layui.layer;
        $('.paytype').click(function() {
            $(this).addClass('current').siblings().removeClass('current');
        });


        $(".qrcode").qrcode({
            render: 'canvas' || 'table', //方式
            width: '160', //二维码宽
            height: '160', //二维码高
            text: '', //链接
        });
        $('#topup').click(function() {

            //生成二维码

            //显示二维码




        });
    });
</script>