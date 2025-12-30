<link rel="stylesheet" href="/static/uc/css/usergradeorder_buy.css">
<div class="container">
    <!-- 头部区域 -->
    <div class="header">
        <div class="header-left">
            <span class="hd-icon">HD</span>
            <div class="header-text">
                <h2>开通会员享受更多会员权益</h2>
            </div>
        </div>

    </div>

    <!-- 会员类型切换 -->
    <div class="vip-tabs">
        <?php
        foreach ($grades as $key => $grade) {
        ?>
            <div gradeid="<?php echo $grade['id']; ?>" class="tab <?php echo $key == 0 ? 'active' : ''; ?>"><?php echo $grade['title']; ?></div>
        <?php
        }
        ?>
    </div>

    <!-- 主体内容 -->
    <div class="main-content">
        <!-- 左侧权益列表 -->
        <div class="benefits">
            <h3>超级会员尊享 30+ 项权益</h3>
            <ul class="benefit-list">
                <li>
                    <span class="benefit-icon space-icon">6TB</span>
                    <div class="benefit-info">
                        <h4>6TB超大空间</h4>
                        <p>非会员仅10GB</p>
                    </div>
                </li>
                <li>
                    <span class="benefit-icon download-icon">⚡</span>
                    <div class="benefit-info">
                        <h4>极速下载</h4>
                        <p>最高可达50MB/s</p>
                    </div>
                </li>
                <li>
                    <span class="benefit-icon player-icon">HD</span>
                    <div class="benefit-info">
                        <h4>超级播放器</h4>
                        <p>4K画质，倍速0.5-5随心调</p>
                    </div>
                </li>
                <li>
                    <span class="benefit-icon upload-icon">↑</span>
                    <div class="benefit-info">
                        <h4>大文件上传</h4>
                        <p>PC最高支持100GB超大文件</p>
                    </div>
                </li>
                <li>
                    <span class="benefit-icon transfer-icon">📁</span>
                    <div class="benefit-info">
                        <h4>批量转存</h4>
                        <p>单次支持5w文件一键转存</p>
                    </div>
                </li>
                <li>
                    <span class="benefit-icon collect-icon">⭐</span>
                    <div class="benefit-info">
                        <h4>云收藏</h4>
                        <p>无限次数视频云收藏</p>
                    </div>
                </li>
            </ul>
            <a href="#" class="view-all">查看全部权益 ></a>
        </div>

        <!-- 右侧价格方案 -->
        <div class="pricing">
            <div class="new-user-tag">选择会员类型</div>

            <!-- 价格套餐 -->
            <div class="price-plans" id="price-plans">
                <div class="plan active">
                    <div class="plan-type">连续包月</div>
                    <div class="plan-price">
                        <span class="current-price">¥6</span>
                        <span class="original-price">¥25</span>
                    </div>
                    <div class="discount">立减19.00</div>
                </div>
                <div class="plan">
                    <div class="plan-type">连续包年</div>
                    <div class="plan-price">
                        <span class="current-price">¥138</span>
                        <span class="original-price">¥300</span>
                    </div>
                </div>
                <div class="plan">
                    <div class="plan-type">连续包季</div>
                    <div class="plan-price">
                        <span class="current-price">¥58</span>
                        <span class="original-price">¥75</span>
                    </div>
                </div>
                <div class="plan">
                    <div class="plan-type">12个月</div>
                    <div class="plan-price">
                        <span class="current-price">¥198</span>
                        <span class="original-price">¥300</span>
                    </div>
                </div>
                <div class="plan">
                    <div class="plan-type">6个月</div>
                    <div class="plan-price">
                        <span class="current-price">¥108</span>
                        <span class="original-price">¥150</span>
                    </div>
                </div>
            </div>

            <p class="auto-renew">自动续费¥20/月，可随时关闭</p>

            <!-- 支付方式 -->
            <div class="payment-methods">
                <?php
                foreach ($allpayextends as $key => $item) {
                ?>
                    <button class="payment-btn <?php echo $key == 0 ? 'active' : '' ?>">
                        <span class="alipay-icon">
                            <img src="<?php echo $item['logo'] ?>" alt="">
                        </span>
                        <?php echo $item['title'] ?>
                    </button>


                <?php
                }
                ?>

            </div>

            <!-- 底部区域 -->
            <div class="bottom-section">

                <div class="qr-code">
                    <div class="qr-img">
                        <!-- 支付宝二维码 -->
                        <div class="placeholder-qr"></div>
                    </div>
                    <p class="qr-text">打开支付宝扫一扫</p>
                </div>

                <div class="payment-info">
                    <div class="discount-badge">点击下方按钮或扫描左侧二维码支付</div>
                    <button class="pay-btn">
                        <span class="agree-text">同意并支付</span>
                        <span class="pay-price">¥6</span>
                        <span class="pay-original">¥25</span>
                    </button>
                    <div class="agreements">
                        <input type="checkbox" id="agree" checked>
                        <label for="agree">已经阅读并同意</label>
                        <a href="#">续费协议</a> |
                        <a href="#">会员协议</a> |
                        <a href="#">付费授权协议</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="/static/uc/js/usergradeorder_buy.js"></script>