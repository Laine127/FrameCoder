

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for pf_frame_admin
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_admin`;
CREATE TABLE `{{prefix}}frame_admin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `issystem` tinyint(4) NULL DEFAULT 0 COMMENT '管理员类型 1 超管 0普通站点管理员',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '所有管理员表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_admin
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_admin_menu
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_admin_menu`;
CREATE TABLE `{{prefix}}frame_admin_menu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标识',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名',
  `pident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '父级标识',
  `target` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '打开窗口方式',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'icon',
  `type` tinyint(4) NULL DEFAULT 0 COMMENT '类型 0',
  `sort` int(11) NULL DEFAULT 0 COMMENT '排序',
  `belong` tinyint(4) NULL DEFAULT 1 COMMENT '1 site 2 全局设置',
  `plugin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源应用插件',
  PRIMARY KEY (`id`, `title`) USING BTREE,
  INDEX `ident`(`ident`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 272 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '后台管理菜单\r\n' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_admin_menu
-- ----------------------------
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (1, 'frame_admin_cnf_User', '用户  ', '', NULL, '', 'icon-chengyuanshuliang', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (2, 'frame_admin_cnf_Site', '站点   ', '', NULL, '/admin/cnf/Site/index', 'icon-zhandianditu', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (3, 'frame_admin_cnf_OrganCompany', '组织 ', '', NULL, '', 'icon-jurassic_company', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (4, 'frame_admin_cnf_Plugin_index', '应用', NULL, NULL, '/admin/cnf/Plugin/index', 'icon-kekuozhanxingqiang', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (5, 'frame_admin_cnf_overall', '全局  ', '', NULL, '', 'icon-shezhi', 0, 98, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (6, 'frame_admin_index_index', '概览', NULL, NULL, '/admin/index/index', 'icon-gongzuotai', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (14, 'frame_admin_cnf_Component', '组件 ', '', NULL, '', 'icon-caidan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (15, 'frame_admin_cnf_component_manage', '组件管理 ', 'frame_admin_cnf_Component', NULL, '', 'icon-caidan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (16, 'frame_admin_cnf_ComponentElement_index', '表单元素', 'frame_admin_cnf_component_manage', NULL, '/admin/cnf/ComponentElement/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (17, 'frame_admin_cnf_ComponentExtend_index', '扩展组件 ', 'frame_admin_cnf_component_manage', NULL, '/admin/cnf/ComponentExtend/index', 'icon-bokeyuan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (18, 'frame_admin_cnf_ComponentWidget', '页面挂件   ', 'frame_admin_cnf_component_manage', NULL, '/admin/cnf/ComponentWidget/index', 'icon-bokeyuan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (20, 'frame_admin_cnf_ComponentExtend_install', '安装扩展 ', 'frame_admin_cnf_ComponentExtend_index', NULL, '/admin/cnf/ComponentExtend/install', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (21, 'frame_admin_cnf_ComponentExtend_setExtend', '扩展配置 ', 'frame_admin_cnf_ComponentExtend_index', NULL, '/admin/cnf/ComponentExtend/setExtend', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (24, 'frame_admin_cnf_user_configuration', '基础配置 ', 'frame_admin_cnf_User', NULL, '', 'icon-shezhi', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (25, 'frame_admin_cnf_UserModel', '用户模型 ', 'frame_admin_cnf_User', NULL, '', 'icon-model', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (26, 'frame_admin_cnf_UserLogregConfig_index', '注册登录', 'frame_admin_cnf_user_configuration', NULL, '/admin/cnf/UserLogregConfig/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (27, 'frame_admin_cnf_UserGrade_index', '会员等级', 'frame_admin_cnf_user_configuration', NULL, '/admin/cnf/UserGrade/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (28, 'frame_admin_cnf_UserIntegralRule_index', '积分规则', 'frame_admin_cnf_user_configuration', NULL, '/admin/cnf/UserIntegralRule/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (29, 'frame_admin_cnf_UserModel_registerTable', '注册表', 'frame_admin_cnf_UserModel', NULL, '/admin/cnf/UserModel/registerTable', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (30, 'frame_admin_cnf_UserModel_infoTable', '信息资料表', 'frame_admin_cnf_UserModel', NULL, '/admin/cnf/UserModel/infoTable', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (32, 'frame_admin_cnf_ComponentElement_install', '安装元素', 'frame_admin_cnf_ComponentElement_index', NULL, '/admin/cnf/ComponentElement/install', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (33, 'frame_admin_cnf_ComponentElement_handleUpgrade', '手动升级', 'frame_admin_cnf_ComponentElement_index', NULL, '/admin/cnf/ComponentElement/handleUpgrade', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (34, 'frame_admin_cnf_ComponentElement_uninstall', '卸载元素', 'frame_admin_cnf_ComponentElement_index', NULL, '/admin/cnf/ComponentElement/uninstall', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (35, 'frame_admin_cnf_overall_set', '设置  ', 'frame_admin_cnf_overall', NULL, '', 'icon-shezhi', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (36, 'frame_admin_cnf_Syscnf_index', '基础设置', 'frame_admin_cnf_overall_set', NULL, '/admin/cnf/Syscnf/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (37, 'frame_admin_cnf_Datadict_index', '数据字典', 'frame_admin_cnf_overall_set', NULL, '/admin/cnf/Datadict/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (38, 'frame_admin_cnf_Datadict_add', '添加字典', 'frame_admin_cnf_Datadict_index', NULL, '/admin/cnf/Datadict/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (39, 'frame_admin_cnf_UserModel_addInfoTable', '添加信息资料表', 'frame_admin_cnf_UserModel_infoTable', NULL, '/admin/cnf/UserModel/addInfoTable', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (40, 'frame_admin_cnf_UserModel_infoFieldManage', '字段管理', 'frame_admin_cnf_UserModel_infoTable', NULL, '/admin/cnf/UserModel/infoFieldManage', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (48, 'frame_admin_cnf_UserModel_regFieldManage', '管理字段', 'frame_admin_cnf_UserModel_registerTable', NULL, '/admin/cnf/UserModel/regFieldManage', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (52, 'frame_admin_cnf_Message', '消息通知 ', 'frame_admin_cnf_overall', '_self', '', 'icon-xiaoxi', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (53, 'frame_admin_cnf_Message_channels', '消息通道', 'frame_admin_cnf_Message', NULL, '/admin/cnf/Message/channels', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (54, 'frame_admin_cnf_Message_templates', '消息模板', 'frame_admin_cnf_Message', NULL, '/admin/cnf/Message/templates', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (55, 'frame_admin_cnf_Message_addChannel', '添加通道', 'frame_admin_cnf_Message_channels', NULL, '/admin/cnf/Message/addChannel', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (56, 'frame_cnf_hook', '钩子机制 ', 'frame_admin_cnf_overall', '_self', '', 'icon-model', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (58, 'frame_admin_cnf_ComponentExtend_handleupgrade', '手动升级  ', 'frame_admin_cnf_ComponentExtend_index', NULL, '/admin/cnf/ComponentExtend/handleUpgrade', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (60, 'frame_admin_cnf_Site_add', '添加站点', 'frame_admin_cnf_Site', NULL, '/admin/cnf/Site/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (66, 'frame_admin_Organ_index_jump', '权限', NULL, NULL, '/admin/Organ/index', 'icon-jurassic_company', 0, 998, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (68, 'frame_auth_admin', '管理员 ', 'frame_admin_Organ_index_jump', NULL, '', 'icon-morentouxiang', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (70, 'frame_admin_SiteRole_index', '站点角色', 'frame_auth_admin', NULL, '/admin/SiteRole/index', NULL, 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (71, 'frame_admin_Admin_index', '管理员列表', 'frame_auth_admin', NULL, '/admin/Admin/index', NULL, 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (72, 'frame_admin_SiteRole_add', '添加角色 ', 'frame_admin_SiteRole_index', NULL, '/admin/SiteRole/add', 'icon-bokeyuan', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (73, 'frame_admin_cnf_Site_systemAdmin', '站点超管设置', 'frame_admin_cnf_Site', NULL, '/admin/cnf/Site/systemAdmin', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (74, 'frame_admin_cnf_Message_addTemplate', '添加消息模板', 'frame_admin_cnf_Message_templates', NULL, '/admin/cnf/Message/addTemplate', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (75, 'frame_admin_HomeMenu_menus_jump', '设置', NULL, NULL, '/admin/HomeMenu/menus', 'icon-shezhi', 0, 999, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (76, 'frame_admin_Site', '网站设置    ', 'frame_admin_HomeMenu_menus_jump', '_self', '', 'icon-zhandianditu', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (77, 'frame_setter_navgation', '导航设置  ', 'frame_admin_HomeMenu_menus_jump', '_self', '', 'icon-caidangongneng', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (78, 'frame_admin_HomeMenu_cates', '导航分类', 'frame_setter_navgation', NULL, '/admin/HomeMenu/cates', NULL, 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (79, 'frame_admin_HomeMenu_menus', '导航', 'frame_setter_navgation', NULL, '/admin/HomeMenu/menus', NULL, 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (80, 'frame_admin_HomeMenu_addcate', '添加分类', 'frame_admin_HomeMenu_cates', NULL, '/admin/HomeMenu/addcate', NULL, 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (81, 'frame_admin_HomeMenu_addmenu', '添加导航', 'frame_admin_HomeMenu_menus', NULL, '/admin/HomeMenu/addmenu', NULL, 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (82, 'frame_admin_cnf_UserGrade_add', '添加等级', 'frame_admin_cnf_UserGrade_index', NULL, '/admin/cnf/UserGrade/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (83, 'frame_admin_cnf_UserGrade_edit', '编辑等级', 'frame_admin_cnf_UserGrade_index', NULL, '/admin/cnf/UserGrade/edit', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (84, 'frame_admin_cnf_UserGrade_delete', '删除等级', 'frame_admin_cnf_UserGrade_index', NULL, '/admin/cnf/UserGrade/delete', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (91, 'frame_admin_HomeMenu_editcate', '编辑导航分类', 'frame_admin_HomeMenu_cates', NULL, '/admin/HomeMenu/editcate', NULL, 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (92, 'frame_admin_HomeMenu_editemenu', '编辑导航', 'frame_admin_HomeMenu_menus', NULL, '/admin/HomeMenu/editemenu', NULL, 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (93, 'frame_admin_HomeMenu_delmenu', '删除导航', 'frame_admin_HomeMenu_menus', NULL, '/admin/HomeMenu/delmenu', NULL, 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (94, 'frame_admin_cnf_Datadict_edit', '编辑字典', 'frame_admin_cnf_Datadict_index', NULL, '/admin/cnf/Datadict/edit', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (95, 'frame_admin_cnf_Datadict_delete', '删除字典', 'frame_admin_cnf_Datadict_index', NULL, '/admin/cnf/Datadict/delete', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (96, 'frame_admin_cnf_Plugin_install', '安装应用', 'frame_admin_cnf_Plugin_index', NULL, '/admin/cnf/Plugin/install', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (97, 'frame_admin_cnf_AdminMenu_index', '后台菜单', 'frame_admin_cnf_overall_set', NULL, '/admin/cnf/AdminMenu/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (98, 'frame_admin_cnf_AdminMenu_add', '添加菜单', 'frame_admin_cnf_AdminMenu_index', NULL, '/admin/cnf/AdminMenu/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (105, 'frame_admin_cnf_Frame_index', '版本 ', '', '_self', '/admin/cnf/Frame/index', 'icon-banben', 0, 99, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (115, 'frame_admin_cnf_Usermanage', '用户管理 ', 'frame_admin_cnf_User', NULL, '', 'icon-morentouxiang', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (116, 'frame_admin_cnf_User_index', '会员', 'frame_admin_cnf_Usermanage', NULL, '/admin/cnf/User/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (118, 'frame_admin_cnf_OrganCompany_manage', '组织架构 ', 'frame_admin_cnf_OrganCompany', NULL, '', 'icon-jurassic_company', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (119, 'frame_admin_cnf_OrganCompany_index', '单位部门', 'frame_admin_cnf_OrganCompany_manage', NULL, '/admin/cnf/OrganCompany/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (120, 'frame_admin_cnf_OrganPost_index', '岗位职务', 'frame_admin_cnf_OrganCompany_manage', NULL, '/admin/cnf/OrganPost/index', NULL, 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (121, 'frame_admin_cnf_OrganCompany_add', '添加部门单位', 'frame_admin_cnf_OrganCompany_index', NULL, '/admin/cnf/OrganCompany/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (122, 'frame_admin_cnf_OrganCompany_edit', '编辑单位部门', 'frame_admin_cnf_OrganCompany_index', NULL, '/admin/cnf/OrganCompany/edit', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (123, 'frame_admin_cnf_OrganCompany_delete', '删除单位部门', 'frame_admin_cnf_OrganCompany_index', NULL, '/admin/cnf/OrganCompany/delete', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (124, 'frame_admin_cnf_OrganPost_add', '添加岗位职位', 'frame_admin_cnf_OrganPost_index', NULL, '/admin/cnf/OrganPost/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (125, 'frame_admin_cnf_OrganPost_edit', '编辑岗位职位', 'frame_admin_cnf_OrganPost_index', NULL, '/admin/cnf/OrganPost/edit', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (126, 'frame_admin_cnf_OrganPost_delete', '删除岗位职务', 'frame_admin_cnf_OrganPost_index', NULL, '/admin/cnf/OrganPost/delete', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (131, 'frame_admin_HomeMenu_sort', '导航排序', 'frame_admin_HomeMenu_menus', NULL, '/admin/HomeMenu/sort', NULL, 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (132, 'frame_admin_cnf_UserIntegralRule_add', '添加规则', 'frame_admin_cnf_UserIntegralRule_index', NULL, '/admin/cnf/UserIntegralRule/add', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (133, 'frame_admin_cnf_UserIntegralRule_edit', '编辑规则', 'frame_admin_cnf_UserIntegralRule_index', NULL, '/admin/cnf/UserIntegralRule/edit', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (134, 'frame_admin_cnf_UserIntegralRule_delete', '删除规则', 'frame_admin_cnf_UserIntegralRule_index', NULL, '/admin/cnf/UserIntegralRule/delete', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (135, 'frame_admin_cnf_Message_editChannel', '编辑通道', 'frame_admin_cnf_Message_channels', NULL, '/admin/cnf/Message/editChannel', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (136, 'frame_admin_cnf_Message_delchannel', '删除通道', 'frame_admin_cnf_Message_channels', NULL, '/admin/cnf/Message/delchannel', NULL, 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (137, 'frame_admin_cnf_hook_index', '钩子管理 ', 'frame_cnf_hook', NULL, '/admin/cnf/Hook/index', 'icon-bokeyuan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (138, 'frame_admin_cnf_ComponentEvent_index', 'Event事件', 'frame_admin_cnf_component_manage', '_self', '/admin/cnf/ComponentEvent/index', 'icon-bokeyuan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (139, 'frame_admin_cnf_ComponentEvent_install', '安装Event事件', 'frame_admin_cnf_ComponentEvent_index', '_self', '/admin/cnf/ComponentEvent/install', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (144, 'frame_admin_Admin_add', '添加管理员     ', 'frame_admin_Admin_index', NULL, '/admin/Admin/add', '', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (145, 'frame_admin_cnf_AdminMenu_edit', '编辑菜单', 'frame_admin_cnf_AdminMenu_index', NULL, '/admin/cnf/AdminMenu/edit', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (146, 'frame_admin_SiteRole_edit', '编辑角色 ', 'frame_admin_SiteRole_index', NULL, '/admin/SiteRole/edit', 'icon-bokeyuan', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (147, 'frame_admin_Admin_edit', '编辑管理员 ', 'frame_admin_Admin_index', NULL, '/admin/Admin/edit', 'icon-bokeyuan', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (148, 'frame_admin_Admin_delete', '删除管理员', 'frame_admin_Admin_index', NULL, '/admin/Admin/delete', '', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (149, 'frame_admin_SiteRole_delete', '删除角色 ', 'frame_admin_SiteRole_index', NULL, '/admin/SiteRole/delete', 'icon-bokeyuan', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (150, 'frame_admin_widget_index', '所有挂件', NULL, NULL, '/admin/widget/index', 'icon-kechengguanli', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (151, 'frame_admin_widget_configuration', '配置挂件', 'frame_admin_widget_index', NULL, '/admin/widget/configuration', '', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (152, 'frame_admin_cnf_ComponentWidget_install', '安装挂件    ', 'frame_admin_cnf_ComponentWidget', NULL, '/admin/cnf/ComponentWidget/install', 'icon-bokeyuan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (153, 'frame_admin_cnf_ComponentWidget_handleUpgrade', '手动升级', 'frame_admin_cnf_ComponentWidget', NULL, '/admin/cnf/ComponentWidget/handleUpgrade', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (154, 'frame_admin_cnf_ComponentWidget_uninstall', '卸载挂件 ', 'frame_admin_cnf_ComponentWidget', NULL, '/admin/cnf/ComponentWidget/uninstall', 'icon-bokeyuan', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (155, 'frame_admin_cnf_Site_setStatus', '设置站点状态 ', 'frame_admin_cnf_Site', NULL, '/admin/cnf/Site/setStatus', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (156, 'frame_admin_cnf_Frame_upgrade', '在线升级 ', 'frame_admin_cnf_Frame_index', '_self', '/admin/cnf/Frame/upgrade', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (157, 'frame_admin_cnf_Plugin_uninstall', '卸载应用', 'frame_admin_cnf_Plugin_index', NULL, '/admin/cnf/Plugin/unInstall', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (158, 'frame_admin_cnf_crontabtask', '计划任务 ', 'frame_admin_cnf_overall', NULL, '', 'icon-yanfaguanli-lixiangguanli', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (159, 'frame_admin_cnf_crontabtask_index', '任务列表', 'frame_admin_cnf_crontabtask', NULL, '/admin/cnf/CrontabTask/index', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (160, 'frame_admin_cnf_crontabtask_add', '添加计划任务', 'frame_admin_cnf_crontabtask_index', NULL, '/admin/cnf/CrontabTask/add', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (161, 'frame_admin_cnf_crontabtask_edit', '编辑计划任务', 'frame_admin_cnf_crontabtask_index', NULL, '/admin/cnf/CrontabTask/edit', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (162, 'frame_admin_cnf_crontabtask_setstatus', '设置状态', 'frame_admin_cnf_crontabtask_index', NULL, '/admin/cnf/CrontabTask/setStatus', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (163, 'frame_admin_cnf_crontabtask_delete', '删除计划任务', 'frame_admin_cnf_crontabtask_index', NULL, '/admin/cnf/CrontabTask/delete', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (164, 'frame_admin_cnf_hook_triggerevent', '挂载事件', 'frame_admin_cnf_hook_index', NULL, '/admin/cnf/Hook/triggerEvent', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (165, 'frame_admin_cnf_hook_deleteEvent', '删除挂载事件', 'frame_admin_cnf_hook_index', NULL, '/admin/cnf/Hook/deleteEvent', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (166, 'frame_admin_cnf_ComponentElement_onlineUpgrade', '在线升级', 'frame_admin_cnf_ComponentElement_index', NULL, '/admin/cnf/ComponentElement/onlineUpgrade', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (167, 'frame_admin_cnf_ComponentElement_setconfig', '配置元素', 'frame_admin_cnf_ComponentElement_index', NULL, '/admin/cnf/ComponentElement/setConfig', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (168, 'frame_admin_cnf_ComponentExtend_uninstall', '卸载扩展', 'frame_admin_cnf_ComponentExtend_index', NULL, '/admin/cnf/ComponentExtend/unInstall', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (169, 'frame_admin_cnf_ComponentExtend_onlineupgrade', '在线升级', 'frame_admin_cnf_ComponentExtend_index', NULL, '/admin/cnf/ComponentExtend/onlineUpgrade', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (170, 'frame_admin_cnf_ComponentEvent_uninstall', '卸载Event事件', 'frame_admin_cnf_ComponentEvent_index', '_self', '/admin/cnf/ComponentEvent/unInstall', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (171, 'frame_admin_cnf_ComponentEvent_onlineUpgrade', '在线升级 ', 'frame_admin_cnf_ComponentEvent_index', '_self', '/admin/cnf/ComponentEvent/onlineUpgrade', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (172, 'frame_admin_cnf_ComponentEvent_handleUpgrade', '手动升级 ', 'frame_admin_cnf_ComponentEvent_index', '_self', '/admin/cnf/ComponentEvent/handleUpgrade', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (175, 'frame_admin_cnf_ComponentWidget_onlineupgrade', '在线升级', 'frame_admin_cnf_ComponentWidget', NULL, '/admin/cnf/ComponentWidget/onlineUpgrade', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (176, 'frame_admin_cnf_User_moreInfo', '更多资料', 'frame_admin_cnf_User_index', NULL, '/admin/cnf/User/moreInfo', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (177, 'frame_admin_cnf_User_EnableDisable', '禁用/解禁用户', 'frame_admin_cnf_User_index', NULL, '/admin/cnf/User/EnableDisable', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (178, 'frame_admin_cnf_UcenterMenu_index', '用户中心菜单', 'frame_admin_cnf_overall_set', NULL, '/admin/cnf/UcenterMenu/index', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (179, 'frame_admin_cnf_UcenterMenu_add', '添加菜单', 'frame_admin_cnf_UcenterMenu_index', NULL, '/admin/cnf/UcenterMenu/add', 'icon-bokeyuan', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (180, 'frame_admin_cnf_UcenterMenu_edit', '编辑菜单', 'frame_admin_cnf_UcenterMenu_index', NULL, '/admin/cnf/UcenterMenu/edit', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (181, 'frame_admin_cnf_UcenterMenu_delete', '删除菜单', 'frame_admin_cnf_UcenterMenu_index', NULL, '/admin/cnf/UcenterMenu/delete', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (182, 'frame_admin_cnf_Syscnf_setUcenter', '用户中心配置', 'frame_admin_cnf_Syscnf_index', '_self', '/admin/cnf/Syscnf/setUcenter', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (183, 'frame_admin_cnf_Syscnf_setUpload', '上传设置', 'frame_admin_cnf_Syscnf_index', '_self', '/admin/cnf/Syscnf/setUpload', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (184, 'frame_admin_cnf_Syscnf_setSave', '安全配置', 'frame_admin_cnf_Syscnf_index', '_self', '/admin/cnf/Syscnf/setSave', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (185, 'frame_admin_cnf_User_resetPwd', '重置密码', 'frame_admin_cnf_User_index', '_self', '/admin/cnf/User/resetPwd', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (186, 'frame_admin_Site_basicinfo', '基础设置 ', 'frame_admin_Site', '_self', '/admin/Site/basicinfo', 'icon-bokeyuan', 0, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (187, 'frame_admin_cnf_AdminMenu_delete', '删除菜单', 'frame_admin_cnf_AdminMenu_index', '_self', '/admin/cnf/AdminMenu/delete', '', 0, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (220, 'frame_admin_cnf_Plugin_handleUpgrade', '手动升级', 'frame_admin_cnf_Plugin_index', '_self', '/admin/cnf/Plugin/handleUpgrade', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (229, 'frame_admin_cnf_Plugin_onlineUpgrade', '在线升级', 'frame_admin_cnf_Plugin_index', '_self', '/admin/cnf/Plugin/onlineUpgrade', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (237, 'frame_admin_cnf_Message_delTemplate', '删除模板', 'frame_admin_cnf_Message_templates', '_self', '/admin/cnf/Message/delTemplate', 'chengyuanshuliang', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (238, 'frame_admin_cnf_Message_editTemplate', '编辑模板', 'frame_admin_cnf_Message_templates', '_self', '/admin/cnf/Message/editTemplate', 'chengyuanshuliang', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (239, 'frame_admin_HomeMenu_delcate', '删除分类', 'frame_admin_HomeMenu_cates', '_self', '/admin/HomeMenu/delcate', 'chengyuanshuliang', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (240, 'frame_admin_cnf_UserModel_editInfoTable', '编辑信息资料表 ', 'frame_admin_cnf_UserModel_infoTable', '_self', '/admin/cnf/UserModel/editInfoTable', 'chengyuanshuliang', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (241, 'frame_admin_cnf_UserModel_delInfoTable', '删除信息资料表 ', 'frame_admin_cnf_UserModel_infoTable', '_self', '/admin/cnf/UserModel/delInfoTable', 'chengyuanshuliang', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (242, 'frame_admin_Personal', '我的', NULL, '_self', 'JavaScript:;', 'chengyuanshuliang', 1, 999999, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (243, 'frame_admin_Personal_changepwd', '修改密码 ', 'frame_admin_Personal', '_self', '/admin/Personal/changepwd', 'chengyuanshuliang', 1, 0, 1, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (244, 'frame_admin_cnf_plugin_setconfig', '配置应用 ', 'frame_admin_cnf_Plugin_index', '_self', '/admin/cnf/Plugin/setConfig', 'chengyuanshuliang', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (270, 'frame_admin_cnf_Site_delSystemAdmin', '删除站点超管', 'frame_admin_cnf_Site', NULL, '/admin/cnf/Site/delSystemAdmin', '', 1, 0, 2, 'frame');
INSERT INTO `{{prefix}}frame_admin_menu` VALUES (271, 'frame_admin_cnf_Site_edit', '编辑站点', 'frame_admin_cnf_Site', NULL, '/admin/cnf/Site/edit', '', 1, 0, 2, 'frame');

-- ----------------------------
-- Table structure for pf_frame_component_element
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_element`;
CREATE TABLE `{{prefix}}frame_component_element`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT NULL,
  `polymorphic` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '多态',
  `logo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `source` tinyint(4) NULL DEFAULT NULL COMMENT '是否需要提供数据源',
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `wx` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `qq` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '在线介绍地址',
  `upgrade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '在线更新地址',
  `nextversion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '下一个版本',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '元素组件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_element
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_element` VALUES (5, 'checkbox', 'checkbox多选框', NULL, '[]', 'data:image/png;base64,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', 1, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于Layui的checkbox多选框', '//fc.rovecoder.com/app_cms_page/14/13', 'http://frameupgrade.rovecoder.com/element/upgrade/checkbox.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (6, 'aieditor', 'AiEditor', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.1', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '面向 AI 的下一代富文本编辑器', '//fc.rovecoder.com/app_cms_page/14/2', 'http://frameupgrade.rovecoder.com/element/upgrade/aieditor.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (7, 'datecontrol', '日期选择器', NULL, '{\"1\":\"日期选择器\",\"2\":\"时间选择器\",\"3\":\"年份选择器\",\"4\":\"年月份选择器\",\"5\":\"日期时间选择器\"}', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于layui的日期选择器', '//fc.rovecoder.com/app_cms_page/14/10', 'http://frameupgrade.rovecoder.com/element/upgrade/datecontrol.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (8, 'elementchoose', '元素控件选择器', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '可以选择已安装的组件元素', '//fc.rovecoder.com/app_cms_page/14/19', 'http://frameupgrade.rovecoder.com/element/upgrade/elementchoose.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (9, 'input', '文本框', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于Layui的文本框', '//fc.rovecoder.com/app_cms_page/14/4', 'http://frameupgrade.rovecoder.com/element/upgrade/input.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (10, 'multifile', '多文件上传', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.2', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于webuploader上传组件的多文件上传,支持大文件上传，支持对文件下载权限控制', '//fc.rovecoder.com/app_cms_page/14/11', 'http://frameupgrade.rovecoder.com/element/upgrade/multifile.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (11, 'multiimage', '多图片上传', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.1', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '多图片上传', '//fc.rovecoder.com/app_cms_page/14/5', 'http://frameupgrade.rovecoder.com/element/upgrade/multiimage.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (12, 'organcascader', '组织架构选择器', NULL, '{\"1\":\"仅最后一级可选(全部)\",\"2\":\"单选任意一级(全部)\",\"3\":\"多选任意一级(全部)\",\"4\":\"单选任意一级(仅单位)\",\"5\":\"多选任意一级(仅单位)\"}', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '组织架构选择器,支持单选,多选,单选任意一级,多选任意一级,仅最后一级可选(全部)', '//fc.rovecoder.com/app_cms_page/14/1', 'http://frameupgrade.rovecoder.com/element/upgrade/organcascader.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (13, 'organpost', '岗位职务选择器', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '组织架构 - 岗位职务选择器', '//fc.rovecoder.com/app_cms_page/14/17', 'http://frameupgrade.rovecoder.com/element/upgrade/organpost.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (14, 'password', '密码输入框', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '密码输入框', '//fc.rovecoder.com/app_cms_page/14/14', 'http://frameupgrade.rovecoder.com/element/upgrade/password.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (15, 'select', '下拉框', NULL, '[]', 'data:image/png;base64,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', 1, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于Layui的select下拉框，需要选择数据源', '//fc.rovecoder.com/app_cms_page/14/9', 'http://frameupgrade.rovecoder.com/element/upgrade/select.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (16, 'singlefile', '单文件上传', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.2', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于webuploader上传组件的多文件上传,支持大文件上传，支持对文件下载权限控制', '//fc.rovecoder.com/app_cms_page/14/18', 'http://frameupgrade.rovecoder.com/element/upgrade/singlefile.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (17, 'singleimage', '单图上传', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.1', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '上传单张图片', '//fc.rovecoder.com/app_cms_page/14/15', 'http://frameupgrade.rovecoder.com/element/upgrade/singleimage.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (18, 'textarea', '文本域', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于Layui的textarea文本域', '//fc.rovecoder.com/app_cms_page/14/16', 'http://frameupgrade.rovecoder.com/element/upgrade/textarea.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (20, 'ueditor', '百度符富文本编辑器', NULL, '{\"1\":\"完整模式\",\"2\":\"简单模式\"}', 'data:image/png;base64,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', 0, '1.0.1', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '百度符富文本编辑器', '//fc.rovecoder.com/app_cms_page/14/8', 'http://frameupgrade.rovecoder.com/element/upgrade/ueditor.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (21, 'usergrade', '会员等级选择器', NULL, '[]', 'data:image/png;base64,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', 0, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '会员等级选择器', '//fc.rovecoder.com/app_cms_page/14/12', 'http://frameupgrade.rovecoder.com/element/upgrade/usergrade.txt', '');
INSERT INTO `{{prefix}}frame_component_element` VALUES (22, 'radio', 'radio单选框', NULL, '[]', 'data:image/png;base64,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', 1, '1.0.0', '流浪码农', 'daimayongyi', 'Email:hot12121212@163.com', '3359964266', '基于Layui的radio多选框', '//fc.rovecoder.com/', 'http://frameupgrade.rovecoder.com/element/upgrade/radio.txt', NULL);

-- ----------------------------
-- Table structure for pf_frame_component_event
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_event`;
CREATE TABLE `{{prefix}}frame_component_event`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '英文名/文件夹名',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0',
  `logo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `wx` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `qq` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `upgrade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `nextversion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '事件组件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_event
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_event` VALUES (11, 'chkupgrade', '检查系统更新', 'data:image/png;base64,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', '检查框架、扩展、组件等是否有更新。', '流浪码农', 'daimayongyi', 'hot12121212@163.com', '', '1.0.0', '//fc.rovecoder.com/app_cms_page/30/21', 'http://frameupgrade.rovecoder.com/event/upgrade/chkupgrade.txt', '');
INSERT INTO `{{prefix}}frame_component_event` VALUES (12, 'cleanruntime', 'RunTime文件夹清理', 'data:image/png;base64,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', '对RunTime文件夹进行清理,包含临时上传文件清理，安装文件清理。', '流浪码农', 'daimayongyi', 'hot12121212@163.com', '', '1.0.0', '//fc.rovecoder.com/app_cms_page/30/20', 'http://frameupgrade.rovecoder.com/event/upgrade/cleanruntime.txt', '');

-- ----------------------------
-- Table structure for pf_frame_component_event_method
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_event_method`;
CREATE TABLE `{{prefix}}frame_component_event_method`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `eventid` int(11) NULL DEFAULT NULL COMMENT '事件ID',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '事件里的方法' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_event_method
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_event_method` VALUES (18, 12, 'Index/index', '清理框架升级文件', '框架升级后一般会自动清理升级包，但是如果升级包损坏，或者升级包没有被清理，调用此事件会自动清理。');
INSERT INTO `{{prefix}}frame_component_event_method` VALUES (24, 11, 'Index/index', '检查所有', '检查框架、扩展、组件，挂件等是否有更新');

-- ----------------------------
-- Table structure for pf_frame_component_extend
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_extend`;
CREATE TABLE `{{prefix}}frame_component_extend`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `groupid` int(11) NULL DEFAULT NULL,
  `logo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扩展名英文名 即文件夹名',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扩展名',
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '描述',
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '作者',
  `wx` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `qq` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'QQ',
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '版本号',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '个人主页 或者扩展地址介绍页',
  `upgrade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '检查更新地址',
  `nextversion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '下一个版本',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '扩展组件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_extend
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_extend` VALUES (21, 1, 'data:image/png;base64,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', 'emailsms', '通用邮件发送扩展', '基于SMTP发送邮件', 'RoveCoder', 'daimaiyongyi', '3359964266@qq.com', '3359964266', '1.0.0', '//fc.rovecoder.com/app_cms_page/13/7', 'http://frameupgrade.rovecoder.com/extend/upgrade/emailsms.txt', '');
INSERT INTO `{{prefix}}frame_component_extend` VALUES (22, 1, 'data:image/png;base64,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', 'tencentsms', '腾讯短信扩展', '腾讯短信扩展', 'rovecoder·', '', '', '', '1.0.0', '//fc.rovecoder.com/app_cms_page/13/6', 'http://frameupgrade.rovecoder.com/extend/upgrade/tencentsms.txt', '');
INSERT INTO `{{prefix}}frame_component_extend` VALUES (24, 3, 'data:image/png;base64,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', 'sparkTextAI', '星火文本大模型', '基于星火文本推理大模型', 'RoveCoder', 'daimaiyongyi', '3359964266@qq.com', '3359964266', '1.0.0', '//fc.rovecoder.com/', '', NULL);

-- ----------------------------
-- Table structure for pf_frame_component_extend_group
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_extend_group`;
CREATE TABLE `{{prefix}}frame_component_extend_group`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分组名',
  `interface` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '接口名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '扩展分组' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_extend_group
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_extend_group` VALUES (1, '信息类', 'Isms');
INSERT INTO `{{prefix}}frame_component_extend_group` VALUES (2, '支付类', 'Ipay');
INSERT INTO `{{prefix}}frame_component_extend_group` VALUES (3, '文本大模型', 'IaiTextModel');

-- ----------------------------
-- Table structure for pf_frame_component_extend_method
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_extend_method`;
CREATE TABLE `{{prefix}}frame_component_extend_method`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `extendid` int(11) NULL DEFAULT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扩展方法路径',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '扩展具体方法' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_extend_method
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_extend_method` VALUES (17, 21, 'Index/send', '发送邮件', '');
INSERT INTO `{{prefix}}frame_component_extend_method` VALUES (18, 22, 'Index/send', '发送短信', '');
INSERT INTO `{{prefix}}frame_component_extend_method` VALUES (19, 24, 'Index/talk', '对话', '与模型对话');

-- ----------------------------
-- Table structure for pf_frame_component_widget
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_component_widget`;
CREATE TABLE `{{prefix}}frame_component_widget`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `type` tinyint(4) NULL DEFAULT NULL COMMENT '挂件类型 1 后台 2 用户中心',
  `logo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `contact` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `upgrade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `nextversion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '元素组件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_component_widget
-- ----------------------------
INSERT INTO `{{prefix}}frame_component_widget` VALUES (1, 'logininfo', '登录信息', 1, 'data:image/png;base64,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', '1.0.0', '流浪码农', 'Email:hot12121212@163.com', '显示登录后的用户名，IP地址，时间等', '//fc.rovecoder.com/app_cms_page/31/22', 'http://frameupgrade.rovecoder.com/widget/upgrade/admin/logininfo.txt', '');

-- ----------------------------
-- Table structure for pf_frame_crontab_task
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_crontab_task`;
CREATE TABLE `{{prefix}}frame_crontab_task`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `tasktype` tinyint(4) NULL DEFAULT 1 COMMENT '1 事件 2 自定义方法',
  `event` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '事件',
  `cycle` tinyint(4) NULL DEFAULT NULL COMMENT '周期',
  `minute` tinyint(4) NULL DEFAULT NULL COMMENT '分钟',
  `hour` tinyint(4) NULL DEFAULT NULL COMMENT '小时',
  `day` tinyint(4) NULL DEFAULT NULL COMMENT '天',
  `week` tinyint(4) NULL DEFAULT NULL COMMENT '星期',
  `monthday` tinyint(4) NULL DEFAULT NULL COMMENT '每个月的第几天',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '具体时间',
  `rule` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态 -1 禁用 1启用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '计划任务' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_crontab_task
-- ----------------------------
INSERT INTO `{{prefix}}frame_crontab_task` VALUES (2, '检查系统和应用组件更新', 1, 'chkupgrade/Index/index', 3, 2, 1, 1, 0, 1, '01:00:00', '00 01 */1 * *', 1);

-- ----------------------------
-- Table structure for pf_frame_datadict
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_datadict`;
CREATE TABLE `{{prefix}}frame_datadict`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `values` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '1正常 -1删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '数据字典' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_datadict
-- ----------------------------
INSERT INTO `{{prefix}}frame_datadict` VALUES (1, '性别', '[{\"displayname\":\"男\",\"realvalue\":\"1\"},{\"displayname\":\"女\",\"realvalue\":\"0\"}]', 1);
INSERT INTO `{{prefix}}frame_datadict` VALUES (2, '学历', '[{\"displayname\":\"本科\",\"realvalue\":\"4\"},{\"displayname\":\"高中\",\"realvalue\":\"3\"}]', 1);

-- ----------------------------
-- Table structure for pf_frame_home_menu
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_home_menu`;
CREATE TABLE `{{prefix}}frame_home_menu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT 0,
  `cid` int(11) NULL DEFAULT NULL,
  `target` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT ' 本窗口/ 新窗口',
  `iconpic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `sort` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '排序',
  `siteid` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '前台菜单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_home_menu
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_home_menu_cate
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_home_menu_cate`;
CREATE TABLE `{{prefix}}frame_home_menu_cate`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `siteid` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '前台菜单分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_home_menu_cate
-- ----------------------------
INSERT INTO `{{prefix}}frame_home_menu_cate` VALUES (1, '主导航', 1);

-- ----------------------------
-- Table structure for pf_frame_hook
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_hook`;
CREATE TABLE `{{prefix}}frame_hook`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标识',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '钩子名',
  `param` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '携带参数',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述备注',
  `plugin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源应用插件',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '钩子' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_hook
-- ----------------------------
INSERT INTO `{{prefix}}frame_hook` VALUES (2, 'frame_login_end', '登录完成', '', '登录者信息', 'frame');
INSERT INTO `{{prefix}}frame_hook` VALUES (3, 'frame_reg_send_captcha', '注册发送验证码', '{\"code\":\"验证码\"}', '注册发送验证码', 'frame');
INSERT INTO `{{prefix}}frame_hook` VALUES (4, 'frame_login_send_captcha', '登录发送验证码', '{\"code\":\"验证码\"}', '登录发送验证码', 'frame');
INSERT INTO `{{prefix}}frame_hook` VALUES (5, 'frame_forgetpwd_phone', '手机方式找回密码', '{\"newpwd\":\"新密码\"}', '手机方式找回密码', 'frame');
INSERT INTO `{{prefix}}frame_hook` VALUES (6, 'frame_forgetpwd_email', '邮箱方式找回密码', '{\"newpwd\":\"新密码\"}', '邮箱方式找回密码', 'frame');

-- ----------------------------
-- Table structure for pf_frame_hook_event
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_hook_event`;
CREATE TABLE `{{prefix}}frame_hook_event`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hook` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'hook ident',
  `event` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'group/event',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '钩子执行的事件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_hook_event
-- ----------------------------
INSERT INTO `{{prefix}}frame_hook_event` VALUES (2, 'frame_login_before', 'chkupgrade/Index/index');

-- ----------------------------
-- Table structure for pf_frame_msg_channel
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_msg_channel`;
CREATE TABLE `{{prefix}}frame_msg_channel`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `extend` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扩展',
  `extendid` int(11) NULL DEFAULT NULL COMMENT '扩展ID',
  `methodid` int(11) NULL DEFAULT NULL COMMENT '方法ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '消息通道' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_msg_channel
-- ----------------------------
INSERT INTO `{{prefix}}frame_msg_channel` VALUES (4, '邮件发送', 'emailsms/Index/send', 21, 17);

-- ----------------------------
-- Table structure for pf_frame_msg_template
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_msg_template`;
CREATE TABLE `{{prefix}}frame_msg_template`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hookident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'HOOK标识',
  `msgid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `channel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发送通道',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '消息模板' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_msg_template
-- ----------------------------
INSERT INTO `{{prefix}}frame_msg_template` VALUES (3, 'frame_login_send_captcha', '', '登录验证码', '你的验证码为：{#code#}，有效期10分钟', ',4,');
INSERT INTO `{{prefix}}frame_msg_template` VALUES (5, 'frame_reg_send_captcha', '', '注册验证码', '你的验证码为：{#code#}，有效期10分钟', ',4,');
INSERT INTO `{{prefix}}frame_msg_template` VALUES (6, 'frame_forgetpwd_email', '', '你的密码已重置', '你的新密码：{#newpwd#}，请尽快登录后修改', ',4,');

-- ----------------------------
-- Table structure for pf_frame_organ_company
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_organ_company`;
CREATE TABLE `{{prefix}}frame_organ_company`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT 0,
  `type` tinyint(4) NULL DEFAULT 1 COMMENT '1单位 2 部门',
  `sort` int(11) NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '公司部门' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_organ_company
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_organ_post
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_organ_post`;
CREATE TABLE `{{prefix}}frame_organ_post`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '职位岗位表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_organ_post
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_plugin
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_plugin`;
CREATE TABLE `{{prefix}}frame_plugin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `logo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标识',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '扩展名',
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '描述',
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '作者',
  `wx` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `qq` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'QQ',
  `version` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '版本号',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '介绍页面',
  `upgrade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '检查升级的版本地址',
  `nextversion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '下一个可升级版本号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '应用插件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_plugin
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_region
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_region`;
CREATE TABLE `{{prefix}}frame_region`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `postal_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `regionid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `pid` int(11) NULL DEFAULT 0,
  `level` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3718 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '省份信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_region
-- ----------------------------
INSERT INTO `{{prefix}}frame_region` VALUES (1, '北京市', '100000', '110000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2, '北京市', '100000', '110100', 1, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3, '东城区', '100010', '110101', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (4, '西城区', '100032', '110102', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (5, '朝阳区', '100020', '110105', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (6, '丰台区', '100071', '110106', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (7, '石景山区', '100043', '110107', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (8, '海淀区', '100089', '110108', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (9, '门头沟区', '102300', '110109', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (10, '房山区', '102488', '110111', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (11, '通州区', '101100', '110112', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (12, '顺义区', '101300', '110113', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (13, '昌平区', '102200', '110114', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (14, '大兴区', '102600', '110115', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (15, '怀柔区', '101400', '110116', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (16, '平谷区', '101200', '110117', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (17, '密云区', '101500', '110118', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (18, '延庆区', '102100', '110119', 2, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (19, '天津市', '300000', '120000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (20, '天津市', '300000', '120100', 19, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (21, '和平区', '300041', '120101', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (22, '河东区', '300171', '120102', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (23, '河西区', '572000', '120103', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (24, '南开区', '300100', '120104', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (25, '河北区', '300143', '120105', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (26, '红桥区', '300131', '120106', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (27, '东丽区', '300300', '120110', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (28, '西青区', '300380', '120111', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (29, '津南区', '300350', '120112', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (30, '北辰区', '300400', '120113', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (31, '武清区', '301700', '120114', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (32, '宝坻区', '301800', '120115', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (33, '滨海新区', '300457', '120116', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (34, '宁河区', '300000', '120117', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (35, '静海区', '301600', '120118', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (36, '蓟州区', '301900', '120119', 20, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (37, '河北省', '0', '130000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (38, '石家庄市', '050000', '130100', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (39, '长安区', '050011', '130102', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (40, '桥西区', '050051', '130104', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (41, '新华区', '050051', '130105', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (42, '井陉矿区', '050100', '130107', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (43, '裕华区', '050081', '130108', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (44, '藁城区', '052160', '130109', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (45, '鹿泉区', '050200', '130110', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (46, '栾城区', '051430', '130111', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (47, '井陉县', '050000', '130121', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (48, '正定县', '050800', '130123', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (49, '行唐县', '050600', '130125', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (50, '灵寿县', '050500', '130126', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (51, '高邑县', '051330', '130127', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (52, '深泽县', '052560', '130128', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (53, '赞皇县', '051230', '130129', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (54, '无极县', '052400', '130130', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (55, '平山县', '050400', '130131', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (56, '元氏县', '051130', '130132', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (57, '赵县', '051530', '130133', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (58, '辛集市', '053800', '130181', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (59, '晋州市', '052200', '130183', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (60, '新乐市', '050700', '130184', 38, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (61, '唐山市', '063000', '130200', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (62, '路南区', '063017', '130202', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (63, '路北区', '063015', '130203', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (64, '古冶区', '063104', '130204', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (65, '开平区', '063021', '130205', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (66, '丰南区', '063300', '130207', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (67, '丰润区', '064000', '130208', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (68, '曹妃甸区', '064000', '130209', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (69, '滦南县', '063500', '130224', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (70, '乐亭县', '063600', '130225', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (71, '迁西县', '064300', '130227', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (72, '玉田县', '064100', '130229', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (73, '遵化市', '064200', '130281', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (74, '迁安市', '064400', '130283', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (75, '滦州市', '063700', '130284', 61, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (76, '秦皇岛市', '066000', '130300', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (77, '海港区', '066000', '130302', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (78, '山海关区', '066200', '130303', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (79, '北戴河区', '066100', '130304', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (80, '抚宁区', '066300', '130306', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (81, '青龙满族自治县', '066500', '130321', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (82, '昌黎县', '066600', '130322', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (83, '卢龙县', '066400', '130324', 76, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (84, '邯郸市', '056000', '130400', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (85, '邯山区', '056001', '130402', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (86, '丛台区', '056004', '130403', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (87, '复兴区', '056003', '130404', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (88, '峰峰矿区', '056200', '130406', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (89, '肥乡区', '057550', '130407', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (90, '永年区', '057151', '130408', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (91, '临漳县', '056600', '130423', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (92, '成安县', '056700', '130424', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (93, '大名县', '056900', '130425', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (94, '涉县', '056400', '130426', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (95, '磁县', '056500', '130427', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (96, '邱县', '057450', '130430', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (97, '鸡泽县', '057350', '130431', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (98, '广平县', '057650', '130432', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (99, '馆陶县', '057750', '130433', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (100, '魏县', '056800', '130434', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (101, '曲周县', '057250', '130435', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (102, '武安市', '056300', '130481', 84, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (103, '邢台市', '054000', '130500', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (104, '桥东区', '054001', '130502', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (105, '桥西区', '054000', '130503', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (106, '邢台县', '054001', '130521', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (107, '临城县', '054300', '130522', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (108, '内丘县', '054200', '130523', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (109, '柏乡县', '055450', '130524', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (110, '隆尧县', '055350', '130525', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (111, '任县', '055150', '130526', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (112, '南和县', '054400', '130527', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (113, '宁晋县', '055550', '130528', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (114, '巨鹿县', '055250', '130529', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (115, '新河县', '051730', '130530', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (116, '广宗县', '054600', '130531', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (117, '平乡县', '054500', '130532', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (118, '威县', '054700', '130533', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (119, '清河县', '054800', '130534', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (120, '临西县', '054900', '130535', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (121, '南宫市', '055750', '130581', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (122, '沙河市', '054100', '130582', 103, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (123, '保定市', '071000', '130600', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (124, '竞秀区', '071052', '130602', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (125, '莲池区', '071000', '130606', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (126, '满城区', '071000', '130607', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (127, '清苑区', '072150', '130608', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (128, '徐水区', '071100', '130609', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (129, '涞水县', '074100', '130623', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (130, '阜平县', '073200', '130624', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (131, '定兴县', '072650', '130626', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (132, '唐县', '072350', '130627', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (133, '高阳县', '071500', '130628', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (134, '容城县', '071700', '130629', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (135, '涞源县', '074300', '130630', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (136, '望都县', '072450', '130631', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (137, '安新县', '071600', '130632', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (138, '易县', '074200', '130633', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (139, '曲阳县', '073100', '130634', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (140, '蠡县', '071400', '130635', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (141, '顺平县', '072250', '130636', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (142, '博野县', '071300', '130637', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (143, '雄县', '071800', '130638', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (144, '涿州市', '072750', '130681', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (145, '定州市', '053800', '130682', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (146, '安国市', '071200', '130683', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (147, '高碑店市', '074000', '130684', 123, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (148, '张家口市', '075000', '130700', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (149, '桥东区', '075000', '130702', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (150, '桥西区', '075061', '130703', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (151, '宣化区', '075100', '130705', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (152, '下花园区', '075300', '130706', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (153, '万全区', '075100', '130708', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (154, '崇礼区', '075100', '130709', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (155, '张北县', '076450', '130722', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (156, '康保县', '076650', '130723', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (157, '沽源县', '076550', '130724', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (158, '尚义县', '076750', '130725', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (159, '蔚县', '075700', '130726', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (160, '阳原县', '075800', '130727', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (161, '怀安县', '076150', '130728', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (162, '怀来县', '075400', '130730', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (163, '涿鹿县', '075600', '130731', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (164, '赤城县', '075500', '130732', 148, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (165, '承德市', '067000', '130800', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (166, '双桥区', '400900', '130802', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (167, '双滦区', '067000', '130803', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (168, '鹰手营子矿区', '067200', '130804', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (169, '承德县', '067400', '130821', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (170, '兴隆县', '067300', '130822', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (171, '滦平县', '068250', '130824', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (172, '隆化县', '068150', '130825', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (173, '丰宁满族自治县', '068350', '130826', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (174, '宽城满族自治县', '067600', '130827', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (175, '围场满族蒙古族自治县', '068450', '130828', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (176, '平泉市', '067500', '130881', 165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (177, '沧州市', '061000', '130900', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (178, '新华区', '061000', '130902', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (179, '运河区', '061000', '130903', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (180, '沧县', '061000', '130921', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (181, '青县', '062650', '130922', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (182, '东光县', '061600', '130923', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (183, '海兴县', '061200', '130924', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (184, '盐山县', '061300', '130925', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (185, '肃宁县', '062350', '130926', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (186, '南皮县', '061500', '130927', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (187, '吴桥县', '061800', '130928', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (188, '献县', '062250', '130929', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (189, '孟村回族自治县', '061400', '130930', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (190, '泊头市', '062150', '130981', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (191, '任丘市', '062550', '130982', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (192, '黄骅市', '061100', '130983', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (193, '河间市', '062450', '130984', 177, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (194, '廊坊市', '065000', '131000', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (195, '安次区', '065000', '131002', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (196, '广阳区', '065000', '131003', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (197, '固安县', '065500', '131022', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (198, '永清县', '065600', '131023', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (199, '香河县', '065400', '131024', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (200, '大城县', '065900', '131025', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (201, '文安县', '065800', '131026', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (202, '大厂回族自治县', '065300', '131028', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (203, '霸州市', '065700', '131081', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (204, '三河市', '065200', '131082', 194, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (205, '衡水市', '053000', '131100', 37, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (206, '桃城区', '053000', '131102', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (207, '冀州区', '053000', '131103', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (208, '枣强县', '053100', '131121', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (209, '武邑县', '053400', '131122', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (210, '武强县', '053300', '131123', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (211, '饶阳县', '053900', '131124', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (212, '安平县', '053600', '131125', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (213, '故城县', '253800', '131126', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (214, '景县', '053500', '131127', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (215, '阜城县', '053700', '131128', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (216, '深州市', '053800', '131182', 205, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (217, '山西省', '0', '140000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (218, '太原市', '030000', '140100', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (219, '小店区', '030032', '140105', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (220, '迎泽区', '030024', '140106', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (221, '杏花岭区', '030001', '140107', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (222, '尖草坪区', '030003', '140108', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (223, '万柏林区', '030027', '140109', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (224, '晋源区', '030025', '140110', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (225, '清徐县', '030400', '140121', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (226, '阳曲县', '030100', '140122', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (227, '娄烦县', '030300', '140123', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (228, '古交市', '030200', '140181', 218, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (229, '大同市', '037000', '140200', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (230, '新荣区', '037002', '140212', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (231, '平城区', '037006', '140213', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (232, '云冈区', '037001', '140214', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (233, '云州区', '037000', '140215', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (234, '阳高县', '038100', '140221', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (235, '天镇县', '038200', '140222', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (236, '广灵县', '037500', '140223', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (237, '灵丘县', '034400', '140224', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (238, '浑源县', '037400', '140225', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (239, '左云县', '037100', '140226', 229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (240, '阳泉市', '045000', '140300', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (241, '城区', '045000', '140302', 240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (242, '矿区', '045000', '140303', 240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (243, '郊区', '045011', '140311', 240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (244, '平定县', '045200', '140321', 240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (245, '盂县', '045100', '140322', 240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (246, '长治市', '046000', '140400', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (247, '潞州区', '046000', '140403', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (248, '上党区', '047100', '140404', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (249, '屯留区', '046100', '140405', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (250, '潞城区', '047500', '140406', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (251, '襄垣县', '046200', '140423', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (252, '平顺县', '047400', '140425', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (253, '黎城县', '047600', '140426', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (254, '壶关县', '047300', '140427', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (255, '长子县', '046600', '140428', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (256, '武乡县', '046300', '140429', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (257, '沁县', '046400', '140430', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (258, '沁源县', '046500', '140431', 246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (259, '晋城市', '048000', '140500', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (260, '城区', '048000', '140502', 259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (261, '沁水县', '048200', '140521', 259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (262, '阳城县', '048100', '140522', 259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (263, '陵川县', '048300', '140524', 259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (264, '泽州县', '048012', '140525', 259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (265, '高平市', '048400', '140581', 259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (266, '朔州市', '038500', '140600', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (267, '朔城区', '038500', '140602', 266, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (268, '平鲁区', '038600', '140603', 266, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (269, '山阴县', '036900', '140621', 266, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (270, '应县', '037600', '140622', 266, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (271, '右玉县', '037200', '140623', 266, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (272, '怀仁市', '038300', '140681', 266, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (273, '晋中市', '038300', '140700', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (274, '榆次区', '030600', '140702', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (275, '太谷区', '030800', '140703', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (276, '榆社县', '031800', '140721', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (277, '左权县', '032600', '140722', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (278, '和顺县', '032700', '140723', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (279, '昔阳县', '045300', '140724', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (280, '寿阳县', '045400', '140725', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (281, '祁县', '030900', '140727', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (282, '平遥县', '031100', '140728', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (283, '灵石县', '031300', '140729', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (284, '介休市', '031200', '140781', 273, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (285, '运城市', '044000', '140800', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (286, '盐湖区', '044000', '140802', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (287, '临猗县', '044100', '140821', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (288, '万荣县', '044200', '140822', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (289, '闻喜县', '043800', '140823', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (290, '稷山县', '043200', '140824', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (291, '新绛县', '043100', '140825', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (292, '绛县', '043600', '140826', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (293, '垣曲县', '043700', '140827', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (294, '夏县', '044400', '140828', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (295, '平陆县', '044300', '140829', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (296, '芮城县', '044600', '140830', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (297, '永济市', '044500', '140881', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (298, '河津市', '043300', '140882', 285, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (299, '忻州市', '034000', '140900', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (300, '忻府区', '034000', '140902', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (301, '定襄县', '035400', '140921', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (302, '五台县', '035500', '140922', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (303, '代县', '034200', '140923', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (304, '繁峙县', '034300', '140924', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (305, '宁武县', '036700', '140925', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (306, '静乐县', '035100', '140926', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (307, '神池县', '036100', '140927', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (308, '五寨县', '036200', '140928', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (309, '岢岚县', '036300', '140929', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (310, '河曲县', '036500', '140930', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (311, '保德县', '036600', '140931', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (312, '偏关县', '036400', '140932', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (313, '原平市', '034100', '140981', 299, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (314, '临汾市', '041000', '141000', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (315, '尧都区', '041000', '141002', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (316, '曲沃县', '043400', '141021', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (317, '翼城县', '043500', '141022', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (318, '襄汾县', '041500', '141023', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (319, '洪洞县', '031600', '141024', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (320, '古县', '042400', '141025', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (321, '安泽县', '042500', '141026', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (322, '浮山县', '042600', '141027', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (323, '吉县', '042200', '141028', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (324, '乡宁县', '042100', '141029', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (325, '大宁县', '042300', '141030', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (326, '隰县', '041300', '141031', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (327, '永和县', '041400', '141032', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (328, '蒲县', '041200', '141033', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (329, '汾西县', '031500', '141034', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (330, '侯马市', '043007', '141081', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (331, '霍州市', '031400', '141082', 314, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (332, '吕梁市', '033000', '141100', 217, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (333, '离石区', '033000', '141102', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (334, '文水县', '032100', '141121', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (335, '交城县', '030500', '141122', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (336, '兴县', '033600', '141123', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (337, '临县', '033200', '141124', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (338, '柳林县', '033300', '141125', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (339, '石楼县', '032500', '141126', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (340, '岚县', '033500', '141127', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (341, '方山县', '033100', '141128', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (342, '中阳县', '033400', '141129', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (343, '交口县', '032400', '141130', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (344, '孝义市', '032300', '141181', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (345, '汾阳市', '032200', '141182', 332, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (346, '内蒙古自治区', '0', '150000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (347, '呼和浩特市', '010000', '150100', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (348, '新城区', '010030', '150102', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (349, '回民区', '010030', '150103', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (350, '玉泉区', '010020', '150104', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (351, '赛罕区', '010020', '150105', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (352, '土默特左旗', '010100', '150121', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (353, '托克托县', '010200', '150122', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (354, '和林格尔县', '011500', '150123', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (355, '清水河县', '011600', '150124', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (356, '武川县', '011700', '150125', 347, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (357, '包头市', '014000', '150200', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (358, '东河区', '014040', '150202', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (359, '昆都仑区', '014010', '150203', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (360, '青山区', '014030', '150204', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (361, '石拐区', '014070', '150205', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (362, '白云鄂博矿区', '014080', '150206', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (363, '九原区', '014060', '150207', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (364, '土默特右旗', '014100', '150221', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (365, '固阳县', '014200', '150222', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (366, '达尔罕茂明安联合旗', '014500', '150223', 357, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (367, '乌海市', '016000', '150300', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (368, '海勃湾区', '016000', '150302', 367, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (369, '海南区', '016030', '150303', 367, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (370, '乌达区', '016040', '150304', 367, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (371, '赤峰市', '024000', '150400', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (372, '红山区', '024020', '150402', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (373, '元宝山区', '024076', '150403', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (374, '松山区', '024005', '150404', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (375, '阿鲁科尔沁旗', '025550', '150421', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (376, '巴林左旗', '025450', '150422', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (377, '巴林右旗', '025150', '150423', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (378, '林西县', '025250', '150424', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (379, '克什克腾旗', '025350', '150425', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (380, '翁牛特旗', '024500', '150426', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (381, '喀喇沁旗', '024400', '150428', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (382, '宁城县', '024200', '150429', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (383, '敖汉旗', '024300', '150430', 371, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (384, '通辽市', '028000', '150500', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (385, '科尔沁区', '028000', '150502', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (386, '科尔沁左翼中旗', '029300', '150521', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (387, '科尔沁左翼后旗', '028100', '150522', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (388, '开鲁县', '028400', '150523', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (389, '库伦旗', '028200', '150524', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (390, '奈曼旗', '028300', '150525', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (391, '扎鲁特旗', '029100', '150526', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (392, '霍林郭勒市', '029200', '150581', 384, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (393, '鄂尔多斯市', '017000', '150600', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (394, '东胜区', '017000', '150602', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (395, '康巴什区', '017010', '150603', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (396, '达拉特旗', '014300', '150621', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (397, '准格尔旗', '017100', '150622', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (398, '鄂托克前旗', '016200', '150623', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (399, '鄂托克旗', '016100', '150624', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (400, '杭锦旗', '017400', '150625', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (401, '乌审旗', '017300', '150626', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (402, '伊金霍洛旗', '017200', '150627', 393, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (403, '呼伦贝尔市', '021000', '150700', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (404, '海拉尔区', '021000', '150702', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (405, '扎赉诺尔区', '021000', '150703', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (406, '阿荣旗', '162750', '150721', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (407, '莫力达瓦达斡尔族自治旗', '162850', '150722', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (408, '鄂伦春自治旗', '165450', '150723', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (409, '鄂温克族自治旗', '021100', '150724', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (410, '陈巴尔虎旗', '021500', '150725', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (411, '新巴尔虎左旗', '021200', '150726', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (412, '新巴尔虎右旗', '021300', '150727', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (413, '满洲里市', '021400', '150781', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (414, '牙克石市', '022150', '150782', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (415, '扎兰屯市', '162650', '150783', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (416, '额尔古纳市', '022250', '150784', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (417, '根河市', '022350', '150785', 403, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (418, '巴彦淖尔市', '015000', '150800', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (419, '临河区', '015001', '150802', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (420, '五原县', '015100', '150821', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (421, '磴口县', '015200', '150822', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (422, '乌拉特前旗', '014400', '150823', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (423, '乌拉特中旗', '015300', '150824', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (424, '乌拉特后旗', '015500', '150825', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (425, '杭锦后旗', '015400', '150826', 418, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (426, '乌兰察布市', '012000', '150900', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (427, '集宁区', '012000', '150902', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (428, '卓资县', '012300', '150921', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (429, '化德县', '013350', '150922', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (430, '商都县', '013450', '150923', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (431, '兴和县', '013650', '150924', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (432, '凉城县', '013750', '150925', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (433, '察哈尔右翼前旗', '012200', '150926', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (434, '察哈尔右翼中旗', '013550', '150927', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (435, '察哈尔右翼后旗', '012400', '150928', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (436, '四子王旗', '011800', '150929', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (437, '丰镇市', '012100', '150981', 426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (438, '兴安盟', '137400', '152200', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (439, '乌兰浩特市', '137400', '152201', 438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (440, '阿尔山市', '137400', '152202', 438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (441, '科尔沁右翼前旗', '137400', '152221', 438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (442, '科尔沁右翼中旗', '029400', '152222', 438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (443, '扎赉特旗', '137600', '152223', 438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (444, '突泉县', '137500', '152224', 438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (445, '锡林郭勒盟', '026000', '152500', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (446, '二连浩特市', '012100', '152501', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (447, '锡林浩特市', '012100', '152502', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (448, '阿巴嘎旗', '012100', '152522', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (449, '苏尼特左旗', '012100', '152523', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (450, '苏尼特右旗', '012100', '152524', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (451, '东乌珠穆沁旗', '012100', '152525', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (452, '西乌珠穆沁旗', '012100', '152526', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (453, '太仆寺旗', '012100', '152527', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (454, '镶黄旗', '012100', '152528', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (455, '正镶白旗', '012100', '152529', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (456, '正蓝旗', '012100', '152530', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (457, '多伦县', '012100', '152531', 445, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (458, '阿拉善盟', '750300', '152900', 346, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (459, '阿拉善左旗', '750300', '152921', 458, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (460, '阿拉善右旗', '737300', '152922', 458, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (461, '额济纳旗', '735400', '152923', 458, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (462, '辽宁省', '0', '210000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (463, '沈阳市', '110000', '210100', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (464, '和平区', '110001', '210102', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (465, '沈河区', '110013', '210103', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (466, '大东区', '110041', '210104', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (467, '皇姑区', '110031', '210105', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (468, '铁西区', '114013', '210106', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (469, '苏家屯区', '110101', '210111', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (470, '浑南区', '110101', '210112', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (471, '沈北新区', '110121', '210113', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (472, '于洪区', '110141', '210114', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (473, '辽中区', '110200', '210115', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (474, '康平县', '110500', '210123', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (475, '法库县', '110400', '210124', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (476, '新民市', '110300', '210181', 463, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (477, '大连市', '116000', '210200', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (478, '中山区', '116001', '210202', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (479, '西岗区', '116011', '210203', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (480, '沙河口区', '116021', '210204', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (481, '甘井子区', '116033', '210211', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (482, '旅顺口区', '116041', '210212', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (483, '金州区', '116100', '210213', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (484, '普兰店区', '116200', '210214', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (485, '长海县', '116500', '210224', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (486, '瓦房店市', '116300', '210281', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (487, '庄河市', '116400', '210283', 477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (488, '鞍山市', '114000', '210300', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (489, '铁东区', '114001', '210302', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (490, '铁西区', '136000', '210303', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (491, '立山区', '114031', '210304', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (492, '千山区', '114041', '210311', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (493, '台安县', '114100', '210321', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (494, '岫岩满族自治县', '114300', '210323', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (495, '海城市', '114200', '210381', 488, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (496, '抚顺市', '113000', '210400', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (497, '新抚区', '113008', '210402', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (498, '东洲区', '113003', '210403', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (499, '望花区', '113001', '210404', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (500, '顺城区', '113006', '210411', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (501, '抚顺县', '113006', '210421', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (502, '新宾满族自治县', '113200', '210422', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (503, '清原满族自治县', '113300', '210423', 496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (504, '本溪市', '117000', '210500', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (505, '平山区', '117000', '210502', 504, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (506, '溪湖区', '117002', '210503', 504, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (507, '明山区', '117021', '210504', 504, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (508, '南芬区', '117014', '210505', 504, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (509, '本溪满族自治县', '117100', '210521', 504, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (510, '桓仁满族自治县', '117200', '210522', 504, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (511, '丹东市', '118000', '210600', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (512, '元宝区', '118000', '210602', 511, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (513, '振兴区', '118002', '210603', 511, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (514, '振安区', '118001', '210604', 511, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (515, '宽甸满族自治县', '118200', '210624', 511, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (516, '东港市', '118300', '210681', 511, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (517, '凤城市', '118100', '210682', 511, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (518, '锦州市', '121000', '210700', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (519, '古塔区', '121001', '210702', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (520, '凌河区', '121000', '210703', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (521, '太和区', '121011', '210711', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (522, '黑山县', '121400', '210726', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (523, '义县', '121100', '210727', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (524, '凌海市', '121200', '210781', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (525, '北镇市', '121300', '210782', 518, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (526, '营口市', '115000', '210800', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (527, '站前区', '115002', '210802', 526, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (528, '西市区', '115004', '210803', 526, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (529, '鲅鱼圈区', '115004', '210804', 526, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (530, '老边区', '115005', '210811', 526, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (531, '盖州市', '115200', '210881', 526, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (532, '大石桥市', '115100', '210882', 526, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (533, '阜新市', '123000', '210900', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (534, '海州区', '123000', '210902', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (535, '新邱区', '123005', '210903', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (536, '太平区', '123003', '210904', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (537, '清河门区', '123006', '210905', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (538, '细河区', '123000', '210911', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (539, '阜新蒙古族自治县', '123100', '210921', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (540, '彰武县', '123200', '210922', 533, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (541, '辽阳市', '111000', '211000', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (542, '白塔区', '111000', '211002', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (543, '文圣区', '111000', '211003', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (544, '宏伟区', '111003', '211004', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (545, '弓长岭区', '111008', '211005', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (546, '太子河区', '111000', '211011', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (547, '辽阳县', '111200', '211021', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (548, '灯塔市', '111300', '211081', 541, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (549, '盘锦市', '124000', '211100', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (550, '双台子区', '124000', '211102', 549, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (551, '兴隆台区', '124010', '211103', 549, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (552, '大洼区', '124200', '211104', 549, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (553, '盘山县', '124000', '211122', 549, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (554, '铁岭市', '112000', '211200', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (555, '银州区', '112000', '211202', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (556, '清河区', '112003', '211204', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (557, '铁岭县', '112000', '211221', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (558, '西丰县', '112400', '211223', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (559, '昌图县', '112500', '211224', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (560, '调兵山市', '112700', '211281', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (561, '开原市', '112300', '211282', 554, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (562, '朝阳市', '122000', '211300', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (563, '双塔区', '122000', '211302', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (564, '龙城区', '122000', '211303', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (565, '朝阳县', '122000', '211321', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (566, '建平县', '122400', '211322', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (567, '喀喇沁左翼蒙古族自治县', '122300', '211324', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (568, '北票市', '122100', '211381', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (569, '凌源市', '122500', '211382', 562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (570, '葫芦岛市', '125000', '211400', 462, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (571, '连山区', '125001', '211402', 570, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (572, '龙港区', '125003', '211403', 570, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (573, '南票区', '125027', '211404', 570, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (574, '绥中县', '125200', '211421', 570, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (575, '建昌县', '125300', '211422', 570, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (576, '兴城市', '125100', '211481', 570, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (577, '吉林省', '0', '220000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (578, '长春市', '130000', '220100', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (579, '南关区', '130022', '220102', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (580, '宽城区', '130051', '220103', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (581, '朝阳区', '130012', '220104', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (582, '二道区', '130031', '220105', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (583, '绿园区', '130062', '220106', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (584, '双阳区', '130600', '220112', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (585, '九台区', '130500', '220113', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (586, '农安县', '130200', '220122', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (587, '榆树市', '130400', '220182', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (588, '德惠市', '130300', '220183', 578, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (589, '吉林市', '132000', '220200', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (590, '昌邑区', '132002', '220202', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (591, '龙潭区', '132021', '220203', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (592, '船营区', '132011', '220204', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (593, '丰满区', '132013', '220211', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (594, '永吉县', '132200', '220221', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (595, '蛟河市', '132500', '220281', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (596, '桦甸市', '132400', '220282', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (597, '舒兰市', '132600', '220283', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (598, '磐石市', '132300', '220284', 589, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (599, '四平市', '136000', '220300', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (600, '铁西区', '136000', '220302', 599, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (601, '铁东区', '136001', '220303', 599, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (602, '梨树县', '136500', '220322', 599, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (603, '伊通满族自治县', '130700', '220323', 599, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (604, '公主岭市', '136100', '220381', 599, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (605, '双辽市', '136400', '220382', 599, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (606, '辽源市', '136200', '220400', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (607, '龙山区', '136200', '220402', 606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (608, '西安区', '136201', '220403', 606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (609, '东丰县', '136300', '220421', 606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (610, '东辽县', '136600', '220422', 606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (611, '通化市', '134000', '220500', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (612, '东昌区', '134001', '220502', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (613, '二道江区', '134003', '220503', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (614, '通化县', '134100', '220521', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (615, '辉南县', '135100', '220523', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (616, '柳河县', '135300', '220524', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (617, '梅河口市', '135000', '220581', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (618, '集安市', '134200', '220582', 611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (619, '白山市', '134300', '220600', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (620, '浑江区', '134300', '220602', 619, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (621, '江源区', '134300', '220605', 619, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (622, '抚松县', '134500', '220621', 619, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (623, '靖宇县', '135200', '220622', 619, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (624, '长白朝鲜族自治县', '134400', '220623', 619, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (625, '临江市', '134600', '220681', 619, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (626, '松原市', '138000', '220700', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (627, '宁江区', '138000', '220702', 626, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (628, '前郭尔罗斯蒙古族自治县', '138000', '220721', 626, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (629, '长岭县', '131500', '220722', 626, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (630, '乾安县', '131400', '220723', 626, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (631, '扶余市', '131200', '220781', 626, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (632, '白城市', '137000', '220800', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (633, '洮北区', '137000', '220802', 632, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (634, '镇赉县', '137300', '220821', 632, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (635, '通榆县', '137200', '220822', 632, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (636, '洮南市', '137100', '220881', 632, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (637, '大安市', '131300', '220882', 632, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (638, '延边朝鲜族自治州', '133000', '222400', 577, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (639, '延吉市', '133000', '222401', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (640, '图们市', '133100', '222402', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (641, '敦化市', '133700', '222403', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (642, '珲春市', '133300', '222404', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (643, '龙井市', '133400', '222405', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (644, '和龙市', '133500', '222406', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (645, '汪清县', '133200', '222424', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (646, '安图县', '133600', '222426', 638, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (647, '黑龙江省', '0', '230000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (648, '哈尔滨市', '150000', '230100', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (649, '道里区', '150010', '230102', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (650, '南岗区', '150006', '230103', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (651, '道外区', '150020', '230104', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (652, '平房区', '150060', '230108', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (653, '松北区', '150028', '230109', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (654, '香坊区', '150036', '230110', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (655, '呼兰区', '150500', '230111', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (656, '阿城区', '150300', '230112', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (657, '双城区', '150100', '230113', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (658, '依兰县', '154800', '230123', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (659, '方正县', '150800', '230124', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (660, '宾县', '150400', '230125', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (661, '巴彦县', '151800', '230126', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (662, '木兰县', '151900', '230127', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (663, '通河县', '150900', '230128', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (664, '延寿县', '150700', '230129', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (665, '尚志市', '150600', '230183', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (666, '五常市', '150200', '230184', 648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (667, '齐齐哈尔市', '161000', '230200', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (668, '龙沙区', '161000', '230202', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (669, '建华区', '161006', '230203', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (670, '铁锋区', '161000', '230204', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (671, '昂昂溪区', '161000', '230205', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (672, '富拉尔基区', '161041', '230206', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (673, '碾子山区', '161046', '230207', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (674, '梅里斯达斡尔族区', '161021', '230208', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (675, '龙江县', '161100', '230221', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (676, '依安县', '161500', '230223', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (677, '泰来县', '162400', '230224', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (678, '甘南县', '162100', '230225', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (679, '富裕县', '161200', '230227', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (680, '克山县', '161600', '230229', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (681, '克东县', '164800', '230230', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (682, '拜泉县', '164700', '230231', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (683, '讷河市', '161300', '230281', 667, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (684, '鸡西市', '158100', '230300', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (685, '鸡冠区', '158100', '230302', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (686, '恒山区', '158130', '230303', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (687, '滴道区', '158150', '230304', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (688, '梨树区', '158160', '230305', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (689, '城子河区', '158170', '230306', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (690, '麻山区', '158180', '230307', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (691, '鸡东县', '158200', '230321', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (692, '虎林市', '158400', '230381', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (693, '密山市', '158300', '230382', 684, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (694, '鹤岗市', '154100', '230400', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (695, '向阳区', '154100', '230402', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (696, '工农区', '154101', '230403', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (697, '南山区', '154104', '230404', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (698, '兴安区', '154102', '230405', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (699, '东山区', '522031', '230406', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (700, '兴山区', '154105', '230407', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (701, '萝北县', '154200', '230421', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (702, '绥滨县', '156200', '230422', 694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (703, '双鸭山市', '155100', '230500', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (704, '尖山区', '155100', '230502', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (705, '岭东区', '155120', '230503', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (706, '四方台区', '155130', '230505', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (707, '宝山区', '155131', '230506', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (708, '集贤县', '155900', '230521', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (709, '友谊县', '155800', '230522', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (710, '宝清县', '155600', '230523', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (711, '饶河县', '155700', '230524', 703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (712, '大庆市', '163000', '230600', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (713, '萨尔图区', '163001', '230602', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (714, '龙凤区', '163711', '230603', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (715, '让胡路区', '163712', '230604', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (716, '红岗区', '163511', '230605', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (717, '大同区', '163515', '230606', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (718, '肇州县', '166400', '230621', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (719, '肇源县', '166500', '230622', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (720, '林甸县', '166300', '230623', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (721, '杜尔伯特蒙古族自治县', '166200', '230624', 712, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (722, '伊春市', '153000', '230700', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (723, '伊美区', '153000', '230717', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (724, '乌翠区', '153013', '230718', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (725, '友好区', '153031', '230719', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (726, '嘉荫县', '153200', '230722', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (727, '汤旺县', '153037', '230723', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (728, '丰林县', '153036', '230724', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (729, '大箐山县', '153106', '230725', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (730, '南岔县', '153100', '230726', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (731, '金林区', '153026', '230751', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (732, '铁力市', '152500', '230781', 722, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (733, '佳木斯市', '154000', '230800', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (734, '向阳区', '154002', '230803', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (735, '前进区', '154002', '230804', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (736, '东风区', '154005', '230805', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (737, '郊区', '244000', '230811', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (738, '桦南县', '154400', '230822', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (739, '桦川县', '154300', '230826', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (740, '汤原县', '154700', '230828', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (741, '同江市', '156400', '230881', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (742, '富锦市', '156100', '230882', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (743, '抚远市', '156500', '230883', 733, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (744, '七台河市', '154600', '230900', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (745, '新兴区', '154604', '230902', 744, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (746, '桃山区', '154600', '230903', 744, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (747, '茄子河区', '154622', '230904', 744, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (748, '勃利县', '154500', '230921', 744, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (749, '牡丹江市', '157000', '231000', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (750, '东安区', '157000', '231002', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (751, '阳明区', '157013', '231003', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (752, '爱民区', '157009', '231004', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (753, '西安区', '157000', '231005', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (754, '林口县', '157600', '231025', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (755, '绥芬河市', '157300', '231081', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (756, '海林市', '157100', '231083', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (757, '宁安市', '157400', '231084', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (758, '穆棱市', '157500', '231085', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (759, '东宁市', '157200', '231086', 749, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (760, '黑河市', '164300', '231100', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (761, '爱辉区', '164300', '231102', 760, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (762, '逊克县', '164400', '231123', 760, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (763, '孙吴县', '164200', '231124', 760, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (764, '北安市', '164000', '231181', 760, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (765, '五大连池市', '164100', '231182', 760, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (766, '嫩江市', '161400', '231183', 760, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (767, '绥化市', '152000', '231200', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (768, '北林区', '152000', '231202', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (769, '望奎县', '152100', '231221', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (770, '兰西县', '151500', '231222', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (771, '青冈县', '151600', '231223', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (772, '庆安县', '152400', '231224', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (773, '明水县', '151700', '231225', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (774, '绥棱县', '152200', '231226', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (775, '安达市', '151400', '231281', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (776, '肇东市', '151100', '231282', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (777, '海伦市', '152300', '231283', 767, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (778, '大兴安岭地区', '165000', '232700', 647, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (779, '漠河市', '165300', '232701', 778, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (780, '呼玛县', '165100', '232721', 778, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (781, '塔河县', '165200', '232722', 778, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (782, '上海市', '200000', '310000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (783, '上海市', '200000', '310100', 782, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (784, '黄浦区', '200001', '310101', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (785, '徐汇区', '200030', '310104', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (786, '长宁区', '200050', '310105', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (787, '静安区', '200050', '310106', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (788, '普陀区', '200333', '310107', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (789, '虹口区', '200080', '310109', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (790, '杨浦区', '200082', '310110', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (791, '闵行区', '201100', '310112', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (792, '宝山区', '201900', '310113', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (793, '嘉定区', '201800', '310114', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (794, '浦东新区', '200135', '310115', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (795, '金山区', '200540', '310116', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (796, '松江区', '201600', '310117', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (797, '青浦区', '201700', '310118', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (798, '奉贤区', '201400', '310120', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (799, '崇明区', '202150', '310151', 783, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (800, '江苏省', '0', '320000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (801, '南京市', '210000', '320100', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (802, '玄武区', '210018', '320102', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (803, '秦淮区', '210001', '320104', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (804, '建邺区', '210004', '320105', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (805, '鼓楼区', '210009', '320106', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (806, '浦口区', '211800', '320111', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (807, '栖霞区', '210046', '320113', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (808, '雨花台区', '210012', '320114', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (809, '江宁区', '211100', '320115', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (810, '六合区', '211500', '320116', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (811, '溧水区', '211200', '320117', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (812, '高淳区', '211300', '320118', 801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (813, '无锡市', '214000', '320200', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (814, '锡山区', '214021', '320205', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (815, '惠山区', '214021', '320206', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (816, '滨湖区', '214062', '320211', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (817, '梁溪区', '214400', '320213', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (818, '新吴区', '214200', '320214', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (819, '江阴市', '214400', '320281', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (820, '宜兴市', '214200', '320282', 813, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (821, '徐州市', '221000', '320300', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (822, '鼓楼区', '221005', '320302', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (823, '云龙区', '221009', '320303', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (824, '贾汪区', '221011', '320305', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (825, '泉山区', '221006', '320311', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (826, '铜山区', '221000', '320312', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (827, '丰县', '221700', '320321', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (828, '沛县', '221600', '320322', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (829, '睢宁县', '221200', '320324', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (830, '新沂市', '221400', '320381', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (831, '邳州市', '221300', '320382', 821, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (832, '常州市', '213000', '320400', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (833, '天宁区', '213003', '320402', 832, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (834, '钟楼区', '213002', '320404', 832, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (835, '新北区', '213001', '320411', 832, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (836, '武进区', '213161', '320412', 832, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (837, '金坛区', '213200', '320413', 832, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (838, '溧阳市', '213300', '320481', 832, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (839, '苏州市', '215000', '320500', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (840, '虎丘区', '215004', '320505', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (841, '吴中区', '215128', '320506', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (842, '相城区', '215131', '320507', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (843, '姑苏区', '215000', '320508', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (844, '吴江区', '215000', '320509', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (845, '常熟市', '215500', '320581', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (846, '张家港市', '215600', '320582', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (847, '昆山市', '215300', '320583', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (848, '太仓市', '215400', '320585', 839, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (849, '南通市', '226000', '320600', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (850, '崇川区', '226001', '320602', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (851, '港闸区', '226001', '320611', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (852, '通州区', '226300', '320612', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (853, '如东县', '226400', '320623', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (854, '启东市', '226200', '320681', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (855, '如皋市', '226500', '320682', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (856, '海门市', '226100', '320684', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (857, '海安市', '226600', '320685', 849, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (858, '连云港市', '222000', '320700', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (859, '连云区', '222042', '320703', 858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (860, '海州区', '222023', '320706', 858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (861, '赣榆区', '222100', '320707', 858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (862, '东海县', '222300', '320722', 858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (863, '灌云县', '222200', '320723', 858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (864, '灌南县', '223500', '320724', 858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (865, '淮安市', '223001', '320800', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (866, '淮安区', '223001', '320803', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (867, '淮阴区', '223300', '320804', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (868, '清江浦区', '223002', '320812', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (869, '洪泽区', '223100', '320813', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (870, '涟水县', '223400', '320826', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (871, '盱眙县', '211700', '320830', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (872, '金湖县', '211600', '320831', 865, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (873, '盐城市', '224000', '320900', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (874, '亭湖区', '224005', '320902', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (875, '盐都区', '224055', '320903', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (876, '大丰区', '224100', '320904', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (877, '响水县', '224600', '320921', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (878, '滨海县', '224500', '320922', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (879, '阜宁县', '224400', '320923', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (880, '射阳县', '224300', '320924', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (881, '建湖县', '224700', '320925', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (882, '东台市', '224200', '320981', 873, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (883, '扬州市', '225000', '321000', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (884, '广陵区', '225002', '321002', 883, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (885, '邗江区', '225002', '321003', 883, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (886, '江都区', '225200', '321012', 883, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (887, '宝应县', '225800', '321023', 883, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (888, '仪征市', '211400', '321081', 883, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (889, '高邮市', '225600', '321084', 883, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (890, '镇江市', '212000', '321100', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (891, '京口区', '212001', '321102', 890, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (892, '润州区', '212004', '321111', 890, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (893, '丹徒区', '212001', '321112', 890, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (894, '丹阳市', '212300', '321181', 890, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (895, '扬中市', '212200', '321182', 890, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (896, '句容市', '212400', '321183', 890, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (897, '泰州市', '225300', '321200', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (898, '海陵区', '225300', '321202', 897, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (899, '高港区', '225321', '321203', 897, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (900, '姜堰区', '225500', '321204', 897, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (901, '兴化市', '225700', '321281', 897, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (902, '靖江市', '214500', '321282', 897, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (903, '泰兴市', '225400', '321283', 897, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (904, '宿迁市', '223800', '321300', 800, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (905, '宿城区', '223800', '321302', 904, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (906, '宿豫区', '223800', '321311', 904, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (907, '沭阳县', '223600', '321322', 904, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (908, '泗阳县', '223700', '321323', 904, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (909, '泗洪县', '223900', '321324', 904, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (910, '浙江省', '0', '330000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (911, '杭州市', '310000', '330100', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (912, '上城区', '310002', '330102', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (913, '下城区', '310006', '330103', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (914, '江干区', '310016', '330104', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (915, '拱墅区', '310011', '330105', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (916, '西湖区', '310013', '330106', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (917, '滨江区', '310051', '330108', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (918, '萧山区', '311200', '330109', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (919, '余杭区', '311100', '330110', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (920, '富阳区', '311400', '330111', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (921, '临安区', '311300', '330112', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (922, '桐庐县', '311500', '330122', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (923, '淳安县', '311700', '330127', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (924, '建德市', '311600', '330182', 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (925, '宁波市', '315000', '330200', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (926, '海曙区', '315000', '330203', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (927, '江北区', '315040', '330205', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (928, '北仑区', '315800', '330206', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (929, '镇海区', '315200', '330211', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (930, '鄞州区', '315100', '330212', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (931, '奉化区', '315500', '330213', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (932, '象山县', '315700', '330225', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (933, '宁海县', '315600', '330226', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (934, '余姚市', '315400', '330281', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (935, '慈溪市', '315300', '330282', 925, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (936, '温州市', '325000', '330300', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (937, '鹿城区', '325000', '330302', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (938, '龙湾区', '325013', '330303', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (939, '瓯海区', '325005', '330304', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (940, '洞头区', '325700', '330305', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (941, '永嘉县', '315100', '330324', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (942, '平阳县', '325400', '330326', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (943, '苍南县', '325800', '330327', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (944, '文成县', '325300', '330328', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (945, '泰顺县', '325500', '330329', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (946, '瑞安市', '325200', '330381', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (947, '乐清市', '325600', '330382', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (948, '龙港市', '325802', '330383', 936, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (949, '嘉兴市', '314000', '330400', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (950, '南湖区', '314001', '330402', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (951, '秀洲区', '314001', '330411', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (952, '嘉善县', '314100', '330421', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (953, '海盐县', '314300', '330424', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (954, '海宁市', '314400', '330481', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (955, '平湖市', '314200', '330482', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (956, '桐乡市', '314500', '330483', 949, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (957, '湖州市', '313000', '330500', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (958, '吴兴区', '313000', '330502', 957, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (959, '南浔区', '313009', '330503', 957, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (960, '德清县', '313200', '330521', 957, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (961, '长兴县', '313100', '330522', 957, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (962, '安吉县', '313300', '330523', 957, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (963, '绍兴市', '312000', '330600', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (964, '越城区', '312000', '330602', 963, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (965, '柯桥区', '312000', '330603', 963, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (966, '上虞区', '312300', '330604', 963, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (967, '新昌县', '312500', '330624', 963, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (968, '诸暨市', '311800', '330681', 963, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (969, '嵊州市', '312400', '330683', 963, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (970, '金华市', '321000', '330700', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (971, '婺城区', '321000', '330702', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (972, '金东区', '321000', '330703', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (973, '武义县', '321200', '330723', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (974, '浦江县', '322200', '330726', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (975, '磐安县', '322300', '330727', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (976, '兰溪市', '321100', '330781', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (977, '义乌市', '322000', '330782', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (978, '东阳市', '322100', '330783', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (979, '永康市', '321300', '330784', 970, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (980, '衢州市', '324000', '330800', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (981, '柯城区', '324100', '330802', 980, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (982, '衢江区', '324022', '330803', 980, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (983, '常山县', '324200', '330822', 980, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (984, '开化县', '324300', '330824', 980, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (985, '龙游县', '324400', '330825', 980, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (986, '江山市', '324100', '330881', 980, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (987, '舟山市', '316000', '330900', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (988, '定海区', '316000', '330902', 987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (989, '普陀区', '316100', '330903', 987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (990, '岱山县', '316200', '330921', 987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (991, '嵊泗县', '202450', '330922', 987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (992, '台州市', '318000', '331000', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (993, '椒江区', '318000', '331002', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (994, '黄岩区', '318020', '331003', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (995, '路桥区', '318050', '331004', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (996, '三门县', '317100', '331022', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (997, '天台县', '317200', '331023', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (998, '仙居县', '317300', '331024', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (999, '温岭市', '317500', '331081', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1000, '临海市', '317000', '331082', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1001, '玉环市', '317600', '331083', 992, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1002, '丽水市', '323000', '331100', 910, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1003, '莲都区', '323000', '331102', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1004, '青田县', '323900', '331121', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1005, '缙云县', '321400', '331122', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1006, '遂昌县', '323300', '331123', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1007, '松阳县', '323400', '331124', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1008, '云和县', '323600', '331125', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1009, '庆元县', '323800', '331126', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1010, '景宁畲族自治县', '323500', '331127', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1011, '龙泉市', '323700', '331181', 1002, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1012, '安徽省', '0', '340000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1013, '合肥市', '230000', '340100', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1014, '瑶海区', '230011', '340102', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1015, '庐阳区', '230001', '340103', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1016, '蜀山区', '230031', '340104', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1017, '包河区', '230041', '340111', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1018, '长丰县', '231100', '340121', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1019, '肥东县', '231600', '340122', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1020, '肥西县', '231200', '340123', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1021, '庐江县', '231500', '340124', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1022, '巢湖市', '238000', '340181', 1013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1023, '芜湖市', '241000', '340200', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1024, '镜湖区', '241000', '340202', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1025, '弋江区', '241000', '340203', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1026, '鸠江区', '241000', '340207', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1027, '三山区', '241000', '340208', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1028, '芜湖县', '241100', '340221', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1029, '繁昌县', '241200', '340222', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1030, '南陵县', '242400', '340223', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1031, '无为市', '238300', '340281', 1023, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1032, '蚌埠市', '233000', '340300', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1033, '龙子湖区', '233000', '340302', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1034, '蚌山区', '233000', '340303', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1035, '禹会区', '233000', '340304', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1036, '淮上区', '233000', '340311', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1037, '怀远县', '233400', '340321', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1038, '五河县', '233300', '340322', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1039, '固镇县', '233700', '340323', 1032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1040, '淮南市', '232000', '340400', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1041, '大通区', '232033', '340402', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1042, '田家庵区', '232000', '340403', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1043, '谢家集区', '232052', '340404', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1044, '八公山区', '232072', '340405', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1045, '潘集区', '232082', '340406', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1046, '凤台县', '232100', '340421', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1047, '寿县', '232100', '340422', 1040, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1048, '马鞍山市', '243000', '340500', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1049, '花山区', '243000', '340503', 1048, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1050, '雨山区', '243071', '340504', 1048, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1051, '博望区', '243000', '340506', 1048, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1052, '当涂县', '243100', '340521', 1048, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1053, '含山县', '238100', '340522', 1048, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1054, '和县', '238200', '340523', 1048, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1055, '淮北市', '235000', '340600', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1056, '杜集区', '235000', '340602', 1055, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1057, '相山区', '235000', '340603', 1055, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1058, '烈山区', '235000', '340604', 1055, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1059, '濉溪县', '235100', '340621', 1055, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1060, '铜陵市', '244000', '340700', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1061, '铜官区', '244000', '340705', 1060, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1062, '义安区', '244000', '340706', 1060, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1063, '郊区', '244000', '340711', 1060, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1064, '枞阳县', '244100', '340722', 1060, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1065, '安庆市', '246000', '340800', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1066, '迎江区', '246001', '340802', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1067, '大观区', '246002', '340803', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1068, '宜秀区', '246003', '340811', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1069, '怀宁县', '246100', '340822', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1070, '太湖县', '246400', '340825', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1071, '宿松县', '246500', '340826', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1072, '望江县', '246200', '340827', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1073, '岳西县', '246600', '340828', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1074, '桐城市', '231400', '340881', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1075, '潜山市', '246300', '340882', 1065, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1076, '黄山市', '245000', '341000', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1077, '屯溪区', '245000', '341002', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1078, '黄山区', '242700', '341003', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1079, '徽州区', '245061', '341004', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1080, '歙县', '245200', '341021', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1081, '休宁县', '245400', '341022', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1082, '黟县', '245500', '341023', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1083, '祁门县', '245600', '341024', 1076, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1084, '滁州市', '239000', '341100', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1085, '琅琊区', '239000', '341102', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1086, '南谯区', '239000', '341103', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1087, '来安县', '239200', '341122', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1088, '全椒县', '239500', '341124', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1089, '定远县', '233200', '341125', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1090, '凤阳县', '233100', '341126', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1091, '天长市', '239300', '341181', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1092, '明光市', '239400', '341182', 1084, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1093, '阜阳市', '236000', '341200', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1094, '颍州区', '236001', '341202', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1095, '颍东区', '236058', '341203', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1096, '颍泉区', '236045', '341204', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1097, '临泉县', '236400', '341221', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1098, '太和县', '236600', '341222', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1099, '阜南县', '236300', '341225', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1100, '颍上县', '236200', '341226', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1101, '界首市', '236500', '341282', 1093, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1102, '宿州市', '234000', '341300', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1103, '埇桥区', '234000', '341302', 1102, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1104, '砀山县', '235300', '341321', 1102, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1105, '萧县', '235200', '341322', 1102, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1106, '灵璧县', '234200', '341323', 1102, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1107, '泗县', '234300', '341324', 1102, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1108, '六安市', '237000', '341500', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1109, '金安区', '237000', '341502', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1110, '裕安区', '237010', '341503', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1111, '叶集区', '237431', '341504', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1112, '霍邱县', '237400', '341522', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1113, '舒城县', '231300', '341523', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1114, '金寨县', '237300', '341524', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1115, '霍山县', '237200', '341525', 1108, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1116, '亳州市', '236000', '341600', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1117, '谯城区', '236800', '341602', 1116, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1118, '涡阳县', '233600', '341621', 1116, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1119, '蒙城县', '233500', '341622', 1116, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1120, '利辛县', '236700', '341623', 1116, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1121, '池州市', '247100', '341700', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1122, '贵池区', '247100', '341702', 1121, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1123, '东至县', '247200', '341721', 1121, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1124, '石台县', '245100', '341722', 1121, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1125, '青阳县', '242800', '341723', 1121, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1126, '宣城市', '242000', '341800', 1012, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1127, '宣州区', '242000', '341802', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1128, '郎溪县', '242100', '341821', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1129, '泾县', '242500', '341823', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1130, '绩溪县', '245300', '341824', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1131, '旌德县', '242600', '341825', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1132, '宁国市', '242300', '341881', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1133, '广德市', '242200', '341882', 1126, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1134, '福建省', '0', '350000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1135, '福州市', '350000', '350100', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1136, '鼓楼区', '350001', '350102', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1137, '台江区', '350004', '350103', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1138, '仓山区', '350007', '350104', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1139, '马尾区', '350015', '350105', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1140, '晋安区', '350011', '350111', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1141, '长乐区', '350200', '350112', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1142, '闽侯县', '350100', '350121', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1143, '连江县', '350500', '350122', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1144, '罗源县', '350600', '350123', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1145, '闽清县', '350800', '350124', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1146, '永泰县', '350700', '350125', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1147, '平潭县', '350400', '350128', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1148, '福清市', '350300', '350181', 1135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1149, '厦门市', '361000', '350200', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1150, '思明区', '361001', '350203', 1149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1151, '海沧区', '361026', '350205', 1149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1152, '湖里区', '361006', '350206', 1149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1153, '集美区', '361021', '350211', 1149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1154, '同安区', '361100', '350212', 1149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1155, '翔安区', '361101', '350213', 1149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1156, '莆田市', '351100', '350300', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1157, '城厢区', '351100', '350302', 1156, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1158, '涵江区', '351111', '350303', 1156, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1159, '荔城区', '351100', '350304', 1156, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1160, '秀屿区', '351152', '350305', 1156, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1161, '仙游县', '351200', '350322', 1156, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1162, '三明市', '365000', '350400', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1163, '梅列区', '365000', '350402', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1164, '三元区', '365001', '350403', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1165, '明溪县', '365200', '350421', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1166, '清流县', '365300', '350423', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1167, '宁化县', '365400', '350424', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1168, '大田县', '366100', '350425', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1169, '尤溪县', '365100', '350426', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1170, '沙县', '365500', '350427', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1171, '将乐县', '353300', '350428', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1172, '泰宁县', '354400', '350429', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1173, '建宁县', '354500', '350430', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1174, '永安市', '366000', '350481', 1162, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1175, '泉州市', '362000', '350500', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1176, '鲤城区', '362000', '350502', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1177, '丰泽区', '362000', '350503', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1178, '洛江区', '362011', '350504', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1179, '泉港区', '362114', '350505', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1180, '惠安县', '362100', '350521', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1181, '安溪县', '362400', '350524', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1182, '永春县', '362600', '350525', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1183, '德化县', '362500', '350526', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1184, '金门县', '362000', '350527', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1185, '石狮市', '362700', '350581', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1186, '晋江市', '362200', '350582', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1187, '南安市', '362300', '350583', 1175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1188, '漳州市', '363000', '350600', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1189, '芗城区', '363000', '350602', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1190, '龙文区', '363005', '350603', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1191, '云霄县', '363300', '350622', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1192, '漳浦县', '363200', '350623', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1193, '诏安县', '363500', '350624', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1194, '长泰县', '363900', '350625', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1195, '东山县', '363400', '350626', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1196, '南靖县', '363600', '350627', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1197, '平和县', '363700', '350628', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1198, '华安县', '363800', '350629', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1199, '龙海市', '363100', '350681', 1188, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1200, '南平市', '353000', '350700', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1201, '延平区', '353000', '350702', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1202, '建阳区', '354200', '350703', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1203, '顺昌县', '353200', '350721', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1204, '浦城县', '353400', '350722', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1205, '光泽县', '354100', '350723', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1206, '松溪县', '353500', '350724', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1207, '政和县', '353600', '350725', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1208, '邵武市', '354000', '350781', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1209, '武夷山市', '354300', '350782', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1210, '建瓯市', '353100', '350783', 1200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1211, '龙岩市', '364000', '350800', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1212, '新罗区', '364000', '350802', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1213, '永定区', '427000', '350803', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1214, '长汀县', '366300', '350821', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1215, '上杭县', '364200', '350823', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1216, '武平县', '364300', '350824', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1217, '连城县', '366200', '350825', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1218, '漳平市', '364400', '350881', 1211, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1219, '宁德市', '352000', '350900', 1134, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1220, '蕉城区', '352100', '350902', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1221, '霞浦县', '355100', '350921', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1222, '古田县', '352200', '350922', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1223, '屏南县', '352300', '350923', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1224, '寿宁县', '355500', '350924', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1225, '周宁县', '355400', '350925', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1226, '柘荣县', '355300', '350926', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1227, '福安市', '355000', '350981', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1228, '福鼎市', '355200', '350982', 1219, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1229, '江西省', '0', '360000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1230, '南昌市', '330000', '360100', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1231, '东湖区', '330006', '360102', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1232, '西湖区', '330009', '360103', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1233, '青云谱区', '330001', '360104', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1234, '青山湖区', '330029', '360111', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1235, '新建区', '330100', '360112', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1236, '红谷滩区', '330038', '360113', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1237, '南昌县', '330200', '360121', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1238, '安义县', '330500', '360123', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1239, '进贤县', '331700', '360124', 1230, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1240, '景德镇市', '333000', '360200', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1241, '昌江区', '333000', '360202', 1240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1242, '珠山区', '333000', '360203', 1240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1243, '浮梁县', '333400', '360222', 1240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1244, '乐平市', '333300', '360281', 1240, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1245, '萍乡市', '337000', '360300', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1246, '安源区', '337000', '360302', 1245, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1247, '湘东区', '337016', '360313', 1245, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1248, '莲花县', '337100', '360321', 1245, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1249, '上栗县', '337009', '360322', 1245, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1250, '芦溪县', '337053', '360323', 1245, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1251, '九江市', '332000', '360400', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1252, '濂溪区', '332005', '360402', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1253, '浔阳区', '332000', '360403', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1254, '柴桑区', '332100', '360404', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1255, '武宁县', '332300', '360423', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1256, '修水县', '332400', '360424', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1257, '永修县', '330300', '360425', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1258, '德安县', '330400', '360426', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1259, '都昌县', '332600', '360428', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1260, '湖口县', '332500', '360429', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1261, '彭泽县', '332700', '360430', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1262, '瑞昌市', '332200', '360481', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1263, '共青城市', '332020', '360482', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1264, '庐山市', '332020', '360483', 1251, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1265, '新余市', '336500', '360500', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1266, '渝水区', '338025', '360502', 1265, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1267, '分宜县', '336600', '360521', 1265, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1268, '鹰潭市', '335000', '360600', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1269, '月湖区', '335000', '360602', 1268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1270, '余江区', '335200', '360603', 1268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1271, '贵溪市', '335400', '360681', 1268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1272, '赣州市', '341000', '360700', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1273, '章贡区', '341000', '360702', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1274, '南康区', '341400', '360703', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1275, '赣县区', '341100', '360704', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1276, '信丰县', '341600', '360722', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1277, '大余县', '341500', '360723', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1278, '上犹县', '341200', '360724', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1279, '崇义县', '341300', '360725', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1280, '安远县', '342100', '360726', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1281, '龙南县', '341700', '360727', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1282, '定南县', '341900', '360728', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1283, '全南县', '341800', '360729', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1284, '宁都县', '342800', '360730', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1285, '于都县', '342300', '360731', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1286, '兴国县', '342400', '360732', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1287, '会昌县', '342600', '360733', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1288, '寻乌县', '342200', '360734', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1289, '石城县', '342700', '360735', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1290, '瑞金市', '342500', '360781', 1272, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1291, '吉安市', '343000', '360800', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1292, '吉州区', '343000', '360802', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1293, '青原区', '343009', '360803', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1294, '吉安县', '343100', '360821', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1295, '吉水县', '331600', '360822', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1296, '峡江县', '331400', '360823', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1297, '新干县', '331300', '360824', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1298, '永丰县', '331500', '360825', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1299, '泰和县', '343700', '360826', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1300, '遂川县', '343900', '360827', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1301, '万安县', '343800', '360828', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1302, '安福县', '343200', '360829', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1303, '永新县', '343400', '360830', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1304, '井冈山市', '343600', '360881', 1291, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1305, '宜春市', '336000', '360900', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1306, '袁州区', '336000', '360902', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1307, '奉新县', '330700', '360921', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1308, '万载县', '336100', '360922', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1309, '上高县', '336400', '360923', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1310, '宜丰县', '336300', '360924', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1311, '靖安县', '330600', '360925', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1312, '铜鼓县', '336200', '360926', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1313, '丰城市', '331100', '360981', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1314, '樟树市', '331200', '360982', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1315, '高安市', '330800', '360983', 1305, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1316, '抚州市', '344000', '361000', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1317, '临川区', '344100', '361002', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1318, '东乡区', '331800', '361003', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1319, '南城县', '344700', '361021', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1320, '黎川县', '344600', '361022', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1321, '南丰县', '344500', '361023', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1322, '崇仁县', '344200', '361024', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1323, '乐安县', '344300', '361025', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1324, '宜黄县', '344400', '361026', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1325, '金溪县', '344800', '361027', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1326, '资溪县', '335300', '361028', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1327, '广昌县', '344900', '361030', 1316, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1328, '上饶市', '334000', '361100', 1229, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1329, '信州区', '334000', '361102', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1330, '广丰区', '334600', '361103', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1331, '广信区', '334100', '361104', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1332, '玉山县', '334700', '361123', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1333, '铅山县', '334500', '361124', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1334, '横峰县', '334300', '361125', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1335, '弋阳县', '334400', '361126', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1336, '余干县', '335100', '361127', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1337, '鄱阳县', '333100', '361128', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1338, '万年县', '335500', '361129', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1339, '婺源县', '333200', '361130', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1340, '德兴市', '334200', '361181', 1328, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1341, '山东省', '0', '370000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1342, '济南市', '250000', '370100', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1343, '历下区', '250014', '370102', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1344, '市中区', '250001', '370103', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1345, '槐荫区', '250022', '370104', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1346, '天桥区', '250031', '370105', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1347, '历城区', '250100', '370112', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1348, '长清区', '250300', '370113', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1349, '章丘区', '250200', '370114', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1350, '济阳区', '251400', '370115', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1351, '莱芜区', '271100', '370116', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1352, '钢城区', '271104', '370117', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1353, '平阴县', '250400', '370124', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1354, '商河县', '251600', '370126', 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1355, '青岛市', '266000', '370200', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1356, '市南区', '266001', '370202', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1357, '市北区', '266011', '370203', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1358, '黄岛区', '266500', '370211', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1359, '崂山区', '266100', '370212', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1360, '李沧区', '266021', '370213', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1361, '城阳区', '266041', '370214', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1362, '即墨区', '266200', '370215', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1363, '胶州市', '266300', '370281', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1364, '平度市', '266700', '370283', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1365, '莱西市', '266600', '370285', 1355, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1366, '淄博市', '255000', '370300', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1367, '淄川区', '255100', '370302', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1368, '张店区', '255022', '370303', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1369, '博山区', '255200', '370304', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1370, '临淄区', '255400', '370305', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1371, '周村区', '255300', '370306', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1372, '桓台县', '256400', '370321', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1373, '高青县', '256300', '370322', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1374, '沂源县', '256100', '370323', 1366, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1375, '枣庄市', '277000', '370400', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1376, '市中区', '277101', '370402', 1375, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1377, '薛城区', '277000', '370403', 1375, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1378, '峄城区', '277300', '370404', 1375, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1379, '台儿庄区', '277400', '370405', 1375, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1380, '山亭区', '277200', '370406', 1375, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1381, '滕州市', '277500', '370481', 1375, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1382, '东营市', '257000', '370500', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1383, '东营区', '257029', '370502', 1382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1384, '河口区', '257200', '370503', 1382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1385, '垦利区', '257500', '370505', 1382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1386, '利津县', '257400', '370522', 1382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1387, '广饶县', '257300', '370523', 1382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1388, '烟台市', '264000', '370600', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1389, '芝罘区', '264001', '370602', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1390, '福山区', '265500', '370611', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1391, '牟平区', '264100', '370612', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1392, '莱山区', '264600', '370613', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1393, '长岛县', '265800', '370634', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1394, '龙口市', '265700', '370681', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1395, '莱阳市', '265200', '370682', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1396, '莱州市', '261400', '370683', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1397, '蓬莱市', '265600', '370684', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1398, '招远市', '265400', '370685', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1399, '栖霞市', '265300', '370686', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1400, '海阳市', '265100', '370687', 1388, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1401, '潍坊市', '261000', '370700', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1402, '潍城区', '261021', '370702', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1403, '寒亭区', '261100', '370703', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1404, '坊子区', '261200', '370704', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1405, '奎文区', '261031', '370705', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1406, '临朐县', '262600', '370724', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1407, '昌乐县', '262400', '370725', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1408, '青州市', '262500', '370781', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1409, '诸城市', '262200', '370782', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1410, '寿光市', '262700', '370783', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1411, '安丘市', '262100', '370784', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1412, '高密市', '261500', '370785', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1413, '昌邑市', '261300', '370786', 1401, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1414, '济宁市', '272000', '370800', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1415, '任城区', '272113', '370811', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1416, '兖州区', '272000', '370812', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1417, '微山县', '277600', '370826', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1418, '鱼台县', '272300', '370827', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1419, '金乡县', '272200', '370828', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1420, '嘉祥县', '272400', '370829', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1421, '汶上县', '272501', '370830', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1422, '泗水县', '273200', '370831', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1423, '梁山县', '272600', '370832', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1424, '曲阜市', '273100', '370881', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1425, '邹城市', '273500', '370883', 1414, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1426, '泰安市', '271000', '370900', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1427, '泰山区', '271000', '370902', 1426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1428, '岱岳区', '271000', '370911', 1426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1429, '宁阳县', '271400', '370921', 1426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1430, '东平县', '271500', '370923', 1426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1431, '新泰市', '271200', '370982', 1426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1432, '肥城市', '271600', '370983', 1426, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1433, '威海市', '264200', '371000', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1434, '环翠区', '264200', '371002', 1433, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1435, '文登区', '264400', '371003', 1433, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1436, '荣成市', '264300', '371082', 1433, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1437, '乳山市', '264500', '371083', 1433, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1438, '日照市', '276800', '371100', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1439, '东港区', '276800', '371102', 1438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1440, '岚山区', '276808', '371103', 1438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1441, '五莲县', '272300', '371121', 1438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1442, '莒县', '266500', '371122', 1438, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1443, '临沂市', '276000', '371300', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1444, '兰山区', '276002', '371302', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1445, '罗庄区', '276022', '371311', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1446, '河东区', '572000', '371312', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1447, '沂南县', '276300', '371321', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1448, '郯城县', '276100', '371322', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1449, '沂水县', '276400', '371323', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1450, '兰陵县', '277700', '371324', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1451, '费县', '273400', '371325', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1452, '平邑县', '273300', '371326', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1453, '莒南县', '276600', '371327', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1454, '蒙阴县', '276200', '371328', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1455, '临沭县', '276700', '371329', 1443, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1456, '德州市', '253000', '371400', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1457, '德城区', '253011', '371402', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1458, '陵城区', '253500', '371403', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1459, '宁津县', '253400', '371422', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1460, '庆云县', '253700', '371423', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1461, '临邑县', '251500', '371424', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1462, '齐河县', '251100', '371425', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1463, '平原县', '253100', '371426', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1464, '夏津县', '253200', '371427', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1465, '武城县', '253300', '371428', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1466, '乐陵市', '253600', '371481', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1467, '禹城市', '251200', '371482', 1456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1468, '聊城市', '252000', '371500', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1469, '东昌府区', '252000', '371502', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1470, '茌平区', '252100', '371523', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1471, '阳谷县', '252300', '371521', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1472, '莘县', '252400', '371522', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1473, '东阿县', '252200', '371524', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1474, '冠县', '252500', '371525', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1475, '高唐县', '252800', '371526', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1476, '临清市', '252600', '371581', 1468, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1477, '滨州市', '256600', '371600', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1478, '滨城区', '256613', '371602', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1479, '沾化区', '256800', '371603', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1480, '惠民县', '251700', '371621', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1481, '阳信县', '251800', '371622', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1482, '无棣县', '251900', '371623', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1483, '博兴县', '256500', '371625', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1484, '邹平市', '256200', '371681', 1477, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1485, '菏泽市', '274000', '371700', 1341, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1486, '牡丹区', '274009', '371702', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1487, '定陶区', '274100', '371703', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1488, '曹县', '274400', '371721', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1489, '单县', '274300', '371722', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1490, '成武县', '274200', '371723', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1491, '巨野县', '274900', '371724', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1492, '郓城县', '274700', '371725', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1493, '鄄城县', '274600', '371726', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1494, '东明县', '274500', '371728', 1485, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1495, '河南省', '0', '410000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1496, '郑州市', '450000', '410100', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1497, '中原区', '450007', '410102', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1498, '二七区', '450052', '410103', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1499, '管城回族区', '450000', '410104', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1500, '金水区', '450003', '410105', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1501, '上街区', '450041', '410106', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1502, '惠济区', '450053', '410108', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1503, '中牟县', '451450', '410122', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1504, '巩义市', '451200', '410181', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1505, '荥阳市', '450100', '410182', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1506, '新密市', '452300', '410183', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1507, '新郑市', '451100', '410184', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1508, '登封市', '452470', '410185', 1496, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1509, '开封市', '475000', '410200', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1510, '龙亭区', '475000', '410202', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1511, '顺河回族区', '475000', '410203', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1512, '鼓楼区', '475000', '410204', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1513, '禹王台区', '475000', '410205', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1514, '祥符区', '475100', '410212', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1515, '杞县', '475200', '410221', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1516, '通许县', '452200', '410222', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1517, '尉氏县', '452100', '410223', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1518, '兰考县', '475300', '410225', 1509, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1519, '洛阳市', '471000', '410300', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1520, '老城区', '471002', '410302', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1521, '西工区', '471000', '410303', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1522, '瀍河回族区', '471002', '410304', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1523, '涧西区', '471003', '410305', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1524, '吉利区', '471012', '410306', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1525, '洛龙区', '471000', '410311', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1526, '孟津县', '471100', '410322', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1527, '新安县', '471800', '410323', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1528, '栾川县', '471500', '410324', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1529, '嵩县', '471400', '410325', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1530, '汝阳县', '471200', '410326', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1531, '宜阳县', '471600', '410327', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1532, '洛宁县', '471700', '410328', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1533, '伊川县', '471300', '410329', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1534, '偃师市', '471900', '410381', 1519, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1535, '平顶山市', '467000', '410400', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1536, '新华区', '467002', '410402', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1537, '卫东区', '467021', '410403', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1538, '石龙区', '467045', '410404', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1539, '湛河区', '467000', '410411', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1540, '宝丰县', '467400', '410421', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1541, '叶县', '467200', '410422', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1542, '鲁山县', '467300', '410423', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1543, '郏县', '467100', '410425', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1544, '舞钢市', '462500', '410481', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1545, '汝州市', '467500', '410482', 1535, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1546, '安阳市', '455000', '410500', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1547, '文峰区', '455000', '410502', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1548, '北关区', '455001', '410503', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1549, '殷都区', '455004', '410505', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1550, '龙安区', '455001', '410506', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1551, '安阳县', '455000', '410522', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1552, '汤阴县', '456150', '410523', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1553, '滑县', '456400', '410526', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1554, '内黄县', '456350', '410527', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1555, '林州市', '456500', '410581', 1546, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1556, '鹤壁市', '458000', '410600', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1557, '鹤山区', '458010', '410602', 1556, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1558, '山城区', '458000', '410603', 1556, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1559, '淇滨区', '458000', '410611', 1556, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1560, '浚县', '456250', '410621', 1556, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1561, '淇县', '456750', '410622', 1556, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1562, '新乡市', '453000', '410700', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1563, '红旗区', '453000', '410702', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1564, '卫滨区', '453000', '410703', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1565, '凤泉区', '453011', '410704', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1566, '牧野区', '453002', '410711', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1567, '新乡县', '453700', '410721', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1568, '获嘉县', '453800', '410724', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1569, '原阳县', '453500', '410725', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1570, '延津县', '453200', '410726', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1571, '封丘县', '453300', '410727', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1572, '卫辉市', '453100', '410781', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1573, '辉县市', '453600', '410782', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1574, '长垣市', '453400', '410783', 1562, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1575, '焦作市', '454150', '410800', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1576, '解放区', '454000', '410802', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1577, '中站区', '454191', '410803', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1578, '马村区', '454171', '410804', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1579, '山阳区', '454002', '410811', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1580, '修武县', '454350', '410821', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1581, '博爱县', '454450', '410822', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1582, '武陟县', '454950', '410823', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1583, '温县', '454850', '410825', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1584, '沁阳市', '454550', '410882', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1585, '孟州市', '454750', '410883', 1575, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1586, '濮阳市', '457000', '410900', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1587, '华龙区', '457001', '410902', 1586, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1588, '清丰县', '457300', '410922', 1586, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1589, '南乐县', '457400', '410923', 1586, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1590, '范县', '457500', '410926', 1586, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1591, '台前县', '457600', '410927', 1586, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1592, '濮阳县', '457100', '410928', 1586, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1593, '许昌市', '461000', '411000', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1594, '魏都区', '461000', '411002', 1593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1595, '建安区', '461100', '411003', 1593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1596, '鄢陵县', '461200', '411024', 1593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1597, '襄城县', '461700', '411025', 1593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1598, '禹州市', '461670', '411081', 1593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1599, '长葛市', '461500', '411082', 1593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1600, '漯河市', '462000', '411100', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1601, '源汇区', '462000', '411102', 1600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1602, '郾城区', '462300', '411103', 1600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1603, '召陵区', '462300', '411104', 1600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1604, '舞阳县', '462400', '411121', 1600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1605, '临颍县', '462600', '411122', 1600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1606, '三门峡市', '472000', '411200', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1607, '湖滨区', '472000', '411202', 1606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1608, '陕州区', '472100', '411203', 1606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1609, '渑池县', '472400', '411221', 1606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1610, '卢氏县', '472200', '411224', 1606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1611, '义马市', '472300', '411281', 1606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1612, '灵宝市', '472500', '411282', 1606, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1613, '南阳市', '473000', '411300', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1614, '宛城区', '473001', '411302', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1615, '卧龙区', '473003', '411303', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1616, '南召县', '474650', '411321', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1617, '方城县', '473200', '411322', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1618, '西峡县', '474550', '411323', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1619, '镇平县', '474250', '411324', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1620, '内乡县', '474350', '411325', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1621, '淅川县', '474450', '411326', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1622, '社旗县', '473300', '411327', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1623, '唐河县', '473400', '411328', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1624, '新野县', '473500', '411329', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1625, '桐柏县', '474750', '411330', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1626, '邓州市', '474150', '411381', 1613, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1627, '商丘市', '476000', '411400', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1628, '梁园区', '476000', '411402', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1629, '睢阳区', '476100', '411403', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1630, '民权县', '476800', '411421', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1631, '睢县', '476900', '411422', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1632, '宁陵县', '476700', '411423', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1633, '柘城县', '476200', '411424', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1634, '虞城县', '476300', '411425', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1635, '夏邑县', '476400', '411426', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1636, '永城市', '476600', '411481', 1627, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1637, '信阳市', '464000', '411500', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1638, '浉河区', '464000', '411502', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1639, '平桥区', '464100', '411503', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1640, '罗山县', '464200', '411521', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1641, '光山县', '465450', '411522', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1642, '新县', '465550', '411523', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1643, '商城县', '465350', '411524', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1644, '固始县', '465250', '411525', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1645, '潢川县', '465150', '411526', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1646, '淮滨县', '464400', '411527', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1647, '息县', '464300', '411528', 1637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1648, '周口市', '466000', '411600', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1649, '川汇区', '466000', '411602', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1650, '淮阳区', '477150', '411603', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1651, '扶沟县', '461300', '411621', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1652, '西华县', '466600', '411622', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1653, '商水县', '466100', '411623', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1654, '沈丘县', '466300', '411624', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1655, '郸城县', '477150', '411625', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1656, '太康县', '461400', '411627', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1657, '鹿邑县', '477200', '411628', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1658, '项城市', '466200', '411681', 1648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1659, '驻马店市', '463000', '411700', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1660, '驿城区', '463000', '411702', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1661, '西平县', '463900', '411721', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1662, '上蔡县', '463800', '411722', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1663, '平舆县', '463400', '411723', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1664, '正阳县', '463600', '411724', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1665, '确山县', '463200', '411725', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1666, '泌阳县', '463700', '411726', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1667, '汝南县', '463300', '411727', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1668, '遂平县', '463100', '411728', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1669, '新蔡县', '463500', '411729', 1659, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1670, '省直辖县级行政区划', '0', '419000', 1495, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1671, '济源市', '454650', '419001', 1670, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1672, '湖北省', '0', '420000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1673, '武汉市', '430000', '420100', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1674, '江岸区', '430014', '420102', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1675, '江汉区', '430021', '420103', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1676, '硚口区', '430033', '420104', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1677, '汉阳区', '430050', '420105', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1678, '武昌区', '430061', '420106', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1679, '青山区', '430080', '420107', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1680, '洪山区', '430070', '420111', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1681, '东西湖区', '430040', '420112', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1682, '汉南区', '430090', '420113', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1683, '蔡甸区', '430100', '420114', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1684, '江夏区', '430200', '420115', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1685, '黄陂区', '432200', '420116', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1686, '新洲区', '431400', '420117', 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1687, '黄石市', '435000', '420200', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1688, '黄石港区', '435000', '420202', 1687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1689, '西塞山区', '435001', '420203', 1687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1690, '下陆区', '435005', '420204', 1687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1691, '铁山区', '435006', '420205', 1687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1692, '阳新县', '435200', '420222', 1687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1693, '大冶市', '435100', '420281', 1687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1694, '十堰市', '442000', '420300', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1695, '茅箭区', '442012', '420302', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1696, '张湾区', '442001', '420303', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1697, '郧阳区', '442500', '420304', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1698, '郧西县', '442600', '420322', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1699, '竹山县', '442200', '420323', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1700, '竹溪县', '442300', '420324', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1701, '房县', '442100', '420325', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1702, '丹江口市', '442700', '420381', 1694, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1703, '宜昌市', '443000', '420500', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1704, '西陵区', '443000', '420502', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1705, '伍家岗区', '443001', '420503', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1706, '点军区', '443006', '420504', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1707, '猇亭区', '443007', '420505', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1708, '夷陵区', '443100', '420506', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1709, '远安县', '444200', '420525', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1710, '兴山县', '443711', '420526', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1711, '秭归县', '443600', '420527', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1712, '长阳土家族自治县', '443500', '420528', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1713, '五峰土家族自治县', '443400', '420529', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1714, '宜都市', '443300', '420581', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1715, '当阳市', '444100', '420582', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1716, '枝江市', '443200', '420583', 1703, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1717, '襄阳市', '441000', '420600', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1718, '襄城区', '441021', '420602', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1719, '樊城区', '441001', '420606', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1720, '襄州区', '441000', '420607', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1721, '南漳县', '441500', '420624', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1722, '谷城县', '441700', '420625', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1723, '保康县', '441600', '420626', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1724, '老河口市', '441800', '420682', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1725, '枣阳市', '441200', '420683', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1726, '宜城市', '441400', '420684', 1717, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1727, '鄂州市', '436000', '420700', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1728, '梁子湖区', '436064', '420702', 1727, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1729, '华容区', '436030', '420703', 1727, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1730, '鄂城区', '436000', '420704', 1727, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1731, '荆门市', '448000', '420800', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1732, '东宝区', '448004', '420802', 1731, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1733, '掇刀区', '448124', '420804', 1731, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1734, '沙洋县', '448200', '420822', 1731, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1735, '钟祥市', '431900', '420881', 1731, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1736, '京山市', '431800', '420882', 1731, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1737, '孝感市', '432000', '420900', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1738, '孝南区', '432100', '420902', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1739, '孝昌县', '432900', '420921', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1740, '大悟县', '432800', '420922', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1741, '云梦县', '432500', '420923', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1742, '应城市', '432400', '420981', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1743, '安陆市', '432600', '420982', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1744, '汉川市', '432300', '420984', 1737, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1745, '荆州市', '434000', '421000', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1746, '沙市区', '434000', '421002', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1747, '荆州区', '434020', '421003', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1748, '公安县', '434300', '421022', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1749, '监利市', '433300', '421023', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1750, '江陵县', '434101', '421024', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1751, '石首市', '434400', '421081', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1752, '洪湖市', '433200', '421083', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1753, '松滋市', '434200', '421087', 1745, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1754, '黄冈市', '438000', '421100', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1755, '黄州区', '438000', '421102', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1756, '团风县', '438000', '421121', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1757, '红安县', '438401', '421122', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1758, '罗田县', '438600', '421123', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1759, '英山县', '438700', '421124', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1760, '浠水县', '438200', '421125', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1761, '蕲春县', '435300', '421126', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1762, '黄梅县', '435500', '421127', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1763, '麻城市', '438300', '421181', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1764, '武穴市', '435400', '421182', 1754, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1765, '咸宁市', '437000', '421200', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1766, '咸安区', '437000', '421202', 1765, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1767, '嘉鱼县', '437200', '421221', 1765, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1768, '通城县', '437400', '421222', 1765, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1769, '崇阳县', '437500', '421223', 1765, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1770, '通山县', '437600', '421224', 1765, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1771, '赤壁市', '437300', '421281', 1765, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1772, '随州市', '441300', '421300', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1773, '曾都区', '441300', '421303', 1772, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1774, '随县', '431500', '421321', 1772, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1775, '广水市', '432700', '421381', 1772, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1776, '恩施土家族苗族自治州', '445000', '422800', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1777, '恩施市', '445000', '422801', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1778, '利川市', '445400', '422802', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1779, '建始县', '445300', '422822', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1780, '巴东县', '444300', '422823', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1781, '宣恩县', '445500', '422825', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1782, '咸丰县', '445600', '422826', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1783, '来凤县', '445700', '422827', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1784, '鹤峰县', '445800', '422828', 1776, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1785, '省直辖县级行政区划', '0', '429000', 1672, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1786, '仙桃市', '433000', '429004', 1785, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1787, '潜江市', '433100', '429005', 1785, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1788, '天门市', '431700', '429006', 1785, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1789, '神农架林区', '442400', '429021', 1785, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1790, '湖南省', '0', '430000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1791, '长沙市', '410000', '430100', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1792, '芙蓉区', '410011', '430102', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1793, '天心区', '410011', '430103', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1794, '岳麓区', '410006', '430104', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1795, '开福区', '410008', '430105', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1796, '雨花区', '410011', '430111', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1797, '望城区', '410000', '430112', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1798, '长沙县', '410100', '430121', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1799, '浏阳市', '410300', '430181', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1800, '宁乡市', '410600', '430182', 1791, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1801, '株洲市', '412000', '430200', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1802, '荷塘区', '412000', '430202', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1803, '芦淞区', '412000', '430203', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1804, '石峰区', '412005', '430204', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1805, '天元区', '412007', '430211', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1806, '渌口区', '412000', '430212', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1807, '攸县', '412300', '430223', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1808, '茶陵县', '412400', '430224', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1809, '炎陵县', '412500', '430225', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1810, '醴陵市', '412200', '430281', 1801, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1811, '湘潭市', '411100', '430300', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1812, '雨湖区', '411100', '430302', 1811, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1813, '岳塘区', '411101', '430304', 1811, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1814, '湘潭县', '411228', '430321', 1811, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1815, '湘乡市', '411400', '430381', 1811, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1816, '韶山市', '411300', '430382', 1811, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1817, '衡阳市', '421000', '430400', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1818, '珠晖区', '421002', '430405', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1819, '雁峰区', '421001', '430406', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1820, '石鼓区', '421001', '430407', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1821, '蒸湘区', '421001', '430408', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1822, '南岳区', '421900', '430412', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1823, '衡阳县', '421200', '430421', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1824, '衡南县', '421131', '430422', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1825, '衡山县', '421300', '430423', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1826, '衡东县', '421400', '430424', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1827, '祁东县', '421600', '430426', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1828, '耒阳市', '421800', '430481', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1829, '常宁市', '421500', '430482', 1817, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1830, '邵阳市', '422000', '430500', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1831, '双清区', '422001', '430502', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1832, '大祥区', '422000', '430503', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1833, '北塔区', '422007', '430511', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1834, '新邵县', '422900', '430522', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1835, '邵阳县', '422100', '430523', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1836, '隆回县', '422200', '430524', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1837, '洞口县', '422300', '430525', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1838, '绥宁县', '422600', '430527', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1839, '新宁县', '422700', '430528', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1840, '城步苗族自治县', '422500', '430529', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1841, '武冈市', '422400', '430581', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1842, '邵东市', '422800', '430582', 1830, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1843, '岳阳市', '414000', '430600', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1844, '岳阳楼区', '414000', '430602', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1845, '云溪区', '414009', '430603', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1846, '君山区', '414005', '430611', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1847, '岳阳县', '414100', '430621', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1848, '华容县', '414200', '430623', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1849, '湘阴县', '414200', '430624', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1850, '平江县', '414500', '430626', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1851, '汨罗市', '414400', '430681', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1852, '临湘市', '414300', '430682', 1843, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1853, '常德市', '415000', '430700', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1854, '武陵区', '415000', '430702', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1855, '鼎城区', '415101', '430703', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1856, '安乡县', '415600', '430721', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1857, '汉寿县', '415900', '430722', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1858, '澧县', '415500', '430723', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1859, '临澧县', '415200', '430724', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1860, '桃源县', '415700', '430725', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1861, '石门县', '415300', '430726', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1862, '津市市', '415400', '430781', 1853, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1863, '张家界市', '427000', '430800', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1864, '永定区', '427000', '430802', 1863, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1865, '武陵源区', '427400', '430811', 1863, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1866, '慈利县', '427200', '430821', 1863, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1867, '桑植县', '427100', '430822', 1863, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1868, '益阳市', '413000', '430900', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1869, '资阳区', '413001', '430902', 1868, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1870, '赫山区', '413002', '430903', 1868, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1871, '南县', '413200', '430921', 1868, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1872, '桃江县', '413400', '430922', 1868, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1873, '安化县', '413500', '430923', 1868, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1874, '沅江市', '413100', '430981', 1868, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1875, '郴州市', '423000', '431000', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1876, '北湖区', '423000', '431002', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1877, '苏仙区', '423000', '431003', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1878, '桂阳县', '424400', '431021', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1879, '宜章县', '424200', '431022', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1880, '永兴县', '423300', '431023', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1881, '嘉禾县', '424500', '431024', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1882, '临武县', '424300', '431025', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1883, '汝城县', '424100', '431026', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1884, '桂东县', '423500', '431027', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1885, '安仁县', '423600', '431028', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1886, '资兴市', '423400', '431081', 1875, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1887, '永州市', '425000', '431100', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1888, '零陵区', '425002', '431102', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1889, '冷水滩区', '425100', '431103', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1890, '祁阳市', '426100', '431121', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1891, '东安县', '425900', '431122', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1892, '双牌县', '425200', '431123', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1893, '道县', '425300', '431124', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1894, '江永县', '425400', '431125', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1895, '宁远县', '425600', '431126', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1896, '蓝山县', '425800', '431127', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1897, '新田县', '425700', '431128', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1898, '江华瑶族自治县', '425500', '431129', 1887, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1899, '怀化市', '418000', '431200', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1900, '鹤城区', '418000', '431202', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1901, '中方县', '418005', '431221', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1902, '沅陵县', '419600', '431222', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1903, '辰溪县', '419500', '431223', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1904, '溆浦县', '419300', '431224', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1905, '会同县', '418300', '431225', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1906, '麻阳苗族自治县', '419400', '431226', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1907, '新晃侗族自治县', '419200', '431227', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1908, '芷江侗族自治县', '419100', '431228', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1909, '靖州苗族侗族自治县', '418400', '431229', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1910, '通道侗族自治县', '418500', '431230', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1911, '洪江市', '418116', '431281', 1899, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1912, '娄底市', '417000', '431300', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1913, '娄星区', '417000', '431302', 1912, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1914, '双峰县', '417700', '431321', 1912, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1915, '新化县', '417600', '431322', 1912, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1916, '冷水江市', '417500', '431381', 1912, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1917, '涟源市', '417100', '431382', 1912, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1918, '湘西土家族苗族自治州', '416000', '433100', 1790, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1919, '吉首市', '416000', '433101', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1920, '泸溪县', '416100', '433122', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1921, '凤凰县', '416200', '433123', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1922, '花垣县', '416400', '433124', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1923, '保靖县', '416500', '433125', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1924, '古丈县', '416300', '433126', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1925, '永顺县', '416700', '433127', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1926, '龙山县', '416800', '433130', 1918, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1927, '广东省', '0', '440000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (1928, '广州市', '510000', '440100', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1929, '荔湾区', '510145', '440103', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1930, '越秀区', '510030', '440104', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1931, '海珠区', '510220', '440105', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1932, '天河区', '510630', '440106', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1933, '白云区', '510080', '440111', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1934, '黄埔区', '510700', '440112', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1935, '番禺区', '511400', '440113', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1936, '花都区', '510800', '440114', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1937, '南沙区', '511400', '440115', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1938, '从化区', '510900', '440117', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1939, '增城区', '511300', '440118', 1928, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1940, '韶关市', '512000', '440200', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1941, '武江区', '512026', '440203', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1942, '浈江区', '512023', '440204', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1943, '曲江区', '512100', '440205', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1944, '始兴县', '512500', '440222', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1945, '仁化县', '512300', '440224', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1946, '翁源县', '512600', '440229', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1947, '乳源瑶族自治县', '512700', '440232', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1948, '新丰县', '511100', '440233', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1949, '乐昌市', '512200', '440281', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1950, '南雄市', '512400', '440282', 1940, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1951, '深圳市', '518000', '440300', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1952, '罗湖区', '518001', '440303', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1953, '福田区', '518033', '440304', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1954, '南山区', '518052', '440305', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1955, '宝安区', '518101', '440306', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1956, '龙岗区', '518116', '440307', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1957, '盐田区', '518083', '440308', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1958, '龙华区', '570105', '440309', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1959, '坪山区', '518118', '440310', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1960, '光明区', '518107', '440311', 1951, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1961, '珠海市', '519000', '440400', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1962, '香洲区', '519000', '440402', 1961, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1963, '斗门区', '519100', '440403', 1961, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1964, '金湾区', '519090', '440404', 1961, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1965, '汕头市', '515000', '440500', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1966, '龙湖区', '515041', '440507', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1967, '金平区', '515041', '440511', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1968, '濠江区', '515071', '440512', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1969, '潮阳区', '515100', '440513', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1970, '潮南区', '515144', '440514', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1971, '澄海区', '515800', '440515', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1972, '南澳县', '515900', '440523', 1965, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1973, '佛山市', '528000', '440600', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1974, '禅城区', '528000', '440604', 1973, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1975, '南海区', '528200', '440605', 1973, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1976, '顺德区', '528300', '440606', 1973, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1977, '三水区', '528100', '440607', 1973, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1978, '高明区', '528500', '440608', 1973, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1979, '江门市', '529000', '440700', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1980, '蓬江区', '529051', '440703', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1981, '江海区', '529000', '440704', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1982, '新会区', '529100', '440705', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1983, '台山市', '529211', '440781', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1984, '开平市', '529312', '440783', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1985, '鹤山市', '529711', '440784', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1986, '恩平市', '529411', '440785', 1979, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1987, '湛江市', '524000', '440800', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1988, '赤坎区', '524033', '440802', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1989, '霞山区', '524002', '440803', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1990, '坡头区', '524057', '440804', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1991, '麻章区', '524003', '440811', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1992, '遂溪县', '524300', '440823', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1993, '徐闻县', '524100', '440825', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1994, '廉江市', '524400', '440881', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1995, '雷州市', '524200', '440882', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1996, '吴川市', '524500', '440883', 1987, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1997, '茂名市', '525000', '440900', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (1998, '茂南区', '525011', '440902', 1997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (1999, '电白区', '525400', '440904', 1997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2000, '高州市', '525200', '440981', 1997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2001, '化州市', '525100', '440982', 1997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2002, '信宜市', '525300', '440983', 1997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2003, '肇庆市', '526000', '441200', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2004, '端州区', '526040', '441202', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2005, '鼎湖区', '526070', '441203', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2006, '高要区', '526100', '441204', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2007, '广宁县', '526300', '441223', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2008, '怀集县', '526400', '441224', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2009, '封开县', '526500', '441225', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2010, '德庆县', '526600', '441226', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2011, '四会市', '526200', '441284', 2003, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2012, '惠州市', '516000', '441300', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2013, '惠城区', '516001', '441302', 2012, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2014, '惠阳区', '516200', '441303', 2012, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2015, '博罗县', '516100', '441322', 2012, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2016, '惠东县', '516300', '441323', 2012, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2017, '龙门县', '516800', '441324', 2012, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2018, '梅州市', '514000', '441400', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2019, '梅江区', '514000', '441402', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2020, '梅县区', '514700', '441403', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2021, '大埔县', '514200', '441422', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2022, '丰顺县', '514300', '441423', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2023, '五华县', '514400', '441424', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2024, '平远县', '514600', '441426', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2025, '蕉岭县', '514100', '441427', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2026, '兴宁市', '514500', '441481', 2018, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2027, '汕尾市', '516600', '441500', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2028, '城区', '516601', '441502', 2027, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2029, '海丰县', '516400', '441521', 2027, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2030, '陆河县', '516700', '441523', 2027, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2031, '陆丰市', '516500', '441581', 2027, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2032, '河源市', '517000', '441600', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2033, '源城区', '517000', '441602', 2032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2034, '紫金县', '517400', '441621', 2032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2035, '龙川县', '517300', '441622', 2032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2036, '连平县', '517100', '441623', 2032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2037, '和平县', '517200', '441624', 2032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2038, '东源县', '517500', '441625', 2032, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2039, '阳江市', '529500', '441700', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2040, '江城区', '529525', '441702', 2039, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2041, '阳东区', '529900', '441704', 2039, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2042, '阳西县', '529800', '441721', 2039, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2043, '阳春市', '529611', '441781', 2039, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2044, '清远市', '511500', '441800', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2045, '清城区', '511500', '441802', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2046, '清新区', '511800', '441803', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2047, '佛冈县', '511600', '441821', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2048, '阳山县', '513100', '441823', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2049, '连山壮族瑶族自治县', '513200', '441825', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2050, '连南瑶族自治县', '513300', '441826', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2051, '英德市', '513000', '441881', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2052, '连州市', '513401', '441882', 2044, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2053, '东莞市', '523000', '441900', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2054, '东城街道', '523000', '441901', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2055, '南城街道', '523000', '441902', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2056, '万江街道', '523000', '441903', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2057, '莞城街道', '523000', '441904', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2058, '石碣镇', '523000', '441905', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2059, '石龙镇', '523000', '441906', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2060, '茶山镇', '523000', '441907', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2061, '石排镇', '523000', '441908', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2062, '企石镇', '523000', '441909', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2063, '横沥镇', '523000', '441910', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2064, '桥头镇', '523000', '441911', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2065, '谢岗镇', '523000', '441912', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2066, '东坑镇', '523000', '441913', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2067, '常平镇', '523000', '441914', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2068, '寮步镇', '523000', '441915', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2069, '樟木头镇', '523000', '441916', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2070, '大朗镇', '523000', '441917', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2071, '黄江镇', '523000', '441918', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2072, '清溪镇', '523000', '441919', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2073, '塘厦镇', '523000', '441920', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2074, '凤岗镇', '523000', '441921', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2075, '大岭山镇', '523000', '441922', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2076, '长安镇', '523000', '441923', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2077, '虎门镇', '523000', '441924', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2078, '厚街镇', '523000', '441925', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2079, '沙田镇', '523000', '441926', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2080, '道滘镇', '523000', '441927', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2081, '洪梅镇', '523000', '441928', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2082, '麻涌镇', '523000', '441929', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2083, '望牛墩镇', '523000', '441930', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2084, '中堂镇', '523000', '441931', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2085, '高埗镇', '523000', '441932', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2086, '松山湖管委会', '523000', '441933', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2087, '虎门港管委会', '523000', '441934', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2088, '东莞生态园', '523000', '441935', 2053, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2089, '中山市', '528403', '442000', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2090, '石岐街道', '528403', '442001', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2091, '东区街道', '528403', '442002', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2092, '中山港街道', '528403', '442003', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2093, '西区街道', '528403', '442004', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2094, '南区街道', '528403', '442005', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2095, '五桂山街道', '528403', '442006', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2096, '小榄镇', '528403', '442007', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2097, '黄圃镇', '528403', '442008', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2098, '民众镇', '528403', '442009', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2099, '东凤镇', '528403', '442010', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2100, '东升镇', '528403', '442011', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2101, '古镇镇', '528403', '442012', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2102, '沙溪镇', '528403', '442013', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2103, '坦洲镇', '528403', '442014', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2104, '港口镇', '528403', '442015', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2105, '三角镇', '528403', '442016', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2106, '横栏镇', '528403', '442017', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2107, '南头镇', '528403', '442018', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2108, '阜沙镇', '528403', '442019', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2109, '南朗镇', '528403', '442020', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2110, '三乡镇', '528403', '442021', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2111, '板芙镇', '528403', '442022', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2112, '大涌镇', '528403', '442023', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2113, '神湾镇', '528403', '442024', 2089, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2114, '潮州市', '521000', '445100', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2115, '湘桥区', '521000', '445102', 2114, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2116, '潮安区', '515638', '445103', 2114, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2117, '饶平县', '515700', '445122', 2114, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2118, '揭阳市', '522000', '445200', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2119, '榕城区', '522095', '445202', 2118, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2120, '揭东区', '515500', '445203', 2118, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2121, '揭西县', '515400', '445222', 2118, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2122, '惠来县', '515200', '445224', 2118, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2123, '普宁市', '515300', '445281', 2118, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2124, '云浮市', '527300', '445300', 1927, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2125, '云城区', '527300', '445302', 2124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2126, '云安区', '527500', '445303', 2124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2127, '新兴县', '527400', '445321', 2124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2128, '郁南县', '527100', '445322', 2124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2129, '罗定市', '527500', '445381', 2124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2130, '广西壮族自治区', '0', '450000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2131, '南宁市', '530000', '450100', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2132, '兴宁区', '530012', '450102', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2133, '青秀区', '530022', '450103', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2134, '江南区', '530031', '450105', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2135, '西乡塘区', '530001', '450107', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2136, '良庆区', '530200', '450108', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2137, '邕宁区', '530200', '450109', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2138, '武鸣区', '530100', '450110', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2139, '隆安县', '532700', '450123', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2140, '马山县', '530600', '450124', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2141, '上林县', '530500', '450125', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2142, '宾阳县', '530400', '450126', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2143, '横县', '530300', '450127', 2131, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2144, '柳州市', '545000', '450200', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2145, '城中区', '545001', '450202', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2146, '鱼峰区', '545005', '450203', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2147, '柳南区', '545005', '450204', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2148, '柳北区', '545001', '450205', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2149, '柳江区', '545100', '450206', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2150, '柳城县', '545200', '450222', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2151, '鹿寨县', '545600', '450223', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2152, '融安县', '545400', '450224', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2153, '融水苗族自治县', '545300', '450225', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2154, '三江侗族自治县', '545500', '450226', 2144, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2155, '桂林市', '541000', '450300', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2156, '秀峰区', '541001', '450302', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2157, '叠彩区', '541001', '450303', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2158, '象山区', '541002', '450304', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2159, '七星区', '541004', '450305', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2160, '雁山区', '541006', '450311', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2161, '临桂区', '541199', '450312', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2162, '阳朔县', '541900', '450321', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2163, '灵川县', '541200', '450323', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2164, '全州县', '541500', '450324', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2165, '兴安县', '541300', '450325', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2166, '永福县', '541800', '450326', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2167, '灌阳县', '541600', '450327', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2168, '龙胜各族自治县', '541700', '450328', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2169, '资源县', '541400', '450329', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2170, '平乐县', '542400', '450330', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2171, '恭城瑶族自治县', '542500', '450332', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2172, '荔浦市', '546600', '450381', 2155, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2173, '梧州市', '543000', '450400', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2174, '万秀区', '543000', '450403', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2175, '长洲区', '543002', '450405', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2176, '龙圩区', '543004', '450406', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2177, '苍梧县', '543100', '450421', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2178, '藤县', '543300', '450422', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2179, '蒙山县', '546700', '450423', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2180, '岑溪市', '543200', '450481', 2173, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2181, '北海市', '536000', '450500', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2182, '海城区', '536000', '450502', 2181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2183, '银海区', '536000', '450503', 2181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2184, '铁山港区', '536017', '450512', 2181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2185, '合浦县', '536100', '450521', 2181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2186, '防城港市', '538000', '450600', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2187, '港口区', '538001', '450602', 2186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2188, '防城区', '538021', '450603', 2186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2189, '上思县', '535500', '450621', 2186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2190, '东兴市', '538100', '450681', 2186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2191, '钦州市', '535000', '450700', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2192, '钦南区', '535000', '450702', 2191, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2193, '钦北区', '535000', '450703', 2191, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2194, '灵山县', '535400', '450721', 2191, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2195, '浦北县', '535300', '450722', 2191, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2196, '贵港市', '537000', '450800', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2197, '港北区', '537100', '450802', 2196, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2198, '港南区', '537132', '450803', 2196, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2199, '覃塘区', '537121', '450804', 2196, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2200, '平南县', '537300', '450821', 2196, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2201, '桂平市', '537200', '450881', 2196, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2202, '玉林市', '537000', '450900', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2203, '玉州区', '537200', '450902', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2204, '福绵区', '537500', '450903', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2205, '容县', '537500', '450921', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2206, '陆川县', '537700', '450922', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2207, '博白县', '537600', '450923', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2208, '兴业县', '537800', '450924', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2209, '北流市', '537400', '450981', 2202, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2210, '百色市', '533000', '451000', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2211, '右江区', '533000', '451002', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2212, '田阳区', '533600', '451003', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2213, '田东县', '531500', '451022', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2214, '德保县', '533700', '451024', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2215, '那坡县', '533900', '451026', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2216, '凌云县', '533100', '451027', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2217, '乐业县', '533200', '451028', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2218, '田林县', '533300', '451029', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2219, '西林县', '533500', '451030', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2220, '隆林各族自治县', '533400', '451031', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2221, '靖西市', '533000', '451081', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2222, '平果市', '531400', '451082', 2210, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2223, '贺州市', '542800', '451100', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2224, '八步区', '542800', '451102', 2223, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2225, '平桂区', '542800', '451103', 2223, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2226, '昭平县', '546800', '451121', 2223, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2227, '钟山县', '542600', '451122', 2223, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2228, '富川瑶族自治县', '542700', '451123', 2223, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2229, '河池市', '547000', '451200', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2230, '金城江区', '547000', '451202', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2231, '宜州区', '546300', '451203', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2232, '南丹县', '547200', '451221', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2233, '天峨县', '547300', '451222', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2234, '凤山县', '547600', '451223', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2235, '东兰县', '547400', '451224', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2236, '罗城仫佬族自治县', '546400', '451225', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2237, '环江毛南族自治县', '547100', '451226', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2238, '巴马瑶族自治县', '547500', '451227', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2239, '都安瑶族自治县', '530700', '451228', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2240, '大化瑶族自治县', '530800', '451229', 2229, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2241, '来宾市', '546100', '451300', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2242, '兴宾区', '546100', '451302', 2241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2243, '忻城县', '546200', '451321', 2241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2244, '象州县', '545800', '451322', 2241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2245, '武宣县', '545900', '451323', 2241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2246, '金秀瑶族自治县', '545700', '451324', 2241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2247, '合山市', '546500', '451381', 2241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2248, '崇左市', '532200', '451400', 2130, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2249, '江州区', '532200', '451402', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2250, '扶绥县', '532100', '451421', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2251, '宁明县', '532500', '451422', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2252, '龙州县', '532400', '451423', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2253, '大新县', '532300', '451424', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2254, '天等县', '532800', '451425', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2255, '凭祥市', '532600', '451481', 2248, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2256, '海南省', '0', '460000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2257, '海口市', '570100', '460100', 2256, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2258, '秀英区', '570311', '460105', 2257, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2259, '龙华区', '570105', '460106', 2257, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2260, '琼山区', '571100', '460107', 2257, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2261, '美兰区', '570203', '460108', 2257, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2262, '三亚市', '572000', '460200', 2256, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2263, '海棠区', '572000', '460202', 2262, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2264, '吉阳区', '572000', '460203', 2262, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2265, '天涯区', '572000', '460204', 2262, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2266, '崖州区', '572000', '460205', 2262, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2267, '三沙市', '573100', '460300', 2256, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2268, '西沙群岛', '573100', '460321', 2267, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2269, '南沙群岛', '573100', '460322', 2267, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2270, '中沙群岛的岛礁及其海域', '573100', '460323', 2267, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2271, '儋州市', '571700', '460400', 2256, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2272, '那大镇', '571700', '460401', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2273, '和庆镇', '571700', '460402', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2274, '南丰镇', '571700', '460403', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2275, '大成镇', '571700', '460404', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2276, '雅星镇', '571700', '460405', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2277, '兰洋镇', '571700', '460406', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2278, '光村镇', '571700', '460407', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2279, '木棠镇', '571700', '460408', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2280, '海头镇', '571700', '460409', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2281, '峨蔓镇', '571700', '460410', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2282, '王五镇', '571700', '460412', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2283, '白马井镇', '571700', '460413', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2284, '中和镇', '571700', '460414', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2285, '排浦镇', '571700', '460415', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2286, '东成镇', '571700', '460416', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2287, '新州镇', '571700', '460417', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2288, '洋浦经济开发区', '571700', '460422', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2289, '华南热作学院', '571700', '460423', 2271, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2290, '省直辖县级行政区划', '0', '469000', 2256, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2291, '五指山市', '572200', '469001', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2292, '琼海市', '571400', '469002', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2293, '文昌市', '571300', '469005', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2294, '万宁市', '571500', '469006', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2295, '东方市', '572600', '469007', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2296, '定安县', '571200', '469021', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2297, '屯昌县', '571600', '469022', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2298, '澄迈县', '571900', '469023', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2299, '临高县', '571800', '469024', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2300, '白沙黎族自治县', '572800', '469025', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2301, '昌江黎族自治县', '572700', '469026', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2302, '乐东黎族自治县', '572500', '469027', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2303, '陵水黎族自治县', '572400', '469028', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2304, '保亭黎族苗族自治县', '572300', '469029', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2305, '琼中黎族苗族自治县', '572900', '469030', 2290, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2306, '重庆市', '400000', '500000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2307, '重庆市', '400000', '500100', 2306, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2308, '万州区', '404100', '500101', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2309, '涪陵区', '408000', '500102', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2310, '渝中区', '400010', '500103', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2311, '大渡口区', '400080', '500104', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2312, '江北区', '400020', '500105', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2313, '沙坪坝区', '400030', '500106', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2314, '九龙坡区', '400050', '500107', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2315, '南岸区', '400064', '500108', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2316, '北碚区', '400700', '500109', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2317, '綦江区', '400000', '500110', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2318, '大足区', '400000', '500111', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2319, '渝北区', '401120', '500112', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2320, '巴南区', '401320', '500113', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2321, '黔江区', '409700', '500114', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2322, '长寿区', '401220', '500115', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2323, '江津区', '402260', '500116', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2324, '合川区', '401520', '500117', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2325, '永川区', '402160', '500118', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2326, '南川区', '408400', '500119', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2327, '璧山区', '408400', '500120', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2328, '铜梁区', '408400', '500151', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2329, '潼南区', '402660', '500152', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2330, '荣昌区', '408400', '500153', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2331, '开州区', '408400', '500154', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2332, '梁平区', '405200', '500155', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2333, '武隆区', '408500', '500156', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2335, '城口县', '405900', '500229', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2336, '丰都县', '408200', '500230', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2337, '垫江县', '408300', '500231', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2338, '忠县', '404300', '500233', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2339, '云阳县', '404500', '500235', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2340, '奉节县', '404600', '500236', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2341, '巫山县', '404700', '500237', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2342, '巫溪县', '405800', '500238', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2343, '石柱土家族自治县', '409100', '500240', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2344, '秀山土家族苗族自治县', '409900', '500241', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2345, '酉阳土家族苗族自治县', '409800', '500242', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2346, '彭水苗族土家族自治县', '409600', '500243', 2307, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2347, '四川省', '0', '510000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2348, '成都市', '610000', '510100', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2349, '锦江区', '610021', '510104', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2350, '青羊区', '610031', '510105', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2351, '金牛区', '610036', '510106', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2352, '武侯区', '610041', '510107', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2353, '成华区', '610066', '510108', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2354, '龙泉驿区', '610100', '510112', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2355, '青白江区', '610300', '510113', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2356, '新都区', '610500', '510114', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2357, '温江区', '611130', '510115', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2358, '双流区', '610200', '510116', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2359, '郫都区', '611730', '510117', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2360, '金堂县', '610400', '510121', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2361, '大邑县', '611300', '510129', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2362, '蒲江县', '611630', '510131', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2363, '新津县', '611430', '510132', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2364, '都江堰市', '611830', '510181', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2365, '彭州市', '611930', '510182', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2366, '邛崃市', '611530', '510183', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2367, '崇州市', '611230', '510184', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2368, '简阳市', '611230', '510185', 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2369, '自贡市', '643000', '510300', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2370, '自流井区', '643000', '510302', 2369, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2371, '贡井区', '643020', '510303', 2369, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2372, '大安区', '643010', '510304', 2369, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2373, '沿滩区', '643030', '510311', 2369, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2374, '荣县', '643100', '510321', 2369, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2375, '富顺县', '643200', '510322', 2369, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2376, '攀枝花市', '617000', '510400', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2377, '东区', '617067', '510402', 2376, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2378, '西区', '617068', '510403', 2376, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2379, '仁和区', '617061', '510411', 2376, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2380, '米易县', '617200', '510421', 2376, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2381, '盐边县', '617100', '510422', 2376, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2382, '泸州市', '646000', '510500', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2383, '江阳区', '646000', '510502', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2384, '纳溪区', '646300', '510503', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2385, '龙马潭区', '646000', '510504', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2386, '泸县', '646106', '510521', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2387, '合江县', '646200', '510522', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2388, '叙永县', '646400', '510524', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2389, '古蔺县', '646500', '510525', 2382, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2390, '德阳市', '618000', '510600', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2391, '旌阳区', '618000', '510603', 2390, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2392, '罗江区', '618500', '510604', 2390, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2393, '中江县', '618100', '510623', 2390, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2394, '广汉市', '618300', '510681', 2390, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2395, '什邡市', '618300', '510682', 2390, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2396, '绵竹市', '618200', '510683', 2390, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2397, '绵阳市', '621000', '510700', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2398, '涪城区', '621000', '510703', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2399, '游仙区', '621022', '510704', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2400, '安州区', '622650', '510705', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2401, '三台县', '621100', '510722', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2402, '盐亭县', '621600', '510723', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2403, '梓潼县', '622150', '510725', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2404, '北川羌族自治县', '622750', '510726', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2405, '平武县', '622550', '510727', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2406, '江油市', '621700', '510781', 2397, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2407, '广元市', '628000', '510800', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2408, '利州区', '628017', '510802', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2409, '昭化区', '628000', '510811', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2410, '朝天区', '628017', '510812', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2411, '旺苍县', '628200', '510821', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2412, '青川县', '628100', '510822', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2413, '剑阁县', '628300', '510823', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2414, '苍溪县', '628400', '510824', 2407, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2415, '遂宁市', '629000', '510900', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2416, '船山区', '629000', '510903', 2415, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2417, '安居区', '629000', '510904', 2415, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2418, '蓬溪县', '629100', '510921', 2415, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2419, '大英县', '629300', '510923', 2415, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2420, '射洪市', '629200', '510981', 2415, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2421, '内江市', '641000', '511000', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2422, '市中区', '614000', '511002', 2421, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2423, '东兴区', '641100', '511011', 2421, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2424, '威远县', '642450', '511024', 2421, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2425, '资中县', '641200', '511025', 2421, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2426, '隆昌市', '642150', '511083', 2421, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2427, '乐山市', '614000', '511100', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2428, '市中区', '614000', '511102', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2429, '沙湾区', '614900', '511111', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2430, '五通桥区', '614800', '511112', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2431, '金口河区', '614700', '511113', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2432, '犍为县', '614400', '511123', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2433, '井研县', '613100', '511124', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2434, '夹江县', '614100', '511126', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2435, '沐川县', '614500', '511129', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2436, '峨边彝族自治县', '614300', '511132', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2437, '马边彝族自治县', '614600', '511133', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2438, '峨眉山市', '614200', '511181', 2427, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2439, '南充市', '637000', '511300', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2440, '顺庆区', '637000', '511302', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2441, '高坪区', '637100', '511303', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2442, '嘉陵区', '637100', '511304', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2443, '南部县', '637300', '511321', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2444, '营山县', '637700', '511322', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2445, '蓬安县', '637800', '511323', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2446, '仪陇县', '637600', '511324', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2447, '西充县', '637200', '511325', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2448, '阆中市', '637400', '511381', 2439, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2449, '眉山市', '620000', '511400', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2450, '东坡区', '620010', '511402', 2449, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2451, '彭山区', '620860', '511403', 2449, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2452, '仁寿县', '620500', '511421', 2449, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2453, '洪雅县', '620360', '511423', 2449, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2454, '丹棱县', '620200', '511424', 2449, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2455, '青神县', '620460', '511425', 2449, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2456, '宜宾市', '644000', '511500', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2457, '翠屏区', '644000', '511502', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2458, '南溪区', '644100', '511503', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2459, '叙州区', '644600', '511504', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2460, '江安县', '644200', '511523', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2461, '长宁县', '644300', '511524', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2462, '高县', '645150', '511525', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2463, '珙县', '644500', '511526', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2464, '筠连县', '645250', '511527', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2465, '兴文县', '644400', '511528', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2466, '屏山县', '645350', '511529', 2456, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2467, '广安市', '638500', '511600', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2468, '广安区', '638000', '511602', 2467, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2469, '前锋区', '638019', '511603', 2467, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2470, '岳池县', '638300', '511621', 2467, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2471, '武胜县', '638400', '511622', 2467, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2472, '邻水县', '638500', '511623', 2467, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2473, '华蓥市', '638600', '511681', 2467, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2474, '达州市', '635000', '511700', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2475, '通川区', '635000', '511702', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2476, '达川区', '635000', '511703', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2477, '宣汉县', '636150', '511722', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2478, '开江县', '636250', '511723', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2479, '大竹县', '635100', '511724', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2480, '渠县', '635200', '511725', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2481, '万源市', '636350', '511781', 2474, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2482, '雅安市', '625000', '511800', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2483, '雨城区', '625000', '511802', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2484, '名山区', '625100', '511803', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2485, '荥经县', '625200', '511822', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2486, '汉源县', '625300', '511823', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2487, '石棉县', '625400', '511824', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2488, '天全县', '625500', '511825', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2489, '芦山县', '625600', '511826', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2490, '宝兴县', '625700', '511827', 2482, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2491, '巴中市', '636600', '511900', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2492, '巴州区', '636001', '511902', 2491, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2493, '恩阳区', '636001', '511903', 2491, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2494, '通江县', '636700', '511921', 2491, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2495, '南江县', '636600', '511922', 2491, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2496, '平昌县', '636400', '511923', 2491, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2497, '资阳市', '641300', '512000', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2498, '雁江区', '641300', '512002', 2497, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2499, '安岳县', '642350', '512021', 2497, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2500, '乐至县', '641500', '512022', 2497, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2501, '阿坝藏族羌族自治州', '624000', '513200', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2502, '马尔康市', '624000', '513201', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2503, '汶川县', '623000', '513221', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2504, '理县', '623100', '513222', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2505, '茂县', '623200', '513223', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2506, '松潘县', '623300', '513224', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2507, '九寨沟县', '623400', '513225', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2508, '金川县', '624100', '513226', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2509, '小金县', '624200', '513227', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2510, '黑水县', '623500', '513228', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2511, '壤塘县', '624300', '513230', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2512, '阿坝县', '624600', '513231', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2513, '若尔盖县', '624500', '513232', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2514, '红原县', '624400', '513233', 2501, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2515, '甘孜藏族自治州', '626000', '513300', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2516, '康定市', '626000', '513301', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2517, '泸定县', '626100', '513322', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2518, '丹巴县', '626300', '513323', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2519, '九龙县', '626200', '513324', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2520, '雅江县', '627450', '513325', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2521, '道孚县', '626400', '513326', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2522, '炉霍县', '626500', '513327', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2523, '甘孜县', '626700', '513328', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2524, '新龙县', '626800', '513329', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2525, '德格县', '627250', '513330', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2526, '白玉县', '627150', '513331', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2527, '石渠县', '627350', '513332', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2528, '色达县', '626600', '513333', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2529, '理塘县', '627550', '513334', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2530, '巴塘县', '627650', '513335', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2531, '乡城县', '627850', '513336', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2532, '稻城县', '627750', '513337', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2533, '得荣县', '627950', '513338', 2515, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2534, '凉山彝族自治州', '615000', '513400', 2347, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2535, '西昌市', '615000', '513401', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2536, '木里藏族自治县', '615800', '513422', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2537, '盐源县', '615700', '513423', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2538, '德昌县', '615500', '513424', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2539, '会理县', '615100', '513425', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2540, '会东县', '615200', '513426', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2541, '宁南县', '615400', '513427', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2542, '普格县', '615300', '513428', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2543, '布拖县', '615350', '513429', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2544, '金阳县', '616250', '513430', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2545, '昭觉县', '616150', '513431', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2546, '喜德县', '616750', '513432', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2547, '冕宁县', '615600', '513433', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2548, '越西县', '616650', '513434', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2549, '甘洛县', '616850', '513435', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2550, '美姑县', '616450', '513436', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2551, '雷波县', '616550', '513437', 2534, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2552, '贵州省', '0', '520000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2553, '贵阳市', '550000', '520100', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2554, '南明区', '550001', '520102', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2555, '云岩区', '550001', '520103', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2556, '花溪区', '550025', '520111', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2557, '乌当区', '550018', '520112', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2558, '白云区', '550014', '520113', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2559, '观山湖区', '550009', '520115', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2560, '开阳县', '550300', '520121', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2561, '息烽县', '551100', '520122', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2562, '修文县', '550200', '520123', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2563, '清镇市', '551400', '520181', 2553, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2564, '六盘水市', '553000', '520200', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2565, '钟山区', '553000', '520201', 2564, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2566, '六枝特区', '553400', '520203', 2564, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2567, '水城县', '553000', '520221', 2564, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2568, '盘州市', '561601', '520281', 2564, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2569, '遵义市', '563000', '520300', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2570, '红花岗区', '563000', '520302', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2571, '汇川区', '563000', '520303', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2572, '播州区', '563000', '520304', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2573, '桐梓县', '563200', '520322', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2574, '绥阳县', '563300', '520323', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2575, '正安县', '563400', '520324', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2576, '道真仡佬族苗族自治县', '563500', '520325', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2577, '务川仡佬族苗族自治县', '564300', '520326', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2578, '凤冈县', '564200', '520327', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2579, '湄潭县', '564100', '520328', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2580, '余庆县', '564400', '520329', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2581, '习水县', '564600', '520330', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2582, '赤水市', '564700', '520381', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2583, '仁怀市', '564500', '520382', 2569, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2584, '安顺市', '561000', '520400', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2585, '西秀区', '561000', '520402', 2584, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2586, '平坝区', '561100', '520403', 2584, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2587, '普定县', '562100', '520422', 2584, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2588, '镇宁布依族苗族自治县', '561200', '520423', 2584, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2589, '关岭布依族苗族自治县', '561300', '520424', 2584, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2590, '紫云苗族布依族自治县', '550800', '520425', 2584, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2591, '毕节市', '551700', '520500', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2592, '七星关区', '551700', '520502', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2593, '大方县', '551600', '520521', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2594, '黔西县', '551500', '520522', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2595, '金沙县', '551800', '520523', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2596, '织金县', '552100', '520524', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2597, '纳雍县', '553300', '520525', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2598, '威宁彝族回族苗族自治县', '553100', '520526', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2599, '赫章县', '553200', '520527', 2591, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2600, '铜仁市', '554300', '520600', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2601, '碧江区', '554300', '520602', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2602, '万山区', '554300', '520603', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2603, '江口县', '554400', '520621', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2604, '玉屏侗族自治县', '554004', '520622', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2605, '石阡县', '555100', '520623', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2606, '思南县', '565100', '520624', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2607, '印江土家族苗族自治县', '555200', '520625', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2608, '德江县', '565200', '520626', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2609, '沿河土家族自治县', '565300', '520627', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2610, '松桃苗族自治县', '554100', '520628', 2600, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2611, '黔西南布依族苗族自治州', '562400', '522300', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2612, '兴义市', '562400', '522301', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2613, '兴仁市', '562300', '522302', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2614, '普安县', '561500', '522323', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2615, '晴隆县', '561400', '522324', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2616, '贞丰县', '562200', '522325', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2617, '望谟县', '552300', '522326', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2618, '册亨县', '552200', '522327', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2619, '安龙县', '552400', '522328', 2611, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2620, '黔东南苗族侗族自治州', '556000', '522600', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2621, '凯里市', '556000', '522601', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2622, '黄平县', '556100', '522622', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2623, '施秉县', '556200', '522623', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2624, '三穗县', '556500', '522624', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2625, '镇远县', '557700', '522625', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2626, '岑巩县', '557800', '522626', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2627, '天柱县', '556600', '522627', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2628, '锦屏县', '556700', '522628', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2629, '剑河县', '556400', '522629', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2630, '台江县', '556300', '522630', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2631, '黎平县', '557300', '522631', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2632, '榕江县', '557200', '522632', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2633, '从江县', '557400', '522633', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2634, '雷山县', '557100', '522634', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2635, '麻江县', '557600', '522635', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2636, '丹寨县', '557500', '522636', 2620, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2637, '黔南布依族苗族自治州', '558000', '522700', 2552, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2638, '都匀市', '558000', '522701', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2639, '福泉市', '550500', '522702', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2640, '荔波县', '558400', '522722', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2641, '贵定县', '551300', '522723', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2642, '瓮安县', '550400', '522725', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2643, '独山县', '558200', '522726', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2644, '平塘县', '558300', '522727', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2645, '罗甸县', '550100', '522728', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2646, '长顺县', '550700', '522729', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2647, '龙里县', '551200', '522730', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2648, '惠水县', '550600', '522731', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2649, '三都水族自治县', '558100', '522732', 2637, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2650, '云南省', '0', '530000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2651, '昆明市', '650000', '530100', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2652, '五华区', '650032', '530102', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2653, '盘龙区', '650051', '530103', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2654, '官渡区', '650217', '530111', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2655, '西山区', '650100', '530112', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2656, '东川区', '654100', '530113', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2657, '呈贡区', '650000', '530114', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2658, '晋宁区', '650600', '530115', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2659, '富民县', '650400', '530124', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2660, '宜良县', '652100', '530125', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2661, '石林彝族自治县', '652200', '530126', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2662, '嵩明县', '651700', '530127', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2663, '禄劝彝族苗族自治县', '651500', '530128', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2664, '寻甸回族彝族自治县', '655200', '530129', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2665, '安宁市', '650300', '530181', 2651, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2666, '曲靖市', '655000', '530300', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2667, '麒麟区', '655000', '530302', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2668, '沾益区', '655331', '530303', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2669, '马龙区', '655100', '530304', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2670, '陆良县', '655600', '530322', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2671, '师宗县', '655700', '530323', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2672, '罗平县', '655800', '530324', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2673, '富源县', '655500', '530325', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2674, '会泽县', '654200', '530326', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2675, '宣威市', '655400', '530381', 2666, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2676, '玉溪市', '653100', '530400', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2677, '红塔区', '653100', '530402', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2678, '江川区', '652600', '530403', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2679, '通海县', '652700', '530423', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2680, '华宁县', '652800', '530424', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2681, '易门县', '651100', '530425', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2682, '峨山彝族自治县', '653200', '530426', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2683, '新平彝族傣族自治县', '653400', '530427', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2684, '元江哈尼族彝族傣族自治县', '653300', '530428', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2685, '澄江市', '652500', '530481', 2676, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2686, '保山市', '678000', '530500', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2687, '隆阳区', '678000', '530502', 2686, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2688, '施甸县', '678200', '530521', 2686, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2689, '龙陵县', '678300', '530523', 2686, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2690, '昌宁县', '678100', '530524', 2686, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2691, '腾冲市', '679100', '530581', 2686, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2692, '昭通市', '657000', '530600', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2693, '昭阳区', '657000', '530602', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2694, '鲁甸县', '657100', '530621', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2695, '巧家县', '654600', '530622', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2696, '盐津县', '657500', '530623', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2697, '大关县', '657400', '530624', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2698, '永善县', '657300', '530625', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2699, '绥江县', '657700', '530626', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2700, '镇雄县', '657200', '530627', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2701, '彝良县', '657600', '530628', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2702, '威信县', '657900', '530629', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2703, '水富市', '657800', '530681', 2692, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2704, '丽江市', '674100', '530700', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2705, '古城区', '674100', '530702', 2704, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2706, '玉龙纳西族自治县', '674100', '530721', 2704, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2707, '永胜县', '674200', '530722', 2704, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2708, '华坪县', '674800', '530723', 2704, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2709, '宁蒗彝族自治县', '674300', '530724', 2704, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2710, '普洱市', '665000', '530800', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2711, '思茅区', '665000', '530802', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2712, '宁洱哈尼族彝族自治县', '665100', '530821', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2713, '墨江哈尼族自治县', '654800', '530822', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2714, '景东彝族自治县', '676200', '530823', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2715, '景谷傣族彝族自治县', '666400', '530824', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2716, '镇沅彝族哈尼族拉祜族自治县', '666500', '530825', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2717, '江城哈尼族彝族自治县', '665900', '530826', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2718, '孟连傣族拉祜族佤族自治县', '665800', '530827', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2719, '澜沧拉祜族自治县', '665600', '530828', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2720, '西盟佤族自治县', '665700', '530829', 2710, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2721, '临沧市', '677000', '530900', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2722, '临翔区', '677000', '530902', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2723, '凤庆县', '675900', '530921', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2724, '云县', '675800', '530922', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2725, '永德县', '677600', '530923', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2726, '镇康县', '677704', '530924', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2727, '双江拉祜族佤族布朗族傣族自治县', '677300', '530925', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2728, '耿马傣族佤族自治县', '677500', '530926', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2729, '沧源佤族自治县', '677400', '530927', 2721, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2730, '楚雄彝族自治州', '675000', '532300', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2731, '楚雄市', '675000', '532301', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2732, '双柏县', '675100', '532322', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2733, '牟定县', '675500', '532323', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2734, '南华县', '675200', '532324', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2735, '姚安县', '675300', '532325', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2736, '大姚县', '675400', '532326', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2737, '永仁县', '651400', '532327', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2738, '元谋县', '651300', '532328', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2739, '武定县', '651600', '532329', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2740, '禄丰县', '651200', '532331', 2730, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2741, '红河哈尼族彝族自治州', '661400', '532500', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2742, '个旧市', '661000', '532501', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2743, '开远市', '661600', '532502', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2744, '蒙自市', '661400', '532503', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2745, '弥勒市', '652399', '532504', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2746, '屏边苗族自治县', '661200', '532523', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2747, '建水县', '654300', '532524', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2748, '石屏县', '654300', '532525', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2749, '泸西县', '652400', '532527', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2750, '元阳县', '662400', '532528', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2751, '红河县', '654400', '532529', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2752, '金平苗族瑶族傣族自治县', '661500', '532530', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2753, '绿春县', '662500', '532531', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2754, '河口瑶族自治县', '661300', '532532', 2741, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2755, '文山壮族苗族自治州', '663000', '532600', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2756, '文山市', '663000', '532601', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2757, '砚山县', '663100', '532622', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2758, '西畴县', '663500', '532623', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2759, '麻栗坡县', '663600', '532624', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2760, '马关县', '663700', '532625', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2761, '丘北县', '663200', '532626', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2762, '广南县', '663300', '532627', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2763, '富宁县', '663400', '532628', 2755, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2764, '西双版纳傣族自治州', '666100', '532800', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2765, '景洪市', '666100', '532801', 2764, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2766, '勐海县', '666200', '532822', 2764, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2767, '勐腊县', '666300', '532823', 2764, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2768, '大理白族自治州', '671000', '532900', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2769, '大理市', '671000', '532901', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2770, '漾濞彝族自治县', '672500', '532922', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2771, '祥云县', '672100', '532923', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2772, '宾川县', '671600', '532924', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2773, '弥渡县', '675600', '532925', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2774, '南涧彝族自治县', '675700', '532926', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2775, '巍山彝族回族自治县', '672400', '532927', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2776, '永平县', '672600', '532928', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2777, '云龙县', '672700', '532929', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2778, '洱源县', '671200', '532930', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2779, '剑川县', '671300', '532931', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2780, '鹤庆县', '671500', '532932', 2768, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2781, '德宏傣族景颇族自治州', '678400', '533100', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2782, '瑞丽市', '678600', '533102', 2781, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2783, '芒市', '678400', '533103', 2781, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2784, '梁河县', '679200', '533122', 2781, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2785, '盈江县', '679300', '533123', 2781, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2786, '陇川县', '678700', '533124', 2781, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2787, '怒江傈僳族自治州', '673100', '533300', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2788, '泸水市', '673100', '533301', 2787, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2789, '福贡县', '673400', '533323', 2787, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2790, '贡山独龙族怒族自治县', '673500', '533324', 2787, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2791, '兰坪白族普米族自治县', '671400', '533325', 2787, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2792, '迪庆藏族自治州', '674400', '533400', 2650, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2793, '香格里拉市', '674400', '533401', 2792, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2794, '德钦县', '674500', '533422', 2792, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2795, '维西傈僳族自治县', '674600', '533423', 2792, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2796, '西藏自治区', '0', '540000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2797, '拉萨市', '850000', '540100', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2798, '城关区', '850000', '540102', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2799, '堆龙德庆区', '851400', '540103', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2800, '达孜区', '850100', '540104', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2801, '林周县', '852000', '540121', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2802, '当雄县', '851500', '540122', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2803, '尼木县', '851300', '540123', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2804, '曲水县', '850600', '540124', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2805, '墨竹工卡县', '850200', '540127', 2797, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2806, '日喀则市', '857000', '540200', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2807, '桑珠孜区', '857000', '540202', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2808, '南木林县', '857100', '540221', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2809, '江孜县', '857400', '540222', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2810, '定日县', '858200', '540223', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2811, '萨迦县', '857800', '540224', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2812, '拉孜县', '858100', '540225', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2813, '昂仁县', '858500', '540226', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2814, '谢通门县', '858900', '540227', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2815, '白朗县', '857300', '540228', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2816, '仁布县', '857200', '540229', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2817, '康马县', '857500', '540230', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2818, '定结县', '857900', '540231', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2819, '仲巴县', '858800', '540232', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2820, '亚东县', '857600', '540233', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2821, '吉隆县', '858700', '540234', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2822, '聂拉木县', '858300', '540235', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2823, '萨嘎县', '857800', '540236', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2824, '岗巴县', '857700', '540237', 2806, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2825, '昌都市', '854000', '540300', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2826, '卡若区', '854000', '540302', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2827, '江达县', '854100', '540321', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2828, '贡觉县', '854200', '540322', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2829, '类乌齐县', '855600', '540323', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2830, '丁青县', '855700', '540324', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2831, '察雅县', '854300', '540325', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2832, '八宿县', '854600', '540326', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2833, '左贡县', '854400', '540327', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2834, '芒康县', '854500', '540328', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2835, '洛隆县', '855400', '540329', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2836, '边坝县', '855500', '540330', 2825, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2837, '林芝市', '860000', '540400', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2838, '巴宜区', '850400', '540402', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2839, '工布江达县', '850300', '540421', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2840, '米林县', '860500', '540422', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2841, '墨脱县', '855300', '540423', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2842, '波密县', '855200', '540424', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2843, '察隅县', '855100', '540425', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2844, '朗县', '856500', '540426', 2837, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2845, '山南市', '856000', '540500', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2846, '乃东区', '856100', '540502', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2847, '扎囊县', '850800', '540521', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2848, '贡嘎县', '850700', '540522', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2849, '桑日县', '856200', '540523', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2850, '琼结县', '856800', '540524', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2851, '曲松县', '856300', '540525', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2852, '措美县', '856900', '540526', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2853, '洛扎县', '851200', '540527', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2854, '加查县', '856400', '540528', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2855, '隆子县', '856600', '540529', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2856, '错那县', '856700', '540530', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2857, '浪卡子县', '851000', '540531', 2845, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2858, '那曲市', '852000', '540600', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2859, '色尼区', '852000', '540602', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2860, '嘉黎县', '852400', '540621', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2861, '比如县', '852300', '540622', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2862, '聂荣县', '853500', '540623', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2863, '安多县', '853400', '540624', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2864, '申扎县', '853100', '540625', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2865, '索县', '852200', '540626', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2866, '班戈县', '852500', '540627', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2867, '巴青县', '852100', '540628', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2868, '尼玛县', '853200', '540629', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2869, '双湖县', '853300', '540630', 2858, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2870, '阿里地区', '859000', '542500', 2796, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2871, '普兰县', '859500', '542521', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2872, '札达县', '859600', '542522', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2873, '噶尔县', '859400', '542523', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2874, '日土县', '859700', '542524', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2875, '革吉县', '859100', '542525', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2876, '改则县', '859200', '542526', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2877, '措勤县', '859300', '542527', 2870, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2878, '陕西省', '0', '610000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2879, '西安市', '710000', '610100', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2880, '新城区', '710004', '610102', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2881, '碑林区', '710001', '610103', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2882, '莲湖区', '710003', '610104', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2883, '灞桥区', '710038', '610111', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2884, '未央区', '710014', '610112', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2885, '雁塔区', '710061', '610113', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2886, '阎良区', '710087', '610114', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2887, '临潼区', '710600', '610115', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2888, '长安区', '710100', '610116', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2889, '高陵区', '710200', '610117', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2890, '鄠邑区', '710300', '610118', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2891, '蓝田县', '710500', '610122', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2892, '周至县', '710400', '610124', 2879, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2893, '铜川市', '727000', '610200', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2894, '王益区', '727000', '610202', 2893, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2895, '印台区', '727007', '610203', 2893, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2896, '耀州区', '727100', '610204', 2893, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2897, '宜君县', '727200', '610222', 2893, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2898, '宝鸡市', '721000', '610300', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2899, '渭滨区', '721000', '610302', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2900, '金台区', '721000', '610303', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2901, '陈仓区', '721300', '610304', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2902, '凤翔县', '721400', '610322', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2903, '岐山县', '722400', '610323', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2904, '扶风县', '722200', '610324', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2905, '眉县', '722300', '610326', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2906, '陇县', '721200', '610327', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2907, '千阳县', '721100', '610328', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2908, '麟游县', '721500', '610329', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2909, '凤县', '721700', '610330', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2910, '太白县', '721600', '610331', 2898, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2911, '咸阳市', '712000', '610400', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2912, '秦都区', '712000', '610402', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2913, '杨陵区', '712100', '610403', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2914, '渭城区', '712000', '610404', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2915, '三原县', '713800', '610422', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2916, '泾阳县', '713700', '610423', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2917, '乾县', '713300', '610424', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2918, '礼泉县', '713200', '610425', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2919, '永寿县', '713400', '610426', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2920, '彬州市', '713500', '610482', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2921, '长武县', '713600', '610428', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2922, '旬邑县', '711300', '610429', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2923, '淳化县', '711200', '610430', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2924, '武功县', '712200', '610431', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2925, '兴平市', '713100', '610481', 2911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2926, '渭南市', '714000', '610500', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2927, '临渭区', '714000', '610502', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2928, '华州区', '714100', '610503', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2929, '潼关县', '714300', '610522', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2930, '大荔县', '715100', '610523', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2931, '合阳县', '715300', '610524', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2932, '澄城县', '715200', '610525', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2933, '蒲城县', '715500', '610526', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2934, '白水县', '715600', '610527', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2935, '富平县', '711700', '610528', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2936, '韩城市', '715400', '610581', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2937, '华阴市', '714200', '610582', 2926, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2938, '延安市', '716000', '610600', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2939, '宝塔区', '716000', '610602', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2940, '安塞区', '717400', '610603', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2941, '延长县', '717100', '610621', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2942, '延川县', '717200', '610622', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2943, '志丹县', '717500', '610625', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2944, '吴起县', '716000', '610626', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2945, '甘泉县', '716100', '610627', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2946, '富县', '727500', '610628', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2947, '洛川县', '727400', '610629', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2948, '宜川县', '716200', '610630', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2949, '黄龙县', '715700', '610631', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2950, '黄陵县', '727300', '610632', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2951, '子长市', '717300', '610681', 2938, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2952, '汉中市', '723000', '610700', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2953, '汉台区', '723000', '610702', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2954, '南郑区', '723100', '610703', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2955, '城固县', '723200', '610722', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2956, '洋县', '723300', '610723', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2957, '西乡县', '723500', '610724', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2958, '勉县', '724200', '610725', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2959, '宁强县', '724400', '610726', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2960, '略阳县', '724300', '610727', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2961, '镇巴县', '723600', '610728', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2962, '留坝县', '724100', '610729', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2963, '佛坪县', '723400', '610730', 2952, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2964, '榆林市', '719000', '610800', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2965, '榆阳区', '719000', '610802', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2966, '横山区', '719100', '610803', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2967, '府谷县', '719400', '610822', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2968, '靖边县', '718500', '610824', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2969, '定边县', '718600', '610825', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2970, '绥德县', '718000', '610826', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2971, '米脂县', '718100', '610827', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2972, '佳县', '719200', '610828', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2973, '吴堡县', '718200', '610829', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2974, '清涧县', '718300', '610830', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2975, '子洲县', '718400', '610831', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2976, '神木市', '719300', '610881', 2964, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2977, '安康市', '725000', '610900', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2978, '汉滨区', '725000', '610902', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2979, '汉阴县', '725100', '610921', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2980, '石泉县', '725200', '610922', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2981, '宁陕县', '711600', '610923', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2982, '紫阳县', '725300', '610924', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2983, '岚皋县', '725400', '610925', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2984, '平利县', '725500', '610926', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2985, '镇坪县', '725600', '610927', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2986, '旬阳县', '725700', '610928', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2987, '白河县', '725800', '610929', 2977, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2988, '商洛市', '726000', '611000', 2878, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2989, '商州区', '726000', '611002', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2990, '洛南县', '726100', '611021', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2991, '丹凤县', '726200', '611022', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2992, '商南县', '726300', '611023', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2993, '山阳县', '726400', '611024', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2994, '镇安县', '711500', '611025', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2995, '柞水县', '711400', '611026', 2988, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2996, '甘肃省', '0', '620000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (2997, '兰州市', '730000', '620100', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (2998, '城关区', '730030', '620102', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (2999, '七里河区', '730050', '620103', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3000, '西固区', '730060', '620104', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3001, '安宁区', '730070', '620105', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3002, '红古区', '730080', '620111', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3003, '永登县', '730300', '620121', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3004, '皋兰县', '730200', '620122', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3005, '榆中县', '730100', '620123', 2997, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3006, '嘉峪关市', '735100', '620200', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3007, '雄关区', '735100', '620201', 3006, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3008, '镜铁区', '735100', '620202', 3006, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3009, '长城区', '735100', '620203', 3006, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3010, '新城镇', '735100', '620204', 3006, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3011, '峪泉镇', '735100', '620205', 3006, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3012, '文殊镇', '735100', '620206', 3006, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3013, '金昌市', '737100', '620300', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3014, '金川区', '737103', '620302', 3013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3015, '永昌县', '737200', '620321', 3013, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3016, '白银市', '730900', '620400', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3017, '白银区', '730900', '620402', 3016, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3018, '平川区', '730913', '620403', 3016, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3019, '靖远县', '730600', '620421', 3016, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3020, '会宁县', '730700', '620422', 3016, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3021, '景泰县', '730400', '620423', 3016, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3022, '天水市', '741000', '620500', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3023, '秦州区', '741000', '620502', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3024, '麦积区', '741020', '620503', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3025, '清水县', '741400', '620521', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3026, '秦安县', '741600', '620522', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3027, '甘谷县', '741200', '620523', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3028, '武山县', '741300', '620524', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3029, '张家川回族自治县', '741500', '620525', 3022, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3030, '武威市', '733000', '620600', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3031, '凉州区', '733000', '620602', 3030, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3032, '民勤县', '733300', '620621', 3030, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3033, '古浪县', '733100', '620622', 3030, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3034, '天祝藏族自治县', '733200', '620623', 3030, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3035, '张掖市', '734000', '620700', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3036, '甘州区', '734000', '620702', 3035, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3037, '肃南裕固族自治县', '734400', '620721', 3035, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3038, '民乐县', '734500', '620722', 3035, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3039, '临泽县', '734200', '620723', 3035, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3040, '高台县', '734300', '620724', 3035, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3041, '山丹县', '734100', '620725', 3035, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3042, '平凉市', '744000', '620800', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3043, '崆峒区', '744000', '620802', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3044, '泾川县', '744300', '620821', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3045, '灵台县', '744400', '620822', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3046, '崇信县', '744200', '620823', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3047, '庄浪县', '744600', '620825', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3048, '静宁县', '743400', '620826', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3049, '华亭市', '744100', '620881', 3042, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3050, '酒泉市', '735000', '620900', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3051, '肃州区', '735000', '620902', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3052, '金塔县', '735300', '620921', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3053, '瓜州县', '735000', '620922', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3054, '肃北蒙古族自治县', '736300', '620923', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3055, '阿克塞哈萨克族自治县', '736400', '620924', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3056, '玉门市', '735200', '620981', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3057, '敦煌市', '736200', '620982', 3050, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3058, '庆阳市', '745000', '621000', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3059, '西峰区', '745000', '621002', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3060, '庆城县', '745100', '621021', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3061, '环县', '745700', '621022', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3062, '华池县', '745600', '621023', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3063, '合水县', '745400', '621024', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3064, '正宁县', '745300', '621025', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3065, '宁县', '745200', '621026', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3066, '镇原县', '744500', '621027', 3058, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3067, '定西市', '743000', '621100', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3068, '安定区', '744300', '621102', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3069, '通渭县', '743300', '621121', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3070, '陇西县', '748100', '621122', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3071, '渭源县', '748200', '621123', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3072, '临洮县', '730500', '621124', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3073, '漳县', '748300', '621125', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3074, '岷县', '748400', '621126', 3067, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3075, '陇南市', '742500', '621200', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3076, '武都区', '746000', '621202', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3077, '成县', '742500', '621221', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3078, '文县', '746400', '621222', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3079, '宕昌县', '748500', '621223', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3080, '康县', '746500', '621224', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3081, '西和县', '742100', '621225', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3082, '礼县', '742200', '621226', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3083, '徽县', '742300', '621227', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3084, '两当县', '742400', '621228', 3075, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3085, '临夏回族自治州', '731100', '622900', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3086, '临夏市', '731100', '622901', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3087, '临夏县', '731800', '622921', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3088, '康乐县', '731500', '622922', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3089, '永靖县', '731600', '622923', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3090, '广河县', '731300', '622924', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3091, '和政县', '731200', '622925', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3092, '东乡族自治县', '731400', '622926', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3093, '积石山保安族东乡族撒拉族自治县', '731700', '622927', 3085, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3094, '甘南藏族自治州', '747000', '623000', 2996, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3095, '合作市', '747000', '623001', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3096, '临潭县', '747500', '623021', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3097, '卓尼县', '747600', '623022', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3098, '舟曲县', '746300', '623023', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3099, '迭部县', '747400', '623024', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3100, '玛曲县', '747300', '623025', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3101, '碌曲县', '747200', '623026', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3102, '夏河县', '747100', '623027', 3094, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3103, '青海省', '0', '630000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (3104, '西宁市', '810000', '630100', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3105, '城东区', '810000', '630102', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3106, '城中区', '810000', '630103', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3107, '城西区', '810000', '630104', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3108, '城北区', '810000', '630105', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3109, '湟中区', '811600', '630106', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3110, '大通回族土族自治县', '810100', '630121', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3111, '湟源县', '812100', '630123', 3104, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3112, '海东市', '810699', '630200', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3113, '乐都区', '810700', '630202', 3112, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3114, '平安区', '810699', '630203', 3112, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3115, '民和回族土族自治县', '810800', '630222', 3112, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3116, '互助土族自治县', '810500', '630223', 3112, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3117, '化隆回族自治县', '810900', '630224', 3112, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3118, '循化撒拉族自治县', '811100', '630225', 3112, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3119, '海北藏族自治州', '812200', '632200', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3120, '门源回族自治县', '810300', '632221', 3119, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3121, '祁连县', '810400', '632222', 3119, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3122, '海晏县', '812200', '632223', 3119, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3123, '刚察县', '812300', '632224', 3119, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3124, '黄南藏族自治州', '811300', '632300', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3125, '同仁县', '811300', '632321', 3124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3126, '尖扎县', '811200', '632322', 3124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3127, '泽库县', '811400', '632323', 3124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3128, '河南蒙古族自治县', '811500', '632324', 3124, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3129, '海南藏族自治州', '813000', '632500', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3130, '共和县', '813000', '632521', 3129, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3131, '同德县', '813200', '632522', 3129, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3132, '贵德县', '811700', '632523', 3129, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3133, '兴海县', '813300', '632524', 3129, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3134, '贵南县', '813100', '632525', 3129, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3135, '果洛藏族自治州', '814000', '632600', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3136, '玛沁县', '814000', '632621', 3135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3137, '班玛县', '814300', '632622', 3135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3138, '甘德县', '814100', '632623', 3135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3139, '达日县', '814200', '632624', 3135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3140, '久治县', '624700', '632625', 3135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3141, '玛多县', '813500', '632626', 3135, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3142, '玉树藏族自治州', '815000', '632700', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3143, '玉树市', '815000', '632701', 3142, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3144, '杂多县', '815300', '632722', 3142, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3145, '称多县', '815100', '632723', 3142, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3146, '治多县', '815400', '632724', 3142, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3147, '囊谦县', '815200', '632725', 3142, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3148, '曲麻莱县', '815500', '632726', 3142, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3149, '海西蒙古族藏族自治州', '817000', '632800', 3103, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3150, '格尔木市', '816000', '632801', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3151, '德令哈市', '817000', '632802', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3152, '茫崖市', '817000', '632803', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3153, '乌兰县', '817100', '632821', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3154, '都兰县', '816100', '632822', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3155, '天峻县', '817200', '632823', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3156, '大柴旦行政委员会', '817000', '632825', 3149, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3157, '宁夏回族自治区', '0', '640000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (3158, '银川市', '750000', '640100', 3157, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3159, '兴庆区', '750001', '640104', 3158, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3160, '西夏区', '750021', '640105', 3158, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3161, '金凤区', '750011', '640106', 3158, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3162, '永宁县', '750100', '640121', 3158, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3163, '贺兰县', '750200', '640122', 3158, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3164, '灵武市', '750004', '640181', 3158, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3165, '石嘴山市', '753000', '640200', 3157, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3166, '大武口区', '753000', '640202', 3165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3167, '惠农区', '753600', '640205', 3165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3168, '平罗县', '753400', '640221', 3165, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3169, '吴忠市', '751100', '640300', 3157, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3170, '利通区', '751100', '640302', 3169, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3171, '红寺堡区', '751100', '640303', 3169, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3172, '盐池县', '751500', '640323', 3169, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3173, '同心县', '751300', '640324', 3169, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3174, '青铜峡市', '751600', '640381', 3169, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3175, '固原市', '756000', '640400', 3157, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3176, '原州区', '756000', '640402', 3175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3177, '西吉县', '756200', '640422', 3175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3178, '隆德县', '756300', '640423', 3175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3179, '泾源县', '756400', '640424', 3175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3180, '彭阳县', '756500', '640425', 3175, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3181, '中卫市', '751700', '640500', 3157, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3182, '沙坡头区', '755000', '640502', 3181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3183, '中宁县', '755000', '640521', 3181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3184, '海原县', '755200', '640522', 3181, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3185, '新疆维吾尔自治区', '0', '650000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (3186, '乌鲁木齐市', '830000', '650100', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3187, '天山区', '830000', '650102', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3188, '沙依巴克区', '830002', '650103', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3189, '新市区', '830011', '650104', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3190, '水磨沟区', '830017', '650105', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3191, '头屯河区', '830022', '650106', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3192, '达坂城区', '830039', '650107', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3193, '米东区', '830019', '650109', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3194, '乌鲁木齐县', '830063', '650121', 3186, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3195, '克拉玛依市', '834000', '650200', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3196, '独山子区', '834021', '650202', 3195, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3197, '克拉玛依区', '834000', '650203', 3195, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3198, '白碱滩区', '834008', '650204', 3195, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3199, '乌尔禾区', '834012', '650205', 3195, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3200, '吐鲁番市', '838000', '650400', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3201, '高昌区', '838000', '650402', 3200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3202, '鄯善县', '838200', '650421', 3200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3203, '托克逊县', '838100', '650422', 3200, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3204, '哈密市', '839000', '650500', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3205, '伊州区', '839000', '650502', 3204, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3206, '巴里坤哈萨克自治县', '839200', '650521', 3204, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3207, '伊吾县', '839300', '650522', 3204, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3208, '昌吉回族自治州', '831100', '652300', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3209, '昌吉市', '831100', '652301', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3210, '阜康市', '831500', '652302', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3211, '呼图壁县', '831200', '652323', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3212, '玛纳斯县', '832200', '652324', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3213, '奇台县', '831800', '652325', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3214, '吉木萨尔县', '831700', '652327', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3215, '木垒哈萨克自治县', '831900', '652328', 3208, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3216, '博尔塔拉蒙古自治州', '833400', '652700', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3217, '博乐市', '833400', '652701', 3216, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3218, '阿拉山口市', '833400', '652702', 3216, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3219, '精河县', '833300', '652722', 3216, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3220, '温泉县', '833500', '652723', 3216, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3221, '巴音郭楞蒙古自治州', '841000', '652800', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3222, '库尔勒市', '841000', '652801', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3223, '轮台县', '841600', '652822', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3224, '尉犁县', '841500', '652823', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3225, '若羌县', '841800', '652824', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3226, '且末县', '841900', '652825', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3227, '焉耆回族自治县', '841100', '652826', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3228, '和静县', '841300', '652827', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3229, '和硕县', '841200', '652828', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3230, '博湖县', '841400', '652829', 3221, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3231, '阿克苏地区', '843000', '652900', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3232, '阿克苏市', '843000', '652901', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3233, '库车市', '842000', '652902', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3234, '温宿县', '843100', '652922', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3235, '沙雅县', '842200', '652924', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3236, '新和县', '842100', '652925', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3237, '拜城县', '842300', '652926', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3238, '乌什县', '843400', '652927', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3239, '阿瓦提县', '843200', '652928', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3240, '柯坪县', '843600', '652929', 3231, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3241, '克孜勒苏柯尔克孜自治州', '845350', '653000', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3242, '阿图什市', '845350', '653001', 3241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3243, '阿克陶县', '845550', '653022', 3241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3244, '阿合奇县', '843500', '653023', 3241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3245, '乌恰县', '845450', '653024', 3241, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3246, '喀什地区', '844000', '653100', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3247, '喀什市', '844000', '653101', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3248, '疏附县', '844100', '653121', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3249, '疏勒县', '844200', '653122', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3250, '英吉沙县', '844500', '653123', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3251, '泽普县', '844800', '653124', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3252, '莎车县', '844700', '653125', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3253, '叶城县', '844900', '653126', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3254, '麦盖提县', '844600', '653127', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3255, '岳普湖县', '844400', '653128', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3256, '伽师县', '844300', '653129', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3257, '巴楚县', '843800', '653130', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3258, '塔什库尔干塔吉克自治县', '845250', '653131', 3246, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3259, '和田地区', '848000', '653200', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3260, '和田市', '848000', '653201', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3261, '和田县', '848000', '653221', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3262, '墨玉县', '848100', '653222', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3263, '皮山县', '845150', '653223', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3264, '洛浦县', '848200', '653224', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3265, '策勒县', '848300', '653225', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3266, '于田县', '848400', '653226', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3267, '民丰县', '848500', '653227', 3259, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3268, '伊犁哈萨克自治州', '835000', '654000', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3269, '伊宁市', '835000', '654002', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3270, '奎屯市', '833200', '654003', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3271, '霍尔果斯市', '835100', '654004', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3272, '伊宁县', '835100', '654021', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3273, '察布查尔锡伯自治县', '835300', '654022', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3274, '霍城县', '835200', '654023', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3275, '巩留县', '835400', '654024', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3276, '新源县', '835800', '654025', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3277, '昭苏县', '835600', '654026', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3278, '特克斯县', '835500', '654027', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3279, '尼勒克县', '835700', '654028', 3268, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3280, '塔城地区', '834700', '654200', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3281, '塔城市', '834700', '654201', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3282, '乌苏市', '833300', '654202', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3283, '额敏县', '834600', '654221', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3284, '沙湾县', '832100', '654223', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3285, '托里县', '834500', '654224', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3286, '裕民县', '834800', '654225', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3287, '和布克赛尔蒙古自治县', '834400', '654226', 3280, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3288, '阿勒泰地区', '836500', '654300', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3289, '阿勒泰市', '836500', '654301', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3290, '布尔津县', '836600', '654321', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3291, '富蕴县', '836100', '654322', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3292, '福海县', '836400', '654323', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3293, '哈巴河县', '836700', '654324', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3294, '青河县', '836200', '654325', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3295, '吉木乃县', '836800', '654326', 3288, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3296, '自治区直辖县级行政区划', '0', '659000', 3185, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3297, '石河子市', '832000', '659001', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3298, '阿拉尔市', '843300', '659002', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3299, '图木舒克市', '843806', '659003', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3300, '五家渠市', '831300', '659004', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3301, '北屯市', '836000', '659005', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3302, '铁门关市', '831300', '659006', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3303, '双河市', '833408', '659007', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3304, '可克达拉市', '835213', '659008', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3305, '昆玉市', '848116', '659009', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3306, '胡杨河市', '834034', '659010', 3296, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3307, '台湾省', '0', '710000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (3308, '台北市', '0', '710100', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3309, '中正区', '0', '710101', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3310, '大同区', '0', '710102', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3311, '中山区', '0', '710103', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3312, '松山区', '0', '710104', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3313, '大安区', '0', '710105', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3314, '万华区', '0', '710106', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3315, '信义区', '0', '710107', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3316, '士林区', '0', '710108', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3317, '北投区', '0', '710109', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3318, '内湖区', '0', '710110', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3319, '南港区', '0', '710111', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3320, '文山区', '0', '710112', 3308, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3321, '高雄市', '0', '710200', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3322, '新兴区', '0', '710201', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3323, '前金区', '0', '710202', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3324, '苓雅区', '0', '710203', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3325, '盐埕区', '0', '710204', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3326, '鼓山区', '0', '710205', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3327, '旗津区', '0', '710206', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3328, '前镇区', '0', '710207', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3329, '三民区', '0', '710208', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3330, '左营区', '0', '710209', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3331, '楠梓区', '0', '710210', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3332, '小港区', '0', '710211', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3333, '仁武区', '0', '710242', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3334, '大社区', '0', '710243', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3335, '冈山区', '0', '710244', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3336, '路竹区', '0', '710245', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3337, '阿莲区', '0', '710246', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3338, '田寮区', '0', '710247', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3339, '燕巢区', '0', '710248', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3340, '桥头区', '0', '710249', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3341, '梓官区', '0', '710250', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3342, '弥陀区', '0', '710251', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3343, '永安区', '0', '710252', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3344, '湖内区', '0', '710253', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3345, '凤山区', '0', '710254', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3346, '大寮区', '0', '710255', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3347, '林园区', '0', '710256', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3348, '鸟松区', '0', '710257', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3349, '大树区', '0', '710258', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3350, '旗山区', '0', '710259', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3351, '美浓区', '0', '710260', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3352, '六龟区', '0', '710261', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3353, '内门区', '0', '710262', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3354, '杉林区', '0', '710263', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3355, '甲仙区', '0', '710264', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3356, '桃源区', '0', '710265', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3357, '那玛夏区', '0', '710266', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3358, '茂林区', '0', '710267', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3359, '茄萣区', '0', '710268', 3321, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3360, '台南市', '0', '710300', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3361, '中西区', '0', '710301', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3362, '东区', '0', '710302', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3363, '南区', '0', '710303', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3364, '北区', '0', '710304', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3365, '安平区', '0', '710305', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3366, '安南区', '0', '710306', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3367, '永康区', '0', '710339', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3368, '归仁区', '0', '710340', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3369, '新化区', '0', '710341', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3370, '左镇区', '0', '710342', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3371, '玉井区', '0', '710343', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3372, '楠西区', '0', '710344', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3373, '南化区', '0', '710345', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3374, '仁德区', '0', '710346', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3375, '关庙区', '0', '710347', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3376, '龙崎区', '0', '710348', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3377, '官田区', '0', '710349', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3378, '麻豆区', '0', '710350', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3379, '佳里区', '0', '710351', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3380, '西港区', '0', '710352', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3381, '七股区', '0', '710353', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3382, '将军区', '0', '710354', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3383, '学甲区', '0', '710355', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3384, '北门区', '0', '710356', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3385, '新营区', '0', '710357', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3386, '后壁区', '0', '710358', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3387, '白河区', '0', '710359', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3388, '东山区', '0', '710360', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3389, '六甲区', '0', '710361', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3390, '下营区', '0', '710362', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3391, '柳营区', '0', '710363', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3392, '盐水区', '0', '710364', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3393, '善化区', '0', '710365', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3394, '大内区', '0', '710366', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3395, '山上区', '0', '710367', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3396, '新市区', '0', '710368', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3397, '安定区', '0', '710369', 3360, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3398, '台中市', '0', '710400', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3399, '中区', '0', '710401', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3400, '东区', '0', '710402', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3401, '南区', '0', '710403', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3402, '西区', '0', '710404', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3403, '北区', '0', '710405', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3404, '北屯区', '0', '710406', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3405, '西屯区', '0', '710407', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3406, '南屯区', '0', '710408', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3407, '太平区', '0', '710431', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3408, '大里区', '0', '710432', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3409, '雾峰区', '0', '710433', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3410, '乌日区', '0', '710434', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3411, '丰原区', '0', '710435', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3412, '后里区', '0', '710436', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3413, '石冈区', '0', '710437', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3414, '东势区', '0', '710438', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3415, '和平区', '0', '710439', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3416, '新社区', '0', '710440', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3417, '潭子区', '0', '710441', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3418, '大雅区', '0', '710442', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3419, '神冈区', '0', '710443', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3420, '大肚区', '0', '710444', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3421, '沙鹿区', '0', '710445', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3422, '龙井区', '0', '710446', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3423, '梧栖区', '0', '710447', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3424, '清水区', '0', '710448', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3425, '大甲区', '0', '710449', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3426, '外埔区', '0', '710450', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3427, '大安区', '0', '710451', 3398, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3428, '南投县', '0', '710600', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3429, '南投市', '0', '710614', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3430, '中寮乡', '0', '710615', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3431, '草屯镇', '0', '710616', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3432, '国姓乡', '0', '710617', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3433, '埔里镇', '0', '710618', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3434, '仁爱乡', '0', '710619', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3435, '名间乡', '0', '710620', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3436, '集集镇', '0', '710621', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3437, '水里乡', '0', '710622', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3438, '鱼池乡', '0', '710623', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3439, '信义乡', '0', '710624', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3440, '竹山镇', '0', '710625', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3441, '鹿谷乡', '0', '710626', 3428, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3442, '基隆市', '0', '710700', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3443, '仁爱区', '0', '710701', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3444, '信义区', '0', '710702', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3445, '中正区', '0', '710703', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3446, '中山区', '0', '710704', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3447, '安乐区', '0', '710705', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3448, '暖暖区', '0', '710706', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3449, '七堵区', '0', '710707', 3442, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3450, '新竹市', '0', '710800', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3451, '东区', '0', '710801', 3450, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3452, '北区', '0', '710802', 3450, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3453, '香山区', '0', '710803', 3450, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3454, '嘉义市', '0', '710900', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3455, '东区', '0', '710901', 3454, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3456, '西区', '0', '710902', 3454, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3457, '新北市', '0', '711100', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3458, '万里区', '0', '711130', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3459, '金山区', '0', '711131', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3460, '板桥区', '0', '711132', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3461, '汐止区', '0', '711133', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3462, '深坑区', '0', '711134', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3463, '石碇区', '0', '711135', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3464, '瑞芳区', '0', '711136', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3465, '平溪区', '0', '711137', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3466, '双溪区', '0', '711138', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3467, '贡寮区', '0', '711139', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3468, '新店区', '0', '711140', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3469, '坪林区', '0', '711141', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3470, '乌来区', '0', '711142', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3471, '永和区', '0', '711143', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3472, '中和区', '0', '711144', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3473, '土城区', '0', '711145', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3474, '三峡区', '0', '711146', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3475, '树林区', '0', '711147', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3476, '莺歌区', '0', '711148', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3477, '三重区', '0', '711149', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3478, '新庄区', '0', '711150', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3479, '泰山区', '0', '711151', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3480, '林口区', '0', '711152', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3481, '芦洲区', '0', '711153', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3482, '五股区', '0', '711154', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3483, '八里区', '0', '711155', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3484, '淡水区', '0', '711156', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3485, '三芝区', '0', '711157', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3486, '石门区', '0', '711158', 3457, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3487, '宜兰县', '0', '711200', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3488, '宜兰市', '0', '711214', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3489, '头城镇', '0', '711215', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3490, '礁溪乡', '0', '711216', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3491, '壮围乡', '0', '711217', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3492, '员山乡', '0', '711218', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3493, '罗东镇', '0', '711219', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3494, '三星乡', '0', '711220', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3495, '大同乡', '0', '711221', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3496, '五结乡', '0', '711222', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3497, '冬山乡', '0', '711223', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3498, '苏澳镇', '0', '711224', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3499, '南澳乡', '0', '711225', 3487, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3500, '新竹县', '0', '711300', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3501, '竹北市', '0', '711314', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3502, '湖口乡', '0', '711315', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3503, '新丰乡', '0', '711316', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3504, '新埔镇', '0', '711317', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3505, '关西镇', '0', '711318', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3506, '芎林乡', '0', '711319', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3507, '宝山乡', '0', '711320', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3508, '竹东镇', '0', '711321', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3509, '五峰乡', '0', '711322', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3510, '横山乡', '0', '711323', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3511, '尖石乡', '0', '711324', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3512, '北埔乡', '0', '711325', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3513, '峨眉乡', '0', '711326', 3500, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3514, '桃园市', '0', '711400', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3515, '中坜区', '0', '711414', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3516, '平镇区', '0', '711415', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3517, '龙潭区', '0', '711416', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3518, '杨梅区', '0', '711417', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3519, '新屋区', '0', '711418', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3520, '观音区', '0', '711419', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3521, '桃园区', '0', '711420', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3522, '龟山区', '0', '711421', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3523, '八德区', '0', '711422', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3524, '大溪区', '0', '711423', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3525, '复兴区', '0', '711424', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3526, '大园区', '0', '711425', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3527, '芦竹区', '0', '711426', 3514, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3528, '苗栗县', '0', '711500', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3529, '竹南镇', '0', '711519', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3530, '头份市', '0', '711520', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3531, '三湾乡', '0', '711521', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3532, '南庄乡', '0', '711522', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3533, '狮潭乡', '0', '711523', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3534, '后龙镇', '0', '711524', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3535, '通霄镇', '0', '711525', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3536, '苑里镇', '0', '711526', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3537, '苗栗市', '0', '711527', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3538, '造桥乡', '0', '711528', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3539, '头屋乡', '0', '711529', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3540, '公馆乡', '0', '711530', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3541, '大湖乡', '0', '711531', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3542, '泰安乡', '0', '711532', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3543, '铜锣乡', '0', '711533', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3544, '三义乡', '0', '711534', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3545, '西湖乡', '0', '711535', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3546, '卓兰镇', '0', '711536', 3528, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3547, '彰化县', '0', '711700', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3548, '彰化市', '0', '711727', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3549, '芬园乡', '0', '711728', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3550, '花坛乡', '0', '711729', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3551, '秀水乡', '0', '711730', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3552, '鹿港镇', '0', '711731', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3553, '福兴乡', '0', '711732', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3554, '线西乡', '0', '711733', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3555, '和美镇', '0', '711734', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3556, '伸港乡', '0', '711735', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3557, '员林市', '0', '711736', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3558, '社头乡', '0', '711737', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3559, '永靖乡', '0', '711738', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3560, '埔心乡', '0', '711739', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3561, '溪湖镇', '0', '711740', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3562, '大村乡', '0', '711741', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3563, '埔盐乡', '0', '711742', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3564, '田中镇', '0', '711743', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3565, '北斗镇', '0', '711744', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3566, '田尾乡', '0', '711745', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3567, '埤头乡', '0', '711746', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3568, '溪州乡', '0', '711747', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3569, '竹塘乡', '0', '711748', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3570, '二林镇', '0', '711749', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3571, '大城乡', '0', '711750', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3572, '芳苑乡', '0', '711751', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3573, '二水乡', '0', '711752', 3547, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3574, '嘉义县', '0', '711900', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3575, '番路乡', '0', '711919', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3576, '梅山乡', '0', '711920', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3577, '竹崎乡', '0', '711921', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3578, '阿里山乡', '0', '711922', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3579, '中埔乡', '0', '711923', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3580, '大埔乡', '0', '711924', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3581, '水上乡', '0', '711925', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3582, '鹿草乡', '0', '711926', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3583, '太保市', '0', '711927', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3584, '朴子市', '0', '711928', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3585, '东石乡', '0', '711929', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3586, '六脚乡', '0', '711930', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3587, '新港乡', '0', '711931', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3588, '民雄乡', '0', '711932', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3589, '大林镇', '0', '711933', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3590, '溪口乡', '0', '711934', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3591, '义竹乡', '0', '711935', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3592, '布袋镇', '0', '711936', 3574, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3593, '云林县', '0', '712100', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3594, '斗南镇', '0', '712121', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3595, '大埤乡', '0', '712122', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3596, '虎尾镇', '0', '712123', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3597, '土库镇', '0', '712124', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3598, '褒忠乡', '0', '712125', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3599, '东势乡', '0', '712126', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3600, '台西乡', '0', '712127', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3601, '仑背乡', '0', '712128', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3602, '麦寮乡', '0', '712129', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3603, '斗六市', '0', '712130', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3604, '林内乡', '0', '712131', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3605, '古坑乡', '0', '712132', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3606, '莿桐乡', '0', '712133', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3607, '西螺镇', '0', '712134', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3608, '二仑乡', '0', '712135', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3609, '北港镇', '0', '712136', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3610, '水林乡', '0', '712137', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3611, '口湖乡', '0', '712138', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3612, '四湖乡', '0', '712139', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3613, '元长乡', '0', '712140', 3593, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3614, '屏东县', '0', '712400', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3615, '屏东市', '0', '712434', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3616, '三地门乡', '0', '712435', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3617, '雾台乡', '0', '712436', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3618, '玛家乡', '0', '712437', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3619, '九如乡', '0', '712438', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3620, '里港乡', '0', '712439', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3621, '高树乡', '0', '712440', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3622, '盐埔乡', '0', '712441', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3623, '长治乡', '0', '712442', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3624, '麟洛乡', '0', '712443', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3625, '竹田乡', '0', '712444', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3626, '内埔乡', '0', '712445', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3627, '万丹乡', '0', '712446', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3628, '潮州镇', '0', '712447', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3629, '泰武乡', '0', '712448', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3630, '来义乡', '0', '712449', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3631, '万峦乡', '0', '712450', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3632, '崁顶乡', '0', '712451', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3633, '新埤乡', '0', '712452', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3634, '南州乡', '0', '712453', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3635, '林边乡', '0', '712454', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3636, '东港镇', '0', '712455', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3637, '琉球乡', '0', '712456', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3638, '佳冬乡', '0', '712457', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3639, '新园乡', '0', '712458', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3640, '枋寮乡', '0', '712459', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3641, '枋山乡', '0', '712460', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3642, '春日乡', '0', '712461', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3643, '狮子乡', '0', '712462', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3644, '车城乡', '0', '712463', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3645, '牡丹乡', '0', '712464', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3646, '恒春镇', '0', '712465', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3647, '满州乡', '0', '712466', 3614, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3648, '台东县', '0', '712500', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3649, '台东市', '0', '712517', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3650, '绿岛乡', '0', '712518', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3651, '兰屿乡', '0', '712519', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3652, '延平乡', '0', '712520', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3653, '卑南乡', '0', '712521', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3654, '鹿野乡', '0', '712522', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3655, '关山镇', '0', '712523', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3656, '海端乡', '0', '712524', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3657, '池上乡', '0', '712525', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3658, '东河乡', '0', '712526', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3659, '成功镇', '0', '712527', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3660, '长滨乡', '0', '712528', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3661, '金峰乡', '0', '712529', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3662, '大武乡', '0', '712530', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3663, '达仁乡', '0', '712531', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3664, '太麻里乡', '0', '712532', 3648, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3665, '花莲县', '0', '712600', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3666, '花莲市', '0', '712615', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3667, '新城乡', '0', '712616', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3668, '秀林乡', '0', '712618', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3669, '吉安乡', '0', '712619', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3670, '寿丰乡', '0', '712620', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3671, '凤林镇', '0', '712621', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3672, '光复乡', '0', '712622', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3673, '丰滨乡', '0', '712623', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3674, '瑞穗乡', '0', '712624', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3675, '万荣乡', '0', '712625', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3676, '玉里镇', '0', '712626', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3677, '卓溪乡', '0', '712627', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3678, '富里乡', '0', '712628', 3665, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3679, '澎湖县', '0', '712700', 3307, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3680, '马公市', '0', '712707', 3679, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3681, '西屿乡', '0', '712708', 3679, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3682, '望安乡', '0', '712709', 3679, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3683, '七美乡', '0', '712710', 3679, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3684, '白沙乡', '0', '712711', 3679, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3685, '湖西乡', '0', '712712', 3679, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3686, '香港特别行政区', '0', '810000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (3687, '香港特别行政区', '0', '810100', 3686, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3688, '中西区', '0', '810101', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3689, '东区', '0', '810102', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3690, '九龙城区', '0', '810103', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3691, '观塘区', '0', '810104', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3692, '南区', '0', '810105', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3693, '深水埗区', '0', '810106', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3694, '湾仔区', '0', '810107', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3695, '黄大仙区', '0', '810108', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3696, '油尖旺区', '0', '810109', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3697, '离岛区', '0', '810110', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3698, '葵青区', '0', '810111', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3699, '北区', '0', '810112', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3700, '西贡区', '0', '810113', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3701, '沙田区', '0', '810114', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3702, '屯门区', '0', '810115', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3703, '大埔区', '0', '810116', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3704, '荃湾区', '0', '810117', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3705, '元朗区', '0', '810118', 3687, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3706, '澳门特别行政区', '0', '820000', 0, 1);
INSERT INTO `{{prefix}}frame_region` VALUES (3707, '澳门特别行政区', '0', '820100', 3706, 2);
INSERT INTO `{{prefix}}frame_region` VALUES (3708, '澳门半岛', '0', '820101', 3707, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3709, '凼仔', '0', '820102', 3707, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3710, '路凼城', '0', '820103', 3707, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3711, '路环', '0', '820104', 3707, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3712, '临平区', '', NULL, 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3713, '东湖高新区', '431500', NULL, 1673, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3714, '高新区', '251700', NULL, 1342, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3715, '天府新区', '611800', NULL, 2348, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3716, '钱塘区', '311800', NULL, 911, 3);
INSERT INTO `{{prefix}}frame_region` VALUES (3717, '襄都区', '054300', NULL, 103, 3);

-- ----------------------------
-- Table structure for pf_frame_site
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_site`;
CREATE TABLE `{{prefix}}frame_site`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'logo',
  `protocol` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '协议',
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `orgid` int(11) NULL DEFAULT 0,
  `theme` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `keyword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `icp` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT 'ICP备案',
  `statistics` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '统计代码',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '-1 关闭 1 正常',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '所有站点' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_site
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_site_admin
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_site_admin`;
CREATE TABLE `{{prefix}}frame_site_admin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `siteid` int(11) NULL DEFAULT NULL,
  `companyid` int(11) NULL DEFAULT NULL,
  `issuperadmin` tinyint(4) NULL DEFAULT 0 COMMENT '是否超级管理员',
  `roleids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '站点管理员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_site_admin
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_site_role
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_site_role`;
CREATE TABLE `{{prefix}}frame_site_role`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `siteid` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '站点角色' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_site_role
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_site_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_site_role_menu`;
CREATE TABLE `{{prefix}}frame_site_role_menu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `siteid` int(11) NULL DEFAULT NULL,
  `roleid` int(11) NULL DEFAULT NULL,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '站点角色菜单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_site_role_menu
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_site_role_widget
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_site_role_widget`;
CREATE TABLE `{{prefix}}frame_site_role_widget`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `roleid` int(11) NULL DEFAULT NULL,
  `siteid` int(11) NULL DEFAULT NULL,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '站点角色挂件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_site_role_widget
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_syscnf_safe
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_syscnf_safe`;
CREATE TABLE `{{prefix}}frame_syscnf_safe`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `whitelist` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '白名单',
  `blacklist` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '黑名单',
  `loginerrcount` int(11) NULL DEFAULT 0 COMMENT '登录错误次数',
  `disablelogintime` int(11) NULL DEFAULT 1 COMMENT '禁止登录分钟',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '安全配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_syscnf_safe
-- ----------------------------
INSERT INTO `{{prefix}}frame_syscnf_safe` VALUES (1, '', '', 3, 10);

-- ----------------------------
-- Table structure for pf_frame_syscnf_ucenter
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_syscnf_ucenter`;
CREATE TABLE `{{prefix}}frame_syscnf_ucenter`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `enableuc` tinyint(4) NULL DEFAULT -1,
  `ucenterlogo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logintitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `ucentertitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `welcomepic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户中心相关配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_syscnf_ucenter
-- ----------------------------
INSERT INTO `{{prefix}}frame_syscnf_ucenter` VALUES (1, 1, '/upload/frame/17548312224243.jpg', 'FrameCoder(非可)通行证', 'FrameCoder(非可)用户中心', '');

-- ----------------------------
-- Table structure for pf_frame_syscnf_upload
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_syscnf_upload`;
CREATE TABLE `{{prefix}}frame_syscnf_upload`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `imageext` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `imagesize` int(11) NULL DEFAULT NULL,
  `attachext` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `attachsize` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统配置 上传配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_syscnf_upload
-- ----------------------------
INSERT INTO `{{prefix}}frame_syscnf_upload` VALUES (1, '.jpg,.gif,.png', 20, '.zip,.xlsx,.xls,.rar,.doc,.docx', 100);

-- ----------------------------
-- Table structure for pf_frame_ucenter_index_area
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_ucenter_index_area`;
CREATE TABLE `{{prefix}}frame_ucenter_index_area`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户中心首页布局区域' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_ucenter_index_area
-- ----------------------------
INSERT INTO `{{prefix}}frame_ucenter_index_area` VALUES (1, '顶部横幅区域');
INSERT INTO `{{prefix}}frame_ucenter_index_area` VALUES (2, '顶部横幅区域');
INSERT INTO `{{prefix}}frame_ucenter_index_area` VALUES (3, '菜单上方');
INSERT INTO `{{prefix}}frame_ucenter_index_area` VALUES (4, '中间区域');
INSERT INTO `{{prefix}}frame_ucenter_index_area` VALUES (5, '右侧区域');

-- ----------------------------
-- Table structure for pf_frame_ucenter_index_layout
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_ucenter_index_layout`;
CREATE TABLE `{{prefix}}frame_ucenter_index_layout`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `areaid` int(11) NULL DEFAULT NULL,
  `widgetid` int(11) NULL DEFAULT 0,
  `html` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `type` tinyint(4) NULL DEFAULT 1 COMMENT '1 widget ,2 自定义代码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户中心首页布局' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_ucenter_index_layout
-- ----------------------------
INSERT INTO `{{prefix}}frame_ucenter_index_layout` VALUES (36, 1, 0, ' <div>\n        <img style=\"width: 100%;height: 40px; max-width: 100%;-o-object-fit: cover; object-fit: cover;\" src=\"https://p9-piu.byteimg.com/tos-cn-i-8jisjyls3a/8c759ddb57d0440986f4768fc644f879~tplv-8jisjyls3a-2:0:0:q75.image\">\n    </div>', 2);
INSERT INTO `{{prefix}}frame_ucenter_index_layout` VALUES (37, 3, 0, '<a class=\"layui-btn layui-btn-primary\" style=\"margin-bottom:10px\">投稿</a>', 2);
INSERT INTO `{{prefix}}frame_ucenter_index_layout` VALUES (38, 5, 0, '<a href=\" https://curl.qcloud.com/ddCRFMFq\" target=\"_blank\" style=\"text-algin:center\"><img style=\"max-width:100%\" src=\"//fc.rovecoder.com/upload/advert/17491948998843.png\">\n                                    </a>', 2);

-- ----------------------------
-- Table structure for pf_frame_ucenter_menu
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_ucenter_menu`;
CREATE TABLE `{{prefix}}frame_ucenter_menu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标识',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名',
  `pident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '父级标识',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `target` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '_self',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'icon',
  `type` tinyint(4) NULL DEFAULT 0 COMMENT '类型 0',
  `sort` int(11) NULL DEFAULT 0 COMMENT '排序',
  `plugin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源应用插件',
  PRIMARY KEY (`id`, `title`) USING BTREE,
  INDEX `ident`(`ident`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户中心菜单\r\n' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_ucenter_menu
-- ----------------------------
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (4, 'frame_uc_personal', '个人信息    ', '', 'javascript:;', '_self', 'icon-morentouxiang ', 0, 9999, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (5, 'frame_uc_personal_index', '账户信息', 'frame_uc_personal', '/uc/personal/index', '_self', '', 0, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (6, 'frame_uc_personal_changepwd', '修改密码', 'frame_uc_personal_index', '/uc/Personal/changePwd', '_self', '', 1, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (7, 'frame_uc_personal_Infomation', '基本信息 ', 'frame_uc_personal', '', '_self', 'icon-bokeyuan', 1, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (8, 'frame_uc_personal_addInfomation', '添加个人资料', 'frame_uc_personal_Infomation', '/uc/Personal/addInfomation', '_self', '', 1, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (9, 'frame_uc_personal_delInfomation', '删除基础信息', 'frame_uc_personal_Infomation', '/uc/Personal/delInfomation', '_self', '', 1, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (10, 'frame_uc_personal_editInfomation', '编辑基础信息', 'frame_uc_personal_Infomation', '/uc/Personal/editInfomation', '_self', '', 1, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (11, 'frame_uc_Index', '首页  ', '', '/uc/Index/index', '_self', 'icon-gongzuotai ', 0, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (12, 'frame_uc_UserMessage', '消息中心 ', '', 'javascript:;', '_self', 'icon-xinjian', 0, 9998, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (13, 'frame_uc_UserMessage_system', '系统消息', 'frame_uc_UserMessage', '/uc/UserMessage/system', '_self', '', 0, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (14, 'frame_uc_UserMessage_system_delete', '删除系统消息', 'frame_uc_UserMessage_system', '/uc/UserMessage/delete', '_self', '', 1, 0, 'frame');
INSERT INTO `{{prefix}}frame_ucenter_menu` VALUES (15, 'frame_uc_UserMessage_system_setAllRead', '全部标记已读', 'frame_uc_UserMessage_system', '/uc/UserMessage/setAllRead', '_self', '', 1, 0, 'frame');

-- ----------------------------
-- Table structure for pf_frame_user
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user`;
CREATE TABLE `{{prefix}}frame_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `pwd` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `integral` int(11) UNSIGNED NULL DEFAULT 0 COMMENT '积分',
  `registertime` int(11) NULL DEFAULT NULL COMMENT '注册时间',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '1正常 -1 禁用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_user_basicinfo
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_basicinfo`;
CREATE TABLE `{{prefix}}frame_user_basicinfo`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uid` int(11) NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `birthday` datetime NULL DEFAULT NULL,
  `sex` int(11) NULL DEFAULT NULL,
  `organcompanyid` int(11) NULL DEFAULT NULL COMMENT '所属单位部门',
  `organpostid` int(11) NULL DEFAULT 0 COMMENT '岗位',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `aa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户基本信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_basicinfo
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_user_field
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_field`;
CREATE TABLE `{{prefix}}frame_user_field`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tablename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '属于表名',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT ' 字段名',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '字段',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '类型',
  `element` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '元素',
  `polymorphic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '元素多态',
  `register` tinyint(4) NULL DEFAULT 0 COMMENT '注册填写',
  `unique` tinyint(4) NULL DEFAULT 0 COMMENT '是否唯一',
  `editor` tinyint(4) NULL DEFAULT 0 COMMENT '是否富文本',
  `require` tinyint(4) NULL DEFAULT 0 COMMENT '是否必填',
  `reg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '验证正则',
  `sourcetype` tinyint(4) NULL DEFAULT 0 COMMENT '数据源类型 0无 1 数据字典',
  `sourceval` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据源',
  `issystem` tinyint(4) NULL DEFAULT 0 COMMENT '是否系统字段',
  `attr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `default` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '默认值',
  `sort` int(11) NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户字段信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_field
-- ----------------------------
INSERT INTO `{{prefix}}frame_user_field` VALUES (1, 'frame_user', '用户名', 'username', 'string', 'input', '', 1, 1, 0, 1, '', 0, '', 1, '', '', 0);
INSERT INTO `{{prefix}}frame_user_field` VALUES (2, 'frame_user', '手机', 'phone', 'string', 'input', '', 0, 1, 0, 0, '/^(?:(?:\\+|00)86)?1[3-9]\\d{9}$/', 0, '', 1, '', '', 1);
INSERT INTO `{{prefix}}frame_user_field` VALUES (3, 'frame_user', '密码', 'pwd', 'string', 'password', '', 1, 0, 0, 1, '', 0, '', 1, '', '', 3);
INSERT INTO `{{prefix}}frame_user_field` VALUES (12, 'frame_user_basicinfo', '姓名', 'name', 'string', 'input', '', 0, 0, 0, 1, '', 0, '', 0, '', '', 1);
INSERT INTO `{{prefix}}frame_user_field` VALUES (14, 'frame_user_basicinfo', '出生日期', 'birthday', 'datetime', 'datecontrol', '1', 0, 0, 0, 1, '/^\\d{1,4}(-)(1[0-2]|0?[1-9])\\1(0?[1-9]|[1-2]\\d|30|31)$/', 0, '0', 0, '', '', 3);
INSERT INTO `{{prefix}}frame_user_field` VALUES (15, 'frame_user', '邮箱', 'email', 'string', 'input', '', 1, 1, 0, 1, '/^(([^<>()[\\]\\.,;:\\s@\"]+(\\.[^<>()[\\]\\.,;:\\s@\"]+)*)|(\".+\"))@((\\[[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\])|(([a-zA-Z\\-0-9]+\\.)+[a-zA-Z]{2,}))$/', 0, '', 1, '', '', 2);
INSERT INTO `{{prefix}}frame_user_field` VALUES (23, 'frame_user_basicinfo', '性别', 'sex', 'integer', 'select', '', 0, 0, 0, 1, '', 1, '1', 0, NULL, '', 2);
INSERT INTO `{{prefix}}frame_user_field` VALUES (25, 'frame_user_basicinfo', '所在单位', 'organcompanyid', 'integer', 'organcascader', '1', 0, 0, 0, 0, '/^(?:0|(?:-?[1-9]\\d*))$/', 0, '0', 0, NULL, '', 4);
INSERT INTO `{{prefix}}frame_user_field` VALUES (26, 'frame_user_basicinfo', '岗位', 'organpostid', 'integer', 'organpost', '', 0, 0, 0, 0, '/^(?:0|(?:-?[1-9]\\d*))$/', 0, '0', 0, NULL, '0', 5);
INSERT INTO `{{prefix}}frame_user_field` VALUES (28, 'frame_user_basicinfo', '头像', 'avatar', 'string', 'singleimage', '', 0, 0, 0, 0, '', 0, '0', 0, NULL, '', 0);
INSERT INTO `{{prefix}}frame_user_field` VALUES (31, 'frame_user_basicinfo', 'AA', 'aa', 'string', 'radio', '', 0, 0, 0, 0, '', 2, '1|a\n2|b', 0, NULL, '', 6);

-- ----------------------------
-- Table structure for pf_frame_user_grade
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_grade`;
CREATE TABLE `{{prefix}}frame_user_grade`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '等级图标',
  `points` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员等级' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_grade
-- ----------------------------
INSERT INTO `{{prefix}}frame_user_grade` VALUES (1, '注册会员', '/upload/frame/175344856885.png', 0);
INSERT INTO `{{prefix}}frame_user_grade` VALUES (2, '黄金会员', NULL, 5000);
INSERT INTO `{{prefix}}frame_user_grade` VALUES (3, '金钻会员', NULL, 10000);
INSERT INTO `{{prefix}}frame_user_grade` VALUES (4, 'svip', '/upload/frame/17534486816952.png', 8000);

-- ----------------------------
-- Table structure for pf_frame_user_integral_log
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_integral_log`;
CREATE TABLE `{{prefix}}frame_user_integral_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `ruleid` int(11) NULL DEFAULT 0 COMMENT '规则ID 0 无',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志描述',
  `addsub` tinyint(4) NULL DEFAULT NULL COMMENT '1 增加 2 扣除',
  `integral` int(11) NULL DEFAULT NULL COMMENT '积分数',
  `addtime` int(11) NULL DEFAULT NULL COMMENT '获取时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '积分日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_integral_log
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_user_integral_rule
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_integral_rule`;
CREATE TABLE `{{prefix}}frame_user_integral_rule`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '挂载钩子表示',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规则名称',
  `hookident` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '挂载钩子标识',
  `addsub` tinyint(4) NULL DEFAULT NULL COMMENT '1 增加 2 扣除',
  `integral` int(11) NULL DEFAULT NULL COMMENT '积分数',
  `daylimit` int(11) NULL DEFAULT NULL COMMENT '每日限额',
  `alllimit` int(11) NULL DEFAULT NULL COMMENT '总限额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '积分规则' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_integral_rule
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_user_loginlog
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_loginlog`;
CREATE TABLE `{{prefix}}frame_user_loginlog`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `username_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `accounttype` tinyint(4) NULL DEFAULT NULL COMMENT '1 用户名 2 手机',
  `loginip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logintime` datetime NULL DEFAULT NULL,
  `status` tinyint(4) NULL DEFAULT NULL COMMENT '-1 失败 1 成功',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '登录日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_loginlog
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_user_logreg_config
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_logreg_config`;
CREATE TABLE `{{prefix}}frame_user_logreg_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `openreg` tinyint(4) NULL DEFAULT NULL COMMENT '开放注册 1 开放 -1 不关闭',
  `logregtype` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录方式',
  `captchatype` tinyint(4) NULL DEFAULT NULL COMMENT '验证码方式',
  `forgetpwd` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '找回密码方式',
  `mustperfected` tinyint(4) NULL DEFAULT NULL COMMENT '必须完善资料',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '注册登录配置' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_logreg_config
-- ----------------------------
INSERT INTO `{{prefix}}frame_user_logreg_config` VALUES (1, 1, '1', 1, '2', -1);

-- ----------------------------
-- Table structure for pf_frame_user_message
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_message`;
CREATE TABLE `{{prefix}}frame_user_message`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender` int(11) NULL DEFAULT 0 COMMENT '发信人',
  `recipient` int(11) NULL DEFAULT NULL COMMENT '收信人',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '连接地址',
  `sendtime` int(11) NULL DEFAULT NULL COMMENT '发送时间',
  `isread` tinyint(4) NULL DEFAULT 0 COMMENT '是否阅读',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `recipient_idx`(`recipient`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_message
-- ----------------------------

-- ----------------------------
-- Table structure for pf_frame_user_table
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_table`;
CREATE TABLE `{{prefix}}frame_user_table`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表名',
  `regtable` tinyint(4) NULL DEFAULT 0 COMMENT '是否注册表',
  `multiline` tinyint(4) NULL DEFAULT 0 COMMENT '多行记录',
  `improve` tinyint(4) NULL DEFAULT NULL COMMENT '完善资料填写',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户模型' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_table
-- ----------------------------
INSERT INTO `{{prefix}}frame_user_table` VALUES (1, '基本信息', 'frame_user_basicinfo', 0, 0, 1);

-- ----------------------------
-- Table structure for pf_frame_user_widget
-- ----------------------------
DROP TABLE IF EXISTS `{{prefix}}frame_user_widget`;
CREATE TABLE `{{prefix}}frame_user_widget`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT NULL,
  `areaid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区域ID',
  `widget` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `widgettype` tinyint(4) NULL DEFAULT NULL COMMENT '0 后台挂件 1用户中心 2前端',
  `x_coordinate` int(4) NULL DEFAULT NULL COMMENT 'x坐标',
  `y_coordinate` int(4) NULL DEFAULT NULL COMMENT 'y坐标',
  `width` int(11) NULL DEFAULT NULL COMMENT '宽度',
  `height` int(11) NULL DEFAULT NULL COMMENT '高度',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '设置的内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户挂件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pf_frame_user_widget
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
