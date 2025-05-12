<!doctype html>
<html lang="zh" translate="no">

<head>
    <title>
        安装程序
    </title>
    <meta charset="utf-8">
    <script src="/static/admin/lib/jquery/jquery.min.js"></script>
    <link href="/static/admin/lib/layui/css/layui.css" rel="stylesheet">
    <script src="/static/admin/lib/layui/layui.js"></script>
    <script src="/static/admin/lib/toastr/toastr.min.js"></script>
    <link href="/static/admin/lib/toastr/toastr.min.css" rel="stylesheet">
    <script src="/static/admin/js/rovecoder.js"></script>

    <style>
        .installbox {
            line-height: 28px
        }

        .layui-panel {
            border-radius: 4px;
        }

        .layui-elem-quote {
            border-left: 5px solid #1e9fff;
        }

        .layui-table thead {
            background-color: #f5f6f8 !important;
        }

        .chksuccess {
            background-color: green;
            color: #fff
        }

        .chkfail {
            background-color: orange;
            color: #fff
        }

        h1 {
            margin-bottom: 40px;
        }
    </style>
</head>

<body style="background-color:#F8F5F0 ;">
    <div class="layui-container">

        <div style="margin-top: 60px;">

            <div class="layui-panel">
                <div style="padding: 32px;">




                    <div id="xieyi" class="installbox">

                        <h1 style="text-align: center;">阅读协议</h1>
                        <div>
                            《RoveCoder集约化平台框架》软件使用协议 重要提示： 在使用《RoveCoder集约化平台框架》（以下简称“本软件”）之前，请仔细阅读以下使用协议（以下简称“本协议”）。使用本软件即表示您已充分理解并同意接受本协议的所有条款和条件。如果您不同意本协议的任何部分，应立即停止使用本软件。 一、协议双方 本协议由以下两方构成： 甲方（软件提供方）：[软件开发商全称] 乙方（用户）：[用户姓名/公司名称] 二、软件授权 授权范围：甲方授予乙方非独占、不可转让的使用权，允许乙方在单一指定设备上安装并使用本软件，用于开发、测试、部署及管理相关软件项目，但不得用于任何形式的商业分销或再授权。 使用限制：乙方承诺不逆向工程、反编译、反汇编或以其他方式试图获取本软件的源代码；不修改、复制、传播或公开披露本软件或其任何部分，除非事先获得甲方的书面同意。 三、服务与支持 技术支持：甲方提供有限的技术支持服务，具体服务范围、响应时间等以甲方官方网站公布的服务条款为准。 更新与升级：甲方保留对本软件进行更新或升级的权利，乙方有权免费获得非重大版本更新的支持，但重大版本升级可能涉及额外费用或需遵循新的使用条款。 四、数据保护与隐私 数据安全：乙方应负责保护其在使用本软件过程中产生的所有数据，甲方不对因乙方原因造成的数据丢失、损坏负责。 隐私政策：甲方尊重并保护乙方的个人隐私，具体隐私保护措施参见甲方的隐私政策声明。 五、知识产权 本软件及其所有组成部分（包括但不限于软件代码、界面设计、文档资料等）的知识产权归甲方或其供应商所有。乙方仅获得使用权，无任何形式的所有权。 六、免责声明 无保证：本软件按“现状”提供，甲方不保证本软件的绝对无误或无缺陷，也不承诺本软件能满足乙方的所有需求。 责任限制：在任何情况下，甲方对乙方因使用本软件而产生的直接、间接、特殊、附带或后果性损失（包括但不限于数据丢失、业务中断等）不承担责任，除非该损失直接由甲方的故意行为或重大过失导致。 七、法律适用与争议解决 本协议的解释、效力及执行均受[国家/地区]法律管辖。因本协议引起的或与本协议有关的任何争议，双方应首先通过友好协商解决；协商不成时，任一方可向甲方所在地有管辖权的人民法院提起诉讼。 八、协议变更与终止 协议变更：甲方有权随时修改本协议，任何修改将在甲方官方网站公布后生效。乙方继续使用本软件即视为接受修改后的协议。 协议终止：本协议在乙方停止使用本软件时自动终止。此外，任一方严重违反本协议条款时，另一方有权单方面终止本协议。 九、其他 本协议构成双方关于使用本软件的完整协议，取代之前所有口头或书面的沟通、理解或协议。本协议未尽事宜，双方应本着诚实信用原则协商解决。
                        </div>

                        <div style="margin: 20px 0;text-align:center">
                            <button type="button" class="layui-btn layui-bg-blue" id="agree">同意协议并安装</button>
                        </div>


                    </div>
                    <div id="systemchk" class="installbox" style="display: none;">
                        <h1 style="text-align: center;">环境检测</h1>
                        <table class="layui-table">

                            <colgroup>
                                <col>
                                <col>
                                <col style="width: 150px;">
                            </colgroup>

                            <thead>

                                <tr>

                                    <th>检查项</th>
                                    <th>当前配置</th>
                                    <th>检查结果</th>
                                </tr>

                            </thead>

                            <tbody>
                                <tr>
                                    <td>PHP版本</td>
                                    <td><?php echo PHP_VERSION ?></td>
                                    <?php $b = version_compare('8.2', PHP_VERSION, '<='); ?>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>

                                <tr>
                                    <?php $b = class_exists('PDO'); ?>
                                    <td>PDO扩展</td>
                                    <td><?php echo $b ? '已安装' : '未安装'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>

                                <tr>
                                    <?php $b = extension_loaded('pdo_mysql'); ?>
                                    <td>PDO MYSQL扩展</td>
                                    <td><?php echo $b ? '已加载' : '未加载'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>

                                <tr>

                                    <?php $b = extension_loaded('json'); ?>
                                    <td>JSON扩展</td>
                                    <td><?php echo $b ? '已加载' : '未加载'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>

                                <tr>
                                    <?php $b = extension_loaded('mbstring'); ?>
                                    <td>MBSTRING扩展</td>
                                    <td><?php echo $b ? '已加载' : '未加载'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>
                                <tr>
                                    <?php $b = extension_loaded('fileinfo'); ?>
                                    <td>FILEINFO扩展</td>
                                    <td><?php echo $b ? '已加载' : '未加载'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>

                                <tr>
                                    <?php $b = is_writable(runtime_path()); ?>
                                    <td>临时目录RUNTIME可写</td>
                                    <td><?php echo $b ? '可写' : '不可写'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>

                                <tr>
                                    <?php $b = is_writable(config_path() . '/database.php'); ?>
                                    <td>配置文件可写</td>
                                    <td><?php echo $b ? '可写' : '不可写'; ?></td>
                                    <td class="<?php echo $b ? 'chksuccess' : 'chkfail' ?>"> <?php echo $b ? '√' : '×' ?> </td>
                                </tr>


                            </tbody>

                        </table>

                        <div style="margin: 20px 0;text-align:center">
                            <button type="button" class="layui-btn layui-bg-blue" id="toconfig">下一步</button>
                        </div>
                    </div>
                    <div id="installform" class="installbox" style="display: none;">
                        <h1 style="text-align: center;">开始安装</h1>
                        <form class="layui-form" action="">
                            <blockquote class="layui-elem-quote">
                                数据库信息
                            </blockquote>
                            <div class="layui-form-item">
                                <label class="layui-form-label">服务器地址</label>
                                <div class="layui-input-block">
                                    <input type="text" name="dbhost" value="127.0.0.1" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>

                            <div class="layui-form-item">
                                <label class="layui-form-label">数据库端口</label>
                                <div class="layui-input-block">
                                    <input type="text" name="dbport" value="3306" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>
                            <div class="layui-form-item">
                                <label class="layui-form-label">数据库名</label>
                                <div class="layui-input-block">
                                    <input type="text" name="dbdatabase" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>

                            <div class="layui-form-item">
                                <label class="layui-form-label">用户名</label>
                                <div class="layui-input-block">
                                    <input type="text" name="dbusername" value="root" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>


                            <div class="layui-form-item">
                                <label class="layui-form-label">密码</label>
                                <div class="layui-input-block">
                                    <input type="text" name="dbpassword" value="root" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>


                            <div class="layui-form-item">
                                <label class="layui-form-label">表前缀</label>
                                <div class="layui-input-block">
                                    <input type="text" name="dbprefix" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>


                            <blockquote class="layui-elem-quote">
                                管理员信息
                            </blockquote>
                            <div class="layui-form-item">
                                <label class="layui-form-label">账号</label>
                                <div class="layui-input-block">
                                    <input type="text" name="username" value="admin" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>

                            <div class="layui-form-item">
                                <label class="layui-form-label">手机</label>
                                <div class="layui-input-block">
                                    <input type="text" name="phone" value="15952883455" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>
                            <div class="layui-form-item">
                                <label class="layui-form-label">邮箱</label>
                                <div class="layui-input-block">
                                    <input type="text" name="email" value="123456@qq.com" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>
                            <div class="layui-form-item">
                                <label class="layui-form-label">密码</label>
                                <div class="layui-input-block">
                                    <input type="text" name="password" value="123456" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>
                            <div class="layui-form-item">
                                <label class="layui-form-label">确认密码</label>
                                <div class="layui-input-block">
                                    <input type="text" name="repassword" value="123456" lay-verify="required" placeholder="请输入" autocomplete="off" class="layui-input">
                                </div>
                            </div>

                            <div style="margin: 20px 0;text-align:center">
                                <button type="button" class="layui-btn layui-bg-blue" lay-submit lay-filter="install">安装</button>
                            </div>

                            <div class="layui-progress layui-progress-big" lay-filter="progress">
                                <div class="layui-progress-bar layui-bg-blue" id="progress" lay-percent="0%"></div>
                            </div>

                        </form>
                        <hr>
                    </div>
                </div>



            </div>
        </div>
    </div>


    <script>
        layui.use(function() {
            var element = layui.element
            var form = layui.form
            element.render('progress');
            $('#agree').click(function() {
                $('#systemchk').show();
                $('#xieyi').hide();
            });

            $('#toconfig').click(function() {
                $('#installform').show();
                $('#systemchk').hide();
            });

            form.on('submit(install)', function(data) {
                var postdata = data.field;
                $('#progress').html('正在安装...');
                setdatabase(postdata);
            });

            function setdatabase(postdata) {
                $.ajax({
                    url: '/install/Index/index?type=setdatabase', //请求路径
                    type: "POST", //请求方式
                    data: postdata, // 默认写法
                    success: function(data) {
                        if (data.code == 0) {
                            element.progress('progress', '33%');
                            $('#progress').html('正在安装数据库');
                            setTimeout(function() {
                                // 这里是延迟后要执行的代码
                                installsql(postdata);
                            }, 6000); // 3000毫秒（3秒）后执行



                        } else {
                            toastr_error(data.message);
                        }
                    },
                    error: function() {

                    },

                });
            }

            function installsql(postdata) {
                $.ajax({
                    url: '/install/Index/index?type=installsql', //请求路径
                    type: "POST", //请求方式
                    data: postdata, // 默认写法
                    success: function(data) {
                        if (data.code == 0) {
                            $('#progress').html('正在创建管理员');
                            element.progress('progress', '66%');
                            createadmin(postdata);
                        } else {
                            toastr_error(data.message);
                        }
                    },
                    error: function() {

                    },

                });
            }

            function createadmin(postdata) {
                $.ajax({
                    url: '/install/Index/index?type=createadmin', //请求路径
                    type: "POST", //请求方式
                    data: postdata, // 默认写法
                    success: function(data) {
                        if (data.code == 0) {
                            $('#progress').html('安装完成');
                            element.progress('progress', '100%');
                        } else {
                            toastr_error(data.message);
                        }
                    },
                    error: function() {

                    },

                });
            }
        })
    </script>
</body>

</html>