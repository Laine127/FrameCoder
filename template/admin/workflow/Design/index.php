<script src="/static/admin/workflow/js/logicflow.min.js"></script>
<link href="/static/admin/workflow/css/extension.min.css" rel="stylesheet">


<!--  引入 extension包和对应css（不使用插件时不需要引入） -->
<script src="/static/admin/workflow/js/extension.min.js"></script>
<link rel="stylesheet" href="/static/admin/workflow/css/logicflow.min.css" />
<style>
    .tabletit {
        font-size: 14px;
        font-weight: 600;
    }

    .design_toolbar {
        height: 50px;
        border-top: solid 1px #ccc;
        display: flex;
    }

    .design_toolbar a {
        margin-left: 15px;
        margin-right: 15px;
        display: inline-block;
        margin-top: 5px;
        color: blueviolet
    }

    html,
    body {
        min-height: 100%;
    }

    .h100vh {
        height: calc(100vh - 51px);
    }

    #container>div {
        height: calc(100vh - 51px);
    }
</style>

<div class="layui-row">

    <div class="layui-col-xs8" style="min-height: 100vh;border-right: 1px solid #ccc;">

        <div class="grid-demo grid-demo-bg1">


            <!-- 创建画布容器 -->
            <div id="container"></div>

        </div>

    </div>

    <div class="layui-col-xs4">

        <div class="grid-demo">

            <div class="layui-tab layui-tab-brief" lay-filter="tabflowprop">

                <ul class="layui-tab-title">
                    <li class="layui-this " lay-id="tabflowprop_tit_0">流程信息</li>
                    <li class="flowtabt edge">流转条件</li>
                    <li class="flowtabt node">表单设置</li>
                    <li class="flowtabt node">审批设置</li>
                </ul>

                <div class="layui-tab-content">

                    <div class="layui-tab-item layui-show">
                        <div class=" rc-pagepadding">
                            <form class="layui-form" action="" id="">
                                <div class="layui-form-item">
                                    <label class="layui-form-label">所属应用</label>
                                    <div class="layui-input-block" style="line-height: 30px;">
                                        CMS内容管理
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">流程名称</label>
                                    <div class="layui-input-block">
                                        <input type="text" name="business[title]" id="title" lay-verify="required" placeholder=" " value="流程 - <?php echo date('YdmHis') ?>" autocomplete="off" class="layui-input">
                                    </div>
                                </div>
                            </form>

                        </div>
                    </div>

                    <div class="layui-tab-item">
                        <div class="rc-pagepadding">
                            <form class="layui-form" action="" id="">
                                <div class="layui-form-item">
                                    <label class="layui-form-label">有无条件</label>
                                    <div class="layui-input-block">
                                        <input type="radio" lay-verify="required" autocomplete="off" class="layui-input" title="无">
                                        <input type="radio" lay-verify="required" autocomplete="off" class="layui-input" title="有">
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label">流转条件</label>
                                    <div class="layui-input-block">
                                        <input type="text" name="business[title]" id="title" lay-verify="required" placeholder="目前仅支持SQL条件 " autocomplete="off" class="layui-input">
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label"></label>
                                    <div class="layui-input-block">
                                        <input type="text" name="business[title]" id="title" lay-verify="required" placeholder="目前仅支持SQL条件 " autocomplete="off" class="layui-input">
                                    </div>
                                </div>

                                <div class="layui-form-item">
                                    <label class="layui-form-label"></label>
                                    <div class="layui-input-block">
                                        <input type="text" name="business[title]" id="title" lay-verify="required" placeholder="目前仅支持SQL条件 " autocomplete="off" class="layui-input">
                                    </div>
                                </div>
                            </form>
                        </div>


                    </div>

                    <div class="layui-tab-item">
                        <div class="rc-pagepadding">
                            <?php foreach ($tables_det as $table) {
                            ?>
                                <div class="tabletit"><?php echo $table['comment'] ?> (<?php echo $table['name'] ?>)</div>
                                <table class="layui-table">
                                    <colgroup>
                                        <col>
                                        <col>
                                        <col>
                                        <col>
                                    </colgroup>
                                    <thead>
                                        <tr>
                                            <th>字段名称</th>
                                            <th>字段</th>
                                            <th><input type="checkbox" class="all_read" /> 只读 </th>
                                            <th><input type="checkbox" class="all_hide" /> 隐藏</th>
                                        </tr>
                                    </thead>
                                    <tbody>

                                        <?php
                                        foreach ($table['columns'] as $column) {
                                        ?>
                                            <tr>
                                                <td><?php echo $column['name'] ?></td>
                                                <td><?php echo $column['comment'] ?></td>
                                                <td><input type="checkbox" class="read" value="1" name="read_<?php echo  $table['name'] ?>_<?php echo  $column['name'] ?>" /></td>
                                                <td><input type="checkbox" class="hide" value="1" name="hide_<?php echo  $table['name'] ?>_<?php echo  $column['name'] ?>" /></td>
                                            </tr>
                                        <?php
                                        } ?>
                                    </tbody>
                                </table>
                            <?php
                            } ?>

                            <div class=" rc-margin-bottom0">
                                <button type="button" class="layui-btn layui-btn-primary layui-btn-sm">保存</button>

                            </div>
                        </div>


                    </div>

                    <div class="layui-tab-item">
                        <div class=" rc-pagepadding">
                            <form class="layui-form" id="table_form">




                                <div class="layui-form-item">
                                    <label class="layui-form-label">会签类型</label>
                                    <div class="layui-input-block" style="line-height: 30px;">
                                        <input type="radio" name="a" value="1" title="非会签" />
                                        <input type="radio" name="a" value="2" title="会签" />
                                    </div>
                                </div>



                                <div class="layui-form-item">
                                    <label class="layui-form-label">审核人</label>
                                    <div class="layui-input-block">
                                        <input type="radio" name="b" value="1" title="与我相关" />
                                        <input type="radio" name="b" value="2" title="按角色" />
                                        <input type="radio" name="b" value="3" title="指定人员" />
                                    </div>
                                </div>


                                <div class="layui-form-item">
                                    <label class="layui-form-label">退回设置</label>
                                    <div class="layui-input-block" style="line-height: 30px;">
                                        <select>
                                            <option>不可退回</option>
                                            <option>退回到上一级</option>
                                            <option>自由退回</option>
                                        </select>
                                    </div>
                                </div>



                                <div class="layui-form-item rc-margin-bottom0">
                                    <div class="layui-input-block">
                                        <button type="button" class="layui-btn layui-btn-primary layui-btn-sm">确定</button>
                                    </div>
                                </div>
                            </form>
                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>



</div>

<div style="position:fixed; bottom:0;width:100%;background:#fff">
    <div style="text-align:center" class="design_toolbar rc-flex">

        <div style="margin: 0 auto;">
            <a>
                <div class="iconfont">&#xe61a;</div>
                <div>撤销</div>
            </a>

            <a>
                <div class="iconfont">&#xe79d;</div>
                <div>重做</div>
            </a>
            <a id="save" href="javascript:;">
                <div class="iconfont">&#xe653;</div>
                <div>设计完成提交</div>
            </a>
        </div>

    </div>
</div>


<script>
    layui.use(function() {
        var element = layui.element;

        // 引入继承节点，引入 core 包后，会自动挂载 window.Core 
        // const { RectNode, RectNodeModel } = Core;
        const {
            Control,
            DndPanel,
            SelectionSelect,
            Menu
        } = Extension


        // 创建画布实例，也可以 new Core.LogicFLow
        const lf = new Core.default({
            container: document.querySelector('#container'),
            width: '100%',
            height: '100%',
            plugins: [DndPanel, SelectionSelect, Menu],
            grid: {
                size: 20,
                visible: true,
                type: 'mesh',
                config: {
                    color: '#eee',
                    thickness: 1,
                },
            },
        })

        lf.extension.dndPanel.setPatternItems([{
                label: '选区',
                icon: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABQAAAAUCAYAAAH6ji2bAAAABGdBTUEAALGPC/xhBQAAAOVJREFUOBGtVMENwzAIjKP++2026ETdpv10iy7WFbqFyyW6GBywLCv5gI+Dw2Bluj1znuSjhb99Gkn6QILDY2imo60p8nsnc9bEo3+QJ+AKHfMdZHnl78wyTnyHZD53Zzx73MRSgYvnqgCUHj6gwdck7Zsp1VOrz0Uz8NbKunzAW+Gu4fYW28bUYutYlzSa7B84Fh7d1kjLwhcSdYAYrdkMQVpsBr5XgDGuXwQfQr0y9zwLda+DUYXLaGKdd2ZTtvbolaO87pdo24hP7ov16N0zArH1ur3iwJpXxm+v7oAJNR4JEP8DoAuSFEkYH7cAAAAASUVORK5CYII=',
                callback: () => {
                    lf.extension.selectionSelect.openSelectionSelect();
                    lf.once('selection:selected', () => {
                        lf.extension.selectionSelect.closeSelectionSelect();
                    });
                }
            },
            {
                type: 'circle',
                text: '开始',
                label: '开始节点',
                properties: {
                    nodetype: 'start'
                },
                icon: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABQAAAAUCAYAAAH6ji2bAAAABGdBTUEAALGPC/xhBQAAAnBJREFUOBGdVL1rU1EcPfdGBddmaZLiEhdx1MHZQXApraCzQ7GKLgoRBxMfcRELuihWKcXFRcEWF8HBf0DdDCKYRZpnl7p0svLe9Zzbd29eQhTbC8nv+9zf130AT63jvooOGS8Vf9Nt5zxba7sXQwODfkWpkbjTQfCGUd9gIp3uuPP8bZ946g56dYQvnBg+b1HB8VIQmMFrazKcKSvFW2dQTxJnJdQ77urmXWOMBCmXM2Rke4S7UAW+/8ywwFoewmBps2tu7mbTdp8VMOkIRAkKfrVawalJTtIliclFbaOBqa0M2xImHeVIfd/nKAfVq/LGnPss5Kh00VEdSzfwnBXPUpmykNss4lUI9C1ga+8PNrBD5YeqRY2Zz8PhjooIbfJXjowvQJBqkmEkVnktWhwu2SM7SMx7Cj0N9IC0oQXRo8xwAGzQms+xrB/nNSUWVveI48ayrFGyC2+E2C+aWrZHXvOuz+CiV6iycWe1Rd1Q6+QUG07nb5SbPrL4426d+9E1axKjY3AoRrlEeSQo2Eu0T6BWAAr6COhTcWjRaYfKG5csnvytvUr/WY4rrPMB53Uo7jZRjXaG6/CFfNMaXEu75nG47X+oepU7PKJvvzGDY1YLSKHJrK7vFUwXKkaxwhCW3u+sDFMVrIju54RYYbFKpALZAo7sB6wcKyyrd+aBMryMT2gPyD6GsQoRFkGHr14TthZni9ck0z+Pnmee460mHXbRAypKNy3nuMdrWgVKj8YVV8E7PSzp1BZ9SJnJAsXdryw/h5ctboUVi4AFiCd+lQaYMw5z3LGTBKjLQOeUF35k89f58Vv/tGh+l+PE/wG0rgfIUbZK5AAAAABJRU5ErkJggg==',
            },
            {
                type: 'rect',
                label: '用户任务',
                text: '用户任务',
                properties: {
                    nodetype: 'handle'
                },
                icon: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABMAAAATCAYAAAEFVwZaAAAABGdBTUEAALGPC/xhBQAAAqlJREFUOBF9VM9rE0EUfrMJNUKLihGbpLGtaCOIR8VjQMGDePCgCCIiCNqzCAp2MyYUCXhUtF5E0D+g1t48qAd7CCLqQUQKEWkStcEfVGlLdp/fm3aW2QQdyLzf33zz5m2IsAZ9XhDpyaaIZkTS4ASzK41TFao88GuJ3hsr2pAbipHxuSYyKRugagICGANkfFnNh3HeE2N0b3nN2cgnpcictw5veJIzxmDamSlxxQZicq/mflxhbaH8BLRbuRwNtZp0JAhoplVRUdzmCe/vO27wFuuA3S5qXruGdboy5/PRGFsbFGKo/haRtQHIrM83bVeTrOgNhZReWaYGnE4aUQgTJNvijJFF4jQ8BxJE5xfKatZWmZcTQ+BVgh7s8SgPlCkcec4mGTmieTP4xd7PcpIEg1TX6gdeLW8rTVMVLVvb7ctXoH0Cydl2QOPJBG21STE5OsnbweVYzAnD3A7PVILuY0yiiyDwSm2g441r6rMSgp6iK42yqroI2QoXeJVeA+YeZSa47gZdXaZWQKTrG93rukk/l2Al6Kzh5AZEl7dDQy+JjgFahQjRopSxPbrbvK7GRe9ePWBo1wcU7sYrFZtavXALwGw/7Dnc50urrHJuTPSoO2IMV3gUQGNg87IbSOIY9BpiT9HV7FCZ94nPXb3MSnwHn/FFFE1vG6DTby+r31KAkUktB3Qf6ikUPWxW1BkXSPQeMHHiW0+HAd2GelJsZz1OJegCxqzl+CLVHa/IibuHeJ1HAKzhuDR+ymNaRFM+4jU6UWKXorRmbyqkq/D76FffevwdCp+jN3UAN/C9JRVTDuOxC/oh+EdMnqIOrlYteKSfadVRGLJFJPSB/ti/6K8f0CNymg/iH2gO/f0DwE0yjAFO6l8JaR5j0VPwPwfaYHqOqrCI319WzwhwzNW/aQAAAABJRU5ErkJggg==',
                className: 'important-node'
            },
            {
                type: 'rect',
                label: '系统任务',
                icon: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABMAAAATCAYAAAEFVwZaAAAABGdBTUEAALGPC/xhBQAAAqlJREFUOBF9VM9rE0EUfrMJNUKLihGbpLGtaCOIR8VjQMGDePCgCCIiCNqzCAp2MyYUCXhUtF5E0D+g1t48qAd7CCLqQUQKEWkStcEfVGlLdp/fm3aW2QQdyLzf33zz5m2IsAZ9XhDpyaaIZkTS4ASzK41TFao88GuJ3hsr2pAbipHxuSYyKRugagICGANkfFnNh3HeE2N0b3nN2cgnpcictw5veJIzxmDamSlxxQZicq/mflxhbaH8BLRbuRwNtZp0JAhoplVRUdzmCe/vO27wFuuA3S5qXruGdboy5/PRGFsbFGKo/haRtQHIrM83bVeTrOgNhZReWaYGnE4aUQgTJNvijJFF4jQ8BxJE5xfKatZWmZcTQ+BVgh7s8SgPlCkcec4mGTmieTP4xd7PcpIEg1TX6gdeLW8rTVMVLVvb7ctXoH0Cydl2QOPJBG21STE5OsnbweVYzAnD3A7PVILuY0yiiyDwSm2g441r6rMSgp6iK42yqroI2QoXeJVeA+YeZSa47gZdXaZWQKTrG93rukk/l2Al6Kzh5AZEl7dDQy+JjgFahQjRopSxPbrbvK7GRe9ePWBo1wcU7sYrFZtavXALwGw/7Dnc50urrHJuTPSoO2IMV3gUQGNg87IbSOIY9BpiT9HV7FCZ94nPXb3MSnwHn/FFFE1vG6DTby+r31KAkUktB3Qf6ikUPWxW1BkXSPQeMHHiW0+HAd2GelJsZz1OJegCxqzl+CLVHa/IibuHeJ1HAKzhuDR+ymNaRFM+4jU6UWKXorRmbyqkq/D76FffevwdCp+jN3UAN/C9JRVTDuOxC/oh+EdMnqIOrlYteKSfadVRGLJFJPSB/ti/6K8f0CNymg/iH2gO/f0DwE0yjAFO6l8JaR5j0VPwPwfaYHqOqrCI319WzwhwzNW/aQAAAABJRU5ErkJggg==',
                className: 'import_icon'
            },
            {
                type: 'diamond',
                label: '条件判断',
                icon: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABUAAAAVCAYAAAHeEJUAAAAABGdBTUEAALGPC/xhBQAAAvVJREFUOBGNVEFrE0EU/mY3bQoiFlOkaUJrQUQoWMGePLX24EH0IIoHKQiCV0G8iE1covgLiqA/QTzVm1JPogc9tIJYFaQtlhQxqYjSpunu+L7JvmUTU3AgmTfvffPNN++9WSA1DO182f6xwILzD5btfAoQmwL5KJEwiQyVbSVZ0IgRyV6PTpIJ81E5ZvqfHQR0HUOBHW4L5Et2kQ6Zf7iAOhTFAA8s0pEP7AXO1uAA52SbqGk6h/6J45LaLhO64ByfcUzM39V7ZiAdS2yCePPEIQYvTUHqM/n7dgQNfBKWPjpF4ISk8q3J4nB11qw6X8l+FsF3EhlkEMfrjIer3wJTLwS2aCNcj4DbGxXTw00JmAuO+Ni6bBxVUCvS5d9aa04+so4pHW5jLTywuXAL7jJ+D06sl82Sgl2JuVBQn498zkc2bGKxULHjCnSMadBKYDYYHAtsby1EQ5lNGrQd4Y3v4Zo0XdGEmDno46yCM9Tk+RiJmUYHS/aXHPNTcjxcbTFna000PFJHIVZ5lFRqRpJWk9/+QtlOUYJj9HG5pVFEU7zqIYDVsw2s+AJaD8wTd2umgSCCyUxgGsS1Y6TBwXQQTFuZaHcd8gAGioE90hlsY+wMcs30RduYtxanjMGal8H5dMW67dmT1JFtYUEe8LiQLRsPZ6IIc7A4J5tqco3T0pnv/4u0kyzrYUq7gASuEyI8VXKvB9Odytv6jS/PNaZBln0nioJG/AVQRZvApOdhjj3Jt8QC8Im09SafwdBdvIpztpxWxpeKCC+EsFdS8DCyuCn2munFpL7ctHKp+Xc5cMybeIyMAN33SPL3ZR9QV1XVwLyzHm6Iv0/yeUuUb7PPlZC4D4HZkeu6dpF4v9j9MreGtMbxMMRLIcjJic9yHi7WQ3yVKzZVWUr5UrViJvn1FfUlwe/KYVfYyWRLSGNu16hR01U9IacajXPei0wx/5BqgInvJN+MMNtNme7ReU9SBbgntovn0kKHpFg7UogZvaZiOue/q1SBo9ktHzQAAAAASUVORK5CYII=',
            },
            {
                type: 'circle',
                text: '结束',
                label: '结束节点',
                properties: {
                    nodetype: 'end'
                },
                icon: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABQAAAAUCAYAAAH6ji2bAAAABGdBTUEAALGPC/xhBQAAA1BJREFUOBFtVE1IVUEYPXOf+tq40Y3vPcmFIdSjIorWoRG0ERWUgnb5FwVhYQSl72oUoZAboxKNFtWiwKRN0M+jpfSzqJAQclHo001tKkjl3emc8V69igP3znzfnO/M9zcDcKT67azmjYWTwl9Vn7Vumeqzj1DVb6cleQY4oAVnIOPb+mKAGxQmKI5CWNJ2aLPatxWa3aB9K7/fB+/Z0jUF6TmMlFLQqrkECWQzOZxYGjTlOl8eeKaIY5yHnFn486xBustDjWT6dG7pmjHOJd+33t0iitTPkK6tEvjxq4h2MozQ6WFSX/LkDUGfFwfhEZj1Auz/U4pyAi5Sznd7uKzznXeVHlI/Aywmk6j7fsUsEuCGADrWARXXwjxWQsUbIupDHJI7kF5dRktg0eN81IbiZXiTESic50iwS+t1oJgL83jAiBupLDCQqwziaWSoAFSeIR3P5Xv5az00wyIn35QRYTwdSYbz8pH8fxUUAtxnFvYmEmgI0wYXUXcCCSpeEVpXlsRhBnCEATxWylL9+EKCAYhe1NGstUa6356kS9NVvt3DU2fd+Wtbm/+lSbylJqsqkSm9CRhvoJVlvKPvF1RKY/FcPn5j4UfIMLn8D4UYb54BNsilTDXKnF4CfTobA0FpoW/LSp306wkXM+XaOJhZaFkcNM82ASNAWMrhrUbRfmyeI1FvRBTpN06WKxa9BK0o2E4Pd3zfBBEwPsv9sQBnmLVbLEIZ/Xe9LYwJu/Er17W6HYVBc7vmuk0xUQ+pqxdom5Fnp55SiytXLPYoMXNM4u4SNSCFWnrVIzKG3EGyMXo6n/BQOe+bX3FClY4PwydVhthOZ9NnS+ntiLh0fxtlUJHAuGaFoVmttpVMeum0p3WEXbcll94l1wM/gZ0Ccczop77VvN2I7TlsZCsuXf1WHvWEhjO8DPtyOVg2/mvK9QqboEth+7pD6NUQC1HN/TwvydGBARi9MZSzLE4b8Ru3XhX2PBxf8E1er2A6516o0w4sIA+lwURhAON82Kwe2iDAC1Watq4XHaGQ7skLcFOtI5lDxuM2gZe6WFIotPAhbaeYlU4to5cuarF1QrcZ/lwrLaCJl66JBocYZnrNlvm2+MBCTmUymPrYZVbjdlr/BxlMjmNmNI3SAAAAAElFTkSuQmCC',
            }
        ]);

        // 渲染画布实例
        lf.render()

        var nowSelectNode;
        lf.on('node:click,edge:click', (data) => {
            console.log(data);
            nowSelectNode = lf.getNodeModelById(data.data.id);
            showSetTab();

        })

        lf.on('node:dnd-add', (data) => {

            nowSelectNode = lf.getNodeModelById(data.data.id);
            showSetTab();
        });

        lf.on('text:blur,text:click', (data) => {
            console.log(data);

            // const nodeModel = lf.getNodeModelById(data.data.id);
            // nodeModel.updateText("hello world");
        })
        lf.on('blank:click', (data) => {
            $('.flowtabt').hide();
            element.tabChange('tabflowprop', 'tabflowprop_tit_0');
        });


        function showSetTab() {
            $('.flowtabt').hide();
            element.tabChange('tabflowprop', 'tabflowprop_tit_0');
            switch (nowSelectNode.properties.nodetype) {
                case 'handle':
                    $('.node').show();
                    break;
            }
        }


        //表单全选
        $(".all_read").change(function() {
            if ($(this).is(':checked')) {
                $(this).parent().parent().parent().parent().find('.read').prop('checked', true);
            } else {
                $(this).parent().parent().parent().parent().find('.read').prop('checked', false);
            }
        });

        $(".all_hide").change(function() {
            if ($(this).is(':checked')) {
                $(this).parent().parent().parent().parent().find('.hide').prop('checked', true);
            } else {
                $(this).parent().parent().parent().parent().find('.hide').prop('checked', false);
            }
        });

        //table表单报错
        $('#formsave').click(function() {
            console.log($('#table_form').serialize());
        });

        $('#save').click(function() {
            var graphData = lf.getGraphData();
            $.ajax({
                url: '/app/workflow/admin/Design/index', //请求路径
                type: "POST", //请求方式
                data: {
                    graphData: graphData
                }, // 默认写法
                success: function(data) {
                    if (data.code == 0) {

                    } else {
                        toastr_error(data.message);
                    }
                },
                error: function() {

                },

            });



        })

    });
</script>