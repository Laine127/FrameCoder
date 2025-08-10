<style>
    .messages .item {
        padding: 15px 0;
        border-bottom: 1px dashed var(--max-grey-font-color);

    }

    .messages .item.bold {
        font-weight: 600;
    }

    .messages .item .title {
        font-size: 16px;
        color: (--font-color);
    }

    .messages .item .time {
        color: var(--grey-font-color);
    }
</style>
<div class=" rc-pannel rc-pagepadding layui-form">
    <div class="rc-pannel-header">
        <div class="rc-flex rc-flex-between rc-flex-item-center" style="margin-bottom:5px">

            <div>
                <input type="checkbox" name="AAA" lay-filter="checkAll" title="系统消息">

            </div>
            <div>

                <button type="button" class="layui-btn layui-btn-sm">
                    <i class="layui-icon layui-icon-fonts-clear"></i>
                    全部标记已读
                </button>
                <button type="button" class="layui-btn layui-btn-sm layui-border-blue">
                    <i class="layui-icon layui-icon-reduce-circle"></i>
                    删除
                </button>

            </div>
        </div>
    </div>
    <div class="rc-pannel-body">



        <div class="messages">

            <div class="item rc-flex rc-flex-between rc-flex-item-center bold">
                <div class="title">
                    <input type="checkbox" class="item_checkbox" /> <a href=""> admin收藏了你的文章 </a>
                </div>
                <div class="time">
                    2028-08-08
                </div>

            </div>

            <div class="item rc-flex rc-flex-between rc-flex-item-center ">
                <div class="title">
                    <input type="checkbox" class="item_checkbox" /> <a href=""> admin收藏了你的文章 </a>
                </div>
                <div class="time">
                    2028-08-08
                </div>

            </div>

            <div class="item rc-flex rc-flex-between rc-flex-item-center bold">
                <div class="title">
                    <input type="checkbox" class="item_checkbox" /> <a href=""> admin收藏了你的文章 </a>
                </div>
                <div class="time">
                    2028-08-08
                </div>

            </div>

            <div class="item rc-flex rc-flex-between rc-flex-item-center ">
                <div class="title">
                    <input type="checkbox" class="item_checkbox" /> <a href=""> admin收藏了你的文章《uluCloud高防服务器-限时特惠:支持BTC/USDT付款，CMIN2/9929优化线路》 </a>
                </div>
                <div class="time">
                    2028-08-08
                </div>

            </div>

            <div class="item rc-flex rc-flex-between rc-flex-item-center ">
                <div class="title">
                    <input type="checkbox" class="item_checkbox" /> <a href=""> admin收藏了你的文章 </a>
                </div>
                <div class="time">
                    2028-08-08
                </div>

            </div>


        </div>


    </div>

    <div class="rc-pannel-footer">
        <div id="pagebar"></div>
    </div>
</div>