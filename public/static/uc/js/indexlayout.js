
layui.use(function () {
    var $ = layui.jquery;
    var layer = layui.layer;
    var form = layui.form;


    function initAddWidgetBtn() {
        $('.widgets').each(function (i, v) {
            if ($(this).children().length == 0) {
                var area = $(this).attr('area');
                $(this).html(`
                        <div class="add_widget" area="` + area + `">
                             <i class="iconfont icon-tianjia "></i>  插入组件
                        </div>
                    `);
            }
        });

        $('.widget').next('.add_widget').remove();
        $('.widget').after(`
            <div class="add_widget">
                <i class="iconfont icon-tianjia "></i>  插入组件
            </div>
        `);
    }
    initAddWidgetBtn();

    $('body').on('click', '.add_widget', function (e) {
        var area = $(this).attr('area');
        e.preventDefault();
        var thisaddwidget = $(this);
        layer.open({
            type: 1,
            area: ['90%', '90%'], // 宽高
            title: '选择组件',
            content: `
                <div class="layui-tab layui-tab-brief">
                    <ul class="layui-tab-title">
                        <li class="layui-this">选择挂件</li>
                        <li>自定义内容</li>
                    </ul>

                    <div class="layui-tab-content  rc-pagepadding">
                        <div class="layui-tab-item layui-show" id="allwidgets"> </div>
                        <div class="layui-tab-item">
                            <textarea class="layui-textarea" id="customWidgetContent" style="min-height: 400px;"></textarea>
                        </div>
                    </div>
                </div>
    `,
            btn: ['确定', '关闭'], //按钮
            btn1: function (index, layero, that) {
                thisaddwidget.before('<div class="widget" type="2">' + $('#customWidgetContent').val() + '</div>');
                // chooseWidget(thisaddwidget);

                layer.closeAll();


            },
            success: function () {
                getAllWidget();
            }
        });


    })





    var element = layui.element;

    // tab 切换事件

    element.on('tab(filter)', function (data) {

        console.log(this); // 当前 tab 标题所在的原始 DOM 元素

        console.log(data.index); // 得到当前 tab 项的所在下标

        console.log(data.elem); // 得到当前的 tab 容器

        console.log(data.id); // 得到当前的 tab ID(2.9.11+)

    });

    function getAllWidget() {
        $.ajax({
            url: '/uc/Index/index?optype=selWidget', //请求路径
            type: "POST", //请求方式
            data: {

            }, // 默认写法
            success: function (data) {
                if (data.code == 0) {
                    var html = '<div class="layui-row layui-col-space5 layui-form" style="text-algin:center">';
                    $.each(data.data.widgets.data, function (i, v) {
                        html += `  <div class="layui-col-md4">
                                            <div class=""><img src="` + v.logo + `"/></div>
                                            <div ><input type="radio" title="` + v.title + `"/></div>
                                       </div>`;
                    })
                    html += '</div">';

                    $('#allwidgets').html(html);
                    form.render();
                }
            },
            error: function () {

            },

        });
    }

    function chooseWidget(thisaddwidget) {
        $.ajax({
            url: '/uc/Index/index?optype=chooseWidget', //请求路径
            type: "POST", //请求方式
            data: {

            }, // 默认写法
            success: function (data) {
                if (data.code == 0) {
                    console.log(data.data.widget);
                    thisaddwidget.before(data.data.widget);
                } else {

                }
                initAddWidgetBtn();
            },
            error: function () {

            },

        });
    }


    $('#save-layout').click(function () {
        var widgets = [];
        $('.widgets').each(function (i, v) {
            var area = $(v).attr('area');
            $(this).find('.widget').each(function (_i, _v) {
                widgets.push({
                    areaid: area,
                    html: $(_v).attr('type') == 2 ? $(_v).html() : '',
                    widgetid: $(_v).attr('type') == 2 ? 0 : $(_v).attr('widgetid'),
                    type: $(_v).attr('type')
                });
            })

        });

        console.log(widgets);
        $.ajax({
            url: '/uc/Index/index?optype=saveLayout', //请求路径
            type: "POST", //请求方式
            data: {
                layouts: JSON.stringify(widgets)
            }, // 默认写法
            success: function (data) {
                if (data.code == 0) {

                } else {

                }

            },
            error: function () {

            },

        });

    });


});