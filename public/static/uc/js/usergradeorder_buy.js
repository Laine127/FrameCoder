layui.use(function () {

    var layer = layui.layer;



    // 会员类型切换
    const vipTabs = document.querySelectorAll('.vip-tabs .tab');
    vipTabs.forEach(tab => {
        tab.addEventListener('click', function () {
            // 移除所有活动状态
            vipTabs.forEach(t => t.classList.remove('active'));
            // 添加当前活动状态
            this.classList.add('active');
            // 这里可以添加切换不同会员类型的逻辑
            getRights(this.getAttribute('gradeid'));
            getPrice(this.getAttribute('gradeid'));
        });
    });

    // 价格方案选择
    const plans = document.querySelectorAll('.plan');
    plans.forEach(plan => {
        plan.addEventListener('click', function () {
            // 移除所有活动状态
            plans.forEach(p => p.classList.remove('active'));
            // 添加当前活动状态
            this.classList.add('active');

            // 更新支付按钮上的价格
            const currentPrice = this.querySelector('.current-price').textContent;
            const originalPrice = this.querySelector('.original-price').textContent;
            const payBtn = document.querySelector('.pay-btn');

            const payPrice = payBtn.querySelector('.pay-price');
            const payOriginal = payBtn.querySelector('.pay-original');

            if (payPrice && payOriginal) {
                payPrice.textContent = currentPrice;
                payOriginal.textContent = originalPrice;
            }

            console.log('选择了', this.querySelector('.plan-type').textContent, '套餐');
        });
    });

    // 支付方式选择
    const paymentBtns = document.querySelectorAll('.payment-btn');
    paymentBtns.forEach(btn => {
        btn.addEventListener('click', function () {
            // 移除所有活动状态
            paymentBtns.forEach(b => b.classList.remove('active'));
            // 添加当前活动状态
            this.classList.add('active');

            // 这里可以添加切换支付方式的逻辑
            console.log('选择了', this.textContent.trim(), '支付');
        });
    });



    // 支付按钮点击事件
    const payBtn = document.querySelector('.pay-btn');
    payBtn.addEventListener('click', function () {
        // 检查是否同意协议
        const agreeCheckbox = document.getElementById('agree');
        if (agreeCheckbox && !agreeCheckbox.checked) {
            alert('请先阅读并同意相关协议');
            return;
        }

        // 这里可以添加支付逻辑
        console.log('确认支付');
    });



    // 协议链接点击事件
    const agreementLinks = document.querySelectorAll('.agreements a');
    agreementLinks.forEach(link => {
        link.addEventListener('click', function (e) {
            e.preventDefault();
            console.log('查看', this.textContent, '协议');
            // 这里可以添加打开协议弹窗或跳转到协议页面的逻辑
        });
    });


    // 获取权益
    function getRights(gradeid) {
        var layerindex = layer.load(2);
        var billings = '';
        $.ajax({
            url: '/uc/UserGradeOrder/buy?optype=getRights', //请求路径
            type: "POST", //请求方式
            data: {
                gradeid: gradeid,
            },
            success: function (data) {
                if (data.code == 0) {
                    $.each(data.data, function (index, item) {
                        billings += ` <li>
                                        <span class="benefit-icon download-icon">⚡</span>
                                        <div class="benefit-info">
                                            <h4>`+ item.title + `</h4>
                                            <p>最高可达50MB/s</p>
                                        </div>
                                    </li>`;
                    });
                    $('.benefit-list').html(billings);

                } else {
                    toastr_error(data.message);
                }
            },
            error: function () {

            },
            complete: function () {
                layer.close(layerindex);
            }

        });
    }

    //获取会员价格
    function getPrice(gradeid) {
        var layerindex = layer.load(2);
        $.ajax({
            url: '/uc/UserGradeOrder/buy?optype=getPrice', //请求路径
            type: "POST", //请求方式
            data: {
                gradeid: gradeid,
            },
            success: function (data) {
                if (data.code == 0) {

                } else {
                    toastr_error(data.message);
                }
            },
            error: function () {

            },
            complete: function () {
                layer.close(layerindex);
            }

        });
    }
});

