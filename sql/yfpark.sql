-- ============================================================
-- YFPark Open Source - Database Init Script
-- Content: table schema + system base data (menu/dict/role/admin/tenant)
-- Generated: Tue Nov 24 09:38:28 CST 2026
-- Note: business data cleared. Default login: admin / admin123
-- ============================================================

-- 建库并切换（库名需与 application-local.yaml 中的数据源保持一致）
CREATE DATABASE IF NOT EXISTS `yfpark_ky`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `yfpark_ky`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table: application_visitor_appointment
-- ----------------------------
DROP TABLE IF EXISTS `application_visitor_appointment`;
CREATE TABLE `application_visitor_appointment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `org_id` bigint DEFAULT NULL COMMENT '机构id',
  `form_id` bigint DEFAULT NULL COMMENT '审批模板id',
  `approval_form_id` bigint DEFAULT NULL COMMENT '审批表单id',
  `form_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '表单信息',
  `village_user_id` bigint DEFAULT NULL COMMENT '被访人用户ID（system_users.id）',
  `visitor_user_id` bigint DEFAULT NULL COMMENT '访客用户ID（system_users.id）',
  `owner_id` bigint DEFAULT NULL COMMENT '租客ID（owner.id）',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '姓名',
  `mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机号码',
  `village_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '项目id',
  `build_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '装修房号',
  `room_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '房间IDs',
  `build_info` json DEFAULT NULL COMMENT '楼宇绑定信息',
  `start_time` datetime NOT NULL COMMENT '拜访开始时间',
  `end_time` datetime NOT NULL COMMENT '拜访结束时间',
  `numberplate` json DEFAULT NULL COMMENT '车牌号',
  `park_car_ids` json DEFAULT NULL COMMENT '关联的park_cars记录ID列表，JSON格式，如：[1,2,3]',
  `park_id` bigint DEFAULT NULL COMMENT '车牌号下发到哪个停车场',
  `parent_gate_ids` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '授权的车道ID（park_parent_gate.id，JSON数组；空=按车场授权）',
  `device_access_control_ids` json DEFAULT NULL COMMENT '访客预约下发的门禁设备id，JSON格式，如：[1,2,3]',
  `face_msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '人脸图片',
  `status` tinyint DEFAULT '0' COMMENT '状态 0待审核  1同意 2拒绝  4撤销',
  `pass_id` bigint DEFAULT NULL COMMENT '通行证id',
  `remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '备注',
  `source` tinyint NOT NULL DEFAULT '0' COMMENT '来源0后台（不用审批）1租客端',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '1' COMMENT '租户编号',
  `error_msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '错误信息',
  `is_expired` int DEFAULT '0' COMMENT '该申请是否过期 0未过期 1已过期',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '权限部门ID',
  `household_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '住户名称',
  `household_mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '住户手机号',
  `card_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '身份证号',
  `company` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '所属公司',
  `reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '申请事由',
  `follow_up_emps` json DEFAULT NULL COMMENT '随访人员 json 集合',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_org_id` (`org_id`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='应用-访客预约申请记录';

-- ----------------------------
-- Table: bpm_category
-- ----------------------------
DROP TABLE IF EXISTS `bpm_category`;
CREATE TABLE `bpm_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '分类名',
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '分类标志',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '分类描述',
  `status` tinyint DEFAULT NULL COMMENT '分类状态',
  `sort` int DEFAULT NULL COMMENT '分类排序',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 流程分类';

-- ----------------------------
-- Table: bpm_form
-- ----------------------------
DROP TABLE IF EXISTS `bpm_form`;
CREATE TABLE `bpm_form` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '表单名',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `conf` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '表单的配置',
  `fields` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '表单项的数组',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 表单定义表';

-- ----------------------------
-- Table: bpm_oa_leave
-- ----------------------------
DROP TABLE IF EXISTS `bpm_oa_leave`;
CREATE TABLE `bpm_oa_leave` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '请假表单主键',
  `user_id` bigint NOT NULL COMMENT '申请人的用户编号',
  `type` tinyint NOT NULL COMMENT '请假类型',
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '请假原因',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `day` tinyint NOT NULL COMMENT '请假天数',
  `status` tinyint NOT NULL COMMENT '审批结果',
  `process_instance_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '流程实例的编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='OA 请假申请表';

-- ----------------------------
-- Table: bpm_process_definition_info
-- ----------------------------
DROP TABLE IF EXISTS `bpm_process_definition_info`;
CREATE TABLE `bpm_process_definition_info` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `process_definition_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流程定义的编号',
  `model_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流程模型的编号',
  `model_type` tinyint NOT NULL DEFAULT '10' COMMENT '流程模型的类型',
  `category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流程分类的编码',
  `icon` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图标',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `form_type` tinyint NOT NULL COMMENT '表单类型',
  `form_id` bigint DEFAULT NULL COMMENT '表单编号',
  `form_conf` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '表单的配置',
  `form_fields` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '表单项的数组',
  `form_custom_create_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '自定义表单的提交路径',
  `form_custom_view_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '自定义表单的查看路径',
  `simple_model` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT 'SIMPLE 设计器模型数据 JSON 格式',
  `sort` bigint DEFAULT '0' COMMENT '排序值',
  `visible` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否可见',
  `start_user_ids` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '可发起用户编号数组',
  `start_dept_ids` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '可发起部门编号数组',
  `manager_user_ids` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '可管理用户编号数组',
  `allow_cancel_running_process` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否允许撤销审批中的申请',
  `allow_withdraw_task` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否允许审批人撤回任务',
  `process_id_rule` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '流程 ID 规则',
  `auto_approval_type` tinyint NOT NULL DEFAULT '0' COMMENT '自动去重类型',
  `title_setting` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题设置',
  `summary_setting` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '摘要设置',
  `process_before_trigger_setting` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '流程前置通知设置',
  `process_after_trigger_setting` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '流程后置通知设置',
  `task_before_trigger_setting` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '任务前置通知设置',
  `task_after_trigger_setting` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '任务后置通知设置',
  `print_template_setting` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '自定义打印模板设置',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `idx_process_definition_id` (`process_definition_id`) USING BTREE,
  KEY `idx_model_id` (`model_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=473 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 流程定义的信息表';

-- ----------------------------
-- Table: bpm_process_expression
-- ----------------------------
DROP TABLE IF EXISTS `bpm_process_expression`;
CREATE TABLE `bpm_process_expression` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '表达式名字',
  `status` tinyint NOT NULL COMMENT '表达式状态',
  `expression` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '表达式',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=120 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 流程表达式表';

-- ----------------------------
-- Table: bpm_process_instance_copy
-- ----------------------------
DROP TABLE IF EXISTS `bpm_process_instance_copy`;
CREATE TABLE `bpm_process_instance_copy` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号，被抄送人',
  `start_user_id` bigint NOT NULL DEFAULT '0' COMMENT '发起流程的用户编号',
  `process_instance_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '流程实例的编号',
  `process_instance_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '流程实例的名字',
  `process_definition_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流程定义的编号',
  `category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流程定义的分类',
  `activity_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '流程活动的编号',
  `activity_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流程活动的名字',
  `task_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '流程任务的编号',
  `reason` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '抄送意见',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_process_instance_id` (`process_instance_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 流程实例抄送表';

-- ----------------------------
-- Table: bpm_process_listener
-- ----------------------------
DROP TABLE IF EXISTS `bpm_process_listener`;
CREATE TABLE `bpm_process_listener` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '监听器名字',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '监听器类型',
  `status` tinyint NOT NULL COMMENT '监听器状态',
  `event` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '监听事件',
  `value_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '监听器值类型',
  `value` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '监听器值',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=119 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 流程监听器表';

-- ----------------------------
-- Table: bpm_user_group
-- ----------------------------
DROP TABLE IF EXISTS `bpm_user_group`;
CREATE TABLE `bpm_user_group` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '组名',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '描述',
  `user_ids` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '成员编号数组',
  `status` tinyint NOT NULL COMMENT '状态（0正常 1停用）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=114 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='BPM 用户组表';

-- ----------------------------
-- Table: bus_bill
-- ----------------------------
DROP TABLE IF EXISTS `bus_bill`;
CREATE TABLE `bus_bill` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构id',
  `village_id` bigint DEFAULT NULL COMMENT '所属项目id',
  `contract_id` bigint DEFAULT NULL COMMENT '关联合同id，可空（其他模块使用时可不传）',
  `room_id` bigint DEFAULT NULL COMMENT '房间id',
  `customer_id` bigint DEFAULT NULL COMMENT '企业(客户)id',
  `fee_category_id` bigint NOT NULL COMMENT '费用类型id，关联 bus_bill_category',
  `fee_category_name` varchar(50) DEFAULT NULL COMMENT '费用类型名称（冗余，列表展示用）',
  `bill_start_date` date DEFAULT NULL COMMENT '账期开始',
  `bill_end_date` date DEFAULT NULL COMMENT '账期结束',
  `pay_date` date DEFAULT NULL COMMENT '付款日',
  `tax_rule` tinyint NOT NULL DEFAULT '1' COMMENT '计税规则：1含税 2不含税',
  `tax_rate` decimal(6,2) NOT NULL DEFAULT '0.00' COMMENT '税率%',
  `amount_with_tax` decimal(14,2) DEFAULT NULL COMMENT '应付含税金额(元)',
  `amount_without_tax` decimal(14,2) NOT NULL DEFAULT '0.00' COMMENT '不含税金额(元)',
  `tax_amount` decimal(14,2) NOT NULL DEFAULT '0.00' COMMENT '税额(元)',
  `actual_amount` decimal(14,2) DEFAULT NULL COMMENT '实际收款金额(元)',
  `actual_pay_date` date DEFAULT NULL COMMENT '实际收款日期',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0未支付 1已支付 2已作废',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`),
  KEY `idx_village_id` (`village_id`),
  KEY `idx_contract_id` (`contract_id`),
  KEY `idx_fee_category_id` (`fee_category_id`),
  KEY `idx_tenant_id` (`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='账单';

-- ----------------------------
-- Table: bus_bill_category
-- ----------------------------
DROP TABLE IF EXISTS `bus_bill_category`;
CREATE TABLE `bus_bill_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构id',
  `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父级类型编号，0为顶级',
  `code` varchar(50) NOT NULL COMMENT '类型编码，全局唯一',
  `name` varchar(50) NOT NULL COMMENT '类型名称',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0开启 1停用',
  `creator` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_code` (`code`),
  KEY `idx_tenant_id` (`tenant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='账单类型';

-- ----------------------------
-- Table: bus_contract
-- ----------------------------
DROP TABLE IF EXISTS `bus_contract`;
CREATE TABLE `bus_contract` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构id',
  `contract_no` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合同编号',
  `contract_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合同名称',
  `contract_type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合同类型（字典 bus_contract_type）',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft' COMMENT '合同状态（字典 bus_contract_status）',
  `company_id` bigint DEFAULT NULL COMMENT '签约公司id（可空）',
  `customer_id` bigint NOT NULL COMMENT '客户(企业)id',
  `room_id` bigint NOT NULL COMMENT '房间id',
  `rental_area` decimal(12,2) DEFAULT NULL COMMENT '计租面积(㎡)',
  `signer` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '签约人',
  `follower_id` bigint DEFAULT NULL COMMENT '跟进人id',
  `sign_date` date DEFAULT NULL COMMENT '签约日期',
  `start_date` date DEFAULT NULL COMMENT '合同开始日期',
  `end_date` date DEFAULT NULL COMMENT '合同结束日期',
  `handler_id` bigint DEFAULT NULL COMMENT '经办人id',
  `handler_name` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '经办人姓名',
  `audit_user_id` bigint DEFAULT NULL COMMENT '审核人id',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `reject_reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '驳回原因',
  `file_urls` text COLLATE utf8mb4_unicode_ci COMMENT '合同附件地址（逗号分隔）',
  `bill_json` text COLLATE utf8mb4_unicode_ci COMMENT '账单明细JSON',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_contract_no` (`contract_no`),
  KEY `idx_tenant_status_end` (`tenant_id`,`status`,`end_date`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_room_id` (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='合同表';

-- ----------------------------
-- Table: bus_customer
-- ----------------------------
DROP TABLE IF EXISTS `bus_customer`;
CREATE TABLE `bus_customer` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `village_id` bigint NOT NULL COMMENT '园区id',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '企业名称',
  `short_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '企业简称',
  `credit_code` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '统一社会信用代码',
  `legal_person` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '法人',
  `contact_person` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '主联系人',
  `contact_mobile` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系人电话',
  `email` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '企业邮箱',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0启用 1禁用',
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系地址',
  `remark` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`),
  KEY `idx_village_id` (`village_id`),
  KEY `idx_name` (`name`),
  KEY `idx_tenant_id` (`tenant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='客户（企业）信息表';

-- ----------------------------
-- Table: bus_work_order
-- ----------------------------
DROP TABLE IF EXISTS `bus_work_order`;
CREATE TABLE `bus_work_order` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `order_no` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工单编号',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工单标题',
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工单类型（字典 bus_work_order_type）',
  `priority` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '优先级（字典 bus_work_order_priority）',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0已提交 1已派单 2已接单 3处理中 4处理完成 5验收关闭 6已驳回 7已取消',
  `village_id` bigint NOT NULL COMMENT '项目id',
  `build_id` bigint DEFAULT NULL COMMENT '楼宇id',
  `room_id` bigint DEFAULT NULL COMMENT '房间id',
  `customer_id` bigint DEFAULT NULL COMMENT '企业id（关联bus_customer）',
  `customer_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '企业名称（冗余）',
  `reporter_name` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '报修人姓名',
  `reporter_mobile` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '报修人手机号',
  `handler_id` bigint DEFAULT NULL COMMENT '处理人id',
  `handler_name` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '处理人姓名',
  `description` varchar(2000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '问题描述',
  `remark` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `submit_time` datetime DEFAULT NULL COMMENT '提交时间',
  `dispatch_time` datetime DEFAULT NULL COMMENT '派单时间',
  `accept_time` datetime DEFAULT NULL COMMENT '接单时间',
  `start_time` datetime DEFAULT NULL COMMENT '开始处理时间',
  `finish_time` datetime DEFAULT NULL COMMENT '处理完成时间',
  `close_time` datetime DEFAULT NULL COMMENT '验收关闭时间',
  `cancel_time` datetime DEFAULT NULL COMMENT '取消时间',
  `rating` tinyint DEFAULT NULL COMMENT '评分 1-5',
  `evaluate_comment` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '评价内容',
  `evaluate_time` datetime DEFAULT NULL COMMENT '评价时间',
  `evaluator_id` bigint DEFAULT NULL COMMENT '评价人id',
  `creator` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`),
  KEY `idx_order_no` (`order_no`),
  KEY `idx_tenant_status_submit` (`tenant_id`,`status`,`submit_time`),
  KEY `idx_village_id` (`village_id`),
  KEY `idx_build_id` (`build_id`),
  KEY `idx_handler_id` (`handler_id`),
  KEY `idx_submit_time` (`submit_time`),
  KEY `idx_tenant_id` (`tenant_id`),
  KEY `idx_customer_id` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='报事报修工单表';

-- ----------------------------
-- Table: bus_work_order_log
-- ----------------------------
DROP TABLE IF EXISTS `bus_work_order_log`;
CREATE TABLE `bus_work_order_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `work_order_id` bigint NOT NULL COMMENT '工单id',
  `action` tinyint NOT NULL COMMENT '操作动作（字典 bus_work_order_action）',
  `from_status` tinyint DEFAULT NULL COMMENT '原状态',
  `to_status` tinyint DEFAULT NULL COMMENT '新状态',
  `operator_id` bigint DEFAULT NULL COMMENT '操作人id',
  `operator_name` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作人姓名',
  `remark` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`),
  KEY `idx_tenant_work_order` (`tenant_id`,`work_order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='报事报修工单流转日志表';

-- ----------------------------
-- Table: common_phone
-- ----------------------------
DROP TABLE IF EXISTS `common_phone`;
CREATE TABLE `common_phone` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系人',
  `phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '号码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '状态（0正常，1隐藏）',
  `village_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '园区id',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='常用电话管理';

-- ----------------------------
-- Table: crm_business
-- ----------------------------
DROP TABLE IF EXISTS `crm_business`;
CREATE TABLE `crm_business` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商机名称',
  `customer_id` bigint NOT NULL COMMENT '客户编号',
  `follow_up_status` bit(1) DEFAULT b'0' COMMENT '跟进状态',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号',
  `status_type_id` bigint DEFAULT NULL COMMENT '商机状态类型编号',
  `status_id` bigint DEFAULT NULL COMMENT '商机状态编号',
  `end_status` tinyint DEFAULT NULL COMMENT '结束状态：1-赢单 2-输单3-无效',
  `deal_time` datetime DEFAULT NULL COMMENT '预计成交日期',
  `total_product_price` decimal(24,6) DEFAULT NULL COMMENT '产品总金额，单位：元',
  `discount_percent` decimal(24,6) DEFAULT NULL COMMENT '整单折扣，百分比',
  `total_price` decimal(24,6) DEFAULT NULL COMMENT '商机总金额，单位：元',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '创建人',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `end_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '结束时的备注',
  `deleted` bit(1) DEFAULT b'0' COMMENT '逻辑删除',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机表';

-- ----------------------------
-- Table: crm_business_product
-- ----------------------------
DROP TABLE IF EXISTS `crm_business_product`;
CREATE TABLE `crm_business_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `business_id` bigint NOT NULL COMMENT '商机编号',
  `product_id` bigint NOT NULL COMMENT '产品编号',
  `product_price` decimal(24,6) NOT NULL COMMENT '产品单价',
  `business_price` decimal(24,6) NOT NULL COMMENT '商机价格',
  `count` decimal(24,6) NOT NULL COMMENT '数量',
  `total_price` decimal(24,6) NOT NULL COMMENT '总计价格',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '1' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机产品关联表';

-- ----------------------------
-- Table: crm_business_status
-- ----------------------------
DROP TABLE IF EXISTS `crm_business_status`;
CREATE TABLE `crm_business_status` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type_id` bigint NOT NULL COMMENT '状态类型编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '状态类型名',
  `percent` decimal(24,6) NOT NULL COMMENT '赢单率',
  `sort` int NOT NULL DEFAULT '1' COMMENT '排序',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机状态表';

-- ----------------------------
-- Table: crm_business_status_type
-- ----------------------------
DROP TABLE IF EXISTS `crm_business_status_type`;
CREATE TABLE `crm_business_status_type` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '状态组名',
  `dept_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '使用的部门编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 商机状态组表';

-- ----------------------------
-- Table: crm_clue
-- ----------------------------
DROP TABLE IF EXISTS `crm_clue`;
CREATE TABLE `crm_clue` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '线索名称',
  `follow_up_status` bit(1) DEFAULT b'0' COMMENT '跟进状态',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint NOT NULL COMMENT '负责人的用户编号',
  `transform_status` bit(1) DEFAULT b'0' COMMENT '转化状态',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `qq` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `area_id` bigint DEFAULT NULL COMMENT '地区编号',
  `detail_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '详细地址',
  `industry_id` int DEFAULT NULL COMMENT '所属行业',
  `level` int DEFAULT NULL COMMENT '客户等级',
  `source` int DEFAULT NULL COMMENT '客户来源',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 线索表';

-- ----------------------------
-- Table: crm_contact
-- ----------------------------
DROP TABLE IF EXISTS `crm_contact`;
CREATE TABLE `crm_contact` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系人名称',
  `customer_id` bigint DEFAULT NULL COMMENT '客户编号',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '负责人用户编号',
  `mobile` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `telephone` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `email` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电子邮箱',
  `qq` int DEFAULT NULL,
  `wechat` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area_id` bigint DEFAULT NULL COMMENT '地区',
  `detail_address` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `sex` int DEFAULT NULL COMMENT '性别',
  `master` bit(1) DEFAULT NULL COMMENT '是否关键决策人',
  `parent_id` bigint DEFAULT NULL COMMENT '直系上属',
  `post` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '职务',
  `remark` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0',
  `tenant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_owner_create_time` (`owner_user_id`,`create_time`) USING BTREE,
  KEY `idx_customer_id` (`customer_id`) USING BTREE,
  KEY `idx_mobile` (`mobile`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 联系人';

-- ----------------------------
-- Table: crm_contact_business
-- ----------------------------
DROP TABLE IF EXISTS `crm_contact_business`;
CREATE TABLE `crm_contact_business` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `contact_id` int DEFAULT NULL COMMENT '联系人id',
  `business_id` int DEFAULT NULL COMMENT '商机id',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 联系人商机关联表';

-- ----------------------------
-- Table: crm_contract
-- ----------------------------
DROP TABLE IF EXISTS `crm_contract`;
CREATE TABLE `crm_contract` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合同名称',
  `no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '合同编号',
  `customer_id` bigint NOT NULL COMMENT '客户编号',
  `business_id` bigint DEFAULT NULL COMMENT '商机编号',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号',
  `process_instance_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作流编号',
  `audit_status` tinyint NOT NULL DEFAULT '0' COMMENT '审批状态',
  `order_date` datetime DEFAULT NULL COMMENT '下单日期',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `total_product_price` decimal(24,6) DEFAULT NULL COMMENT '产品总金额',
  `discount_percent` decimal(24,6) DEFAULT NULL COMMENT '整单折扣',
  `total_price` decimal(10,2) DEFAULT NULL COMMENT '合同总金额',
  `sign_contact_id` bigint DEFAULT NULL COMMENT '联系人编号',
  `sign_user_id` bigint DEFAULT NULL COMMENT '公司签约人',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_owner_audit_id` (`owner_user_id`,`audit_status`,`id`) USING BTREE,
  KEY `idx_end_time_audit` (`end_time`,`audit_status`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_customer_id` (`customer_id`) USING BTREE,
  KEY `idx_business_id` (`business_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 合同表';

-- ----------------------------
-- Table: crm_contract_config
-- ----------------------------
DROP TABLE IF EXISTS `crm_contract_config`;
CREATE TABLE `crm_contract_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `notify_enabled` tinyint(1) DEFAULT NULL COMMENT '是否开启提前提醒',
  `notify_days` int DEFAULT NULL COMMENT '提前提醒天数',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 合同配置表';

-- ----------------------------
-- Table: crm_contract_product
-- ----------------------------
DROP TABLE IF EXISTS `crm_contract_product`;
CREATE TABLE `crm_contract_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `contract_id` bigint NOT NULL COMMENT '合同编号',
  `product_id` bigint NOT NULL COMMENT '产品编号',
  `product_price` decimal(24,6) NOT NULL COMMENT '产品单价',
  `contract_price` decimal(24,6) NOT NULL COMMENT '合同价格',
  `count` decimal(24,6) NOT NULL COMMENT '数量',
  `total_price` decimal(24,6) NOT NULL COMMENT '总计价格',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '1' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_contract_id` (`contract_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 合同产品关联表';

-- ----------------------------
-- Table: crm_customer
-- ----------------------------
DROP TABLE IF EXISTS `crm_customer`;
CREATE TABLE `crm_customer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客户名称',
  `follow_up_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '跟进状态',
  `contact_last_time` datetime DEFAULT NULL COMMENT '最后跟进时间',
  `contact_last_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '最后跟进内容',
  `contact_next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号',
  `owner_time` datetime NOT NULL COMMENT '成为负责人的时间',
  `lock_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '锁定状态',
  `deal_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '成交状态',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `telephone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `qq` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'QQ',
  `wechat` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `area_id` bigint DEFAULT NULL COMMENT '地区编号',
  `detail_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '详细地址',
  `industry_id` int DEFAULT NULL COMMENT '所属行业',
  `level` int DEFAULT NULL COMMENT '客户等级',
  `source` int DEFAULT NULL COMMENT '客户来源',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `owner_user_id` (`owner_user_id`) USING BTREE,
  KEY `idx_lock_deal_owner_time` (`lock_status`,`deal_status`,`owner_time`) USING BTREE,
  KEY `idx_mobile` (`mobile`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 客户表';

-- ----------------------------
-- Table: crm_customer_limit_config
-- ----------------------------
DROP TABLE IF EXISTS `crm_customer_limit_config`;
CREATE TABLE `crm_customer_limit_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `type` int NOT NULL COMMENT '规则类型 1: 拥有客户数限制，2:锁定客户数限制',
  `user_ids` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '规则适用人群',
  `dept_ids` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '规则适用部门',
  `max_count` int NOT NULL COMMENT '数量上限',
  `deal_count_enabled` tinyint DEFAULT NULL COMMENT '成交客户是否占有拥有客户数(当 type = 1 时)',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 客户限制配置表';

-- ----------------------------
-- Table: crm_customer_pool_config
-- ----------------------------
DROP TABLE IF EXISTS `crm_customer_pool_config`;
CREATE TABLE `crm_customer_pool_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `enabled` tinyint(1) NOT NULL COMMENT '是否启用客户公海',
  `contact_expire_days` int DEFAULT NULL COMMENT '未跟进放入公海天数',
  `deal_expire_days` int DEFAULT NULL COMMENT '未成交放入公海天数',
  `notify_enabled` tinyint(1) DEFAULT NULL COMMENT '是否开启提前提醒',
  `notify_days` int DEFAULT NULL COMMENT '提前提醒天数',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 客户公海配置表';

-- ----------------------------
-- Table: crm_follow_up_record
-- ----------------------------
DROP TABLE IF EXISTS `crm_follow_up_record`;
CREATE TABLE `crm_follow_up_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` int DEFAULT NULL COMMENT '数据类型',
  `biz_id` bigint DEFAULT NULL COMMENT '数据编号',
  `type` int DEFAULT NULL COMMENT '跟进类型',
  `content` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '跟进内容',
  `next_time` datetime DEFAULT NULL COMMENT '下次联系时间',
  `pic_urls` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图片',
  `file_urls` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '附件',
  `business_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '关联的商机编号数组',
  `contact_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '关联的联系人编号数组',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz_type_biz_id` (`biz_type`,`biz_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 跟进记录';

-- ----------------------------
-- Table: crm_owner_record
-- ----------------------------
DROP TABLE IF EXISTS `crm_owner_record`;
CREATE TABLE `crm_owner_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` int NOT NULL COMMENT 'CRM 业务类型（枚举 CrmBizTypeEnum: 1-线索 2-客户 3-联系人 4-商机 5-合同 6-产品 7-回款 8-回款计划）',
  `biz_id` bigint NOT NULL COMMENT 'CRM 业务编号',
  `pre_owner_user_id` bigint DEFAULT NULL COMMENT '变更前负责人',
  `post_owner_user_id` bigint DEFAULT NULL COMMENT '变更后负责人',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz` (`biz_type`,`biz_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 负责人变更记录表';

-- ----------------------------
-- Table: crm_performance_config
-- ----------------------------
DROP TABLE IF EXISTS `crm_performance_config`;
CREATE TABLE `crm_performance_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` int NOT NULL COMMENT '目标类型（1-合同金额 2-回款金额）',
  `object_id` bigint NOT NULL COMMENT '目标对象编号（用户ID或部门ID）',
  `object_type` int NOT NULL COMMENT '目标对象类型（1-用户 2-部门）',
  `year` int NOT NULL COMMENT '年份',
  `year_target_price` decimal(24,6) DEFAULT NULL COMMENT '年度目标金额',
  `january_target_price` decimal(24,6) DEFAULT NULL COMMENT '一月目标金额',
  `february_target_price` decimal(24,6) DEFAULT NULL COMMENT '二月目标金额',
  `march_target_price` decimal(24,6) DEFAULT NULL COMMENT '三月目标金额',
  `april_target_price` decimal(24,6) DEFAULT NULL COMMENT '四月目标金额',
  `may_target_price` decimal(24,6) DEFAULT NULL COMMENT '五月目标金额',
  `june_target_price` decimal(24,6) DEFAULT NULL COMMENT '六月目标金额',
  `july_target_price` decimal(24,6) DEFAULT NULL COMMENT '七月目标金额',
  `august_target_price` decimal(24,6) DEFAULT NULL COMMENT '八月目标金额',
  `september_target_price` decimal(24,6) DEFAULT NULL COMMENT '九月目标金额',
  `october_target_price` decimal(24,6) DEFAULT NULL COMMENT '十月目标金额',
  `november_target_price` decimal(24,6) DEFAULT NULL COMMENT '十一月目标金额',
  `december_target_price` decimal(24,6) DEFAULT NULL COMMENT '十二月目标金额',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_object` (`object_type`,`object_id`,`year`,`biz_type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 业绩目标配置表';

-- ----------------------------
-- Table: crm_permission
-- ----------------------------
DROP TABLE IF EXISTS `crm_permission`;
CREATE TABLE `crm_permission` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `biz_type` tinyint NOT NULL DEFAULT '100' COMMENT '数据类型',
  `biz_id` bigint NOT NULL DEFAULT '0' COMMENT '数据编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号',
  `level` int NOT NULL DEFAULT '0' COMMENT '会员等级',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_biz_bizid_user` (`biz_type`,`biz_id`,`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 数据权限表';

-- ----------------------------
-- Table: crm_product
-- ----------------------------
DROP TABLE IF EXISTS `crm_product`;
CREATE TABLE `crm_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '产品编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品名称',
  `no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品编码',
  `unit` tinyint DEFAULT NULL COMMENT '单位',
  `price` decimal(24,6) DEFAULT '0.000000' COMMENT '价格，单位：元',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态',
  `category_id` bigint NOT NULL COMMENT '产品分类编号',
  `description` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品描述',
  `owner_user_id` bigint NOT NULL COMMENT '负责人的用户编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 产品表';

-- ----------------------------
-- Table: crm_product_category
-- ----------------------------
DROP TABLE IF EXISTS `crm_product_category`;
CREATE TABLE `crm_product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `parent_id` bigint NOT NULL COMMENT '父级编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 产品分类表';

-- ----------------------------
-- Table: crm_receivable
-- ----------------------------
DROP TABLE IF EXISTS `crm_receivable`;
CREATE TABLE `crm_receivable` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '回款编号',
  `plan_id` bigint DEFAULT NULL COMMENT '回款计划ID',
  `customer_id` bigint NOT NULL COMMENT '客户ID',
  `contract_id` bigint NOT NULL COMMENT '合同ID',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人的用户编号',
  `audit_status` tinyint NOT NULL COMMENT '审批状态',
  `process_instance_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作流编号',
  `return_time` datetime DEFAULT NULL COMMENT '回款日期',
  `return_type` int DEFAULT NULL COMMENT '回款方式',
  `price` decimal(24,6) NOT NULL COMMENT '回款金额',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_owner_audit_id` (`owner_user_id`,`audit_status`,`id`) USING BTREE,
  KEY `idx_contract_audit` (`contract_id`,`audit_status`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_customer_id` (`customer_id`) USING BTREE,
  KEY `idx_plan_id` (`plan_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 回款表';

-- ----------------------------
-- Table: crm_receivable_plan
-- ----------------------------
DROP TABLE IF EXISTS `crm_receivable_plan`;
CREATE TABLE `crm_receivable_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `period` bigint NOT NULL COMMENT '期数',
  `customer_id` bigint NOT NULL COMMENT '客户编号',
  `contract_id` bigint NOT NULL COMMENT '合同编号',
  `owner_user_id` bigint DEFAULT NULL COMMENT '负责人编号',
  `receivable_id` bigint DEFAULT NULL COMMENT '回款编号',
  `return_time` datetime DEFAULT NULL COMMENT '计划回款日期',
  `return_type` tinyint DEFAULT NULL COMMENT '计划还款方式',
  `price` decimal(24,6) NOT NULL COMMENT '计划回款金额',
  `remind_days` bigint DEFAULT NULL COMMENT '提前几天提醒',
  `remind_time` datetime DEFAULT NULL COMMENT '提醒日期',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_contract_id_period` (`contract_id`,`period`) USING BTREE,
  KEY `idx_customer_contract_period` (`customer_id`,`contract_id`,`period`) USING BTREE,
  KEY `idx_receivable_remind_time` (`receivable_id`,`remind_time`) USING BTREE,
  KEY `idx_receivable_return_time` (`receivable_id`,`return_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM 回款计划表';

-- ----------------------------
-- Table: flw_channel_definition
-- ----------------------------
DROP TABLE IF EXISTS `flw_channel_definition`;
CREATE TABLE `flw_channel_definition` (
  `ID_` varchar(255) NOT NULL,
  `NAME_` varchar(255) DEFAULT NULL,
  `VERSION_` int DEFAULT NULL,
  `KEY_` varchar(255) DEFAULT NULL,
  `CATEGORY_` varchar(255) DEFAULT NULL,
  `TYPE_` varchar(255) DEFAULT NULL,
  `IMPLEMENTATION_` varchar(255) DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) DEFAULT NULL,
  `CREATE_TIME_` datetime(3) DEFAULT NULL,
  `TENANT_ID_` varchar(255) DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) DEFAULT NULL,
  `DESCRIPTION_` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_`),
  UNIQUE KEY `ACT_IDX_CHANNEL_DEF_UNIQ` (`KEY_`,`VERSION_`,`TENANT_ID_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Table: flw_event_definition
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_definition`;
CREATE TABLE `flw_event_definition` (
  `ID_` varchar(255) NOT NULL,
  `NAME_` varchar(255) DEFAULT NULL,
  `VERSION_` int DEFAULT NULL,
  `KEY_` varchar(255) DEFAULT NULL,
  `CATEGORY_` varchar(255) DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) DEFAULT NULL,
  `TENANT_ID_` varchar(255) DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) DEFAULT NULL,
  `DESCRIPTION_` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_`),
  UNIQUE KEY `ACT_IDX_EVENT_DEF_UNIQ` (`KEY_`,`VERSION_`,`TENANT_ID_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Table: flw_event_deployment
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_deployment`;
CREATE TABLE `flw_event_deployment` (
  `ID_` varchar(255) NOT NULL,
  `NAME_` varchar(255) DEFAULT NULL,
  `CATEGORY_` varchar(255) DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) DEFAULT NULL,
  `TENANT_ID_` varchar(255) DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Table: flw_event_resource
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_resource`;
CREATE TABLE `flw_event_resource` (
  `ID_` varchar(255) NOT NULL,
  `NAME_` varchar(255) DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) DEFAULT NULL,
  `RESOURCE_BYTES_` longblob,
  PRIMARY KEY (`ID_`),
  KEY `FLW_IDX_EVENT_RSRC_DPL` (`DEPLOYMENT_ID_`),
  CONSTRAINT `FLW_FK_EVENT_RSRC_DPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `flw_event_deployment` (`ID_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Table: flw_ru_batch
-- ----------------------------
DROP TABLE IF EXISTS `flw_ru_batch`;
CREATE TABLE `flw_ru_batch` (
  `ID_` varchar(64) COLLATE utf8mb3_bin NOT NULL,
  `REV_` int DEFAULT NULL,
  `TYPE_` varchar(64) COLLATE utf8mb3_bin NOT NULL,
  `SEARCH_KEY_` varchar(255) COLLATE utf8mb3_bin DEFAULT NULL,
  `SEARCH_KEY2_` varchar(255) COLLATE utf8mb3_bin DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NOT NULL,
  `COMPLETE_TIME_` datetime(3) DEFAULT NULL,
  `STATUS_` varchar(255) COLLATE utf8mb3_bin DEFAULT NULL,
  `BATCH_DOC_ID_` varchar(64) COLLATE utf8mb3_bin DEFAULT NULL,
  `TENANT_ID_` varchar(255) COLLATE utf8mb3_bin DEFAULT '',
  PRIMARY KEY (`ID_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;

-- ----------------------------
-- Table: flw_ru_batch_part
-- ----------------------------
DROP TABLE IF EXISTS `flw_ru_batch_part`;
CREATE TABLE `flw_ru_batch_part` (
  `ID_` varchar(64) COLLATE utf8mb3_bin NOT NULL,
  `REV_` int DEFAULT NULL,
  `BATCH_ID_` varchar(64) COLLATE utf8mb3_bin DEFAULT NULL,
  `TYPE_` varchar(64) COLLATE utf8mb3_bin NOT NULL,
  `SCOPE_ID_` varchar(64) COLLATE utf8mb3_bin DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(64) COLLATE utf8mb3_bin DEFAULT NULL,
  `SCOPE_TYPE_` varchar(64) COLLATE utf8mb3_bin DEFAULT NULL,
  `SEARCH_KEY_` varchar(255) COLLATE utf8mb3_bin DEFAULT NULL,
  `SEARCH_KEY2_` varchar(255) COLLATE utf8mb3_bin DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NOT NULL,
  `COMPLETE_TIME_` datetime(3) DEFAULT NULL,
  `STATUS_` varchar(255) COLLATE utf8mb3_bin DEFAULT NULL,
  `RESULT_DOC_ID_` varchar(64) COLLATE utf8mb3_bin DEFAULT NULL,
  `TENANT_ID_` varchar(255) COLLATE utf8mb3_bin DEFAULT '',
  PRIMARY KEY (`ID_`),
  KEY `FLW_IDX_BATCH_PART` (`BATCH_ID_`),
  CONSTRAINT `FLW_FK_BATCH_PART_PARENT` FOREIGN KEY (`BATCH_ID_`) REFERENCES `flw_ru_batch` (`ID_`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;

-- ----------------------------
-- Table: infra_api_access_log
-- ----------------------------
DROP TABLE IF EXISTS `infra_api_access_log`;
CREATE TABLE `infra_api_access_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `trace_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '链路追踪编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '用户类型',
  `application_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用名',
  `request_method` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '请求方法名',
  `request_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '请求地址',
  `request_params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `response_body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '响应结果',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户 IP',
  `user_agent` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '浏览器 UA',
  `operate_module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作模块',
  `operate_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '操作名',
  `operate_type` tinyint DEFAULT '0' COMMENT '操作分类',
  `begin_time` datetime NOT NULL COMMENT '开始请求时间',
  `end_time` datetime NOT NULL COMMENT '结束请求时间',
  `duration` int NOT NULL COMMENT '执行时长',
  `result_code` int NOT NULL DEFAULT '0' COMMENT '结果码',
  `result_msg` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '结果提示',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='API 访问日志表';

-- ----------------------------
-- Table: infra_api_error_log
-- ----------------------------
DROP TABLE IF EXISTS `infra_api_error_log`;
CREATE TABLE `infra_api_error_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `trace_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '链路追踪编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '用户类型',
  `application_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用名',
  `request_method` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '请求方法名',
  `request_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '请求地址',
  `request_params` varchar(8000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '请求参数',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户 IP',
  `user_agent` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '浏览器 UA',
  `exception_time` datetime NOT NULL COMMENT '异常发生时间',
  `exception_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '异常名',
  `exception_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异常导致的消息',
  `exception_root_cause_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异常导致的根消息',
  `exception_stack_trace` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异常的栈轨迹',
  `exception_class_name` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异常发生的类全名',
  `exception_file_name` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异常发生的类文件',
  `exception_method_name` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异常发生的方法名',
  `exception_line_number` int NOT NULL COMMENT '异常发生的方法所在行',
  `process_status` tinyint NOT NULL COMMENT '处理状态',
  `process_time` datetime DEFAULT NULL COMMENT '处理时间',
  `process_user_id` int DEFAULT '0' COMMENT '处理用户编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统异常日志';

-- ----------------------------
-- Table: infra_codegen_column
-- ----------------------------
DROP TABLE IF EXISTS `infra_codegen_column`;
CREATE TABLE `infra_codegen_column` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NOT NULL COMMENT '表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字段名',
  `data_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字段类型',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '字段描述',
  `nullable` bit(1) NOT NULL COMMENT '是否允许为空',
  `primary_key` bit(1) NOT NULL COMMENT '是否主键',
  `ordinal_position` int NOT NULL COMMENT '排序',
  `java_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Java 属性类型',
  `java_field` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Java 属性名',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '字典类型',
  `example` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '数据示例',
  `create_operation` bit(1) NOT NULL COMMENT '是否为 Create 创建操作的字段',
  `update_operation` bit(1) NOT NULL COMMENT '是否为 Update 更新操作的字段',
  `list_operation` bit(1) NOT NULL COMMENT '是否为 List 查询操作的字段',
  `list_operation_condition` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '=' COMMENT 'List 查询操作的条件类型',
  `list_operation_result` bit(1) NOT NULL COMMENT '是否为 List 查询操作的返回字段',
  `html_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '显示类型',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_table_id` (`table_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='代码生成表字段定义';

-- ----------------------------
-- Table: infra_codegen_table
-- ----------------------------
DROP TABLE IF EXISTS `infra_codegen_table`;
CREATE TABLE `infra_codegen_table` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `data_source_config_id` bigint NOT NULL COMMENT '数据源配置的编号',
  `scene` tinyint NOT NULL DEFAULT '1' COMMENT '生成场景',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '表描述',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '业务名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '类名称',
  `class_comment` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '类描述',
  `author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '作者',
  `template_type` tinyint NOT NULL DEFAULT '1' COMMENT '模板类型',
  `front_type` tinyint NOT NULL COMMENT '前端类型',
  `parent_menu_id` bigint DEFAULT NULL COMMENT '父菜单编号',
  `master_table_id` bigint DEFAULT NULL COMMENT '主表的编号',
  `sub_join_column_id` bigint DEFAULT NULL COMMENT '子表关联主表的字段编号',
  `sub_join_many` bit(1) DEFAULT NULL COMMENT '主表与子表是否一对多',
  `tree_parent_column_id` bigint DEFAULT NULL COMMENT '树表的父字段编号',
  `tree_name_column_id` bigint DEFAULT NULL COMMENT '树表的名字字段编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='代码生成表定义';

-- ----------------------------
-- Table: infra_config
-- ----------------------------
DROP TABLE IF EXISTS `infra_config`;
CREATE TABLE `infra_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参数分组',
  `type` tinyint NOT NULL COMMENT '参数类型',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '参数键名',
  `value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '参数键值',
  `visible` bit(1) NOT NULL COMMENT '是否可见',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_config_key` (`config_key`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='参数配置表';

-- ----------------------------
-- Table: infra_data_source_config
-- ----------------------------
DROP TABLE IF EXISTS `infra_data_source_config`;
CREATE TABLE `infra_data_source_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '参数名称',
  `url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据源连接',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '密码',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='数据源配置表';

-- ----------------------------
-- Table: infra_file
-- ----------------------------
DROP TABLE IF EXISTS `infra_file`;
CREATE TABLE `infra_file` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '文件编号',
  `config_id` bigint DEFAULT NULL COMMENT '配置编号',
  `name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文件名',
  `path` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件路径',
  `url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件 URL',
  `type` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文件类型',
  `size` int NOT NULL COMMENT '文件大小',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2293 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件表';

-- ----------------------------
-- Table: infra_file_config
-- ----------------------------
DROP TABLE IF EXISTS `infra_file_config`;
CREATE TABLE `infra_file_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置名',
  `storage` tinyint NOT NULL COMMENT '存储器',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `master` bit(1) NOT NULL COMMENT '是否为主配置',
  `config` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '存储配置',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件配置表';

-- ----------------------------
-- Table: infra_file_content
-- ----------------------------
DROP TABLE IF EXISTS `infra_file_content`;
CREATE TABLE `infra_file_content` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `config_id` bigint NOT NULL COMMENT '配置编号',
  `path` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件路径',
  `content` mediumblob NOT NULL COMMENT '文件内容',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_config_id_path` (`config_id`,`path`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=288 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件表';

-- ----------------------------
-- Table: infra_job
-- ----------------------------
DROP TABLE IF EXISTS `infra_job`;
CREATE TABLE `infra_job` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务编号',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `status` tinyint NOT NULL COMMENT '任务状态',
  `handler_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '处理器的名字',
  `handler_param` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '处理器的参数',
  `cron_expression` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'CRON 表达式',
  `retry_count` int NOT NULL DEFAULT '0' COMMENT '重试次数',
  `retry_interval` int NOT NULL DEFAULT '0' COMMENT '重试间隔',
  `monitor_timeout` int NOT NULL DEFAULT '0' COMMENT '监控超时时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12904 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定时任务表';

-- ----------------------------
-- Table: infra_job_log
-- ----------------------------
DROP TABLE IF EXISTS `infra_job_log`;
CREATE TABLE `infra_job_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志编号',
  `job_id` bigint NOT NULL COMMENT '任务编号',
  `handler_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '处理器的名字',
  `handler_param` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '处理器的参数',
  `execute_index` tinyint NOT NULL DEFAULT '1' COMMENT '第几次执行',
  `begin_time` datetime NOT NULL COMMENT '开始执行时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束执行时间',
  `duration` int DEFAULT NULL COMMENT '执行时长',
  `status` tinyint NOT NULL COMMENT '任务状态',
  `result` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '结果数据',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_job_id` (`job_id`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='定时任务日志表';

-- ----------------------------
-- Table: iot_alert_config
-- ----------------------------
DROP TABLE IF EXISTS `iot_alert_config`;
CREATE TABLE `iot_alert_config` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '配置编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置名称',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '配置描述',
  `level` tinyint NOT NULL COMMENT '告警级别',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '配置状态',
  `scene_rule_ids` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '关联的场景联动规则编号数组',
  `receive_user_ids` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接收的用户编号数组',
  `receive_types` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接收的类型数组',
  `sms_template_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信模板编号',
  `mail_template_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮件模板编号',
  `notify_template_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '站内信模板编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 告警配置表';

-- ----------------------------
-- Table: iot_alert_record
-- ----------------------------
DROP TABLE IF EXISTS `iot_alert_record`;
CREATE TABLE `iot_alert_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `config_id` bigint NOT NULL COMMENT '告警配置编号',
  `config_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '告警名称',
  `config_level` tinyint NOT NULL COMMENT '告警级别',
  `scene_rule_id` bigint NOT NULL COMMENT '场景联动规则编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `device_id` bigint DEFAULT NULL COMMENT '设备编号',
  `device_message` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '触发的设备消息',
  `process_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否处理',
  `process_remark` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '处理结果（备注）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 告警记录表';

-- ----------------------------
-- Table: iot_data_rule
-- ----------------------------
DROP TABLE IF EXISTS `iot_data_rule`;
CREATE TABLE `iot_data_rule` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '数据流转规格编号',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据流转规格名称',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '数据流转规格描述',
  `status` int NOT NULL COMMENT '数据流转规格状态',
  `source_configs` varchar(10000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据源配置数组',
  `sink_ids` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据目的编号数组',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 数据流转规则表';

-- ----------------------------
-- Table: iot_data_sink
-- ----------------------------
DROP TABLE IF EXISTS `iot_data_sink`;
CREATE TABLE `iot_data_sink` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '数据流转目的编号',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据流转目的名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '桥梁描述',
  `status` int NOT NULL COMMENT '桥梁状态',
  `type` int NOT NULL COMMENT '桥梁类型',
  `config` json DEFAULT NULL COMMENT '桥梁配置',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 数据流转目的';

-- ----------------------------
-- Table: iot_device
-- ----------------------------
DROP TABLE IF EXISTS `iot_device`;
CREATE TABLE `iot_device` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '设备 ID，主键，自增',
  `device_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备名称，在产品内唯一，用于标识设备',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备备注名称，供用户自定义备注',
  `serial_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备序列号',
  `pic_url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备图片',
  `group_ids` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备分组编号集合',
  `product_id` bigint unsigned NOT NULL COMMENT '产品 ID',
  `product_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品 Key',
  `device_type` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '设备类型，参见 IotProductDeviceTypeEnum 枚举',
  `gateway_id` bigint unsigned DEFAULT NULL COMMENT '网关设备 ID，子设备需要关联的网关设备 ID',
  `state` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '设备状态，参见 IotDeviceStateEnum 枚举',
  `online_time` datetime DEFAULT NULL COMMENT '最后上线时间',
  `offline_time` datetime DEFAULT NULL COMMENT '最后离线时间',
  `active_time` datetime DEFAULT NULL COMMENT '设备激活时间',
  `firmware_id` bigint DEFAULT NULL COMMENT 'OTA 固件编号',
  `device_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备密钥，用于设备认证，需安全存储',
  `latitude` decimal(10,6) DEFAULT NULL COMMENT '设备位置的纬度',
  `longitude` decimal(10,6) DEFAULT NULL COMMENT '设备位置的经度',
  `config` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '设备配置，JSON 格式',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_product_id` (`product_id`) USING BTREE,
  KEY `idx_gateway_id` (`gateway_id`) USING BTREE,
  KEY `idx_product_key_device_name` (`product_key`,`device_name`) USING BTREE,
  KEY `idx_state` (`state`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备表';

-- ----------------------------
-- Table: iot_device_group
-- ----------------------------
DROP TABLE IF EXISTS `iot_device_group`;
CREATE TABLE `iot_device_group` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '分组 ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分组名字',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '分组状态',
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分组描述',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备分组表';

-- ----------------------------
-- Table: iot_device_modbus_config
-- ----------------------------
DROP TABLE IF EXISTS `iot_device_modbus_config`;
CREATE TABLE `iot_device_modbus_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `device_id` bigint NOT NULL COMMENT '设备编号',
  `product_id` bigint DEFAULT NULL COMMENT '产品编号',
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Modbus 服务器 IP 地址',
  `port` int NOT NULL DEFAULT '502' COMMENT 'Modbus 服务器端口',
  `slave_id` int NOT NULL DEFAULT '1' COMMENT '从站地址',
  `timeout` int NOT NULL DEFAULT '3000' COMMENT '连接超时时间，单位：毫秒',
  `retry_interval` int NOT NULL DEFAULT '1000' COMMENT '重试间隔，单位：毫秒',
  `mode` tinyint NOT NULL DEFAULT '1' COMMENT '工作模式',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态',
  `frame_format` tinyint NOT NULL DEFAULT '1' COMMENT '数据帧格式',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_device_id` (`device_id`) USING BTREE,
  KEY `idx_status_mode_device_id` (`status`,`mode`,`device_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备 Modbus 连接配置表';

-- ----------------------------
-- Table: iot_device_modbus_point
-- ----------------------------
DROP TABLE IF EXISTS `iot_device_modbus_point`;
CREATE TABLE `iot_device_modbus_point` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `device_id` bigint NOT NULL COMMENT '设备编号',
  `thing_model_id` bigint NOT NULL COMMENT '物模型属性编号',
  `identifier` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '属性标识符',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '属性名称',
  `function_code` tinyint NOT NULL DEFAULT '3' COMMENT 'Modbus 功能码（1-读线圈 2-读离散输入 3-读保持寄存器 4-读输入寄存器）',
  `register_address` int NOT NULL DEFAULT '0' COMMENT '寄存器起始地址',
  `register_count` int NOT NULL DEFAULT '1' COMMENT '寄存器数量',
  `byte_order` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'AB' COMMENT '字节序（AB/BA/ABCD/CDAB/DCBA/BADC）',
  `raw_data_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INT16' COMMENT '原始数据类型（INT16/UINT16/INT32/UINT32/FLOAT/DOUBLE/BOOLEAN/STRING）',
  `scale` decimal(20,6) NOT NULL DEFAULT '1.000000' COMMENT '缩放因子',
  `poll_interval` int NOT NULL DEFAULT '5000' COMMENT '轮询间隔，单位：毫秒',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态（0-开启 1-禁用）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_device_id_status` (`device_id`,`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 设备 Modbus 点位配置表';

-- ----------------------------
-- Table: iot_ota_firmware
-- ----------------------------
DROP TABLE IF EXISTS `iot_ota_firmware`;
CREATE TABLE `iot_ota_firmware` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '固件编号',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '固件名称',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '固件描述',
  `version` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '版本号',
  `product_id` bigint NOT NULL COMMENT '产品编号',
  `file_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '固件文件 URL',
  `file_size` bigint NOT NULL COMMENT '固件文件大小',
  `file_digest_algorithm` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '固件文件签名算法',
  `file_digest_value` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '固件文件签名结果',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT OTA 固件表';

-- ----------------------------
-- Table: iot_ota_task
-- ----------------------------
DROP TABLE IF EXISTS `iot_ota_task`;
CREATE TABLE `iot_ota_task` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '任务编号，主键，自增',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务名称',
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '任务描述',
  `firmware_id` bigint unsigned NOT NULL COMMENT '固件编号',
  `status` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '任务状态，参见 IotOtaTaskStatusEnum 枚举',
  `device_scope` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '设备升级范围，参见 IotOtaTaskDeviceScopeEnum 枚举',
  `device_total_count` int unsigned NOT NULL DEFAULT '0' COMMENT '设备总数数量',
  `device_success_count` int unsigned NOT NULL DEFAULT '0' COMMENT '设备成功数量',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_firmware_id` (`firmware_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT OTA 升级任务表';

-- ----------------------------
-- Table: iot_ota_task_record
-- ----------------------------
DROP TABLE IF EXISTS `iot_ota_task_record`;
CREATE TABLE `iot_ota_task_record` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '记录编号，主键，自增',
  `firmware_id` bigint unsigned NOT NULL COMMENT '固件编号',
  `task_id` bigint unsigned NOT NULL COMMENT '任务编号',
  `device_id` bigint unsigned NOT NULL COMMENT '设备编号',
  `from_firmware_id` bigint unsigned DEFAULT NULL COMMENT '来源的固件编号',
  `status` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '升级状态，参见 IotOtaTaskRecordStatusEnum 枚举',
  `progress` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '升级进度，百分比（0-100）',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '升级进度描述',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_task_id_status` (`task_id`,`status`) USING BTREE,
  KEY `idx_device_id_status` (`device_id`,`status`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT OTA 升级任务记录表';

-- ----------------------------
-- Table: iot_product
-- ----------------------------
DROP TABLE IF EXISTS `iot_product`;
CREATE TABLE `iot_product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '产品 ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品名称',
  `product_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品标识',
  `product_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品密钥，用于动态注册设备',
  `register_enabled` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否开启动态注册',
  `category_id` bigint NOT NULL COMMENT '产品分类 ID',
  `icon` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品图标',
  `pic_url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品图片',
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产品描述',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '产品状态，参见 IotProductStatusEnum 枚举',
  `device_type` tinyint NOT NULL COMMENT '设备类型，参见 IotProductDeviceTypeEnum 枚举',
  `net_type` tinyint DEFAULT NULL COMMENT '联网方式，参见 IotNetTypeEnum 枚举',
  `protocol_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'mqtt' COMMENT '协议类型',
  `serialize_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'json' COMMENT '序列化类型',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 产品表';

-- ----------------------------
-- Table: iot_product_category
-- ----------------------------
DROP TABLE IF EXISTS `iot_product_category`;
CREATE TABLE `iot_product_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '分类 ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名字',
  `sort` int NOT NULL COMMENT '分类排序',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '分类状态',
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类描述',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 产品分类表';

-- ----------------------------
-- Table: iot_rule_scene
-- ----------------------------
DROP TABLE IF EXISTS `iot_rule_scene`;
CREATE TABLE `iot_rule_scene` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '数据流转编号',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据流转名称',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '数据流转描述',
  `status` tinyint NOT NULL COMMENT '数据流转状态',
  `triggers` json NOT NULL COMMENT '触发器数组',
  `actions` json NOT NULL COMMENT '执行器数组',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 场景联动规则';

-- ----------------------------
-- Table: iot_scene_rule
-- ----------------------------
DROP TABLE IF EXISTS `iot_scene_rule`;
CREATE TABLE `iot_scene_rule` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '数据流转编号',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '数据流转名称',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '数据流转描述',
  `status` tinyint NOT NULL COMMENT '数据流转状态',
  `triggers` json NOT NULL COMMENT '触发器数组',
  `actions` json NOT NULL COMMENT '执行器数组',
  `last_trigger_time` datetime DEFAULT NULL COMMENT '最后触发时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 场景联动规则';

-- ----------------------------
-- Table: iot_thing_model
-- ----------------------------
DROP TABLE IF EXISTS `iot_thing_model`;
CREATE TABLE `iot_thing_model` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '物模型功能编号',
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '功能标识',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '功能名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '功能描述',
  `product_id` bigint unsigned NOT NULL COMMENT '产品ID（关联 IotProductDO 的 id）',
  `product_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '产品Key（关联 IotProductDO 的 productKey）',
  `type` tinyint unsigned NOT NULL COMMENT '功能类型（1 - 属性，2 - 服务，3 - 事件）',
  `property` json DEFAULT NULL COMMENT '属性（存储 ThingModelProperty 的 JSON 数据）',
  `event` json DEFAULT NULL COMMENT '事件（存储 ThingModelEvent 的 JSON 数据）',
  `service` json DEFAULT NULL COMMENT '服务（存储服务的 JSON 数据）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_product_id` (`product_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='IoT 产品物模型功能表';

-- ----------------------------
-- Table: member_address
-- ----------------------------
DROP TABLE IF EXISTS `member_address`;
CREATE TABLE `member_address` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收件地址编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '收件人名称',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '手机号',
  `area_id` bigint NOT NULL COMMENT '地区编码',
  `detail_address` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '收件详细地址',
  `default_status` bit(1) NOT NULL COMMENT '是否默认',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_userId` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='用户收件地址';

-- ----------------------------
-- Table: member_config
-- ----------------------------
DROP TABLE IF EXISTS `member_config`;
CREATE TABLE `member_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `point_trade_deduct_enable` bit(1) NOT NULL COMMENT '是否开启积分抵扣',
  `point_trade_deduct_unit_price` int NOT NULL COMMENT '积分抵扣(单位：分)',
  `point_trade_deduct_max_price` int DEFAULT NULL COMMENT '积分抵扣最大值',
  `point_trade_give_point` bigint DEFAULT NULL COMMENT '1 元赠送多少分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员配置表';

-- ----------------------------
-- Table: member_experience_record
-- ----------------------------
DROP TABLE IF EXISTS `member_experience_record`;
CREATE TABLE `member_experience_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号',
  `biz_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '业务编号',
  `biz_type` tinyint NOT NULL DEFAULT '0' COMMENT '业务类型',
  `title` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '标题',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '描述',
  `experience` int NOT NULL DEFAULT '0' COMMENT '经验',
  `total_experience` int NOT NULL DEFAULT '0' COMMENT '变更后的经验',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE COMMENT '会员经验记录-用户编号',
  KEY `idx_user_biz_type` (`user_id`,`biz_type`) USING BTREE COMMENT '会员经验记录-用户业务类型'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员经验记录';

-- ----------------------------
-- Table: member_group
-- ----------------------------
DROP TABLE IF EXISTS `member_group`;
CREATE TABLE `member_group` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '名称',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户分组';

-- ----------------------------
-- Table: member_level
-- ----------------------------
DROP TABLE IF EXISTS `member_level`;
CREATE TABLE `member_level` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '等级名称',
  `level` int NOT NULL DEFAULT '0' COMMENT '等级',
  `experience` int NOT NULL DEFAULT '0' COMMENT '升级经验',
  `discount_percent` tinyint NOT NULL DEFAULT '100' COMMENT '享受折扣',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '等级图标',
  `background_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '等级背景图',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员等级';

-- ----------------------------
-- Table: member_level_record
-- ----------------------------
DROP TABLE IF EXISTS `member_level_record`;
CREATE TABLE `member_level_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号',
  `level_id` bigint NOT NULL DEFAULT '0' COMMENT '等级编号',
  `level` int NOT NULL DEFAULT '0' COMMENT '会员等级',
  `discount_percent` tinyint NOT NULL DEFAULT '100' COMMENT '享受折扣',
  `experience` int NOT NULL DEFAULT '0' COMMENT '升级经验',
  `user_experience` int NOT NULL DEFAULT '0' COMMENT '会员此时的经验',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '描述',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE COMMENT '会员等级记录-用户编号'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员等级记录';

-- ----------------------------
-- Table: member_point_record
-- ----------------------------
DROP TABLE IF EXISTS `member_point_record`;
CREATE TABLE `member_point_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `biz_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '业务编码',
  `biz_type` tinyint NOT NULL COMMENT '业务类型',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '积分标题',
  `description` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '积分描述',
  `point` int NOT NULL COMMENT '积分',
  `total_point` int NOT NULL COMMENT '变动后的积分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `index_userId` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户积分记录';

-- ----------------------------
-- Table: member_sign_in_config
-- ----------------------------
DROP TABLE IF EXISTS `member_sign_in_config`;
CREATE TABLE `member_sign_in_config` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `day` int NOT NULL COMMENT '第几天',
  `point` int NOT NULL COMMENT '奖励积分',
  `experience` int NOT NULL DEFAULT '0' COMMENT '奖励经验',
  `status` tinyint NOT NULL COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='签到规则';

-- ----------------------------
-- Table: member_sign_in_record
-- ----------------------------
DROP TABLE IF EXISTS `member_sign_in_record`;
CREATE TABLE `member_sign_in_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '签到自增id',
  `user_id` int DEFAULT NULL COMMENT '签到用户',
  `day` int DEFAULT NULL COMMENT '第几天签到',
  `point` int NOT NULL DEFAULT '0' COMMENT '签到的分数',
  `experience` int NOT NULL DEFAULT '0' COMMENT '奖励经验',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id_create_time` (`user_id`,`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='签到记录';

-- ----------------------------
-- Table: member_tag
-- ----------------------------
DROP TABLE IF EXISTS `member_tag`;
CREATE TABLE `member_tag` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '标签名称',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员标签';

-- ----------------------------
-- Table: member_user
-- ----------------------------
DROP TABLE IF EXISTS `member_user`;
CREATE TABLE `member_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '手机号',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '密码',
  `status` tinyint NOT NULL COMMENT '状态',
  `register_ip` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '注册 IP',
  `register_terminal` tinyint DEFAULT NULL COMMENT '注册终端',
  `login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `nickname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `avatar` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '头像',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '真实名字',
  `sex` tinyint DEFAULT '0' COMMENT '用户性别',
  `area_id` bigint DEFAULT NULL COMMENT '所在地',
  `birthday` datetime DEFAULT NULL COMMENT '出生日期',
  `mark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '会员备注',
  `point` int NOT NULL DEFAULT '0' COMMENT '积分',
  `tag_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户标签编号列表，以逗号分隔',
  `level_id` bigint DEFAULT NULL COMMENT '等级编号',
  `experience` int NOT NULL DEFAULT '0' COMMENT '经验',
  `group_id` bigint DEFAULT NULL COMMENT '用户分组编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `idx_mobile` (`mobile`,`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='会员用户';

-- ----------------------------
-- Table: pay_app
-- ----------------------------
DROP TABLE IF EXISTS `pay_app`;
CREATE TABLE `pay_app` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '应用编号',
  `app_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用标识',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用名',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `order_notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '支付结果的回调地址',
  `refund_notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '退款结果的回调地址',
  `transfer_notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '转账结果的回调地址',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_app_key` (`app_key`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付应用信息';

-- ----------------------------
-- Table: pay_channel
-- ----------------------------
DROP TABLE IF EXISTS `pay_channel`;
CREATE TABLE `pay_channel` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '商户编号',
  `code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '渠道编码',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `fee_rate` double NOT NULL DEFAULT '0' COMMENT '渠道费率，单位：百分比',
  `app_id` bigint NOT NULL COMMENT '应用编号',
  `config` varchar(15000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '支付渠道配置',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_app_id_code` (`app_id`,`code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付渠道\n';

-- ----------------------------
-- Table: pay_demo_order
-- ----------------------------
DROP TABLE IF EXISTS `pay_demo_order`;
CREATE TABLE `pay_demo_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单编号',
  `user_id` bigint unsigned NOT NULL COMMENT '用户编号',
  `spu_id` bigint NOT NULL COMMENT '商品编号',
  `spu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品名字',
  `price` int NOT NULL COMMENT '价格，单位：分',
  `pay_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否已支付：[0:未支付 1:已经支付过]',
  `pay_order_id` bigint DEFAULT NULL COMMENT '支付订单编号',
  `pay_channel_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '支付成功的支付渠道',
  `pay_time` datetime DEFAULT NULL COMMENT '订单支付时间',
  `pay_refund_id` bigint DEFAULT NULL COMMENT '退款订单编号',
  `refund_price` int NOT NULL DEFAULT '0' COMMENT '退款金额，单位：分',
  `refund_time` datetime DEFAULT NULL COMMENT '退款时间',
  `transfer_channel_package_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道 package 信息',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='示例订单\n';

-- ----------------------------
-- Table: pay_demo_withdraw
-- ----------------------------
DROP TABLE IF EXISTS `pay_demo_withdraw`;
CREATE TABLE `pay_demo_withdraw` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '提现单编号',
  `subject` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '提现标题',
  `price` int NOT NULL COMMENT '提现金额，单位：分',
  `user_account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收款人账号',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收款人姓名',
  `type` tinyint NOT NULL COMMENT '提现方式',
  `status` tinyint NOT NULL COMMENT '提现状态',
  `pay_transfer_id` bigint DEFAULT NULL COMMENT '转账订单编号',
  `transfer_channel_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '转账渠道',
  `transfer_time` datetime DEFAULT NULL COMMENT '转账支付时间',
  `transfer_error_msg` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '转账错误提示',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='示例业务提现单';

-- ----------------------------
-- Table: pay_notify_log
-- ----------------------------
DROP TABLE IF EXISTS `pay_notify_log`;
CREATE TABLE `pay_notify_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志编号',
  `task_id` bigint NOT NULL COMMENT '通知任务编号',
  `notify_times` tinyint NOT NULL COMMENT '第几次被通知',
  `response` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '请求参数',
  `status` tinyint NOT NULL COMMENT '通知状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_task_id` (`task_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付通知 App 的日志';

-- ----------------------------
-- Table: pay_notify_task
-- ----------------------------
DROP TABLE IF EXISTS `pay_notify_task`;
CREATE TABLE `pay_notify_task` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务编号',
  `app_id` bigint NOT NULL COMMENT '应用编号',
  `type` tinyint NOT NULL COMMENT '通知类型',
  `data_id` bigint NOT NULL COMMENT '数据编号',
  `merchant_order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户订单编号（商户系统生成）',
  `merchant_refund_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户退款编号（商户系统生成）',
  `merchant_transfer_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商户转账编号（商户系统生成）',
  `status` tinyint NOT NULL COMMENT '通知状态',
  `next_notify_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '下一次通知时间',
  `last_execute_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后一次执行时间',
  `notify_times` tinyint NOT NULL COMMENT '当前通知次数',
  `max_notify_times` tinyint NOT NULL COMMENT '最大可通知次数',
  `notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异步通知商户地址',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_status_next_notify_time` (`status`,`next_notify_time`) USING BTREE,
  KEY `idx_app_id_status_create_time` (`app_id`,`status`,`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商户支付、退款等的通知\n';

-- ----------------------------
-- Table: pay_order
-- ----------------------------
DROP TABLE IF EXISTS `pay_order`;
CREATE TABLE `pay_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '支付订单编号',
  `app_id` bigint NOT NULL COMMENT '应用编号',
  `channel_id` bigint DEFAULT NULL COMMENT '渠道编号',
  `channel_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道编码',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` tinyint DEFAULT NULL COMMENT '用户类型',
  `merchant_order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户订单编号',
  `subject` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品标题',
  `body` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品描述',
  `notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异步通知地址',
  `price` bigint NOT NULL COMMENT '支付金额，单位：分',
  `channel_fee_rate` double DEFAULT '0' COMMENT '渠道手续费，单位：百分比',
  `channel_fee_price` bigint DEFAULT '0' COMMENT '渠道手续金额，单位：分',
  `status` tinyint NOT NULL COMMENT '支付状态',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户 IP',
  `expire_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '订单失效时间',
  `success_time` datetime DEFAULT NULL COMMENT '订单支付成功时间',
  `extension_id` bigint DEFAULT NULL COMMENT '支付成功的订单拓展单编号',
  `no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付订单号',
  `refund_price` bigint NOT NULL COMMENT '退款总金额，单位：分',
  `channel_user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道用户编号',
  `channel_order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道订单号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_app_id_merchant_order_id` (`app_id`,`merchant_order_id`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_status_expire_time` (`status`,`expire_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付订单\n';

-- ----------------------------
-- Table: pay_order_extension
-- ----------------------------
DROP TABLE IF EXISTS `pay_order_extension`;
CREATE TABLE `pay_order_extension` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '支付订单编号',
  `no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '支付订单号',
  `order_id` bigint NOT NULL COMMENT '支付订单编号',
  `channel_id` bigint NOT NULL COMMENT '渠道编号',
  `channel_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '渠道编码',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户 IP',
  `status` tinyint NOT NULL COMMENT '支付状态',
  `channel_extras` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付渠道的额外参数',
  `channel_error_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道调用报错时，错误码',
  `channel_error_msg` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道调用报错时，错误信息',
  `channel_notify_data` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付渠道异步通知的内容',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_order_id_status` (`order_id`,`status`) USING BTREE,
  KEY `idx_status_create_time` (`status`,`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付订单\n';

-- ----------------------------
-- Table: pay_refund
-- ----------------------------
DROP TABLE IF EXISTS `pay_refund`;
CREATE TABLE `pay_refund` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '支付退款编号',
  `no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '退款单号',
  `app_id` bigint NOT NULL COMMENT '应用编号',
  `channel_id` bigint NOT NULL COMMENT '渠道编号',
  `channel_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '渠道编码',
  `order_id` bigint NOT NULL COMMENT '支付订单编号 pay_order 表id',
  `order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '支付订单 no',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` tinyint DEFAULT NULL COMMENT '用户类型',
  `merchant_order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户订单编号（商户系统生成）',
  `merchant_refund_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户退款订单号（商户系统生成）',
  `notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异步通知商户地址',
  `status` tinyint NOT NULL COMMENT '退款状态',
  `pay_price` bigint NOT NULL COMMENT '支付金额,单位分',
  `refund_price` bigint NOT NULL COMMENT '退款金额,单位分',
  `reason` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '退款原因',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户 IP',
  `channel_order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '渠道订单号，pay_order 中的 channel_order_no 对应',
  `channel_refund_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道退款单号，渠道返回',
  `success_time` datetime DEFAULT NULL COMMENT '退款成功时间',
  `channel_error_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道调用报错时，错误码',
  `channel_error_msg` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道调用报错时，错误信息',
  `channel_notify_data` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付渠道异步通知的内容',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_app_id_merchant_refund_id` (`app_id`,`merchant_refund_id`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_app_id_order_id_status` (`app_id`,`order_id`,`status`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='退款订单';

-- ----------------------------
-- Table: pay_transfer
-- ----------------------------
DROP TABLE IF EXISTS `pay_transfer`;
CREATE TABLE `pay_transfer` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '转账单号',
  `app_id` bigint NOT NULL COMMENT '应用编号',
  `channel_id` bigint NOT NULL COMMENT '转账渠道编号',
  `channel_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '转账渠道编码',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` tinyint DEFAULT NULL COMMENT '用户类型',
  `merchant_transfer_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户转账单编号',
  `status` tinyint NOT NULL COMMENT '转账状态',
  `success_time` datetime DEFAULT NULL COMMENT '转账成功时间',
  `price` int NOT NULL COMMENT '转账金额，单位：分',
  `subject` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '转账标题',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收款人姓名',
  `user_account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收款人账号',
  `notify_url` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '异步通知商户地址',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户 IP',
  `channel_extras` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道的额外参数',
  `channel_transfer_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道转账单号',
  `channel_error_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '调用渠道的错误码',
  `channel_error_msg` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '调用渠道的错误提示',
  `channel_notify_data` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道的同步/异步通知的内容',
  `channel_package_info` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '渠道 package 信息',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_app_id_merchant_transfer_id` (`app_id`,`merchant_transfer_id`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='转账单表';

-- ----------------------------
-- Table: pay_wallet
-- ----------------------------
DROP TABLE IF EXISTS `pay_wallet`;
CREATE TABLE `pay_wallet` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '用户类型',
  `balance` int NOT NULL DEFAULT '0' COMMENT '余额，单位分',
  `total_expense` int NOT NULL DEFAULT '0' COMMENT '累计支出，单位分',
  `total_recharge` int NOT NULL DEFAULT '0' COMMENT '累计充值，单位分',
  `freeze_price` int NOT NULL DEFAULT '0' COMMENT '冻结金额，单位分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id_user_type` (`user_id`,`user_type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包表';

-- ----------------------------
-- Table: pay_wallet_recharge
-- ----------------------------
DROP TABLE IF EXISTS `pay_wallet_recharge`;
CREATE TABLE `pay_wallet_recharge` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `wallet_id` bigint NOT NULL COMMENT '会员钱包 id',
  `total_price` int NOT NULL COMMENT '用户实际到账余额，例如充 100 送 20，则该值是 120',
  `pay_price` int NOT NULL COMMENT '实际支付金额',
  `bonus_price` int NOT NULL COMMENT '钱包赠送金额',
  `package_id` bigint DEFAULT NULL COMMENT '充值套餐编号',
  `pay_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否已支付：[0:未支付 1:已经支付过]',
  `pay_order_id` bigint DEFAULT NULL COMMENT '支付订单编号',
  `pay_channel_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '支付成功的支付渠道',
  `pay_time` datetime DEFAULT NULL COMMENT '订单支付时间',
  `pay_refund_id` bigint DEFAULT NULL COMMENT '支付退款单编号',
  `refund_total_price` int NOT NULL DEFAULT '0' COMMENT '退款金额，包含赠送金额',
  `refund_pay_price` int NOT NULL DEFAULT '0' COMMENT '退款支付金额',
  `refund_bonus_price` int NOT NULL DEFAULT '0' COMMENT '退款钱包赠送金额',
  `refund_time` datetime DEFAULT NULL COMMENT '退款时间',
  `refund_status` int NOT NULL DEFAULT '0' COMMENT '退款状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_wallet_id_pay_status_id` (`wallet_id`,`pay_status`,`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包充值';

-- ----------------------------
-- Table: pay_wallet_recharge_package
-- ----------------------------
DROP TABLE IF EXISTS `pay_wallet_recharge_package`;
CREATE TABLE `pay_wallet_recharge_package` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '套餐名',
  `pay_price` int NOT NULL COMMENT '支付金额',
  `bonus_price` int NOT NULL COMMENT '赠送金额',
  `status` tinyint NOT NULL COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='充值套餐表';

-- ----------------------------
-- Table: pay_wallet_transaction
-- ----------------------------
DROP TABLE IF EXISTS `pay_wallet_transaction`;
CREATE TABLE `pay_wallet_transaction` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `wallet_id` bigint NOT NULL COMMENT '会员钱包 id',
  `biz_type` tinyint NOT NULL COMMENT '关联类型',
  `biz_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '关联业务编号',
  `no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流水号',
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '流水标题',
  `price` int NOT NULL COMMENT '交易金额, 单位分',
  `balance` int NOT NULL COMMENT '余额, 单位分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_no` (`no`) USING BTREE,
  KEY `idx_wallet_id_id` (`wallet_id`,`id`) USING BTREE,
  KEY `idx_wallet_id_create_time` (`wallet_id`,`create_time`) USING BTREE,
  KEY `idx_biz_id_biz_type` (`biz_id`,`biz_type`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员钱包流水表';

-- ----------------------------
-- Table: product_brand
-- ----------------------------
DROP TABLE IF EXISTS `product_brand`;
CREATE TABLE `product_brand` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '品牌编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '品牌名称',
  `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '品牌图片',
  `sort` int DEFAULT '0' COMMENT '品牌排序',
  `description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌描述',
  `status` tinyint NOT NULL COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品品牌';

-- ----------------------------
-- Table: product_browse_history
-- ----------------------------
DROP TABLE IF EXISTS `product_browse_history`;
CREATE TABLE `product_browse_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU 编号',
  `user_deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '用户是否删除',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品浏览记录表';

-- ----------------------------
-- Table: product_category
-- ----------------------------
DROP TABLE IF EXISTS `product_category`;
CREATE TABLE `product_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `parent_id` bigint NOT NULL COMMENT '父分类编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '移动端分类图',
  `sort` int DEFAULT '0' COMMENT '分类排序',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品分类';

-- ----------------------------
-- Table: product_comment
-- ----------------------------
DROP TABLE IF EXISTS `product_comment`;
CREATE TABLE `product_comment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '评论编号，主键自增',
  `user_id` bigint NOT NULL COMMENT '评价人的用户编号，关联 MemberUserDO 的 id 编号',
  `user_nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '评价人名称',
  `user_avatar` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '评价人头像',
  `anonymous` bit(1) NOT NULL COMMENT '是否匿名',
  `order_id` bigint DEFAULT '0' COMMENT '交易订单编号，关联 TradeOrderDO 的 id 编号',
  `order_item_id` bigint DEFAULT '0' COMMENT '交易订单项编号，关联 TradeOrderItemDO 的 id 编号',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU 编号，关联 ProductSpuDO 的 id',
  `spu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '商品 SPU 名称',
  `sku_id` bigint NOT NULL COMMENT '商品 SKU 编号，关联 ProductSkuDO 的 id 编号',
  `sku_pic_url` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '图片地址',
  `sku_properties` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '属性数组，JSON 格式 [{propertId: , valueId: }, {propertId: , valueId: }]',
  `visible` bit(1) DEFAULT b'0' COMMENT '是否可见，true:显示false:隐藏',
  `scores` tinyint NOT NULL COMMENT '评分星级1-5分',
  `description_scores` tinyint NOT NULL COMMENT '描述星级 1-5 星',
  `benefit_scores` tinyint NOT NULL COMMENT '服务星级 1-5 星',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '评论内容',
  `pic_urls` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '评论图片地址数组',
  `reply_status` bit(1) DEFAULT b'0' COMMENT '商家是否回复',
  `reply_user_id` bigint DEFAULT NULL COMMENT '回复管理员编号，关联 AdminUserDO 的 id 编号',
  `reply_content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '商家回复内容',
  `reply_time` datetime DEFAULT NULL COMMENT '商家回复时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_spu_id` (`spu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品评论';

-- ----------------------------
-- Table: product_favorite
-- ----------------------------
DROP TABLE IF EXISTS `product_favorite`;
CREATE TABLE `product_favorite` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '收藏编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU 编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='商品收藏表';

-- ----------------------------
-- Table: product_property
-- ----------------------------
DROP TABLE IF EXISTS `product_property`;
CREATE TABLE `product_property` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '名称',
  `status` tinyint DEFAULT NULL COMMENT '状态',
  `remark` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '更新人',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品属性项';

-- ----------------------------
-- Table: product_property_value
-- ----------------------------
DROP TABLE IF EXISTS `product_property_value`;
CREATE TABLE `product_property_value` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `property_id` bigint DEFAULT NULL COMMENT '属性项的编号',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '名称',
  `remark` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '更新人',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_property_id` (`property_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品属性值';

-- ----------------------------
-- Table: product_sku
-- ----------------------------
DROP TABLE IF EXISTS `product_sku`;
CREATE TABLE `product_sku` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `spu_id` bigint NOT NULL COMMENT 'spu编号',
  `properties` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '属性数组，JSON 格式 [{propertId: , valueId: }, {propertId: , valueId: }]',
  `price` int NOT NULL DEFAULT '-1' COMMENT '商品价格，单位：分',
  `market_price` int DEFAULT NULL COMMENT '市场价，单位：分',
  `cost_price` int NOT NULL DEFAULT '-1' COMMENT '成本价，单位： 分',
  `bar_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'SKU 的条形码',
  `pic_url` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片地址',
  `stock` int DEFAULT NULL COMMENT '库存',
  `weight` double DEFAULT NULL COMMENT '商品重量，单位：kg 千克',
  `volume` double DEFAULT NULL COMMENT '商品体积，单位：m^3 平米',
  `first_brokerage_price` int DEFAULT NULL COMMENT '一级分销的佣金，单位：分',
  `second_brokerage_price` int DEFAULT NULL COMMENT '二级分销的佣金，单位：分',
  `sales_count` int DEFAULT NULL COMMENT '商品销量',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_spu_id` (`spu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品sku';

-- ----------------------------
-- Table: product_spu
-- ----------------------------
DROP TABLE IF EXISTS `product_spu`;
CREATE TABLE `product_spu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '商品 SPU 编号，自增',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品名称',
  `keyword` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '关键字',
  `introduction` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品简介',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '商品详情',
  `category_id` bigint NOT NULL COMMENT '商品分类编号',
  `brand_id` int DEFAULT NULL COMMENT '商品品牌编号',
  `pic_url` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品封面图',
  `slider_pic_urls` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '商品轮播图地址\n 数组，以逗号分隔\n 最多上传15张',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序字段',
  `status` tinyint NOT NULL COMMENT '商品状态: 1 上架（开启） 0 下架（禁用） -1 回收',
  `spec_type` bit(1) DEFAULT NULL COMMENT '规格类型：0 单规格 1 多规格',
  `price` int NOT NULL DEFAULT '-1' COMMENT '商品价格，单位使用：分',
  `market_price` int DEFAULT NULL COMMENT '市场价，单位使用：分',
  `cost_price` int NOT NULL DEFAULT '-1' COMMENT '成本价，单位： 分',
  `stock` int NOT NULL DEFAULT '0' COMMENT '库存',
  `delivery_types` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '配送方式数组',
  `delivery_template_id` bigint DEFAULT NULL COMMENT '物流配置模板编号',
  `give_integral` int NOT NULL DEFAULT '0' COMMENT '赠送积分',
  `sub_commission_type` bit(1) DEFAULT NULL COMMENT '分销类型',
  `sales_count` int DEFAULT '0' COMMENT '商品销量',
  `virtual_sales_count` int DEFAULT '0' COMMENT '虚拟销量',
  `browse_count` int DEFAULT '0' COMMENT '商品点击量',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category_id` (`category_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品spu';

-- ----------------------------
-- Table: product_statistics
-- ----------------------------
DROP TABLE IF EXISTS `product_statistics`;
CREATE TABLE `product_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `time` date NOT NULL COMMENT '统计日期',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU 编号',
  `browse_count` int NOT NULL DEFAULT '0' COMMENT '浏览量',
  `browse_user_count` int NOT NULL DEFAULT '0' COMMENT '访客量',
  `favorite_count` int NOT NULL DEFAULT '0' COMMENT '收藏数量',
  `cart_count` int NOT NULL DEFAULT '0' COMMENT '加购数量',
  `order_count` int NOT NULL DEFAULT '0' COMMENT '下单件数',
  `order_pay_count` int NOT NULL DEFAULT '0' COMMENT '支付件数',
  `order_pay_price` int NOT NULL DEFAULT '0' COMMENT '支付金额，单位：分',
  `after_sale_count` int NOT NULL DEFAULT '0' COMMENT '退款件数',
  `after_sale_refund_price` int NOT NULL DEFAULT '0' COMMENT '退款金额，单位：分',
  `browse_convert_percent` int NOT NULL DEFAULT '0' COMMENT '访客支付转化率（百分比）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_time` (`time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品统计表';

-- ----------------------------
-- Table: promotion_article
-- ----------------------------
DROP TABLE IF EXISTS `promotion_article`;
CREATE TABLE `promotion_article` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '文章管理编号',
  `category_id` bigint NOT NULL COMMENT '分类编号',
  `spu_id` bigint NOT NULL DEFAULT '0' COMMENT '关联商品编号',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章标题',
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '文章作者',
  `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章封面图片地址',
  `introduction` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '文章简介',
  `browse_count` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '浏览次数',
  `sort` int unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '状态',
  `recommend_hot` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否热门(小程序)',
  `recommend_banner` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否轮播图(小程序)',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章内容',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_category_id` (`category_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章管理表';

-- ----------------------------
-- Table: promotion_article_category
-- ----------------------------
DROP TABLE IF EXISTS `promotion_article_category`;
CREATE TABLE `promotion_article_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '文章分类编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '图标地址',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态',
  `sort` int NOT NULL DEFAULT '99999' COMMENT '排序',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章分类表';

-- ----------------------------
-- Table: promotion_banner
-- ----------------------------
DROP TABLE IF EXISTS `promotion_banner`;
CREATE TABLE `promotion_banner` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'Banner 编号',
  `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'Banner 标题',
  `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片 URL',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '跳转地址',
  `status` tinyint NOT NULL DEFAULT '-1' COMMENT '活动状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `position` tinyint NOT NULL COMMENT '位置',
  `memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `browse_count` int DEFAULT NULL COMMENT 'Banner 点击次数',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Banner 广告位';

-- ----------------------------
-- Table: promotion_bargain_activity
-- ----------------------------
DROP TABLE IF EXISTS `promotion_bargain_activity`;
CREATE TABLE `promotion_bargain_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '砍价活动编号',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '砍价活动名称',
  `start_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '活动开始时间',
  `end_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '活动结束时间',
  `status` int NOT NULL DEFAULT '0' COMMENT '活动状态',
  `spu_id` bigint NOT NULL DEFAULT '0' COMMENT '商品 SPU 编号',
  `sku_id` bigint NOT NULL COMMENT '商品 SKU 编号',
  `bargain_first_price` int NOT NULL DEFAULT '0' COMMENT '砍价起始价格，单位分',
  `bargain_min_price` int NOT NULL DEFAULT '0' COMMENT '砍价底价，单位：分',
  `stock` int NOT NULL DEFAULT '0' COMMENT '砍价库存',
  `total_stock` int NOT NULL DEFAULT '0' COMMENT '砍价总库存',
  `help_max_count` int NOT NULL DEFAULT '0' COMMENT '砍价人数',
  `bargain_count` int NOT NULL DEFAULT '0' COMMENT '最大帮砍次数',
  `total_limit_count` int NOT NULL DEFAULT '0' COMMENT '总限购数量',
  `random_min_price` int NOT NULL DEFAULT '0' COMMENT '用户每次砍价的最小金额，单位：分',
  `random_max_price` int NOT NULL DEFAULT '0' COMMENT '用户每次砍价的最大金额，单位：分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_spu_id` (`spu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='砍价活动';

-- ----------------------------
-- Table: promotion_bargain_help
-- ----------------------------
DROP TABLE IF EXISTS `promotion_bargain_help`;
CREATE TABLE `promotion_bargain_help` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '砍价助力编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `activity_id` bigint NOT NULL COMMENT '砍价活动名称',
  `record_id` bigint NOT NULL DEFAULT '0' COMMENT '砍价记录编号',
  `reduce_price` int NOT NULL DEFAULT '0' COMMENT '减少砍价，单位：分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_record_id_user_id` (`record_id`,`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='砍价助力表';

-- ----------------------------
-- Table: promotion_bargain_record
-- ----------------------------
DROP TABLE IF EXISTS `promotion_bargain_record`;
CREATE TABLE `promotion_bargain_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '砍价记录编号',
  `activity_id` bigint NOT NULL COMMENT '砍价活动名称',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `spu_id` bigint NOT NULL DEFAULT '0' COMMENT '商品 SPU 编号',
  `sku_id` bigint NOT NULL COMMENT '商品 SKU 编号',
  `bargain_first_price` int NOT NULL DEFAULT '0' COMMENT '砍价起始价格，单位：分',
  `bargain_price` int NOT NULL DEFAULT '0' COMMENT '当前砍价，单位：分',
  `status` int NOT NULL DEFAULT '0' COMMENT '砍价状态',
  `order_id` bigint DEFAULT NULL COMMENT '订单编号',
  `end_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '结束时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id_activity_id` (`user_id`,`activity_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='砍价记录表';

-- ----------------------------
-- Table: promotion_combination_activity
-- ----------------------------
DROP TABLE IF EXISTS `promotion_combination_activity`;
CREATE TABLE `promotion_combination_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动编号',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '拼团名称',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU ID',
  `total_limit_count` int NOT NULL COMMENT '总限购数量',
  `single_limit_count` int NOT NULL COMMENT '单次限购数量',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `user_size` int DEFAULT NULL COMMENT '购买人数',
  `virtual_group` int NOT NULL COMMENT '虚拟成团',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '活动状态：0开启 1关闭',
  `limit_duration` int NOT NULL COMMENT '限制时长（小时）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_spu_id` (`spu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='拼团活动';

-- ----------------------------
-- Table: promotion_combination_product
-- ----------------------------
DROP TABLE IF EXISTS `promotion_combination_product`;
CREATE TABLE `promotion_combination_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `activity_id` bigint DEFAULT NULL COMMENT '拼团活动编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `activity_status` tinyint NOT NULL DEFAULT '0' COMMENT '拼团商品状态',
  `activity_start_time` datetime NOT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime NOT NULL COMMENT '活动结束时间点',
  `combination_price` int NOT NULL DEFAULT '0' COMMENT '拼团价格，单位分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_activity_id` (`activity_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='拼团商品';

-- ----------------------------
-- Table: promotion_combination_record
-- ----------------------------
DROP TABLE IF EXISTS `promotion_combination_record`;
CREATE TABLE `promotion_combination_record` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `activity_id` bigint DEFAULT NULL COMMENT '拼团活动编号',
  `spu_id` bigint DEFAULT NULL COMMENT '商品 SPU 编号',
  `pic_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '商品图片',
  `spu_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '商品名称',
  `sku_id` bigint DEFAULT NULL COMMENT '商品 SKU 编号',
  `count` int DEFAULT NULL COMMENT '购买的商品数量',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户头像',
  `head_id` bigint DEFAULT NULL COMMENT '团长编号',
  `order_id` bigint DEFAULT NULL COMMENT '订单编号',
  `user_size` int NOT NULL COMMENT '可参团人数',
  `user_count` int NOT NULL COMMENT '已参团人数',
  `virtual_group` bit(1) DEFAULT NULL COMMENT '是否虚拟拼团',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '参与状态：1进行中 2已完成 3未完成',
  `combination_price` int NOT NULL COMMENT '拼团商品单价，单位分',
  `expire_time` datetime NOT NULL COMMENT '过期时间',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间 (订单付款后开始的时间)',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间（成团时间/失败时间）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_head_id` (`head_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='拼团记录';

-- ----------------------------
-- Table: promotion_coupon
-- ----------------------------
DROP TABLE IF EXISTS `promotion_coupon`;
CREATE TABLE `promotion_coupon` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '优惠劵编号',
  `template_id` bigint NOT NULL COMMENT '优惠劵模板编号',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '优惠劵名',
  `status` tinyint NOT NULL COMMENT '优惠码状态\n     *\n     * 1-未使用\n     * 2-已使用\n     * 3-已失效',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `take_type` tinyint NOT NULL COMMENT '领取类型\n     *\n     * 1 - 用户主动领取\n     * 2 - 后台自动发放',
  `use_price` int NOT NULL COMMENT '是否设置满多少金额可用，单位：分',
  `valid_start_time` datetime NOT NULL COMMENT '生效开始时间',
  `valid_end_time` datetime NOT NULL COMMENT '生效结束时间',
  `product_scope` tinyint NOT NULL COMMENT '商品范围',
  `product_scope_values` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '商品范围编号的数组',
  `discount_type` tinyint NOT NULL COMMENT '折扣类型',
  `discount_percent` tinyint DEFAULT NULL COMMENT '折扣百分比',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分',
  `discount_limit_price` int DEFAULT NULL COMMENT '折扣上限',
  `use_order_id` bigint DEFAULT NULL COMMENT '使用订单号',
  `use_time` datetime DEFAULT NULL COMMENT '使用时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='优惠劵';

-- ----------------------------
-- Table: promotion_coupon_template
-- ----------------------------
DROP TABLE IF EXISTS `promotion_coupon_template`;
CREATE TABLE `promotion_coupon_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '模板编号，自增唯一。',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '优惠劵名',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '优惠劵描述',
  `status` tinyint NOT NULL COMMENT '状态',
  `total_count` int NOT NULL COMMENT '发放数量, -1 - 则表示不限制',
  `take_limit_count` tinyint NOT NULL COMMENT '每人限领个数, -1 - 则表示不限制',
  `take_type` tinyint NOT NULL COMMENT '领取方式',
  `use_price` int NOT NULL COMMENT '是否设置满多少金额可用，单位：分',
  `product_scope` tinyint NOT NULL COMMENT '商品范围',
  `product_scope_values` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '商品范围编号的数组',
  `validity_type` tinyint NOT NULL COMMENT '生效日期类型',
  `valid_start_time` datetime DEFAULT NULL COMMENT '固定日期-生效开始时间',
  `valid_end_time` datetime DEFAULT NULL COMMENT '固定日期-生效结束时间',
  `fixed_start_term` int DEFAULT NULL COMMENT '领取日期-开始天数',
  `fixed_end_term` int DEFAULT NULL COMMENT '领取日期-结束天数',
  `discount_type` int NOT NULL COMMENT '优惠类型：1-代金卷；2-折扣卷\n',
  `discount_percent` tinyint DEFAULT NULL COMMENT '折扣百分比',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分',
  `discount_limit_price` int DEFAULT NULL COMMENT '折扣上限，仅在 discount_type 等于 2 时生效',
  `take_count` int NOT NULL DEFAULT '0' COMMENT '领取优惠券的数量',
  `use_count` int NOT NULL DEFAULT '0' COMMENT '使用优惠券的次数',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_take_type_status` (`take_type`,`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='优惠劵模板';

-- ----------------------------
-- Table: promotion_discount_activity
-- ----------------------------
DROP TABLE IF EXISTS `promotion_discount_activity`;
CREATE TABLE `promotion_discount_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动编号',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '活动标题',
  `status` tinyint NOT NULL DEFAULT '-1' COMMENT '活动状态',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='限时折扣活动';

-- ----------------------------
-- Table: promotion_discount_product
-- ----------------------------
DROP TABLE IF EXISTS `promotion_discount_product`;
CREATE TABLE `promotion_discount_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `activity_id` bigint NOT NULL COMMENT '活动编号',
  `spu_id` bigint NOT NULL DEFAULT '-1' COMMENT '商品 SPU 编号',
  `sku_id` bigint NOT NULL COMMENT '商品 SKU 编号',
  `discount_type` int NOT NULL COMMENT '优惠类型\n     *\n     * 1-代金卷\n     * 2-折扣卷',
  `discount_percent` smallint DEFAULT NULL COMMENT '折扣百分比',
  `discount_price` int DEFAULT NULL COMMENT '优惠金额，单位：分',
  `activity_status` tinyint NOT NULL DEFAULT '0' COMMENT '秒杀商品状态',
  `activity_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '活动标题',
  `activity_start_time` datetime NOT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime NOT NULL COMMENT '活动结束时间点',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_sku_id` (`sku_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='限时折扣商品\n';

-- ----------------------------
-- Table: promotion_diy_page
-- ----------------------------
DROP TABLE IF EXISTS `promotion_diy_page`;
CREATE TABLE `promotion_diy_page` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '装修页面编号',
  `template_id` bigint DEFAULT NULL COMMENT '装修模板编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '页面名称',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `preview_pic_urls` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预览图，多个逗号分隔',
  `property` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '页面属性，JSON 格式',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='装修页面';

-- ----------------------------
-- Table: promotion_diy_template
-- ----------------------------
DROP TABLE IF EXISTS `promotion_diy_template`;
CREATE TABLE `promotion_diy_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '装修模板编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板名称',
  `used` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否使用',
  `used_time` datetime DEFAULT NULL COMMENT '使用时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `preview_pic_urls` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '预览图',
  `property` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '模板属性，JSON 格式',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='装修模板';

-- ----------------------------
-- Table: promotion_kefu_conversation
-- ----------------------------
DROP TABLE IF EXISTS `promotion_kefu_conversation`;
CREATE TABLE `promotion_kefu_conversation` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '会话所属用户',
  `last_message_time` datetime NOT NULL COMMENT '最后聊天时间',
  `last_message_content` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '最后聊天内容',
  `last_message_content_type` int NOT NULL COMMENT '最后发送的消息类型',
  `admin_pinned` bit(1) NOT NULL DEFAULT b'0' COMMENT '管理端置顶',
  `user_deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '用户是否可见',
  `admin_deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '管理员是否可见',
  `admin_unread_message_count` int NOT NULL COMMENT '管理员未读消息数',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服会话';

-- ----------------------------
-- Table: promotion_kefu_message
-- ----------------------------
DROP TABLE IF EXISTS `promotion_kefu_message`;
CREATE TABLE `promotion_kefu_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `conversation_id` bigint NOT NULL COMMENT '会话编号',
  `sender_id` bigint NOT NULL COMMENT '发送人编号',
  `sender_type` int NOT NULL COMMENT '发送人类型',
  `receiver_id` bigint DEFAULT NULL COMMENT '接收人编号',
  `receiver_type` int DEFAULT NULL COMMENT '接收人类型',
  `content_type` int NOT NULL COMMENT '消息类型',
  `content` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息',
  `read_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否已读',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_conversation_id_create_time` (`conversation_id`,`create_time`) USING BTREE,
  KEY `idx_conversation_id_read_status` (`conversation_id`,`read_status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服消息';

-- ----------------------------
-- Table: promotion_point_activity
-- ----------------------------
DROP TABLE IF EXISTS `promotion_point_activity`;
CREATE TABLE `promotion_point_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '积分商城活动编号',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU ID',
  `status` int NOT NULL COMMENT '活动状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `sort` int NOT NULL COMMENT '排序',
  `stock` int NOT NULL COMMENT '积分商城活动库存(剩余库存积分兑换时扣减)',
  `total_stock` int NOT NULL COMMENT '积分商城活动总库存',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='积分商城活动';

-- ----------------------------
-- Table: promotion_point_product
-- ----------------------------
DROP TABLE IF EXISTS `promotion_point_product`;
CREATE TABLE `promotion_point_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '积分商城商品编号',
  `activity_id` bigint NOT NULL COMMENT '积分商城活动 id',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NOT NULL COMMENT '商品 SKU 编号',
  `count` int NOT NULL COMMENT '可兑换次数',
  `point` int NOT NULL COMMENT '所需兑换积分',
  `price` int NOT NULL COMMENT '所需兑换金额，单位：分',
  `stock` int NOT NULL COMMENT '积分商城商品库存',
  `activity_status` int NOT NULL COMMENT '积分商城商品状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_activity_id` (`activity_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='积分商城商品';

-- ----------------------------
-- Table: promotion_reward_activity
-- ----------------------------
DROP TABLE IF EXISTS `promotion_reward_activity`;
CREATE TABLE `promotion_reward_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '活动编号',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '活动标题',
  `status` tinyint NOT NULL DEFAULT '-1' COMMENT '活动状态',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `condition_type` tinyint NOT NULL DEFAULT '-1' COMMENT '条件类型',
  `product_scope` tinyint NOT NULL COMMENT '商品范围',
  `product_scope_values` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '商品范围编号的数组',
  `rules` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '优惠规则的数组',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='满减送活动';

-- ----------------------------
-- Table: promotion_seckill_activity
-- ----------------------------
DROP TABLE IF EXISTS `promotion_seckill_activity`;
CREATE TABLE `promotion_seckill_activity` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '秒杀活动编号',
  `spu_id` bigint NOT NULL DEFAULT '0' COMMENT '秒杀活动商品',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '秒杀活动名称',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '活动状态',
  `remark` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  `start_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '活动开始时间',
  `end_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '活动结束时间',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `config_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '秒杀时段 id 数组',
  `total_limit_count` int DEFAULT '0' COMMENT '总限购数量',
  `single_limit_count` int DEFAULT '0' COMMENT '单次限够数量',
  `stock` int DEFAULT '0' COMMENT '秒杀库存',
  `total_stock` int DEFAULT '0' COMMENT '秒杀总库存',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_spu_id` (`spu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='秒杀活动';

-- ----------------------------
-- Table: promotion_seckill_config
-- ----------------------------
DROP TABLE IF EXISTS `promotion_seckill_config`;
CREATE TABLE `promotion_seckill_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '秒杀时段名称',
  `start_time` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '开始时间点',
  `end_time` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '结束时间点',
  `slider_pic_urls` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '秒杀主图',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '活动状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='秒杀时段';

-- ----------------------------
-- Table: promotion_seckill_product
-- ----------------------------
DROP TABLE IF EXISTS `promotion_seckill_product`;
CREATE TABLE `promotion_seckill_product` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '秒杀参与商品编号',
  `activity_id` bigint NOT NULL DEFAULT '0' COMMENT '秒杀活动 id',
  `config_ids` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '秒杀时段 id 数组',
  `spu_id` bigint NOT NULL DEFAULT '0' COMMENT '商品 spu_id',
  `sku_id` bigint NOT NULL DEFAULT '0' COMMENT '商品 sku_id',
  `seckill_price` int NOT NULL DEFAULT '0' COMMENT '秒杀金额，单位：分',
  `stock` int NOT NULL DEFAULT '0' COMMENT '秒杀库存',
  `activity_status` tinyint NOT NULL DEFAULT '0' COMMENT '秒杀商品状态',
  `activity_start_time` datetime NOT NULL COMMENT '活动开始时间点',
  `activity_end_time` datetime NOT NULL COMMENT '活动结束时间点',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_activity_id` (`activity_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='秒杀参与商品';

-- ----------------------------
-- Table: system_dept
-- ----------------------------
DROP TABLE IF EXISTS `system_dept`;
CREATE TABLE `system_dept` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '部门名称',
  `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父部门id',
  `sort` int NOT NULL DEFAULT '0' COMMENT '显示顺序',
  `leader_user_id` bigint DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `status` tinyint NOT NULL COMMENT '部门状态（0正常 1停用）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='部门表';

INSERT INTO `system_dept` (`id`, `name`, `parent_id`, `sort`, `leader_user_id`, `phone`, `email`, `status`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(100, '智慧园区', 0, 0, 1, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '1', '2026-11-20T16:52:09', 'false', 1),
(101, '深圳总公司', 100, 1, 104, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '1', '2025-03-29T15:49:55', 'false', 1),
(102, '长沙分公司', 100, 2, NULL, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '', '2021-12-15T05:01:40', 'false', 1),
(103, '研发部门', 101, 1, 104, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '1', '2026-01-04T18:01:24', 'false', 1),
(104, '市场部门', 101, 2, NULL, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '', '2021-12-15T05:01:38', 'false', 1),
(105, '测试部门', 101, 3, NULL, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '1', '2022-05-16T20:25:15', 'false', 1),
(106, '财务部门', 101, 4, 103, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '103', '2022-01-15T21:32:22', 'false', 1),
(107, '运维部门', 101, 5, 1, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '1', '2023-12-02T09:28:22', 'false', 1),
(108, '市场部门', 102, 1, NULL, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '1', '2022-02-16T08:35:45', 'false', 1),
(109, '财务部门', 102, 2, NULL, '15888888888', 'ry@qq.com', 0, 'admin', '2021-01-05T17:03:47', '', '2021-12-15T05:01:29', 'false', 1),
(110, '新部门', 0, 1, NULL, NULL, NULL, 0, '110', '2022-02-23T20:46:30', '110', '2022-02-23T20:46:30', 'false', 121),
(111, '顶级部门', 0, 1, NULL, NULL, NULL, 0, '113', '2022-03-07T21:44:50', '113', '2022-03-07T21:44:50', 'false', 122),
(112, '产品部门', 101, 100, 1, NULL, NULL, 1, '1', '2023-12-02T09:45:13', '1', '2023-12-02T09:45:31', 'false', 1),
(113, '支持部门', 102, 3, 104, NULL, NULL, 1, '1', '2023-12-02T09:47:38', '1', '2025-03-29T15:00:56', 'false', 1),
(116, '某个子部门', 0, 1, NULL, NULL, NULL, 0, '1', '2025-12-08T14:51:12', '1', '2025-12-08T14:51:12', 'false', 1),
(117, '某个子部门 2', 0, 2, NULL, NULL, NULL, 0, '1', '2025-12-08T14:51:25', '1', '2025-12-08T14:51:25', 'false', 1);

-- ----------------------------
-- Table: system_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `system_dict_data`;
CREATE TABLE `system_dict_data` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `sort` int NOT NULL DEFAULT '0' COMMENT '字典排序',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '字典标签',
  `value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '字典类型',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `color_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '颜色类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT 'css 样式',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=1336 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='字典数据表';

INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(1, 1, '男', '1', 'system_user_sex', 0, 'primary', 'A', '性别男', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(2, 2, '女', '2', 'system_user_sex', 0, 'success', '', '性别女', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(3, 1, '正常', '1', 'infra_job_status', 0, 'success', '', '正常状态', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(4, 2, '暂停', '2', 'infra_job_status', 0, 'danger', '', '停用状态', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(5, 1, '系统内置', '1', 'infra_config_type', 0, 'danger', '', '参数类型 - 系统内置', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(6, 2, '自定义', '2', 'infra_config_type', 0, 'primary', '', '参数类型 - 自定义', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(7, 1, '通知', '1', 'system_notice_type', 0, 'success', '', '通知', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(8, 2, '公告', '2', 'system_notice_type', 0, 'info', '', '公告', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(9, 0, '其它', '0', 'infra_operate_type', 0, 'default', '', '其它操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(10, 1, '查询', '1', 'infra_operate_type', 0, 'info', '', '查询操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(11, 2, '新增', '2', 'infra_operate_type', 0, 'primary', '', '新增操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(12, 3, '修改', '3', 'infra_operate_type', 0, 'warning', '', '修改操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(13, 4, '删除', '4', 'infra_operate_type', 0, 'danger', '', '删除操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(14, 5, '导出', '5', 'infra_operate_type', 0, 'default', '', '导出操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(15, 6, '导入', '6', 'infra_operate_type', 0, 'default', '', '导入操作', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(16, 1, '开启', '0', 'common_status', 0, 'primary', '', '开启状态', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(17, 2, '关闭', '1', 'common_status', 0, 'info', '', '关闭状态', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(18, 1, '目录', '1', 'system_menu_type', 0, '', '', '目录', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(19, 2, '菜单', '2', 'system_menu_type', 0, '', '', '菜单', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(20, 3, '按钮', '3', 'system_menu_type', 0, '', '', '按钮', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(21, 1, '内置', '1', 'system_role_type', 0, 'danger', '', '内置角色', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(22, 2, '自定义', '2', 'system_role_type', 0, 'primary', '', '自定义角色', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(23, 1, '全部数据权限', '1', 'system_data_scope', 0, '', '', '全部数据权限', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(24, 2, '指定部门数据权限', '2', 'system_data_scope', 0, '', '', '指定部门数据权限', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(25, 3, '本部门数据权限', '3', 'system_data_scope', 0, '', '', '本部门数据权限', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(26, 4, '本部门及以下数据权限', '4', 'system_data_scope', 0, '', '', '本部门及以下数据权限', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(27, 5, '仅本人数据权限', '5', 'system_data_scope', 0, '', '', '仅本人数据权限', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(28, 0, '成功', '0', 'system_login_result', 0, 'success', '', '登陆结果 - 成功', '', '2021-01-18T06:17:36', '1', '2026-08-14T01:49:42', 'false'),
(29, 10, '账号或密码不正确', '10', 'system_login_result', 0, 'primary', '', '登陆结果 - 账号或密码不正确', '', '2021-01-18T06:17:54', '1', '2026-08-14T01:49:42', 'false'),
(30, 20, '用户被禁用', '20', 'system_login_result', 0, 'warning', '', '登陆结果 - 用户被禁用', '', '2021-01-18T06:17:54', '1', '2026-08-14T01:49:42', 'false'),
(31, 30, '验证码不存在', '30', 'system_login_result', 0, 'info', '', '登陆结果 - 验证码不存在', '', '2021-01-18T06:17:54', '1', '2026-08-14T01:49:42', 'false'),
(32, 31, '验证码不正确', '31', 'system_login_result', 0, 'info', '', '登陆结果 - 验证码不正确', '', '2021-01-18T06:17:54', '1', '2026-08-14T01:49:42', 'false'),
(33, 100, '未知异常', '100', 'system_login_result', 0, 'danger', '', '登陆结果 - 未知异常', '', '2021-01-18T06:17:54', '1', '2026-08-14T01:49:42', 'false'),
(34, 1, '是', 'true', 'infra_boolean_string', 0, 'danger', '', 'Boolean 是否类型 - 是', '', '2021-01-19T03:20:55', '1', '2026-08-14T01:49:42', 'false'),
(35, 1, '否', 'false', 'infra_boolean_string', 0, 'info', '', 'Boolean 是否类型 - 否', '', '2021-01-19T03:20:55', '1', '2026-08-14T01:49:42', 'false'),
(36, 1, '单表（增删改查）', '1', 'infra_codegen_template_type', 0, '', '', NULL, '', '2021-02-05T07:09:06', '', '2026-08-14T01:49:42', 'false'),
(37, 2, '树表（增删改查）', '2', 'infra_codegen_template_type', 0, '', '', NULL, '', '2021-02-05T07:14:46', '', '2026-08-14T01:49:42', 'false'),
(38, 0, '初始化中', '0', 'infra_job_status', 0, 'primary', '', NULL, '', '2021-02-07T07:46:49', '1', '2026-08-14T01:49:42', 'false'),
(39, 0, '运行中', '0', 'infra_job_log_status', 0, 'primary', '', 'RUNNING', '', '2021-02-08T10:04:24', '1', '2026-08-14T01:49:42', 'false'),
(40, 1, '成功', '1', 'infra_job_log_status', 0, 'success', '', NULL, '', '2021-02-08T10:06:57', '1', '2026-08-14T01:49:42', 'false'),
(41, 2, '失败', '2', 'infra_job_log_status', 0, 'warning', '', '失败', '', '2021-02-08T10:07:38', '1', '2026-08-14T01:49:42', 'false'),
(42, 1, '会员', '1', 'user_type', 0, 'primary', '', NULL, '', '2021-02-26T00:16:27', '1', '2026-08-14T01:49:42', 'false'),
(43, 2, '管理员', '2', 'user_type', 0, 'success', '', NULL, '', '2021-02-26T00:16:34', '1', '2026-08-14T01:49:42', 'false'),
(44, 0, '未处理', '0', 'infra_api_error_log_process_status', 0, 'primary', '', NULL, '', '2021-02-26T07:07:19', '1', '2026-08-14T01:49:42', 'false'),
(45, 1, '已处理', '1', 'infra_api_error_log_process_status', 0, 'success', '', NULL, '', '2021-02-26T07:07:26', '1', '2026-08-14T01:49:42', 'false'),
(46, 2, '已忽略', '2', 'infra_api_error_log_process_status', 0, 'danger', '', NULL, '', '2021-02-26T07:07:34', '1', '2026-08-14T01:49:42', 'false'),
(47, 1, '阿里云', 'ALIYUN', 'system_sms_channel_code', 0, 'primary', '', NULL, '1', '2021-04-05T01:05:26', '1', '2026-08-14T01:49:42', 'false'),
(48, 1, '验证码', '1', 'system_sms_template_type', 0, 'warning', '', NULL, '1', '2021-04-05T21:50:57', '1', '2026-08-14T01:49:42', 'false'),
(49, 2, '通知', '2', 'system_sms_template_type', 0, 'primary', '', NULL, '1', '2021-04-05T21:51:08', '1', '2026-08-14T01:49:42', 'false'),
(50, 0, '营销', '3', 'system_sms_template_type', 0, 'danger', '', NULL, '1', '2021-04-05T21:51:15', '1', '2026-08-14T01:49:42', 'false'),
(51, 0, '初始化', '0', 'system_sms_send_status', 0, 'primary', '', NULL, '1', '2021-04-11T20:18:33', '1', '2026-08-14T01:49:42', 'false'),
(52, 1, '发送成功', '10', 'system_sms_send_status', 0, 'success', '', NULL, '1', '2021-04-11T20:18:43', '1', '2026-08-14T01:49:42', 'false'),
(53, 2, '发送失败', '20', 'system_sms_send_status', 0, 'danger', '', NULL, '1', '2021-04-11T20:18:49', '1', '2026-08-14T01:49:42', 'false'),
(54, 3, '不发送', '30', 'system_sms_send_status', 0, 'info', '', NULL, '1', '2021-04-11T20:19:44', '1', '2026-08-14T01:49:42', 'false'),
(55, 0, '等待结果', '0', 'system_sms_receive_status', 0, 'primary', '', NULL, '1', '2021-04-11T20:27:43', '1', '2026-08-14T01:49:42', 'false'),
(56, 1, '接收成功', '10', 'system_sms_receive_status', 0, 'success', '', NULL, '1', '2021-04-11T20:29:25', '1', '2026-08-14T01:49:42', 'false'),
(57, 2, '接收失败', '20', 'system_sms_receive_status', 0, 'danger', '', NULL, '1', '2021-04-11T20:29:31', '1', '2026-08-14T01:49:42', 'false'),
(58, 0, '调试(钉钉)', 'DEBUG_DING_TALK', 'system_sms_channel_code', 0, 'info', '', NULL, '1', '2021-04-13T00:20:37', '1', '2026-08-14T01:49:42', 'false'),
(59, 100, '账号登录', '100', 'system_login_type', 0, 'primary', '', '账号登录', '1', '2021-10-06T00:52:02', '1', '2026-08-14T01:49:42', 'false'),
(60, 101, '社交登录', '101', 'system_login_type', 0, 'info', '', '社交登录', '1', '2021-10-06T00:52:17', '1', '2026-08-14T01:49:42', 'false'),
(61, 200, '主动登出', '200', 'system_login_type', 0, 'primary', '', '主动登出', '1', '2021-10-06T00:52:58', '1', '2026-08-14T01:49:42', 'false'),
(62, 202, '强制登出', '202', 'system_login_type', 0, 'danger', '', '强制退出', '1', '2021-10-06T00:53:41', '1', '2026-08-14T01:49:42', 'false'),
(63, 0, '病假', '1', 'bpm_oa_leave_type', 0, 'primary', '', NULL, '1', '2021-09-21T22:35:28', '1', '2026-08-14T01:49:42', 'false'),
(64, 1, '事假', '2', 'bpm_oa_leave_type', 0, 'info', '', NULL, '1', '2021-09-21T22:36:11', '1', '2026-08-14T01:49:42', 'false'),
(65, 2, '婚假', '3', 'bpm_oa_leave_type', 0, 'warning', '', NULL, '1', '2021-09-21T22:36:38', '1', '2026-08-14T01:49:42', 'false'),
(66, 0, '微信 Wap 网站支付', 'wx_wap', 'pay_channel_code', 0, 'success', '', '微信 Wap 网站支付', '1', '2023-07-19T20:08:06', '1', '2026-08-14T01:49:42', 'false'),
(67, 1, '微信公众号支付', 'wx_pub', 'pay_channel_code', 0, 'success', '', '微信公众号支付', '1', '2021-12-03T10:40:24', '1', '2026-08-14T01:49:42', 'false'),
(68, 2, '微信小程序支付', 'wx_lite', 'pay_channel_code', 0, 'success', '', '微信小程序支付', '1', '2021-12-03T10:41:06', '1', '2026-08-14T01:49:42', 'false'),
(69, 3, '微信 App 支付', 'wx_app', 'pay_channel_code', 0, 'success', '', '微信 App 支付', '1', '2021-12-03T10:41:20', '1', '2026-08-14T01:49:42', 'false'),
(70, 10, '支付宝 PC 网站支付', 'alipay_pc', 'pay_channel_code', 0, 'primary', '', '支付宝 PC 网站支付', '1', '2021-12-03T10:42:09', '1', '2026-08-14T01:49:42', 'false'),
(71, 11, '支付宝 Wap 网站支付', 'alipay_wap', 'pay_channel_code', 0, 'primary', '', '支付宝 Wap 网站支付', '1', '2021-12-03T10:42:26', '1', '2026-08-14T01:49:42', 'false'),
(72, 12, '支付宝 App 支付', 'alipay_app', 'pay_channel_code', 0, 'primary', '', '支付宝 App 支付', '1', '2021-12-03T10:42:55', '1', '2026-08-14T01:49:42', 'false'),
(73, 14, '支付宝扫码支付', 'alipay_qr', 'pay_channel_code', 0, 'primary', '', '支付宝扫码支付', '1', '2021-12-03T10:43:10', '1', '2026-08-14T01:49:42', 'false'),
(74, 10, '通知成功', '10', 'pay_notify_status', 0, 'success', '', '通知成功', '1', '2021-12-03T11:02:41', '1', '2026-08-14T01:49:42', 'false'),
(75, 20, '通知失败', '20', 'pay_notify_status', 0, 'danger', '', '通知失败', '1', '2021-12-03T11:02:59', '1', '2026-08-14T01:49:42', 'false'),
(76, 0, '等待通知', '0', 'pay_notify_status', 0, 'info', '', '未通知', '1', '2021-12-03T11:03:10', '1', '2026-08-14T01:49:42', 'false'),
(77, 10, '支付成功', '10', 'pay_order_status', 0, 'success', '', '支付成功', '1', '2021-12-03T11:18:29', '1', '2026-08-14T01:49:42', 'false'),
(78, 30, '支付关闭', '30', 'pay_order_status', 0, 'info', '', '支付关闭', '1', '2021-12-03T11:18:42', '1', '2026-08-14T01:49:42', 'false'),
(79, 0, '等待支付', '0', 'pay_order_status', 0, 'info', '', '未支付', '1', '2021-12-03T11:18:18', '1', '2026-08-14T01:49:42', 'false'),
(80, 5, '首页', '1', 'promotion_banner_position', 0, 'warning', '', '', '1', '2023-10-11T07:45:24', '1', '2026-08-14T01:49:42', 'false'),
(81, 4, '秒杀活动页', '2', 'promotion_banner_position', 0, 'warning', '', '', '1', '2023-10-11T07:45:24', '1', '2026-08-14T01:49:42', 'false'),
(82, 3, '砍价活动页', '3', 'promotion_banner_position', 0, 'warning', '', '', '1', '2023-10-11T07:45:24', '1', '2026-08-14T01:49:42', 'false'),
(83, 2, '限时折扣页', '4', 'promotion_banner_position', 0, 'warning', '', '', '1', '2023-10-11T07:45:24', '1', '2026-08-14T01:49:42', 'false'),
(84, 1, '满减送页', '5', 'promotion_banner_position', 0, 'warning', '', '', '1', '2023-10-11T07:45:24', '1', '2026-08-14T01:49:42', 'false'),
(85, 0, '等待退款', '0', 'pay_refund_status', 0, 'info', '', '等待退款', '1', '2021-12-10T16:44:59', '1', '2026-08-14T01:49:42', 'false'),
(86, 20, '退款失败', '20', 'pay_refund_status', 0, 'danger', '', '退款失败', '1', '2021-12-10T16:45:10', '1', '2026-08-14T01:49:42', 'false'),
(87, 10, '退款成功', '10', 'pay_refund_status', 0, 'success', '', '退款成功', '1', '2021-12-10T16:46:26', '1', '2026-08-14T01:49:42', 'false'),
(88, 1, '审批中', '1', 'bpm_process_instance_status', 0, 'default', '', '流程实例的状态 - 进行中', '1', '2022-01-07T23:47:22', '1', '2026-08-14T01:49:42', 'false'),
(89, 2, '审批通过', '2', 'bpm_process_instance_status', 0, 'success', '', '流程实例的状态 - 已完成', '1', '2022-01-07T23:47:49', '1', '2026-08-14T01:49:42', 'false'),
(90, 1, '审批中', '1', 'bpm_task_status', 0, 'primary', '', '流程实例的结果 - 处理中', '1', '2022-01-07T23:48:32', '1', '2026-08-14T01:49:42', 'false'),
(91, 2, '审批通过', '2', 'bpm_task_status', 0, 'success', '', '流程实例的结果 - 通过', '1', '2022-01-07T23:48:45', '1', '2026-08-14T01:49:42', 'false'),
(92, 3, '审批不通过', '3', 'bpm_task_status', 0, 'danger', '', '流程实例的结果 - 不通过', '1', '2022-01-07T23:48:55', '1', '2026-08-14T01:49:42', 'false'),
(93, 4, '已取消', '4', 'bpm_task_status', 0, 'info', '', '流程实例的结果 - 撤销', '1', '2022-01-07T23:49:06', '1', '2026-08-14T01:49:42', 'false'),
(94, 10, '流程表单', '10', 'bpm_model_form_type', 0, '', '', '流程的表单类型 - 流程表单', '103', '2022-01-11T23:51:30', '103', '2026-08-14T01:49:42', 'false'),
(95, 20, '业务表单', '20', 'bpm_model_form_type', 0, '', '', '流程的表单类型 - 业务表单', '103', '2022-01-11T23:51:47', '103', '2026-08-14T01:49:42', 'false'),
(96, 10, '角色', '10', 'bpm_task_candidate_strategy', 0, 'info', '', '任务分配规则的类型 - 角色', '103', '2022-01-12T23:21:22', '1', '2026-08-14T01:49:42', 'false'),
(97, 20, '部门的成员', '20', 'bpm_task_candidate_strategy', 0, 'primary', '', '任务分配规则的类型 - 部门的成员', '103', '2022-01-12T23:21:47', '1', '2026-08-14T01:49:42', 'false'),
(98, 21, '部门的负责人', '21', 'bpm_task_candidate_strategy', 0, 'primary', '', '任务分配规则的类型 - 部门的负责人', '103', '2022-01-12T23:33:36', '1', '2026-08-14T01:49:42', 'false'),
(99, 30, '用户', '30', 'bpm_task_candidate_strategy', 0, 'info', '', '任务分配规则的类型 - 用户', '103', '2022-01-12T23:34:02', '1', '2026-08-14T01:49:42', 'false'),
(100, 40, '用户组', '40', 'bpm_task_candidate_strategy', 0, 'warning', '', '任务分配规则的类型 - 用户组', '103', '2022-01-12T23:34:21', '1', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(101, 60, '流程表达式', '60', 'bpm_task_candidate_strategy', 0, 'danger', '', '任务分配规则的类型 - 流程表达式', '103', '2022-01-12T23:34:43', '1', '2026-08-14T01:49:42', 'false'),
(102, 22, '岗位', '22', 'bpm_task_candidate_strategy', 0, 'success', '', '任务分配规则的类型 - 岗位', '103', '2022-01-14T18:41:55', '1', '2026-08-14T01:49:42', 'false'),
(103, 1, '管理后台', '1', 'infra_codegen_scene', 0, '', '', '代码生成的场景枚举 - 管理后台', '1', '2022-02-02T13:15:06', '1', '2026-08-14T01:49:42', 'false'),
(104, 2, '用户 APP', '2', 'infra_codegen_scene', 0, '', '', '代码生成的场景枚举 - 用户 APP', '1', '2022-02-02T13:15:19', '1', '2026-08-14T01:49:42', 'false'),
(105, 1, '数据库', '1', 'infra_file_storage', 0, 'default', '', NULL, '1', '2022-03-15T00:25:28', '1', '2026-08-14T01:49:42', 'false'),
(106, 10, '本地磁盘', '10', 'infra_file_storage', 0, 'default', '', NULL, '1', '2022-03-15T00:25:41', '1', '2026-08-14T01:49:42', 'false'),
(107, 11, 'FTP 服务器', '11', 'infra_file_storage', 0, 'default', '', NULL, '1', '2022-03-15T00:26:06', '1', '2026-08-14T01:49:42', 'false'),
(108, 12, 'SFTP 服务器', '12', 'infra_file_storage', 0, 'default', '', NULL, '1', '2022-03-15T00:26:22', '1', '2026-08-14T01:49:42', 'false'),
(109, 20, 'S3 对象存储', '20', 'infra_file_storage', 0, 'default', '', NULL, '1', '2022-03-15T00:26:31', '1', '2026-08-14T01:49:42', 'false'),
(110, 103, '短信登录', '103', 'system_login_type', 0, 'default', '', NULL, '1', '2022-05-09T23:57:58', '1', '2026-08-14T01:49:42', 'false'),
(111, 1, 'password', 'password', 'system_oauth2_grant_type', 0, 'default', '', '密码模式', '1', '2022-05-12T00:22:05', '1', '2026-08-14T01:49:42', 'false'),
(112, 2, 'authorization_code', 'authorization_code', 'system_oauth2_grant_type', 0, 'primary', '', '授权码模式', '1', '2022-05-12T00:22:59', '1', '2026-08-14T01:49:42', 'false'),
(113, 3, 'implicit', 'implicit', 'system_oauth2_grant_type', 0, 'success', '', '简化模式', '1', '2022-05-12T00:23:40', '1', '2026-08-14T01:49:42', 'false'),
(114, 4, 'client_credentials', 'client_credentials', 'system_oauth2_grant_type', 0, 'default', '', '客户端模式', '1', '2022-05-12T00:23:51', '1', '2026-08-14T01:49:42', 'false'),
(115, 5, 'refresh_token', 'refresh_token', 'system_oauth2_grant_type', 0, 'info', '', '刷新模式', '1', '2022-05-12T00:24:02', '1', '2026-08-14T01:49:42', 'false'),
(116, 1, '销售中', '1', 'product_spu_status', 0, 'success', '', '商品 SPU 状态 - 销售中', '1', '2022-10-24T21:19:47', '1', '2026-08-14T01:49:42', 'false'),
(117, 0, '仓库中', '0', 'product_spu_status', 0, 'info', '', '商品 SPU 状态 - 仓库中', '1', '2022-10-24T21:20:54', '1', '2026-08-14T01:49:42', 'false'),
(118, 0, '回收站', '-1', 'product_spu_status', 0, 'default', '', '商品 SPU 状态 - 回收站', '1', '2022-10-24T21:21:11', '1', '2026-08-14T01:49:42', 'false'),
(119, 1, '满减', '1', 'promotion_discount_type', 0, 'success', '', '优惠类型 - 满减', '1', '2022-11-01T12:46:41', '1', '2026-08-14T01:49:42', 'false'),
(120, 2, '折扣', '2', 'promotion_discount_type', 0, 'primary', '', '优惠类型 - 折扣', '1', '2022-11-01T12:46:51', '1', '2026-08-14T01:49:42', 'false'),
(121, 1, '固定日期', '1', 'promotion_coupon_template_validity_type', 0, 'default', '', '优惠劵模板的有限期类型 - 固定日期', '1', '2022-11-02T00:07:34', '1', '2026-08-14T01:49:42', 'false'),
(122, 2, '领取之后', '2', 'promotion_coupon_template_validity_type', 0, 'default', '', '优惠劵模板的有限期类型 - 领取之后', '1', '2022-11-02T00:07:54', '1', '2026-08-14T01:49:42', 'false'),
(123, 1, '通用劵', '1', 'promotion_product_scope', 0, 'default', '', '营销的商品范围 - 全部商品参与', '1', '2022-11-02T00:28:22', '1', '2026-08-14T01:49:42', 'false'),
(124, 2, '商品劵', '2', 'promotion_product_scope', 0, 'default', '', '营销的商品范围 - 指定商品参与', '1', '2022-11-02T00:28:34', '1', '2026-08-14T01:49:42', 'false'),
(125, 1, '未使用', '1', 'promotion_coupon_status', 0, 'primary', '', '优惠劵的状态 - 已领取', '1', '2022-11-04T00:15:08', '1', '2026-08-14T01:49:42', 'false'),
(126, 2, '已使用', '2', 'promotion_coupon_status', 0, 'success', '', '优惠劵的状态 - 已使用', '1', '2022-11-04T00:15:21', '1', '2026-08-14T01:49:42', 'false'),
(127, 3, '已过期', '3', 'promotion_coupon_status', 0, 'info', '', '优惠劵的状态 - 已过期', '1', '2022-11-04T00:15:43', '1', '2026-08-14T01:49:42', 'false'),
(128, 1, '直接领取', '1', 'promotion_coupon_take_type', 0, 'primary', '', '优惠劵的领取方式 - 直接领取', '1', '2022-11-04T19:13', '1', '2026-08-14T01:49:42', 'false'),
(129, 2, '指定发放', '2', 'promotion_coupon_take_type', 0, 'success', '', '优惠劵的领取方式 - 指定发放', '1', '2022-11-04T19:13:13', '1', '2026-08-14T01:49:42', 'false'),
(130, 10, '未开始', '10', 'promotion_activity_status', 0, 'primary', '', '促销活动的状态枚举 - 未开始', '1', '2022-11-04T22:54:49', '1', '2026-08-14T01:49:42', 'false'),
(131, 20, '进行中', '20', 'promotion_activity_status', 0, 'success', '', '促销活动的状态枚举 - 进行中', '1', '2022-11-04T22:55:06', '1', '2026-08-14T01:49:42', 'false'),
(132, 30, '已结束', '30', 'promotion_activity_status', 0, 'info', '', '促销活动的状态枚举 - 已结束', '1', '2022-11-04T22:55:41', '1', '2026-08-14T01:49:42', 'false'),
(133, 40, '已关闭', '40', 'promotion_activity_status', 0, 'warning', '', '促销活动的状态枚举 - 已关闭', '1', '2022-11-04T22:56:10', '1', '2026-08-14T01:49:42', 'false'),
(134, 10, '满 N 元', '10', 'promotion_condition_type', 0, 'primary', '', '营销的条件类型 - 满 N 元', '1', '2022-11-04T22:59:45', '1', '2026-08-14T01:49:42', 'false'),
(135, 20, '满 N 件', '20', 'promotion_condition_type', 0, 'success', '', '营销的条件类型 - 满 N 件', '1', '2022-11-04T23:00:02', '1', '2026-08-14T01:49:42', 'false'),
(136, 10, '申请售后', '10', 'trade_after_sale_status', 0, 'primary', '', '交易售后状态 - 申请售后', '1', '2022-11-19T20:53:33', '1', '2026-08-14T01:49:42', 'false'),
(137, 20, '商品待退货', '20', 'trade_after_sale_status', 0, 'primary', '', '交易售后状态 - 商品待退货', '1', '2022-11-19T20:54:36', '1', '2026-08-14T01:49:42', 'false'),
(138, 30, '商家待收货', '30', 'trade_after_sale_status', 0, 'primary', '', '交易售后状态 - 商家待收货', '1', '2022-11-19T20:56:56', '1', '2026-08-14T01:49:42', 'false'),
(139, 40, '等待退款', '40', 'trade_after_sale_status', 0, 'primary', '', '交易售后状态 - 等待退款', '1', '2022-11-19T20:59:54', '1', '2026-08-14T01:49:42', 'false'),
(140, 50, '退款成功', '50', 'trade_after_sale_status', 0, 'default', '', '交易售后状态 - 退款成功', '1', '2022-11-19T21:00:33', '1', '2026-08-14T01:49:42', 'false'),
(141, 61, '买家取消', '61', 'trade_after_sale_status', 0, 'info', '', '交易售后状态 - 买家取消', '1', '2022-11-19T21:01:29', '1', '2026-08-14T01:49:42', 'false'),
(142, 62, '商家拒绝', '62', 'trade_after_sale_status', 0, 'info', '', '交易售后状态 - 商家拒绝', '1', '2022-11-19T21:02:17', '1', '2026-08-14T01:49:42', 'false'),
(143, 63, '商家拒收货', '63', 'trade_after_sale_status', 0, 'info', '', '交易售后状态 - 商家拒收货', '1', '2022-11-19T21:02:37', '1', '2026-08-14T01:49:42', 'false'),
(144, 10, '售中退款', '10', 'trade_after_sale_type', 0, 'success', '', '交易售后的类型 - 售中退款', '1', '2022-11-19T21:05:05', '1', '2026-08-14T01:49:42', 'false'),
(145, 20, '售后退款', '20', 'trade_after_sale_type', 0, 'primary', '', '交易售后的类型 - 售后退款', '1', '2022-11-19T21:05:32', '1', '2026-08-14T01:49:42', 'false'),
(146, 10, '仅退款', '10', 'trade_after_sale_way', 0, 'primary', '', '交易售后的方式 - 仅退款', '1', '2022-11-19T21:39:19', '1', '2026-08-14T01:49:42', 'false'),
(147, 20, '退货退款', '20', 'trade_after_sale_way', 0, 'success', '', '交易售后的方式 - 退货退款', '1', '2022-11-19T21:39:38', '1', '2026-08-14T01:49:42', 'false'),
(148, 10, '微信小程序', '10', 'terminal', 0, 'default', '', '终端 - 微信小程序', '1', '2022-12-10T10:51:11', '1', '2026-08-14T01:49:42', 'false'),
(149, 20, 'H5 网页', '20', 'terminal', 0, 'default', '', '终端 - H5 网页', '1', '2022-12-10T10:51:30', '1', '2026-08-14T01:49:42', 'false'),
(150, 11, '微信公众号', '11', 'terminal', 0, 'default', '', '终端 - 微信公众号', '1', '2022-12-10T10:54:16', '1', '2026-08-14T01:49:42', 'false'),
(151, 31, '苹果 App', '31', 'terminal', 0, 'default', '', '终端 - 苹果 App', '1', '2022-12-10T10:54:42', '1', '2026-08-14T01:49:42', 'false'),
(152, 32, '安卓 App', '32', 'terminal', 0, 'default', '', '终端 - 安卓 App', '1', '2022-12-10T10:55:02', '1', '2026-08-14T01:49:42', 'false'),
(153, 0, '普通订单', '0', 'trade_order_type', 0, 'default', '', '交易订单的类型 - 普通订单', '1', '2022-12-10T16:34:14', '1', '2026-08-14T01:49:42', 'false'),
(154, 1, '秒杀订单', '1', 'trade_order_type', 0, 'default', '', '交易订单的类型 - 秒杀订单', '1', '2022-12-10T16:34:26', '1', '2026-08-14T01:49:42', 'false'),
(155, 2, '砍价订单', '2', 'trade_order_type', 0, 'default', '', '交易订单的类型 - 拼团订单', '1', '2022-12-10T16:34:36', '1', '2026-08-14T01:49:42', 'false'),
(156, 3, '拼团订单', '3', 'trade_order_type', 0, 'default', '', '交易订单的类型 - 砍价订单', '1', '2022-12-10T16:34:48', '1', '2026-08-14T01:49:42', 'false'),
(157, 0, '待支付', '0', 'trade_order_status', 0, 'default', '', '交易订单状态 - 待支付', '1', '2022-12-10T16:49:29', '1', '2026-08-14T01:49:42', 'false'),
(158, 10, '待发货', '10', 'trade_order_status', 0, 'primary', '', '交易订单状态 - 待发货', '1', '2022-12-10T16:49:53', '1', '2026-08-14T01:49:42', 'false'),
(159, 20, '已发货', '20', 'trade_order_status', 0, 'primary', '', '交易订单状态 - 已发货', '1', '2022-12-10T16:50:13', '1', '2026-08-14T01:49:42', 'false'),
(160, 30, '已完成', '30', 'trade_order_status', 0, 'success', '', '交易订单状态 - 已完成', '1', '2022-12-10T16:50:30', '1', '2026-08-14T01:49:42', 'false'),
(161, 40, '已取消', '40', 'trade_order_status', 0, 'danger', '', '交易订单状态 - 已取消', '1', '2022-12-10T16:50:50', '1', '2026-08-14T01:49:42', 'false'),
(162, 0, '未售后', '0', 'trade_order_item_after_sale_status', 0, 'info', '', '交易订单项的售后状态 - 未售后', '1', '2022-12-10T20:58:42', '1', '2026-08-14T01:49:42', 'false'),
(163, 10, '售后中', '10', 'trade_order_item_after_sale_status', 0, 'primary', '', '交易订单项的售后状态 - 售后中', '1', '2022-12-10T20:59:21', '1', '2026-08-14T01:49:42', 'false'),
(164, 20, '已退款', '20', 'trade_order_item_after_sale_status', 0, 'success', '', '交易订单项的售后状态 - 已退款', '1', '2022-12-10T20:59:46', '1', '2026-08-14T01:49:42', 'false'),
(177, 0, '初始化', '0', 'system_mail_send_status', 0, 'primary', '', '邮件发送状态 - 初始化\n', '1', '2023-01-26T09:53:49', '1', '2026-08-14T01:49:42', 'false'),
(178, 10, '发送成功', '10', 'system_mail_send_status', 0, 'success', '', '邮件发送状态 - 发送成功', '1', '2023-01-26T09:54:28', '1', '2026-08-14T01:49:42', 'false'),
(179, 20, '发送失败', '20', 'system_mail_send_status', 0, 'danger', '', '邮件发送状态 - 发送失败', '1', '2023-01-26T09:54:50', '1', '2026-08-14T01:49:42', 'false'),
(180, 30, '不发送', '30', 'system_mail_send_status', 0, 'info', '', '邮件发送状态 -  不发送', '1', '2023-01-26T09:55:06', '1', '2026-08-14T01:49:42', 'false'),
(181, 1, '通知公告', '1', 'system_notify_template_type', 0, 'primary', '', '站内信模版的类型 - 通知公告', '1', '2023-01-28T10:35:59', '1', '2026-08-14T01:49:42', 'false'),
(182, 2, '系统消息', '2', 'system_notify_template_type', 0, 'success', '', '站内信模版的类型 - 系统消息', '1', '2023-01-28T10:36:20', '1', '2026-08-14T01:49:42', 'false'),
(183, 13, '支付宝条码支付', 'alipay_bar', 'pay_channel_code', 0, 'primary', '', '支付宝条码支付', '1', '2023-02-18T23:32:24', '1', '2026-08-14T01:49:42', 'false'),
(184, 10, 'Vue2 Element UI 标准模版', '10', 'infra_codegen_front_type', 0, '', '', '', '1', '2023-04-13T00:03:55', '1', '2026-08-14T01:49:42', 'false'),
(185, 20, 'Vue3 Element Plus 标准模版', '20', 'infra_codegen_front_type', 0, '', '', '', '1', '2023-04-13T00:04:08', '1', '2026-08-14T01:49:42', 'false'),
(186, 30, 'Vben2.0 Ant Design Schema 模版', '30', 'infra_codegen_front_type', 1, '', '', '', '1', '2023-04-13T00:04:26', '1', '2026-08-14T01:49:42', 'false'),
(187, 0, '按件', '1', 'trade_delivery_express_charge_mode', 0, '', '', '', '1', '2023-05-21T22:46:40', '1', '2026-08-14T01:49:42', 'false'),
(188, 1, '按重量', '2', 'trade_delivery_express_charge_mode', 0, '', '', '', '1', '2023-05-21T22:46:58', '1', '2026-08-14T01:49:42', 'false'),
(189, 2, '按体积', '3', 'trade_delivery_express_charge_mode', 0, '', '', '', '1', '2023-05-21T22:47:18', '1', '2026-08-14T01:49:42', 'false'),
(190, 11, '订单积分抵扣', '11', 'member_point_biz_type', 0, '', '', '', '1', '2023-06-10T12:15:27', '1', '2026-08-14T01:49:42', 'false'),
(191, 1, '签到', '1', 'member_point_biz_type', 0, '', '', '', '1', '2023-06-10T12:15:48', '1', '2026-08-14T01:49:42', 'false'),
(192, 20, '已退款', '20', 'pay_order_status', 0, 'danger', '', '已退款', '1', '2023-07-19T18:05:37', '1', '2026-08-14T01:49:42', 'false'),
(193, 21, '请求成功，但是结果失败', '21', 'pay_notify_status', 0, 'warning', '', '请求成功，但是结果失败', '1', '2023-07-19T18:10:47', '1', '2026-08-14T01:49:42', 'false'),
(194, 22, '请求失败', '22', 'pay_notify_status', 0, 'warning', '', NULL, '1', '2023-07-19T18:11:05', '1', '2026-08-14T01:49:42', 'false'),
(195, 4, '微信扫码支付', 'wx_native', 'pay_channel_code', 0, 'success', '', '微信扫码支付', '1', '2023-07-19T20:07:47', '1', '2026-08-14T01:49:42', 'false'),
(196, 5, '微信条码支付', 'wx_bar', 'pay_channel_code', 0, 'success', '', '微信条码支付\n', '1', '2023-07-19T20:08:06', '1', '2026-08-14T01:49:42', 'false'),
(197, 1, '支付单', '1', 'pay_notify_type', 0, 'primary', '', '支付单', '1', '2023-07-20T12:23:17', '1', '2026-08-14T01:49:42', 'false'),
(198, 2, '退款单', '2', 'pay_notify_type', 0, 'danger', '', NULL, '1', '2023-07-20T12:23:26', '1', '2026-08-14T01:49:42', 'false'),
(199, 20, '模拟支付', 'mock', 'pay_channel_code', 0, 'default', '', '模拟支付', '1', '2023-07-29T11:10:51', '1', '2026-08-14T01:49:42', 'false'),
(200, 12, '订单积分抵扣（整单取消）', '12', 'member_point_biz_type', 0, '', '', '', '1', '2023-08-20T12:00:03', '1', '2026-08-14T01:49:42', 'false'),
(201, 0, '管理员调整', '0', 'member_experience_biz_type', 0, '', '', NULL, '', '2023-08-22T12:41:01', '', '2026-08-14T01:49:42', 'false'),
(202, 1, '邀新奖励', '1', 'member_experience_biz_type', 0, '', '', NULL, '', '2023-08-22T12:41:01', '', '2026-08-14T01:49:42', 'false'),
(203, 11, '下单奖励', '11', 'member_experience_biz_type', 0, 'success', '', NULL, '', '2023-08-22T12:41:01', '1', '2026-08-14T01:49:42', 'false'),
(204, 12, '下单奖励（整单取消）', '12', 'member_experience_biz_type', 0, 'warning', '', NULL, '', '2023-08-22T12:41:01', '1', '2026-08-14T01:49:42', 'false'),
(205, 4, '签到奖励', '4', 'member_experience_biz_type', 0, '', '', NULL, '', '2023-08-22T12:41:01', '', '2026-08-14T01:49:42', 'false'),
(206, 5, '抽奖奖励', '5', 'member_experience_biz_type', 0, '', '', NULL, '', '2023-08-22T12:41:01', '', '2026-08-14T01:49:42', 'false'),
(207, 1, '快递发货', '1', 'trade_delivery_type', 0, '', '', '', '1', '2023-08-23T00:04:55', '1', '2026-08-14T01:49:42', 'false'),
(208, 2, '用户自提', '2', 'trade_delivery_type', 0, '', '', '', '1', '2023-08-23T00:05:05', '1', '2026-08-14T01:49:42', 'false'),
(209, 3, '品类劵', '3', 'promotion_product_scope', 0, 'default', '', '', '1', '2023-09-01T23:43:07', '1', '2026-08-14T01:49:42', 'false'),
(210, 1, '人人分销', '1', 'brokerage_enabled_condition', 0, '', '', '所有用户都可以分销', '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(211, 2, '指定分销', '2', 'brokerage_enabled_condition', 0, '', '', '仅可后台手动设置推广员', '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(212, 1, '首次绑定', '1', 'brokerage_bind_mode', 0, '', '', '只要用户没有推广人，随时都可以绑定推广关系', '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(213, 2, '注册绑定', '2', 'brokerage_bind_mode', 0, '', '', '仅新用户注册时才能绑定推广关系', '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(214, 3, '覆盖绑定', '3', 'brokerage_bind_mode', 0, '', '', '如果用户已经有推广人，推广人会被变更', '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(215, 1, '钱包', '1', 'brokerage_withdraw_type', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(216, 2, '银行卡', '2', 'brokerage_withdraw_type', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(217, 3, '微信收款码', '3', 'brokerage_withdraw_type', 0, '', '', '手动打款', '', '2023-09-28T02:46:05', '1', '2026-08-14T01:49:42', 'false'),
(218, 4, '支付宝收款码', '4', 'brokerage_withdraw_type', 0, '', '', '手动打款', '', '2023-09-28T02:46:05', '1', '2026-08-14T01:49:42', 'false'),
(219, 1, '订单返佣', '1', 'brokerage_record_biz_type', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(220, 2, '申请提现', '2', 'brokerage_record_biz_type', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(221, 3, '申请提现驳回', '3', 'brokerage_record_biz_type', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(222, 0, '待结算', '0', 'brokerage_record_status', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(223, 1, '已结算', '1', 'brokerage_record_status', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(224, 2, '已取消', '2', 'brokerage_record_status', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(225, 0, '审核中', '0', 'brokerage_withdraw_status', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(226, 10, '审核通过', '10', 'brokerage_withdraw_status', 0, 'success', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(227, 11, '提现成功', '11', 'brokerage_withdraw_status', 0, 'success', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(228, 20, '审核不通过', '20', 'brokerage_withdraw_status', 0, 'danger', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(229, 21, '提现失败', '21', 'brokerage_withdraw_status', 0, 'danger', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(230, 0, '工商银行', '0', 'brokerage_bank_name', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(231, 1, '建设银行', '1', 'brokerage_bank_name', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(232, 2, '农业银行', '2', 'brokerage_bank_name', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(233, 3, '中国银行', '3', 'brokerage_bank_name', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(234, 4, '交通银行', '4', 'brokerage_bank_name', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(235, 5, '招商银行', '5', 'brokerage_bank_name', 0, '', '', NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false'),
(236, 21, '钱包', 'wallet', 'pay_channel_code', 0, 'primary', '', '', '1', '2023-10-01T21:46:19', '1', '2026-08-14T01:49:42', 'false'),
(237, 1, '砍价中', '1', 'promotion_bargain_record_status', 0, 'default', '', '', '1', '2023-10-05T10:41:26', '1', '2026-08-14T01:49:42', 'false'),
(238, 2, '砍价成功', '2', 'promotion_bargain_record_status', 0, 'success', '', '', '1', '2023-10-05T10:41:39', '1', '2026-08-14T01:49:42', 'false'),
(239, 3, '砍价失败', '3', 'promotion_bargain_record_status', 0, 'warning', '', '', '1', '2023-10-05T10:41:57', '1', '2026-08-14T01:49:42', 'false'),
(240, 0, '拼团中', '0', 'promotion_combination_record_status', 0, '', '', '', '1', '2023-10-08T07:24:44', '1', '2026-08-14T01:49:42', 'false'),
(241, 1, '拼团成功', '1', 'promotion_combination_record_status', 0, 'success', '', '', '1', '2023-10-08T07:24:56', '1', '2026-08-14T01:49:42', 'false'),
(242, 2, '拼团失败', '2', 'promotion_combination_record_status', 0, 'warning', '', '', '1', '2023-10-08T07:25:11', '1', '2026-08-14T01:49:42', 'false'),
(243, 2, '管理员修改', '2', 'member_point_biz_type', 0, 'default', '', '', '1', '2023-10-11T07:41:34', '1', '2026-08-14T01:49:42', 'false'),
(244, 13, '订单积分抵扣（单个退款）', '13', 'member_point_biz_type', 0, '', '', '', '1', '2023-10-11T07:42:29', '1', '2026-08-14T01:49:42', 'false'),
(245, 21, '订单积分奖励', '21', 'member_point_biz_type', 0, 'default', '', '', '1', '2023-10-11T07:42:44', '1', '2026-08-14T01:49:42', 'false'),
(246, 22, '订单积分奖励（整单取消）', '22', 'member_point_biz_type', 0, 'default', '', '', '1', '2023-10-11T07:42:55', '1', '2026-08-14T01:49:42', 'false'),
(247, 23, '订单积分奖励（单个退款）', '23', 'member_point_biz_type', 0, 'default', '', '', '1', '2023-10-11T07:43:16', '1', '2026-08-14T01:49:42', 'false'),
(248, 13, '下单奖励（单个退款）', '13', 'member_experience_biz_type', 0, 'warning', '', '', '1', '2023-10-11T07:45:24', '1', '2026-08-14T01:49:42', 'false'),
(249, 5, '网上转账', '5', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:55:24', '1', '2026-08-14T01:49:42', 'false'),
(250, 6, '支付宝', '6', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:55:38', '1', '2026-08-14T01:49:42', 'false'),
(251, 7, '微信支付', '7', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:55:53', '1', '2026-08-14T01:49:42', 'false'),
(252, 8, '其他', '8', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:56:06', '1', '2026-08-14T01:49:42', 'false'),
(253, 1, 'IT', '1', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:02:15', '1', '2026-08-14T01:49:42', 'false'),
(254, 2, '金融业', '2', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:02:29', '1', '2026-08-14T01:49:42', 'false'),
(255, 3, '房地产', '3', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:02:41', '1', '2026-08-14T01:49:42', 'false'),
(256, 4, '商业服务', '4', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:02:54', '1', '2026-08-14T01:49:42', 'false'),
(257, 5, '运输/物流', '5', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:03:03', '1', '2026-08-14T01:49:42', 'false'),
(258, 6, '生产', '6', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:03:13', '1', '2026-08-14T01:49:42', 'false'),
(259, 7, '政府', '7', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:03:27', '1', '2026-08-14T01:49:42', 'false'),
(260, 8, '文化传媒', '8', 'crm_customer_industry', 0, 'default', '', '', '1', '2023-10-28T23:03:37', '1', '2026-08-14T01:49:42', 'false'),
(261, 1, 'A （重点客户）', '1', 'crm_customer_level', 0, 'primary', '', '', '1', '2023-10-28T23:07:13', '1', '2026-08-14T01:49:42', 'false'),
(262, 2, 'B （普通客户）', '2', 'crm_customer_level', 0, 'info', '', '', '1', '2023-10-28T23:07:35', '1', '2026-08-14T01:49:42', 'false'),
(263, 3, 'C （非优先客户）', '3', 'crm_customer_level', 0, 'default', '', '', '1', '2023-10-28T23:07:53', '1', '2026-08-14T01:49:42', 'false'),
(264, 1, '促销', '1', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:08:29', '1', '2026-08-14T01:49:42', 'false'),
(265, 2, '搜索引擎', '2', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:08:39', '1', '2026-08-14T01:49:42', 'false'),
(266, 3, '广告', '3', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:08:47', '1', '2026-08-14T01:49:42', 'false'),
(267, 4, '转介绍', '4', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:08:58', '1', '2026-08-14T01:49:42', 'false'),
(268, 5, '线上注册', '5', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:09:12', '1', '2026-08-14T01:49:42', 'false'),
(269, 6, '线上咨询', '6', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:09:22', '1', '2026-08-14T01:49:42', 'false'),
(270, 7, '预约上门', '7', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:09:39', '1', '2026-08-14T01:49:42', 'false'),
(271, 8, '陌拜', '8', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:10:04', '1', '2026-08-14T01:49:42', 'false'),
(272, 9, '电话咨询', '9', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:10:18', '1', '2026-08-14T01:49:42', 'false'),
(273, 10, '邮件咨询', '10', 'crm_customer_source', 0, 'default', '', '', '1', '2023-10-28T23:10:33', '1', '2026-08-14T01:49:42', 'false'),
(274, 10, 'Gitee', '10', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:04:42', '1', '2026-08-14T01:49:42', 'false'),
(275, 20, '钉钉', '20', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:04:54', '1', '2026-08-14T01:49:42', 'false'),
(276, 30, '企业微信', '30', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:05:09', '1', '2026-08-14T01:49:42', 'false'),
(277, 31, '微信公众平台', '31', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:05:18', '1', '2026-08-14T01:49:42', 'false'),
(278, 32, '微信开放平台', '32', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:05:30', '1', '2026-08-14T01:49:42', 'false'),
(279, 34, '微信小程序', '34', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:05:38', '1', '2026-08-14T01:49:42', 'false'),
(280, 1, '上架', '1', 'crm_product_status', 0, 'success', '', '', '1', '2023-10-30T21:49:34', '1', '2026-08-14T01:49:42', 'false'),
(281, 0, '下架', '0', 'crm_product_status', 0, 'success', '', '', '1', '2023-10-30T21:49:13', '1', '2026-08-14T01:49:42', 'false'),
(282, 15, '子表', '15', 'infra_codegen_template_type', 0, 'default', '', '', '1', '2023-11-13T23:06:16', '1', '2026-08-14T01:49:42', 'false'),
(283, 10, '主表（标准模式）', '10', 'infra_codegen_template_type', 0, 'default', '', '', '1', '2023-11-14T12:32:49', '1', '2026-08-14T01:49:42', 'false'),
(284, 11, '主表（ERP 模式）', '11', 'infra_codegen_template_type', 0, 'default', '', '', '1', '2023-11-14T12:33:05', '1', '2026-08-14T01:49:42', 'false'),
(285, 12, '主表（内嵌模式）', '12', 'infra_codegen_template_type', 0, '', '', '', '1', '2023-11-14T12:33:31', '1', '2026-08-14T01:49:42', 'false'),
(286, 1, '负责人', '1', 'crm_permission_level', 0, 'default', '', '', '1', '2023-11-30T09:53:12', '1', '2026-08-14T01:49:42', 'false'),
(287, 2, '只读', '2', 'crm_permission_level', 0, '', '', '', '1', '2023-11-30T09:53:29', '1', '2026-08-14T01:49:42', 'false'),
(288, 3, '读写', '3', 'crm_permission_level', 0, '', '', '', '1', '2023-11-30T09:53:36', '1', '2026-08-14T01:49:42', 'false'),
(289, 0, '未提交', '0', 'crm_audit_status', 0, '', '', '', '1', '2023-11-30T18:56:59', '1', '2026-08-14T01:49:42', 'false'),
(290, 10, '审批中', '10', 'crm_audit_status', 0, '', '', '', '1', '2023-11-30T18:57:10', '1', '2026-08-14T01:49:42', 'false'),
(291, 20, '审核通过', '20', 'crm_audit_status', 0, '', '', '', '1', '2023-11-30T18:57:24', '1', '2026-08-14T01:49:42', 'false'),
(292, 30, '审核不通过', '30', 'crm_audit_status', 0, '', '', '', '1', '2023-11-30T18:57:32', '1', '2026-08-14T01:49:42', 'false'),
(293, 40, '已取消', '40', 'crm_audit_status', 0, '', '', '', '1', '2023-11-30T18:57:42', '1', '2026-08-14T01:49:42', 'false'),
(294, 1, '支票', '1', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:54:29', '1', '2026-08-14T01:49:42', 'false'),
(295, 2, '现金', '2', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:54:41', '1', '2026-08-14T01:49:42', 'false'),
(296, 3, '邮政汇款', '3', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:54:53', '1', '2026-08-14T01:49:42', 'false'),
(297, 4, '电汇', '4', 'crm_receivable_return_type', 0, 'default', '', '', '1', '2023-10-18T21:55:07', '1', '2026-08-14T01:49:42', 'false'),
(298, 1, '个', '1', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:02:26', '1', '2026-08-14T01:49:42', 'false'),
(299, 2, '块', '2', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:02:34', '1', '2026-08-14T01:49:42', 'false'),
(300, 3, '只', '3', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:02:57', '1', '2026-08-14T01:49:42', 'false'),
(301, 4, '把', '4', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:03:05', '1', '2026-08-14T01:49:42', 'false'),
(302, 5, '枚', '5', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:03:14', '1', '2026-08-14T01:49:42', 'false'),
(303, 6, '瓶', '6', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:03:20', '1', '2026-08-14T01:49:42', 'false'),
(304, 7, '盒', '7', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:03:30', '1', '2026-08-14T01:49:42', 'false'),
(305, 8, '台', '8', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:03:41', '1', '2026-08-14T01:49:42', 'false'),
(306, 9, '吨', '9', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:03:48', '1', '2026-08-14T01:49:42', 'false'),
(307, 10, '千克', '10', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:04:03', '1', '2026-08-14T01:49:42', 'false'),
(308, 11, '米', '11', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:04:12', '1', '2026-08-14T01:49:42', 'false'),
(309, 12, '箱', '12', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:04:25', '1', '2026-08-14T01:49:42', 'false'),
(310, 13, '套', '13', 'crm_product_unit', 0, '', '', '', '1', '2023-12-05T23:04:34', '1', '2026-08-14T01:49:42', 'false'),
(311, 1, '打电话', '1', 'crm_follow_up_type', 0, '', '', '', '1', '2024-01-15T20:48:20', '1', '2026-08-14T01:49:42', 'false'),
(312, 2, '发短信', '2', 'crm_follow_up_type', 0, '', '', '', '1', '2024-01-15T20:48:31', '1', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(313, 3, '上门拜访', '3', 'crm_follow_up_type', 0, '', '', '', '1', '2024-01-15T20:49:07', '1', '2026-08-14T01:49:42', 'false'),
(314, 4, '微信沟通', '4', 'crm_follow_up_type', 0, '', '', '', '1', '2024-01-15T20:49:15', '1', '2026-08-14T01:49:42', 'false'),
(315, 4, '转账失败', '20', 'pay_transfer_status', 0, 'warning', '', '', '1', '2023-10-28T16:24:16', '1', '2026-08-14T01:49:42', 'false'),
(316, 3, '转账成功', '10', 'pay_transfer_status', 0, 'success', '', '', '1', '2023-10-28T16:23:50', '1', '2026-08-14T01:49:42', 'false'),
(317, 2, '转账进行中', '5', 'pay_transfer_status', 0, 'info', '', '', '1', '2023-10-28T16:23:12', '1', '2026-08-14T01:49:42', 'false'),
(318, 1, '等待转账', '0', 'pay_transfer_status', 0, 'default', '', '', '1', '2023-10-28T16:21:43', '1', '2026-08-14T01:49:42', 'false'),
(341, 3, '审批不通过', '3', 'bpm_process_instance_status', 0, 'danger', '', '', '1', '2024-03-16T16:12:06', '1', '2026-08-14T01:49:42', 'false'),
(342, 4, '已取消', '4', 'bpm_process_instance_status', 0, 'warning', '', '', '1', '2024-03-16T16:12:22', '1', '2026-08-14T01:49:42', 'false'),
(343, 5, '已退回', '5', 'bpm_task_status', 0, 'warning', '', '', '1', '2024-03-16T19:10:46', '1', '2026-08-14T01:49:42', 'false'),
(344, 6, '委派中', '6', 'bpm_task_status', 0, 'primary', '', '', '1', '2024-03-17T10:06:22', '1', '2026-08-14T01:49:42', 'false'),
(345, 7, '审批通过中', '7', 'bpm_task_status', 0, 'success', '', '', '1', '2024-03-17T10:06:47', '1', '2026-08-14T01:49:42', 'false'),
(346, 0, '待审批', '0', 'bpm_task_status', 0, 'info', '', '', '1', '2024-03-17T10:07:11', '1', '2026-08-14T01:49:42', 'false'),
(347, 35, '发起人自选', '35', 'bpm_task_candidate_strategy', 0, '', '', '', '1', '2024-03-22T19:45:16', '1', '2026-08-14T01:49:42', 'false'),
(348, 1, '执行监听器', 'execution', 'bpm_process_listener_type', 0, 'primary', '', '', '1', '2024-03-23T12:54:03', '1', '2026-08-14T01:49:42', 'false'),
(349, 1, '任务监听器', 'task', 'bpm_process_listener_type', 0, 'success', '', '', '1', '2024-03-23T12:54:13', '1', '2026-08-14T01:49:42', 'false'),
(350, 1, 'Java 类', 'class', 'bpm_process_listener_value_type', 0, 'primary', '', '', '1', '2024-03-23T15:08:45', '1', '2026-08-14T01:49:42', 'false'),
(351, 2, '表达式', 'expression', 'bpm_process_listener_value_type', 0, 'success', '', '', '1', '2024-03-23T15:09:06', '1', '2026-08-14T01:49:42', 'false'),
(352, 3, '代理表达式', 'delegateExpression', 'bpm_process_listener_value_type', 0, 'info', '', '', '1', '2024-03-23T15:11:23', '1', '2026-08-14T01:49:42', 'false'),
(353, 1, '天', '1', 'date_interval', 0, '', '', '', '1', '2024-03-29T22:50:26', '1', '2026-08-14T01:49:42', 'false'),
(354, 2, '周', '2', 'date_interval', 0, '', '', '', '1', '2024-03-29T22:50:36', '1', '2026-08-14T01:49:42', 'false'),
(355, 3, '月', '3', 'date_interval', 0, '', '', '', '1', '2024-03-29T22:50:46', '1', '2026-08-14T01:49:42', 'false'),
(356, 4, '季度', '4', 'date_interval', 0, '', '', '', '1', '2024-03-29T22:51:01', '1', '2026-08-14T01:49:42', 'false'),
(357, 5, '年', '5', 'date_interval', 0, '', '', '', '1', '2024-03-29T22:51:07', '1', '2026-08-14T01:49:42', 'false'),
(358, 1, '赢单', '1', 'crm_business_end_status_type', 0, 'success', '', '', '1', '2024-04-13T23:26:57', '1', '2026-08-14T01:49:42', 'false'),
(359, 2, '输单', '2', 'crm_business_end_status_type', 0, 'primary', '', '', '1', '2024-04-13T23:27:31', '1', '2026-08-14T01:49:42', 'false'),
(360, 3, '无效', '3', 'crm_business_end_status_type', 0, 'info', '', '', '1', '2024-04-13T23:27:59', '1', '2026-08-14T01:49:42', 'false'),
(407, 2, '腾讯云', 'TENCENT', 'system_sms_channel_code', 0, '', '', '', '1', '2024-07-22T22:23:16', '1', '2026-08-14T01:49:42', 'false'),
(408, 3, '华为云', 'HUAWEI', 'system_sms_channel_code', 0, '', '', '', '1', '2024-07-22T22:23:46', '1', '2026-08-14T01:49:42', 'false'),
(410, 10, 'BPMN 设计器', '10', 'bpm_model_type', 0, 'primary', '', '', '1', '2024-08-26T15:22:17', '1', '2026-08-14T01:49:42', 'false'),
(411, 20, 'SIMPLE 设计器', '20', 'bpm_model_type', 0, 'success', '', '', '1', '2024-08-26T15:22:27', '1', '2026-08-14T01:49:42', 'false'),
(412, 4, '七牛云', 'QINIU', 'system_sms_channel_code', 0, '', '', '', '1', '2024-08-31T08:45:03', '1', '2026-08-14T01:49:42', 'false'),
(413, 3, '新人券', '3', 'promotion_coupon_take_type', 0, 'info', '', '新人注册后，自动发放', '1', '2024-09-03T11:57:16', '1', '2026-08-14T01:49:42', 'false'),
(414, 5, '微信零钱', '5', 'brokerage_withdraw_type', 0, '', '', 'API 打款', '1', '2024-10-13T11:06:48', '1', '2026-08-14T01:49:42', 'false'),
(426, 0, '直连设备', '0', 'iot_product_device_type', 0, 'default', '', '', '1', '2024-08-10T11:54:58', '1', '2026-08-14T01:49:42', 'false'),
(427, 2, '网关设备', '2', 'iot_product_device_type', 0, 'default', '', '', '1', '2024-08-10T11:55:08', '1', '2026-08-14T01:49:42', 'false'),
(428, 1, '网关子设备', '1', 'iot_product_device_type', 0, 'default', '', '', '1', '2024-08-10T11:55:20', '1', '2026-08-14T01:49:42', 'false'),
(429, 1, '已发布', '1', 'iot_product_status', 0, 'success', '', '', '1', '2024-08-10T12:10:33', '1', '2026-08-14T01:49:42', 'false'),
(430, 0, '开发中', '0', 'iot_product_status', 0, 'default', '', '', '1', '2024-08-10T14:19:18', '1', '2026-08-14T01:49:42', 'false'),
(431, 0, 'Wi-Fi', '0', 'iot_net_type', 0, '', '', '', '1', '2024-09-06T22:04:47', '1', '2026-08-14T01:49:42', 'false'),
(432, 1, '移动网络', '1', 'iot_net_type', 0, '', '', '', '1', '2024-09-06T22:05:14', '1', '2026-08-14T01:49:42', 'false'),
(433, 2, '以太网', '2', 'iot_net_type', 0, '', '', '', '1', '2024-09-06T22:05:35', '1', '2026-08-14T01:49:42', 'false'),
(434, 3, '其他', '3', 'iot_net_type', 0, '', '', '', '1', '2024-09-06T22:05:52', '1', '2026-08-14T01:49:42', 'false'),
(435, 0, '未激活', '0', 'iot_device_state', 0, '', '', '', '1', '2024-09-21T08:13:34', '1', '2026-08-14T01:49:42', 'false'),
(436, 1, '在线', '1', 'iot_device_state', 0, '', '', '', '1', '2024-09-21T08:13:48', '1', '2026-08-14T01:49:42', 'false'),
(437, 2, '离线', '2', 'iot_device_state', 0, '', '', '', '1', '2024-09-21T08:13:59', '1', '2026-08-14T01:49:42', 'false'),
(438, 1, '属性', '1', 'iot_thing_model_type', 0, '', '', '', '1', '2024-09-29T20:03:01', '1', '2026-08-14T01:49:42', 'false'),
(439, 2, '服务', '2', 'iot_thing_model_type', 0, '', '', '', '1', '2024-09-29T20:03:11', '1', '2026-08-14T01:49:42', 'false'),
(440, 3, '事件', '3', 'iot_thing_model_type', 0, '', '', '', '1', '2024-09-29T20:03:20', '1', '2026-08-14T01:49:42', 'false'),
(441, 1, '升每分钟', 'L/min', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(442, 2, '毫克每千克', 'mg/kg', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(443, 3, '浊度', 'NTU', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(444, 4, 'PH值', 'pH', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(445, 5, '土壤EC值', 'dS/m', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(446, 6, '太阳总辐射', 'W/㎡', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(447, 7, '降雨量', 'mm/hour', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(448, 8, '乏', 'var', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(449, 9, '厘泊', 'cP', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(450, 10, '饱和度', 'aw', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(451, 11, '个', 'pcs', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(452, 12, '厘斯', 'cst', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(453, 13, '巴', 'bar', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(454, 14, '纳克每升', 'ppt', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(455, 15, '十亿分之一', 'ppb', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(456, 16, '微西每厘米', 'uS/cm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(457, 17, '牛顿每库仑', 'N/C', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(458, 18, '伏特每米', 'V/m', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(459, 19, '滴速', 'ml/min', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(460, 20, '毫米汞柱', 'mmHg', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(461, 21, '血糖', 'mmol/L', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(462, 22, '毫米每秒', 'mm/s', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(463, 23, '转每米', 'turn/m', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(464, 24, '次', 'count', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(465, 25, '档', 'gear', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(466, 26, '步', 'stepCount', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(467, 27, '标准立方米每小时', 'Nm3/h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(468, 28, '千伏', 'kV', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(469, 29, '千伏安', 'kVA', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(470, 30, '千乏', 'kVar', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(471, 31, '微瓦每平方厘米', 'uw/cm2', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(472, 32, '只', '只', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(473, 33, '相对湿度', '%RH', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(474, 34, '立方米每秒', 'm³/s', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(475, 35, '公斤每秒', 'kg/s', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(476, 36, '转每分钟', 'r/min', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(477, 37, '吨每小时', 't/h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(478, 38, '千卡每小时', 'KCL/h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(479, 39, '升每秒', 'L/s', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(480, 40, '兆帕', 'MPa', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(481, 41, '立方米每小时', 'm³/h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(482, 42, '千乏时', 'kvarh', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(483, 43, '微克每升', 'μg/L', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(484, 44, '千卡路里', 'kcal', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(485, 45, '吉字节', 'GB', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(486, 46, '兆字节', 'MB', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(487, 47, '千字节', 'KB', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(488, 48, '字节', 'B', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(489, 49, '微克每平方分米每天', 'μg/(d㎡·d)', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(490, 50, '无', '', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(491, 51, '百万分率', 'ppm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(492, 52, '像素', 'pixel', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(493, 53, '照度', 'Lux', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(494, 54, '重力加速度', 'grav', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(495, 55, '分贝', 'dB', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(496, 56, '百分比', '%', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(497, 57, '流明', 'lm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(498, 58, '比特', 'bit', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(499, 59, '克每毫升', 'g/mL', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(500, 60, '克每升', 'g/L', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(501, 61, '毫克每升', 'mg/L', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(502, 62, '微克每立方米', 'μg/m³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(503, 63, '毫克每立方米', 'mg/m³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(504, 64, '克每立方米', 'g/m³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(505, 65, '千克每立方米', 'kg/m³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(506, 66, '纳法', 'nF', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(507, 67, '皮法', 'pF', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(508, 68, '微法', 'μF', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(509, 69, '法拉', 'F', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(510, 70, '欧姆', 'Ω', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(511, 71, '微安', 'μA', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(512, 72, '毫安', 'mA', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(513, 73, '千安', 'kA', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(514, 74, '安培', 'A', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(515, 75, '毫伏', 'mV', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(516, 76, '伏特', 'V', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(517, 77, '毫秒', 'ms', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(518, 78, '秒', 's', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(519, 79, '分钟', 'min', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(520, 80, '小时', 'h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(521, 81, '日', 'day', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(522, 82, '周', 'week', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(523, 83, '月', 'month', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(524, 84, '年', 'year', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(525, 85, '节', 'kn', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(526, 86, '千米每小时', 'km/h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(527, 87, '米每秒', 'm/s', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(528, 88, '角秒', '″', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(529, 89, '分', '′', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(530, 90, '度', '°', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(531, 91, '弧度', 'rad', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(532, 92, '赫兹', 'Hz', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(533, 93, '微瓦', 'μW', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(534, 94, '毫瓦', 'mW', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(535, 95, '千瓦特', 'kW', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(536, 96, '瓦特', 'W', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(537, 97, '卡路里', 'cal', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(538, 98, '千瓦时', 'kW·h', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(539, 99, '瓦时', 'Wh', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(540, 100, '电子伏', 'eV', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(541, 101, '千焦', 'kJ', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(542, 102, '焦耳', 'J', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(543, 103, '华氏度', '℉', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(544, 104, '开尔文', 'K', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(545, 105, '吨', 't', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(546, 106, '摄氏度', '°C', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(547, 107, '毫帕', '1e-3Pa', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(548, 108, '百帕', 'hPa', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(549, 109, '千帕', 'kPa', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(550, 110, '帕斯卡', 'Pa', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(551, 111, '毫克', 'mg', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(552, 112, '克', 'g', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(553, 113, '千克', 'kg', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(554, 114, '牛', 'N', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(555, 115, '毫升', 'mL', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(556, 116, '升', 'L', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(557, 117, '立方毫米', 'mm³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(558, 118, '立方厘米', 'cm³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(559, 119, '立方千米', 'km³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(560, 120, '立方米', 'm³', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(561, 121, '公顷', 'h㎡', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(562, 122, '平方厘米', 'c㎡', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(563, 123, '平方毫米', 'm㎡', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(564, 124, '平方千米', 'k㎡', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(565, 125, '平方米', '㎡', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(566, 126, '纳米', 'nm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(567, 127, '微米', 'μm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(568, 128, '毫米', 'mm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(569, 129, '厘米', 'cm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(570, 130, '分米', 'dm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(571, 131, '千米', 'km', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(572, 132, '米', 'm', 'iot_thing_model_unit', 0, '', '', '', '1', '2024-12-13T11:08:41', '1', '2026-08-14T01:49:42', 'false'),
(573, 1, 'HTTP', '1', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:39:54', '1', '2026-08-14T01:49:42', 'false'),
(574, 2, 'TCP', '2', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:40:06', '1', '2026-08-14T01:49:42', 'false'),
(575, 3, 'WebSocket', '3', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:40:24', '1', '2026-08-14T01:49:42', 'false'),
(576, 10, 'MQTT', '10', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:40:37', '1', '2026-08-14T01:49:42', 'false'),
(577, 20, 'Database', '20', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:41:05', '1', '2026-08-14T01:49:42', 'false'),
(578, 21, 'Redis Stream', '21', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:41:18', '1', '2026-08-14T01:49:42', 'false'),
(579, 30, 'RocketMQ', '30', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:41:30', '1', '2026-08-14T01:49:42', 'false'),
(580, 31, 'RabbitMQ', '31', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:41:47', '1', '2026-08-14T01:49:42', 'false'),
(581, 32, 'Kafka', '32', 'iot_data_sink_type_enum', 0, 'default', '', '', '1', '2025-03-09T12:41:59', '1', '2026-08-14T01:49:42', 'false'),
(582, 1, '设备上下线变更', '1', 'iot_rule_scene_trigger_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:00:01', '"1"', '2026-08-14T01:49:42', 'false'),
(583, 2, '物模型属性上报', '2', 'iot_rule_scene_trigger_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:00:09', '"1"', '2026-08-14T01:49:42', 'false'),
(584, 1, '设备状态', 'state', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:24:58', '1', '2026-08-14T01:49:42', 'false'),
(585, 2, '设备属性', 'property', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:25:09', '1', '2026-08-14T01:49:42', 'false'),
(586, 3, '设备事件', 'event', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:25:23', '1', '2026-08-14T01:49:42', 'false'),
(587, 4, '设备服务', 'service', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:25:39', '1', '2026-08-14T01:49:42', 'false'),
(588, 5, '设备配置', 'config', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:25:51', '1', '2026-08-14T01:49:42', 'false'),
(589, 6, '设备 OTA', 'ota', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:26:17', '1', '2026-08-14T01:49:42', 'false'),
(590, 7, '设备注册', 'register', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:26:35', '1', '2026-08-14T01:49:42', 'false'),
(591, 8, '设备拓扑', 'topology', 'iot_device_message_type_enum', 0, 'primary', '', '', '1', '2025-03-20T15:26:46', '1', '2026-08-14T01:49:42', 'false'),
(592, 1, '设备属性设置', '1', 'iot_rule_scene_action_type_enum', 0, 'primary', '', '', '1', '2025-03-28T15:27:12', '"1"', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(593, 2, '设备服务调用', '2', 'iot_rule_scene_action_type_enum', 0, 'primary', '', '', '1', '2025-03-28T15:27:25', '"1"', '2026-08-14T01:49:42', 'false'),
(594, 100, '告警触发', '100', 'iot_rule_scene_action_type_enum', 0, 'primary', '', '', '1', '2025-03-28T15:27:35', '"1"', '2026-08-14T01:49:42', 'false'),
(596, 40, 'Vben5.0 Ant Design Schema 模版', '40', 'infra_codegen_front_type', 0, '', '', NULL, '1', '2025-04-23T21:47:47', '1', '2026-08-14T01:49:42', 'false'),
(597, 6, '支付宝余额', '6', 'brokerage_withdraw_type', 0, '', '', 'API 打款', '1', '2025-05-10T08:24:49', '1', '2026-08-14T01:49:42', 'false'),
(598, 3, 'WARN', '3', 'iot_alert_level', 0, 'warning', '', '', '1', '2025-06-27T20:32:22', '1', '2026-08-14T01:49:42', 'false'),
(599, 1, 'INFO', '1', 'iot_alert_level', 0, 'primary', '', '', '1', '2025-06-27T20:33:28', '1', '2026-08-14T01:49:42', 'false'),
(600, 5, 'ERROR', '5', 'iot_alert_level', 0, 'danger', '', '', '1', '2025-06-27T20:33:50', '1', '2026-08-14T01:49:42', 'false'),
(601, 1, '短信', '1', 'iot_alert_receive_type', 0, '', '', '', '1', '2025-06-27T22:49:30', '1', '2026-08-14T01:49:42', 'false'),
(602, 2, '邮箱', '2', 'iot_alert_receive_type', 0, '', '', '', '1', '2025-06-27T22:49:39', '1', '2026-08-14T01:49:42', 'false'),
(603, 3, '站内信', '3', 'iot_alert_receive_type', 0, '', '', '', '1', '2025-06-27T22:50:20', '1', '2026-08-14T01:49:42', 'false'),
(604, 1, '全部设备', '1', 'iot_ota_task_device_scope', 0, '', '', '', '1', '2025-07-02T09:43:09', '1', '2026-08-14T01:49:42', 'false'),
(605, 2, '指定设备', '2', 'iot_ota_task_device_scope', 0, '', '', '', '1', '2025-07-02T09:43:15', '1', '2026-08-14T01:49:42', 'false'),
(606, 10, '进行中', '10', 'iot_ota_task_status', 0, 'primary', '', '', '1', '2025-07-02T09:44:01', '"1"', '2026-08-14T01:49:42', 'false'),
(607, 20, '已结束', '20', 'iot_ota_task_status', 0, 'success', '', '', '1', '2025-07-02T09:44:14', '"1"', '2026-08-14T01:49:42', 'false'),
(608, 30, '已取消', '30', 'iot_ota_task_status', 0, 'danger', '', '', '1', '2025-07-02T09:44:36', '1', '2026-08-14T01:49:42', 'false'),
(609, 0, '待推送', '0', 'iot_ota_task_record_status', 0, '', '', '', '1', '2025-07-02T09:45:16', '1', '2026-08-14T01:49:42', 'false'),
(610, 10, '已推送', '10', 'iot_ota_task_record_status', 0, '', '', '', '1', '2025-07-02T09:45:25', '1', '2026-08-14T01:49:42', 'false'),
(611, 20, '升级中', '20', 'iot_ota_task_record_status', 0, 'primary', '', '', '1', '2025-07-02T09:45:37', '1', '2026-08-14T01:49:42', 'false'),
(612, 30, '升级成功', '30', 'iot_ota_task_record_status', 0, 'success', '', '', '1', '2025-07-02T09:45:47', '1', '2026-08-14T01:49:42', 'false'),
(613, 40, '升级失败', '40', 'iot_ota_task_record_status', 0, 'danger', '', '', '1', '2025-07-02T09:46:02', '1', '2026-08-14T01:49:42', 'false'),
(614, 50, '升级取消', '50', 'iot_ota_task_record_status', 0, 'warning', '', '', '1', '2025-07-02T09:46:09', '"1"', '2026-08-14T01:49:42', 'false'),
(615, 3, '设备事件上报', '3', 'iot_rule_scene_trigger_type_enum', 0, '', '', '', '1', '2025-07-06T10:28:29', '1', '2026-08-14T01:49:42', 'false'),
(616, 4, '设备服务调用', '4', 'iot_rule_scene_trigger_type_enum', 0, '', '', '', '1', '2025-07-06T10:28:35', '1', '2026-08-14T01:49:42', 'false'),
(617, 100, '定时触发', '100', 'iot_rule_scene_trigger_type_enum', 0, '', '', '', '1', '2025-07-06T10:28:48', '1', '2026-08-14T01:49:42', 'false'),
(618, 101, '告警恢复', '101', 'iot_rule_scene_action_type_enum', 0, '', '', '', '1', '2025-07-06T10:37:57', '1', '2026-08-14T01:49:42', 'false'),
(622, 41, 'Vben5.0 Ant Design 标准模版', '41', 'infra_codegen_front_type', 0, '', '', '', '1', '2025-09-04T23:26:07', '1', '2026-08-14T01:49:42', 'false'),
(623, 50, 'Vben5.0 Element Plus Schema 模版', '50', 'infra_codegen_front_type', 0, '', '', '', '1', '2025-09-04T23:26:38', '1', '2026-08-14T01:49:42', 'false'),
(624, 51, 'Vben5.0 Element Plus 标准模版', '51', 'infra_codegen_front_type', 0, '', '', '', '1', '2025-09-04T23:26:49', '1', '2026-08-14T01:49:42', 'false'),
(625, 1, 'ttt', 'tt', 'iot_ota_task_record_status', 0, 'success', '', NULL, '1', '2025-09-06T00:02:21', '1', '2026-08-14T01:49:42', 'false'),
(626, 40, '支付宝小程序', '40', 'system_social_type', 0, '', '', '', '1', '2023-11-04T13:05:38', '1', '2026-08-14T01:49:42', 'false'),
(627, 60, 'Admin Uniapp 移动端', '60', 'infra_codegen_front_type', 0, '', '', NULL, '1', '2025-12-16T19:25:51', '1', '2026-08-14T01:49:42', 'false'),
(628, 42, 'Vben5.0 Antdv Next Schema 模版', '42', 'infra_codegen_front_type', 0, '', '', '', '1', '2026-05-23T13:52:25', '1', '2026-08-14T01:49:42', 'false'),
(629, 43, 'Vben5.0 Antdv Next 标准模版', '43', 'infra_codegen_front_type', 0, '', '', '', '1', '2026-05-23T13:52:25', '1', '2026-08-14T01:49:42', 'false'),
(630, 1, 'UDP', 'udp', 'iot_protocol_type', 0, '', '', 'UDP 协议', '1', '2026-02-04T00:32:47', '1', '2026-08-14T01:49:42', 'false'),
(631, 2, 'WebSocket', 'websocket', 'iot_protocol_type', 0, '', '', 'WebSocket 协议', '1', '2026-02-04T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(632, 3, 'HTTP', 'http', 'iot_protocol_type', 0, '', '', 'HTTP 协议', '1', '2026-02-04T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(633, 4, 'MQTT', 'mqtt', 'iot_protocol_type', 0, 'success', '', 'MQTT 协议', '1', '2026-02-04T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(634, 5, 'EMQX', 'emqx', 'iot_protocol_type', 0, 'success', '', 'EMQX 协议', '1', '2026-02-04T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(635, 6, 'CoAP', 'coap', 'iot_protocol_type', 0, '', '', 'CoAP 协议', '1', '2026-02-04T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(636, 7, 'Modbus TCP Server', 'modbus_tcp_server', 'iot_protocol_type', 0, '', '', 'Modbus TCP Server 协议', '1', '2026-02-04T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(637, 0, 'JSON', 'json', 'iot_serialize_type', 0, 'success', '', 'JSON 格式', '1', '2026-02-04T00:33:19', '1', '2026-08-14T01:49:42', 'false'),
(638, 1, '二进制', 'binary', 'iot_serialize_type', 0, 'warning', '', '二进制格式', '1', '2026-02-04T00:33:19', '1', '2026-08-14T01:49:42', 'false'),
(639, 8, 'Modbus TCP Client', 'modbus_tcp_client', 'iot_protocol_type', 0, '', '', 'Modbus TCP Client 协议', '1', '2026-02-08T18:29:46', '1', '2026-08-14T01:49:42', 'false'),
(640, 2, '边缘采集', '2', 'iot_modbus_mode', 0, 'success', '', '设备主动上报数据，无需轮询', '1', '2025-06-12T22:56:06', '1', '2026-08-14T01:49:42', 'false'),
(641, 1, 'Modbus TCP', '1', 'iot_modbus_frame_format', 0, 'default', '', 'MBAP 头部格式', '1', '2025-06-12T22:56:06', '1', '2026-08-14T01:49:42', 'false'),
(642, 2, 'Modbus RTU', '2', 'iot_modbus_frame_format', 0, 'warning', '', 'CRC16 校验格式', '1', '2025-06-12T22:56:06', '1', '2026-08-14T01:49:42', 'false'),
(643, 1, '云端轮询', '1', 'iot_modbus_mode', 0, 'primary', '', '网关主动轮询读取设备寄存器', '1', '2025-06-12T22:56:06', '1', '2026-08-14T01:49:42', 'false'),
(1038, 0, '评论', '0', 'bpm_comment_type', 0, 'primary', '', '流程评论类型 - 评论', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1039, 1, '审批通过', '1', 'bpm_comment_type', 0, 'success', '', '流程评论类型 - 审批通过', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1040, 2, '不通过', '2', 'bpm_comment_type', 0, 'danger', '', '流程评论类型 - 不通过', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1041, 3, '已取消', '3', 'bpm_comment_type', 0, 'info', '', '流程评论类型 - 已取消', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1042, 4, '退回', '4', 'bpm_comment_type', 0, 'warning', '', '流程评论类型 - 退回', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1043, 5, '委派发起', '5', 'bpm_comment_type', 0, 'primary', '', '流程评论类型 - 委派发起', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1044, 6, '委派完成', '6', 'bpm_comment_type', 0, 'primary', '', '流程评论类型 - 委派完成', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1045, 7, '转派', '7', 'bpm_comment_type', 0, 'warning', '', '流程评论类型 - 转派', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1046, 8, '加签', '8', 'bpm_comment_type', 0, 'primary', '', '流程评论类型 - 加签', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1047, 9, '减签', '9', 'bpm_comment_type', 0, 'info', '', '流程评论类型 - 减签', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(1292, 15, '支付宝小程序支付', 'alipay_lite', 'pay_channel_code', 0, 'primary', '', '支付宝小程序支付', '1', '2026-08-18T00:00', '1', '2026-08-18T00:00', 'false'),
(1293, 1, '开启', '1', 'setting_tag_status', 0, '', '', '', '1', '2026-11-11T15:19:15', '1', '2026-11-11T15:19:15', 'false'),
(1294, 1, '禁用', '0', 'setting_tag_status', 0, '', '', '', '1', '2026-11-11T15:19:30', '1', '2026-11-11T15:19:30', 'false'),
(1295, 1, '报修', 'repair', 'bus_work_order_type', 0, 'primary', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1296, 2, '投诉', 'complaint', 'bus_work_order_type', 0, 'warning', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1297, 3, '建议', 'suggestion', 'bus_work_order_type', 0, 'success', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1298, 4, '巡检异常', 'inspection', 'bus_work_order_type', 0, 'danger', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1299, 1, '普通', 'normal', 'bus_work_order_priority', 0, 'info', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1300, 2, '紧急', 'urgent', 'bus_work_order_priority', 0, 'warning', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1301, 3, '严重', 'severe', 'bus_work_order_priority', 0, 'danger', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1302, 1, '已提交', '0', 'bus_work_order_status', 0, 'info', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1303, 2, '已派单', '1', 'bus_work_order_status', 0, 'primary', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1304, 3, '已接单', '2', 'bus_work_order_status', 0, 'primary', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1305, 4, '处理中', '3', 'bus_work_order_status', 0, 'warning', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1306, 5, '处理完成', '4', 'bus_work_order_status', 0, 'success', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1307, 6, '验收关闭', '5', 'bus_work_order_status', 0, 'success', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1308, 7, '已驳回', '6', 'bus_work_order_status', 0, 'danger', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1309, 8, '已取消', '7', 'bus_work_order_status', 0, 'info', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1310, 1, '提交', '1', 'bus_work_order_action', 0, 'info', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1311, 2, '派单', '2', 'bus_work_order_action', 0, 'primary', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1312, 3, '接单', '3', 'bus_work_order_action', 0, 'primary', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1313, 4, '开始处理', '4', 'bus_work_order_action', 0, 'warning', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1314, 5, '处理完成', '5', 'bus_work_order_action', 0, 'success', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1315, 6, '验收关闭', '6', 'bus_work_order_action', 0, 'success', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1316, 7, '评价', '7', 'bus_work_order_action', 0, 'success', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1317, 8, '退回', '8', 'bus_work_order_action', 0, 'danger', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1318, 9, '取消', '9', 'bus_work_order_action', 0, 'info', '', '', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(1319, 1, '未支付', '0', 'bus_bill_status', 0, 'warning', '', '', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false'),
(1320, 2, '已支付', '1', 'bus_bill_status', 0, 'success', '', '', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false'),
(1321, 3, '已作废', '2', 'bus_bill_status', 0, 'info', '', '', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false'),
(1322, 1, '含税', '1', 'bus_bill_tax_rule', 0, '', '', '', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false'),
(1323, 2, '不含税', '2', 'bus_bill_tax_rule', 0, '', '', '', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false'),
(1324, 1, '租赁合同', 'rental', 'bus_contract_type', 0, 'primary', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1325, 2, '正式合同', 'formal', 'bus_contract_type', 1, 'success', '', '', 'admin', '2026-11-14T03:43:40', '1', '2026-11-19T16:41:12', 'false'),
(1326, 3, '意向合同', 'intent', 'bus_contract_type', 1, 'info', '', '', 'admin', '2026-11-14T03:43:40', '1', '2026-11-19T16:41:07', 'false'),
(1327, 1, '草稿', 'draft', 'bus_contract_status', 0, 'info', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1328, 2, '审核中', 'auditing', 'bus_contract_status', 0, 'warning', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1329, 3, '已生效', 'effective', 'bus_contract_status', 0, 'success', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1330, 4, '已驳回', 'rejected', 'bus_contract_status', 0, 'danger', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1331, 5, '已作废', 'voided', 'bus_contract_status', 0, 'info', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1332, 6, '已到期', 'expired', 'bus_contract_status', 0, 'warning', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1333, 7, '已退租', 'terminated', 'bus_contract_status', 0, 'danger', '', '', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false'),
(1334, 4, '销售合同', 'sales', 'bus_contract_type', 0, 'warning', '', '', '1', '2026-11-19T16:41:55', '1', '2026-11-19T16:43:53', 'false');
INSERT INTO `system_dict_data` (`id`, `sort`, `label`, `value`, `dict_type`, `status`, `color_type`, `css_class`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(1335, 5, '物业合同', 'property', 'bus_contract_type', 0, 'danger', '', '', '1', '2026-11-19T16:42:40', '1', '2026-11-19T16:43:24', 'false');

-- ----------------------------
-- Table: system_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `system_dict_type`;
CREATE TABLE `system_dict_type` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '字典名称',
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '字典类型',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `deleted_time` datetime DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=283 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='字典类型表';

INSERT INTO `system_dict_type` (`id`, `name`, `type`, `status`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `deleted_time`) VALUES
(1, '用户性别', 'system_user_sex', 0, NULL, 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false', NULL),
(2, '参数类型', 'infra_config_type', 0, NULL, 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false', NULL),
(3, '通知类型', 'system_notice_type', 0, NULL, 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false', NULL),
(4, '操作类型', 'infra_operate_type', 0, NULL, 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false', NULL),
(5, '系统状态', 'common_status', 0, NULL, 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false', NULL),
(6, 'Boolean 是否类型', 'infra_boolean_string', 0, 'boolean 转是否', '', '2021-01-19T03:20:08', '', '2026-08-14T01:49:42', 'false', NULL),
(7, '登陆结果', 'system_login_result', 0, '登陆结果', '', '2021-01-18T06:17:11', '', '2026-08-14T01:49:42', 'false', NULL),
(8, '代码生成模板类型', 'infra_codegen_template_type', 0, NULL, '', '2021-02-05T07:08:06', '1', '2026-08-14T01:49:42', 'false', NULL),
(9, '定时任务状态', 'infra_job_status', 0, NULL, '', '2021-02-07T07:44:16', '', '2026-08-14T01:49:42', 'false', NULL),
(10, '定时任务日志状态', 'infra_job_log_status', 0, NULL, '', '2021-02-08T10:03:51', '', '2026-08-14T01:49:42', 'false', NULL),
(11, '用户类型', 'user_type', 0, NULL, '', '2021-02-26T00:15:51', '', '2026-08-14T01:49:42', 'false', NULL),
(12, 'API 异常数据的处理状态', 'infra_api_error_log_process_status', 0, NULL, '', '2021-02-26T07:07:01', '', '2026-08-14T01:49:42', 'false', NULL),
(13, '短信渠道编码', 'system_sms_channel_code', 0, NULL, '1', '2021-04-05T01:04:50', '1', '2026-08-14T01:49:42', 'false', NULL),
(14, '短信模板的类型', 'system_sms_template_type', 0, NULL, '1', '2021-04-05T21:50:43', '1', '2026-08-14T01:49:42', 'false', NULL),
(15, '短信发送状态', 'system_sms_send_status', 0, NULL, '1', '2021-04-11T20:18:03', '1', '2026-08-14T01:49:42', 'false', NULL),
(16, '短信接收状态', 'system_sms_receive_status', 0, NULL, '1', '2021-04-11T20:27:14', '1', '2026-08-14T01:49:42', 'false', NULL),
(17, '登陆日志的类型', 'system_login_type', 0, '登陆日志的类型', '1', '2021-10-06T00:50:46', '1', '2026-08-14T01:49:42', 'false', NULL),
(18, 'OA 请假类型', 'bpm_oa_leave_type', 0, NULL, '1', '2021-09-21T22:34:33', '1', '2026-08-14T01:49:42', 'false', NULL),
(19, '支付渠道编码类型', 'pay_channel_code', 0, '支付渠道的编码', '1', '2021-12-03T10:35:08', '1', '2026-08-14T01:49:42', 'false', NULL),
(20, '支付回调状态', 'pay_notify_status', 0, '支付回调状态（包括退款回调）', '1', '2021-12-03T10:53:29', '1', '2026-08-14T01:49:42', 'false', NULL),
(21, '支付订单状态', 'pay_order_status', 0, '支付订单状态', '1', '2021-12-03T11:17:50', '1', '2026-08-14T01:49:42', 'false', NULL),
(22, '退款订单状态', 'pay_refund_status', 0, '退款订单状态', '1', '2021-12-10T16:42:50', '1', '2026-08-14T01:49:42', 'false', NULL),
(23, '流程实例的状态', 'bpm_process_instance_status', 0, '流程实例的状态', '1', '2022-01-07T23:46:42', '1', '2026-08-14T01:49:42', 'false', NULL),
(24, '流程实例的结果', 'bpm_task_status', 0, '流程实例的结果', '1', '2022-01-07T23:48:10', '1', '2026-08-14T01:49:42', 'false', NULL),
(25, '流程的表单类型', 'bpm_model_form_type', 0, '流程的表单类型', '103', '2022-01-11T23:50:45', '103', '2026-08-14T01:49:42', 'false', NULL),
(26, '任务分配规则的类型', 'bpm_task_candidate_strategy', 0, 'BPM 任务的候选人的策略', '103', '2022-01-12T23:21:04', '103', '2026-08-14T01:49:42', 'false', NULL),
(27, '代码生成的场景枚举', 'infra_codegen_scene', 0, '代码生成的场景枚举', '1', '2022-02-02T13:14:45', '1', '2026-08-14T01:49:42', 'false', NULL),
(28, '角色类型', 'system_role_type', 0, '角色类型', '1', '2022-02-16T13:01:46', '1', '2026-08-14T01:49:42', 'false', NULL),
(29, '文件存储器', 'infra_file_storage', 0, '文件存储器', '1', '2022-03-15T00:24:38', '1', '2026-08-14T01:49:42', 'false', NULL),
(30, 'OAuth 2.0 授权类型', 'system_oauth2_grant_type', 0, 'OAuth 2.0 授权类型（模式）', '1', '2022-05-12T00:20:52', '1', '2026-08-14T01:49:42', 'false', NULL),
(31, '商品 SPU 状态', 'product_spu_status', 0, '商品 SPU 状态', '1', '2022-10-24T21:19:04', '1', '2026-08-14T01:49:42', 'false', NULL),
(32, '优惠类型', 'promotion_discount_type', 0, '优惠类型', '1', '2022-11-01T12:46:06', '1', '2026-08-14T01:49:42', 'false', NULL),
(33, '优惠劵模板的有限期类型', 'promotion_coupon_template_validity_type', 0, '优惠劵模板的有限期类型', '1', '2022-11-02T00:06:20', '1', '2026-08-14T01:49:42', 'false', NULL),
(34, '营销的商品范围', 'promotion_product_scope', 0, '营销的商品范围', '1', '2022-11-02T00:28:01', '1', '2026-08-14T01:49:42', 'false', NULL),
(35, '优惠劵的状态', 'promotion_coupon_status', 0, '优惠劵的状态', '1', '2022-11-04T00:14:49', '1', '2026-08-14T01:49:42', 'false', NULL),
(36, '优惠劵的领取方式', 'promotion_coupon_take_type', 0, '优惠劵的领取方式', '1', '2022-11-04T19:12:27', '1', '2026-08-14T01:49:42', 'false', NULL),
(37, '促销活动的状态', 'promotion_activity_status', 0, '促销活动的状态', '1', '2022-11-04T22:54:23', '1', '2026-08-14T01:49:42', 'false', NULL),
(38, '营销的条件类型', 'promotion_condition_type', 0, '营销的条件类型', '1', '2022-11-04T22:59:23', '1', '2026-08-14T01:49:42', 'false', NULL),
(39, '交易售后状态', 'trade_after_sale_status', 0, '交易售后状态', '1', '2022-11-19T20:52:56', '1', '2026-08-14T01:49:42', 'false', NULL),
(40, '交易售后的类型', 'trade_after_sale_type', 0, '交易售后的类型', '1', '2022-11-19T21:04:09', '1', '2026-08-14T01:49:42', 'false', NULL),
(41, '交易售后的方式', 'trade_after_sale_way', 0, '交易售后的方式', '1', '2022-11-19T21:39:04', '1', '2026-08-14T01:49:42', 'false', NULL),
(42, '终端', 'terminal', 0, '终端', '1', '2022-12-10T10:50:50', '1', '2026-08-14T01:49:42', 'false', NULL),
(43, '交易订单的类型', 'trade_order_type', 0, '交易订单的类型', '1', '2022-12-10T16:33:54', '1', '2026-08-14T01:49:42', 'false', NULL),
(44, '交易订单的状态', 'trade_order_status', 0, '交易订单的状态', '1', '2022-12-10T16:48:44', '1', '2026-08-14T01:49:42', 'false', NULL),
(45, '交易订单项的售后状态', 'trade_order_item_after_sale_status', 0, '交易订单项的售后状态', '1', '2022-12-10T20:58:08', '1', '2026-08-14T01:49:42', 'false', NULL),
(48, '邮件发送状态', 'system_mail_send_status', 0, '邮件发送状态', '1', '2023-01-26T09:53:13', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(49, '站内信模版的类型', 'system_notify_template_type', 0, '站内信模版的类型', '1', '2023-01-28T10:35:10', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(50, '代码生成的前端类型', 'infra_codegen_front_type', 0, '', '1', '2023-04-12T23:57:52', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(51, '快递计费方式', 'trade_delivery_express_charge_mode', 0, '用于商城交易模块配送管理', '1', '2023-05-21T22:45:03', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(52, '积分业务类型', 'member_point_biz_type', 0, '', '1', '2023-06-10T12:15', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(53, '支付通知类型', 'pay_notify_type', 0, NULL, '1', '2023-07-20T12:23:03', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(54, '会员经验业务类型', 'member_experience_biz_type', 0, NULL, '', '2023-08-22T12:41:01', '', '2026-08-14T01:49:42', 'false', NULL),
(55, '交易配送类型', 'trade_delivery_type', 0, '', '1', '2023-08-23T00:03:14', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(56, '分佣模式', 'brokerage_enabled_condition', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(57, '分销关系绑定模式', 'brokerage_bind_mode', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(58, '佣金提现类型', 'brokerage_withdraw_type', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(59, '佣金记录业务类型', 'brokerage_record_biz_type', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(60, '佣金记录状态', 'brokerage_record_status', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(61, '佣金提现状态', 'brokerage_withdraw_status', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(62, '佣金提现银行', 'brokerage_bank_name', 0, NULL, '', '2023-09-28T02:46:05', '', '2026-08-14T01:49:42', 'false', NULL),
(63, '砍价记录的状态', 'promotion_bargain_record_status', 0, '', '1', '2023-10-05T10:41:08', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(64, '拼团记录的状态', 'promotion_combination_record_status', 0, '', '1', '2023-10-08T07:24:25', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(65, '回款-回款方式', 'crm_receivable_return_type', 0, '回款-回款方式', '1', '2023-10-18T21:54:10', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(66, 'CRM 客户行业', 'crm_customer_industry', 0, 'CRM 客户所属行业', '1', '2023-10-28T22:57:07', '1', '2026-08-14T01:49:42', 'false', NULL),
(67, '客户等级', 'crm_customer_level', 0, 'CRM 客户等级', '1', '2023-10-28T22:59:12', '1', '2026-08-14T01:49:42', 'false', NULL),
(68, '客户来源', 'crm_customer_source', 0, 'CRM 客户来源', '1', '2023-10-28T23:00:34', '1', '2026-08-14T01:49:42', 'false', NULL),
(69, 'Banner 位置', 'promotion_banner_position', 0, '', '1', '2023-10-08T07:24:25', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(70, '社交类型', 'system_social_type', 0, '', '1', '2023-11-04T13:03:54', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(71, '产品状态', 'crm_product_status', 0, '', '1', '2023-10-30T21:47:59', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(72, 'CRM 数据权限的级别', 'crm_permission_level', 0, '', '1', '2023-11-30T09:51:59', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(73, 'CRM 审批状态', 'crm_audit_status', 0, '', '1', '2023-11-30T18:56:23', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(74, 'CRM 产品单位', 'crm_product_unit', 0, '', '1', '2023-12-05T23:01:51', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(75, 'CRM 跟进方式', 'crm_follow_up_type', 0, '', '1', '2024-01-15T20:48:05', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(76, '转账订单状态', 'pay_transfer_status', 0, '', '1', '2023-10-28T16:18:32', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(79, 'BPM 监听器类型', 'bpm_process_listener_type', 0, '', '1', '2024-03-23T12:52:24', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(80, 'BPM 监听器值类型', 'bpm_process_listener_value_type', 0, '', '1', '2024-03-23T13:00:31', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(81, '时间间隔', 'date_interval', 0, '', '1', '2024-03-29T22:50:09', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(82, 'CRM 商机结束状态类型', 'crm_business_end_status_type', 0, '', '1', '2024-04-13T23:23', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(92, 'BPM 流程模型类型', 'bpm_model_type', 0, '', '1', '2024-08-26T15:21:43', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(94, 'IoT 产品设备类型', 'iot_product_device_type', 0, '', '1', '2024-08-10T11:54:30', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(95, 'IoT 产品状态', 'iot_product_status', 0, '', '1', '2024-08-10T12:06:09', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(96, 'IoT 联网方式', 'iot_net_type', 0, '', '1', '2024-09-06T22:04:13', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(97, 'IoT 设备状态', 'iot_device_state', 0, '', '1', '2024-09-21T08:12:55', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(98, 'IoT 物模型功能类型', 'iot_thing_model_type', 0, '', '1', '2024-09-29T20:02:36', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(100, 'IoT 物模型单位', 'iot_thing_model_unit', 0, '', '1', '2024-12-25T17:36:46', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(101, 'IoT 数据流转目的的类型枚举', 'iot_data_sink_type_enum', 0, '', '1', '2025-03-09T12:39:36', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(102, 'IoT 场景流转的触发类型枚举', 'iot_rule_scene_trigger_type_enum', 0, '', '1', '2025-03-20T14:59:44', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(103, 'IoT 设备消息类型枚举', 'iot_device_message_type_enum', 0, '', '1', '2025-03-20T15:01:15', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(104, 'IoT 规则场景的触发类型枚举', 'iot_rule_scene_action_type_enum', 0, '', '1', '2025-03-28T15:26:54', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(106, 'IoT 告警级别', 'iot_alert_level', 0, '', '1', '2025-06-27T20:30:57', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(107, 'IoT 告警', 'iot_alert_receive_type', 0, '', '1', '2025-06-27T22:49:19', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(108, 'IoT 固件设备范围', 'iot_ota_task_device_scope', 0, '', '1', '2025-07-02T09:42:49', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(109, 'IoT 固件升级任务状态', 'iot_ota_task_status', 0, '', '1', '2025-07-02T09:43:43', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(110, 'IoT 固件升级记录状态', 'iot_ota_task_record_status', 0, '', '1', '2025-07-02T09:45:02', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(112, 'IoT 协议类型', 'iot_protocol_type', 0, 'IoT 设备接入协议类型', '1', '2026-02-04T00:31:33', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(113, 'IoT 序列化类型', 'iot_serialize_type', 0, 'IoT 设备消息序列化类型', '1', '2026-02-04T00:33:16', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(114, 'IoT Modbus 工作模式', 'iot_modbus_mode', 0, 'Modbus 设备数据采集模式', '1', '2025-06-12T22:55:46', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(115, 'IoT Modbus 帧格式', 'iot_modbus_frame_format', 0, 'Modbus 数据帧协议格式', '1', '2025-06-12T22:55:46', '1', '2026-08-14T01:49:42', 'false', '1970-01-01T00:00'),
(213, '流程评论类型', 'bpm_comment_type', 0, 'Flowable 评论类型', '1', '2026-07-02T01:29:09', '1', '2026-08-14T01:49:42', 'false', NULL),
(274, '企业设置标签状态', 'setting_tag_status', 0, '企业设置标签状态,1启用，0禁用', '1', '2026-11-11T15:19', '1', '2026-11-11T15:19', 'false', '1970-01-01T00:00');
INSERT INTO `system_dict_type` (`id`, `name`, `type`, `status`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `deleted_time`) VALUES
(275, '工单类型', 'bus_work_order_type', 0, '报事报修工单类型', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false', NULL),
(276, '工单优先级', 'bus_work_order_priority', 0, '报事报修工单优先级', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false', NULL),
(277, '工单状态', 'bus_work_order_status', 0, '报事报修工单状态', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false', NULL),
(278, '工单操作动作', 'bus_work_order_action', 0, '报事报修工单流转动作', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false', NULL),
(279, '账单状态', 'bus_bill_status', 0, '账单状态：0未支付 1已支付 2已作废', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false', NULL),
(280, '账单计税规则', 'bus_bill_tax_rule', 0, '账单计税规则：1含税 2不含税', '', '2026-11-13T02:20:43', '', '2026-11-13T02:20:43', 'false', NULL),
(281, '合同类型', 'bus_contract_type', 0, '合同类型', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false', NULL),
(282, '合同状态', 'bus_contract_status', 0, '合同状态', 'admin', '2026-11-14T03:43:40', 'admin', '2026-11-14T03:43:40', 'false', NULL);

-- ----------------------------
-- Table: system_login_log
-- ----------------------------
DROP TABLE IF EXISTS `system_login_log`;
CREATE TABLE `system_login_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `log_type` bigint NOT NULL COMMENT '日志类型',
  `trace_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '链路追踪编号',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户编号',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '用户类型',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户账号',
  `result` tinyint NOT NULL COMMENT '登陆结果',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户 IP',
  `user_agent` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '浏览器 UA',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_username` (`username`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统访问记录';

-- ----------------------------
-- Table: system_mail_account
-- ----------------------------
DROP TABLE IF EXISTS `system_mail_account`;
CREATE TABLE `system_mail_account` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `mail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮箱',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'SMTP 服务器域名',
  `port` int NOT NULL COMMENT 'SMTP 服务器端口',
  `ssl_enable` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否开启 SSL',
  `starttls_enable` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否开启 STARTTLS',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='邮箱账号表';

-- ----------------------------
-- Table: system_mail_log
-- ----------------------------
DROP TABLE IF EXISTS `system_mail_log`;
CREATE TABLE `system_mail_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` tinyint DEFAULT NULL COMMENT '用户类型',
  `to_mails` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '接收邮箱地址',
  `cc_mails` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '抄送邮箱地址',
  `bcc_mails` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密送邮箱地址',
  `account_id` bigint NOT NULL COMMENT '邮箱账号编号',
  `from_mail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '发送邮箱地址',
  `template_id` bigint NOT NULL COMMENT '模板编号',
  `template_code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板编码',
  `template_nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '模版发送人名称',
  `template_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮件标题',
  `template_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮件内容',
  `template_params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮件参数',
  `send_status` tinyint NOT NULL DEFAULT '0' COMMENT '发送状态',
  `send_time` datetime DEFAULT NULL COMMENT '发送时间',
  `send_message_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发送返回的消息 ID',
  `send_exception` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发送异常',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='邮件日志表';

-- ----------------------------
-- Table: system_mail_template
-- ----------------------------
DROP TABLE IF EXISTS `system_mail_template`;
CREATE TABLE `system_mail_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板名称',
  `code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板编码',
  `account_id` bigint NOT NULL COMMENT '发送的邮箱账号编号',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发送人名称',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板标题',
  `content` varchar(10240) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板内容',
  `params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参数数组',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='邮件模版表';

-- ----------------------------
-- Table: system_menu
-- ----------------------------
DROP TABLE IF EXISTS `system_menu`;
CREATE TABLE `system_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单名称',
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '权限标识',
  `type` tinyint NOT NULL COMMENT '菜单类型',
  `sort` int NOT NULL DEFAULT '0' COMMENT '显示顺序',
  `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父菜单ID',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '路由地址',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '#' COMMENT '菜单图标',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '组件路径',
  `component_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '组件名',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '菜单状态',
  `visible` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否可见',
  `keep_alive` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否缓存',
  `always_show` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否总是显示',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2071 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单权限表';

INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(1, '系统管理', '', 1, 600, 0, '/system', 'ep:tools', NULL, NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-11-10T15:07:24', 'false'),
(2, '基础设施', '', 1, 20, 1, 'infra', 'ep:monitor', NULL, NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-09-14T09:26:24', 'false'),
(3, '提交申请', '', 1, 40, 148, 'oa', 'fa:road', NULL, NULL, 0, 'true', 'true', 'true', 'admin', '2021-09-20T16:26:19', '1', '2026-11-13T15:00:38', 'false'),
(4, '用户管理', 'system:user:list', 2, 1, 1, 'user', 'ep:avatar', 'system/user/index', 'SystemUser', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(5, '角色管理', '', 2, 2, 1, 'role', 'ep:user', 'system/role/index', 'SystemRole', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(6, '菜单管理', '', 2, 3, 1, 'menu', 'ep:menu', 'system/menu/index', 'SystemMenu', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(7, '部门管理', '', 2, 4, 1, 'dept', 'fa:address-card', 'system/dept/index', 'SystemDept', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(8, '岗位管理', '', 2, 5, 1, 'post', 'fa:address-book-o', 'system/post/index', 'SystemPost', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(9, '字典管理', '', 2, 6, 1, 'dict', 'ep:collection', 'system/dict/index', 'SystemDictType', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(10, '配置管理', '', 2, 8, 2, 'config', 'fa:connectdevelop', 'infra/config/index', 'InfraConfig', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(11, '通知公告', '', 2, 4, 772, 'notice', 'ep:takeaway-box', 'system/notice/index', 'SystemNotice', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(12, '审计日志', '', 1, 9, 1, 'log', 'ep:document-copy', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(13, '令牌管理', '', 2, 2, 201, 'token', 'fa:key', 'system/oauth2/token/index', 'SystemTokenClient', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(14, '定时任务', '', 2, 7, 2, 'job', 'fa-solid:tasks', 'infra/job/index', 'InfraJob', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(15, 'MySQL 监控', '', 2, 1, 773, 'druid', 'fa-solid:box', 'infra/druid/index', 'InfraDruid', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(16, 'Java 监控', '', 2, 3, 773, 'admin-server', 'ep:coffee-cup', 'infra/server/index', 'InfraAdminServer', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(17, 'Redis 监控', '', 2, 2, 773, 'redis', 'fa:reddit-square', 'infra/redis/index', 'InfraRedis', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(18, '表单构建', 'infra:build:list', 2, 2, 2, 'build', 'fa:wpforms', 'infra/build/index', 'InfraBuild', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(19, '代码生成', 'infra:codegen:query', 2, 1, 2, 'codegen', 'ep:document-copy', 'infra/codegen/index', 'InfraCodegen', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(20, 'API 接口', 'infra:swagger:list', 2, 3, 2, 'swagger', 'fa:fighter-jet', 'infra/swagger/index', 'InfraSwagger', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(21, '操作日志', '', 2, 1, 12, 'operate-log', 'ep:position', 'system/operatelog/index', 'SystemOperateLog', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(22, '登录日志', '', 2, 2, 12, 'login-log', 'ep:promotion', 'system/loginlog/index', 'SystemLoginLog', 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(23, '用户查询', 'system:user:query', 3, 1, 4, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(24, '用户新增', 'system:user:create', 3, 2, 4, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(25, '用户修改', 'system:user:update', 3, 3, 4, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(26, '用户删除', 'system:user:delete', 3, 4, 4, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(27, '用户导出', 'system:user:export', 3, 5, 4, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(28, '用户导入', 'system:user:import', 3, 6, 4, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(29, '重置密码', 'system:user:update-password', 3, 7, 4, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(30, '角色查询', 'system:role:query', 3, 1, 5, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(31, '角色新增', 'system:role:create', 3, 2, 5, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(32, '角色修改', 'system:role:update', 3, 3, 5, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(33, '角色删除', 'system:role:delete', 3, 4, 5, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(34, '角色导出', 'system:role:export', 3, 5, 5, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(35, '菜单查询', 'system:menu:query', 3, 1, 6, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(36, '菜单新增', 'system:menu:create', 3, 2, 6, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(37, '菜单修改', 'system:menu:update', 3, 3, 6, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(38, '菜单删除', 'system:menu:delete', 3, 4, 6, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(39, '部门查询', 'system:dept:query', 3, 1, 7, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(40, '部门新增', 'system:dept:create', 3, 2, 7, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(41, '部门修改', 'system:dept:update', 3, 3, 7, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(42, '部门删除', 'system:dept:delete', 3, 4, 7, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(43, '岗位查询', 'system:post:query', 3, 1, 8, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(44, '岗位新增', 'system:post:create', 3, 2, 8, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(45, '岗位修改', 'system:post:update', 3, 3, 8, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(46, '岗位删除', 'system:post:delete', 3, 4, 8, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(47, '岗位导出', 'system:post:export', 3, 5, 8, '', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(48, '字典查询', 'system:dict:query', 3, 1, 9, '#', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(49, '字典新增', 'system:dict:create', 3, 2, 9, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(50, '字典修改', 'system:dict:update', 3, 3, 9, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(51, '字典删除', 'system:dict:delete', 3, 4, 9, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(52, '字典导出', 'system:dict:export', 3, 5, 9, '#', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(53, '配置查询', 'infra:config:query', 3, 1, 10, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(54, '配置新增', 'infra:config:create', 3, 2, 10, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(55, '配置修改', 'infra:config:update', 3, 3, 10, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(56, '配置删除', 'infra:config:delete', 3, 4, 10, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(57, '配置导出', 'infra:config:export', 3, 5, 10, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(58, '公告查询', 'system:notice:query', 3, 1, 11, '#', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(59, '公告新增', 'system:notice:create', 3, 2, 11, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(60, '公告修改', 'system:notice:update', 3, 3, 11, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(61, '公告删除', 'system:notice:delete', 3, 4, 11, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(62, '操作查询', 'system:operate-log:query', 3, 1, 21, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(63, '日志导出', 'system:operate-log:export', 3, 2, 21, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(64, '登录查询', 'system:login-log:query', 3, 1, 22, '#', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(65, '日志导出', 'system:login-log:export', 3, 3, 22, '#', '#', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(66, '令牌列表', 'system:oauth2-token:page', 3, 1, 13, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(67, '令牌删除', 'system:oauth2-token:delete', 3, 2, 13, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(68, '任务新增', 'infra:job:create', 3, 2, 14, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(69, '任务修改', 'infra:job:update', 3, 3, 14, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(70, '任务删除', 'infra:job:delete', 3, 4, 14, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(71, '状态修改', 'infra:job:update', 3, 5, 14, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(72, '任务导出', 'infra:job:export', 3, 7, 14, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '', '2026-08-14T01:49:42', 'false'),
(73, '生成修改', 'infra:codegen:update', 3, 2, 19, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(74, '生成删除', 'infra:codegen:delete', 3, 3, 19, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(75, '导入代码', 'infra:codegen:create', 3, 2, 19, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(76, '预览代码', 'infra:codegen:preview', 3, 4, 19, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(77, '生成代码', 'infra:codegen:download', 3, 5, 19, '', '', '', NULL, 0, 'true', 'true', 'true', 'admin', '2021-01-05T17:03:48', '1', '2026-08-14T01:49:42', 'false'),
(78, '设置角色菜单权限', 'system:permission:assign-role-menu', 3, 6, 5, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-01-06T17:53:44', '', '2026-08-14T01:49:42', 'false'),
(79, '设置角色数据权限', 'system:permission:assign-role-data-scope', 3, 7, 5, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-01-06T17:56:31', '', '2026-08-14T01:49:42', 'false'),
(80, '设置用户角色', 'system:permission:assign-user-role', 3, 8, 5, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-01-07T10:23:28', '', '2026-08-14T01:49:42', 'false'),
(81, '获得 Redis 监控信息', 'infra:redis:get-monitor-info', 3, 1, 17, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-01-26T01:02:31', '', '2026-08-14T01:49:42', 'false'),
(82, '获得 Redis Key 列表', 'infra:redis:get-key-list', 3, 2, 17, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-01-26T01:02:52', '', '2026-08-14T01:49:42', 'false'),
(83, '代码生成案例', '', 1, 1, 2, 'demo', 'ep:aim', 'infra/testDemo/index', NULL, 0, 'true', 'true', 'true', '', '2021-02-06T12:42:49', '1', '2026-08-14T01:49:42', 'false'),
(84, '任务触发', 'infra:job:trigger', 3, 8, 14, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-02-07T13:03:10', '', '2026-08-14T01:49:42', 'false'),
(85, '链路追踪', '', 2, 4, 773, 'skywalking', 'fa:eye', 'infra/skywalking/index', 'InfraSkyWalking', 0, 'true', 'true', 'true', '', '2021-02-08T20:41:31', '1', '2026-08-14T01:49:42', 'false'),
(86, '访问日志', '', 2, 1, 88, 'api-access-log', 'ep:place', 'infra/apiAccessLog/index', 'InfraApiAccessLog', 0, 'true', 'true', 'true', '', '2021-02-26T01:32:59', '1', '2026-08-14T01:49:42', 'false'),
(87, '日志导出', 'infra:api-access-log:export', 3, 2, 86, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-02-26T01:32:59', '1', '2026-08-14T01:49:42', 'false'),
(88, 'API 日志', '', 2, 4, 2, 'log', 'fa:tasks', NULL, NULL, 0, 'true', 'true', 'true', '', '2021-02-26T02:18:24', '1', '2026-08-14T01:49:42', 'false'),
(89, '错误日志', 'infra:api-error-log:query', 2, 2, 88, 'api-error-log', 'ep:warning-filled', 'infra/apiErrorLog/index', 'InfraApiErrorLog', 0, 'true', 'true', 'true', '', '2021-02-26T07:53:20', '1', '2026-08-14T01:49:42', 'false'),
(90, '日志处理', 'infra:api-error-log:update-status', 3, 2, 89, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-02-26T07:53:20', '1', '2026-08-14T01:49:42', 'false'),
(91, '日志导出', 'infra:api-error-log:export', 3, 3, 89, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-02-26T07:53:20', '1', '2026-08-14T01:49:42', 'false'),
(92, '任务查询', 'infra:job:query', 3, 1, 14, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2021-03-10T01:26:19', '1', '2026-08-14T01:49:42', 'false'),
(93, '日志查询', 'infra:api-access-log:query', 3, 1, 86, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2021-03-10T01:28:04', '1', '2026-08-14T01:49:42', 'false'),
(94, '日志查询', 'infra:api-error-log:query', 3, 1, 89, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2021-03-10T01:29:09', '1', '2026-08-14T01:49:42', 'false'),
(95, '文件列表', '', 2, 5, 193, 'file', 'ep:upload-filled', 'infra/file/index', 'InfraFile', 0, 'true', 'true', 'true', '', '2021-03-12T20:16:20', '1', '2026-08-14T01:49:42', 'false'),
(96, '文件查询', 'infra:file:query', 3, 1, 95, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-03-12T20:16:20', '', '2026-08-14T01:49:42', 'false'),
(97, '文件删除', 'infra:file:delete', 3, 4, 95, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-03-12T20:16:20', '', '2026-08-14T01:49:42', 'false'),
(98, '短信管理', '', 1, 1, 772, 'sms', 'ep:message', NULL, NULL, 0, 'true', 'true', 'true', '1', '2021-04-05T01:10:16', '1', '2026-08-14T01:49:42', 'false'),
(99, '短信渠道', '', 2, 0, 98, 'sms-channel', 'fa:stack-exchange', 'system/sms/channel/index', 'SystemSmsChannel', 0, 'true', 'true', 'true', '', '2021-04-01T11:07:15', '1', '2026-08-14T01:49:42', 'false'),
(100, '短信渠道查询', 'system:sms-channel:query', 3, 1, 99, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T11:07:15', '', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(101, '短信渠道创建', 'system:sms-channel:create', 3, 2, 99, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T11:07:15', '', '2026-08-14T01:49:42', 'false'),
(102, '短信渠道更新', 'system:sms-channel:update', 3, 3, 99, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T11:07:15', '', '2026-08-14T01:49:42', 'false'),
(103, '短信渠道删除', 'system:sms-channel:delete', 3, 4, 99, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T11:07:15', '', '2026-08-14T01:49:42', 'false'),
(104, '短信模板', '', 2, 1, 98, 'sms-template', 'ep:connection', 'system/sms/template/index', 'SystemSmsTemplate', 0, 'true', 'true', 'true', '', '2021-04-01T17:35:17', '1', '2026-08-14T01:49:42', 'false'),
(105, '短信模板查询', 'system:sms-template:query', 3, 1, 104, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T17:35:17', '', '2026-08-14T01:49:42', 'false'),
(106, '短信模板创建', 'system:sms-template:create', 3, 2, 104, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T17:35:17', '', '2026-08-14T01:49:42', 'false'),
(107, '短信模板更新', 'system:sms-template:update', 3, 3, 104, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T17:35:17', '', '2026-08-14T01:49:42', 'false'),
(108, '短信模板删除', 'system:sms-template:delete', 3, 4, 104, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T17:35:17', '', '2026-08-14T01:49:42', 'false'),
(109, '短信模板导出', 'system:sms-template:export', 3, 5, 104, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-01T17:35:17', '', '2026-08-14T01:49:42', 'false'),
(110, '发送测试短信', 'system:sms-template:send-sms', 3, 6, 104, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2021-04-11T00:26:40', '1', '2026-08-14T01:49:42', 'false'),
(111, '短信日志', '', 2, 2, 98, 'sms-log', 'fa:edit', 'system/sms/log/index', 'SystemSmsLog', 0, 'true', 'true', 'true', '', '2021-04-11T08:37:05', '1', '2026-08-14T01:49:42', 'false'),
(112, '短信日志查询', 'system:sms-log:query', 3, 1, 111, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-11T08:37:05', '', '2026-08-14T01:49:42', 'false'),
(113, '短信日志导出', 'system:sms-log:export', 3, 5, 111, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-04-11T08:37:05', '', '2026-08-14T01:49:42', 'false'),
(114, '支付管理', '', 1, 30, 1, 'pay', 'ep:money', NULL, NULL, 0, 'true', 'true', 'true', '1', '2021-12-25T16:43:41', '1', '2026-09-14T09:27:02', 'false'),
(115, '请假查询', '', 2, 0, 3, 'leave', 'fa:leanpub', 'bpm/oa/leave/index', 'BpmOALeave', 0, 'true', 'true', 'true', '', '2021-09-20T08:51:03', '1', '2026-08-14T01:49:42', 'false'),
(116, '请假申请查询', 'bpm:oa-leave:query', 3, 1, 115, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-09-20T08:51:03', '1', '2026-08-14T01:49:42', 'false'),
(117, '请假申请创建', 'bpm:oa-leave:create', 3, 2, 115, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-09-20T08:51:03', '1', '2026-08-14T01:49:42', 'false'),
(118, '应用信息', '', 2, 1, 114, 'app', 'fa:apple', 'pay/app/index', 'PayApp', 0, 'true', 'true', 'true', '', '2021-11-10T01:13:30', '1', '2026-08-14T01:49:42', 'false'),
(119, '支付应用信息查询', 'pay:app:query', 3, 1, 118, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:31', '', '2026-08-14T01:49:42', 'false'),
(120, '支付应用信息创建', 'pay:app:create', 3, 2, 118, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:31', '', '2026-08-14T01:49:42', 'false'),
(121, '支付应用信息更新', 'pay:app:update', 3, 3, 118, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:31', '', '2026-08-14T01:49:42', 'false'),
(122, '支付应用信息删除', 'pay:app:delete', 3, 4, 118, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:31', '', '2026-08-14T01:49:42', 'false'),
(123, '秘钥解析', 'pay:channel:parsing', 3, 6, 121, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2021-11-08T15:15:47', '1', '2026-08-14T01:49:42', 'false'),
(124, '支付商户信息查询', 'pay:merchant:query', 3, 1, 123, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:41', '', '2026-08-14T01:49:42', 'false'),
(125, '支付商户信息创建', 'pay:merchant:create', 3, 2, 123, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:41', '', '2026-08-14T01:49:42', 'false'),
(126, '支付商户信息更新', 'pay:merchant:update', 3, 3, 123, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:41', '', '2026-08-14T01:49:42', 'false'),
(127, '支付商户信息删除', 'pay:merchant:delete', 3, 4, 123, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:41', '', '2026-08-14T01:49:42', 'false'),
(128, '支付商户信息导出', 'pay:merchant:export', 3, 5, 123, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-11-10T01:13:41', '', '2026-08-14T01:49:42', 'false'),
(129, '租户列表', '', 2, 0, 181, 'list', 'ep:house', 'system/tenant/index', 'SystemTenant', 0, 'true', 'true', 'true', '', '2021-12-14T12:31:43', '1', '2026-08-14T01:49:42', 'false'),
(130, '租户查询', 'system:tenant:query', 3, 1, 129, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-14T12:31:44', '', '2026-08-14T01:49:42', 'false'),
(131, '租户创建', 'system:tenant:create', 3, 2, 129, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-14T12:31:44', '', '2026-08-14T01:49:42', 'false'),
(132, '租户更新', 'system:tenant:update', 3, 3, 129, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-14T12:31:44', '', '2026-08-14T01:49:42', 'false'),
(133, '租户删除', 'system:tenant:delete', 3, 4, 129, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-14T12:31:44', '', '2026-08-14T01:49:42', 'false'),
(134, '租户导出', 'system:tenant:export', 3, 5, 129, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-14T12:31:44', '', '2026-08-14T01:49:42', 'false'),
(135, '秘钥解析', '', 3, 6, 121, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2021-11-08T15:15:47', '1', '2026-08-14T01:49:42', 'false'),
(136, '退款订单', '', 2, 3, 114, 'refund', 'fa:registered', 'pay/refund/index', 'PayRefund', 0, 'true', 'true', 'true', '', '2021-12-25T08:29:07', '1', '2026-08-14T01:49:42', 'false'),
(137, '退款订单查询', 'pay:refund:query', 3, 1, 136, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-25T08:29:07', '', '2026-08-14T01:49:42', 'false'),
(141, '退款订单导出', 'pay:refund:export', 3, 5, 136, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-25T08:29:07', '', '2026-08-14T01:49:42', 'false'),
(142, '支付订单', '', 2, 2, 114, 'order', 'fa:cc-paypal', 'pay/order/index', 'PayOrder', 0, 'true', 'true', 'true', '', '2021-12-25T08:49:43', '1', '2026-08-14T01:49:42', 'false'),
(143, '支付订单查询', 'pay:order:query', 3, 1, 142, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-25T08:49:43', '', '2026-08-14T01:49:42', 'false'),
(147, '支付订单导出', 'pay:order:export', 3, 5, 142, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-25T08:49:43', '', '2026-08-14T01:49:42', 'false'),
(148, '工作流程', '', 1, 100, 0, '/bpm', 'fa:medium', NULL, NULL, 0, 'true', 'true', 'true', '1', '2021-12-30T20:26:36', '1', '2026-11-12T11:12:32', 'false'),
(149, '流程管理', '', 1, 10, 148, 'manager', 'fa:dedent', NULL, NULL, 0, 'true', 'true', 'true', '1', '2021-12-30T20:28:30', '1', '2026-08-14T01:49:42', 'false'),
(150, '流程表单', '', 2, 2, 149, 'form', 'fa:hdd-o', 'bpm/form/index', 'BpmForm', 0, 'true', 'true', 'true', '', '2021-12-30T12:38:22', '1', '2026-08-14T01:49:42', 'false'),
(151, '表单查询', 'bpm:form:query', 3, 1, 150, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-30T12:38:22', '1', '2026-08-14T01:49:42', 'false'),
(152, '表单创建', 'bpm:form:create', 3, 2, 150, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-30T12:38:22', '1', '2026-08-14T01:49:42', 'false'),
(153, '表单更新', 'bpm:form:update', 3, 3, 150, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-30T12:38:22', '1', '2026-08-14T01:49:42', 'false'),
(154, '表单删除', 'bpm:form:delete', 3, 4, 150, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-30T12:38:22', '1', '2026-08-14T01:49:42', 'false'),
(155, '表单导出', 'bpm:form:export', 3, 5, 150, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2021-12-30T12:38:22', '1', '2026-08-14T01:49:42', 'false'),
(156, '流程模型', '', 2, 1, 149, 'model', 'fa-solid:project-diagram', 'bpm/model/index', 'BpmModel', 0, 'true', 'true', 'true', '1', '2021-12-31T23:24:58', '1', '2026-08-14T01:49:42', 'false'),
(157, '模型查询', 'bpm:model:query', 3, 1, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-03T19:01:10', '1', '2026-08-14T01:49:42', 'false'),
(158, '模型创建', 'bpm:model:create', 3, 2, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-03T19:01:24', '1', '2026-08-14T01:49:42', 'false'),
(160, '模型更新', 'bpm:model:update', 3, 4, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-03T19:02:28', '1', '2026-08-14T01:49:42', 'false'),
(161, '模型删除', 'bpm:model:delete', 3, 5, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-03T19:02:43', '1', '2026-08-14T01:49:42', 'false'),
(162, '模型发布', 'bpm:model:deploy', 3, 6, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-03T19:03:24', '1', '2026-08-14T01:49:42', 'false'),
(163, '审批中心', '', 2, 20, 148, 'task', 'fa:tasks', NULL, NULL, 0, 'true', 'true', 'true', '1', '2022-01-07T23:51:48', '1', '2026-08-14T01:49:42', 'false'),
(164, '我的流程', '', 2, 1, 163, 'my', 'fa-solid:book', 'bpm/processInstance/index', 'BpmProcessInstanceMy', 0, 'true', 'true', 'true', '', '2022-01-07T15:53:44', '1', '2026-08-14T01:49:42', 'false'),
(165, '流程实例的查询', 'bpm:process-instance:query', 3, 1, 164, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-01-07T15:53:44', '1', '2026-08-14T01:49:42', 'false'),
(166, '待办任务', '', 2, 10, 163, 'todo', 'fa:slack', 'bpm/task/todo/index', 'BpmTodoTask', 0, 'true', 'true', 'true', '1', '2022-01-08T10:33:37', '1', '2026-08-14T01:49:42', 'false'),
(167, '已办任务', '', 2, 20, 163, 'done', 'fa:delicious', 'bpm/task/done/index', 'BpmDoneTask', 0, 'true', 'true', 'true', '1', '2022-01-08T10:34:13', '1', '2026-08-14T01:49:42', 'false'),
(168, '用户分组', '', 2, 4, 149, 'user-group', 'fa:user-secret', 'bpm/group/index', 'BpmUserGroup', 0, 'true', 'true', 'true', '', '2022-01-14T02:14:20', '1', '2026-08-14T01:49:42', 'false'),
(169, '用户组查询', 'bpm:user-group:query', 3, 1, 168, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-01-14T02:14:20', '', '2026-08-14T01:49:42', 'false'),
(170, '用户组创建', 'bpm:user-group:create', 3, 2, 168, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-01-14T02:14:20', '', '2026-08-14T01:49:42', 'false'),
(171, '用户组更新', 'bpm:user-group:update', 3, 3, 168, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-01-14T02:14:20', '', '2026-08-14T01:49:42', 'false'),
(172, '用户组删除', 'bpm:user-group:delete', 3, 4, 168, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-01-14T02:14:20', '', '2026-08-14T01:49:42', 'false'),
(173, '流程定义查询', 'bpm:process-definition:query', 3, 10, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:21:43', '1', '2026-08-14T01:49:42', 'false'),
(174, '流程任务分配规则查询', 'bpm:task-assign-rule:query', 3, 20, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:26:53', '1', '2026-08-14T01:49:42', 'false'),
(175, '流程任务分配规则创建', 'bpm:task-assign-rule:create', 3, 21, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:28:15', '1', '2026-08-14T01:49:42', 'false'),
(176, '流程任务分配规则更新', 'bpm:task-assign-rule:update', 3, 22, 156, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:28:41', '1', '2026-08-14T01:49:42', 'false'),
(177, '流程实例的创建', 'bpm:process-instance:create', 3, 2, 164, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:36:15', '1', '2026-08-14T01:49:42', 'false'),
(178, '流程实例的取消', 'bpm:process-instance:cancel', 3, 3, 164, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:36:33', '1', '2026-08-14T01:49:42', 'false'),
(179, '流程任务的查询', 'bpm:task:query', 3, 1, 166, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:38:52', '1', '2026-08-14T01:49:42', 'false'),
(180, '流程任务的更新', 'bpm:task:update', 3, 2, 166, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-01-23T00:39:24', '1', '2026-08-14T01:49:42', 'false'),
(181, '租户管理', '', 2, 0, 1, 'tenant', 'fa-solid:house-user', NULL, NULL, 1, 'false', 'true', 'false', '1', '2022-02-20T01:41:13', '1', '2026-09-14T09:41:03', 'false'),
(182, '租户套餐', '', 2, 0, 181, 'package', 'fa:bars', 'system/tenantPackage/index', 'SystemTenantPackage', 0, 'true', 'true', 'true', '', '2022-02-19T17:44:06', '1', '2026-08-14T01:49:42', 'false'),
(183, '租户套餐查询', 'system:tenant-package:query', 3, 1, 182, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-02-19T17:44:06', '', '2026-08-14T01:49:42', 'false'),
(184, '租户套餐创建', 'system:tenant-package:create', 3, 2, 182, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-02-19T17:44:06', '', '2026-08-14T01:49:42', 'false'),
(185, '租户套餐更新', 'system:tenant-package:update', 3, 3, 182, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-02-19T17:44:06', '', '2026-08-14T01:49:42', 'false'),
(186, '租户套餐删除', 'system:tenant-package:delete', 3, 4, 182, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-02-19T17:44:06', '', '2026-08-14T01:49:42', 'false'),
(187, '文件配置', '', 2, 0, 193, 'file-config', 'fa-solid:file-signature', 'infra/fileConfig/index', 'InfraFileConfig', 0, 'true', 'true', 'true', '', '2022-03-15T14:35:28', '1', '2026-08-14T01:49:42', 'false'),
(188, '文件配置查询', 'infra:file-config:query', 3, 1, 187, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-03-15T14:35:28', '', '2026-08-14T01:49:42', 'false'),
(189, '文件配置创建', 'infra:file-config:create', 3, 2, 187, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-03-15T14:35:28', '', '2026-08-14T01:49:42', 'false'),
(190, '文件配置更新', 'infra:file-config:update', 3, 3, 187, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-03-15T14:35:28', '', '2026-08-14T01:49:42', 'false'),
(191, '文件配置删除', 'infra:file-config:delete', 3, 4, 187, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-03-15T14:35:28', '', '2026-08-14T01:49:42', 'false'),
(192, '文件配置导出', 'infra:file-config:export', 3, 5, 187, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-03-15T14:35:28', '', '2026-08-14T01:49:42', 'false'),
(193, '文件管理', '', 2, 6, 2, 'file', 'ep:files', NULL, '', 0, 'true', 'true', 'true', '1', '2022-03-16T23:47:40', '1', '2026-08-14T01:49:42', 'false'),
(194, '作者动态', '', 1, 0, 0, 'https://www.iocoder.cn', 'ep:avatar', NULL, NULL, 0, 'true', 'true', 'true', '1', '2022-04-23T01:03:15', '1', '2026-09-14T09:24:52', 'true'),
(195, '数据源配置', '', 2, 1, 2, 'data-source-config', 'ep:data-analysis', 'infra/dataSourceConfig/index', 'InfraDataSourceConfig', 0, 'true', 'true', 'true', '', '2022-04-27T14:37:32', '1', '2026-08-14T01:49:42', 'false'),
(196, '数据源配置查询', 'infra:data-source-config:query', 3, 1, 195, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-04-27T14:37:32', '', '2026-08-14T01:49:42', 'false'),
(197, '数据源配置创建', 'infra:data-source-config:create', 3, 2, 195, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-04-27T14:37:32', '', '2026-08-14T01:49:42', 'false'),
(198, '数据源配置更新', 'infra:data-source-config:update', 3, 3, 195, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-04-27T14:37:32', '', '2026-08-14T01:49:42', 'false'),
(199, '数据源配置删除', 'infra:data-source-config:delete', 3, 4, 195, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-04-27T14:37:32', '', '2026-08-14T01:49:42', 'false'),
(200, '数据源配置导出', 'infra:data-source-config:export', 3, 5, 195, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-04-27T14:37:32', '', '2026-08-14T01:49:42', 'false'),
(201, 'OAuth 2.0', '', 2, 10, 1, 'oauth2', 'fa:dashcube', NULL, NULL, 0, 'true', 'true', 'true', '1', '2022-05-09T23:38:17', '1', '2026-08-14T01:49:42', 'false'),
(202, '应用管理', '', 2, 0, 201, 'oauth2/application', 'fa:hdd-o', 'system/oauth2/client/index', 'SystemOAuth2Client', 0, 'true', 'true', 'true', '', '2022-05-10T16:26:33', '1', '2026-08-14T01:49:42', 'false'),
(203, '客户端查询', 'system:oauth2-client:query', 3, 1, 202, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-05-10T16:26:33', '1', '2026-08-14T01:49:42', 'false'),
(204, '客户端创建', 'system:oauth2-client:create', 3, 2, 202, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-05-10T16:26:33', '1', '2026-08-14T01:49:42', 'false'),
(205, '客户端更新', 'system:oauth2-client:update', 3, 3, 202, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-05-10T16:26:33', '1', '2026-08-14T01:49:42', 'false'),
(206, '客户端删除', 'system:oauth2-client:delete', 3, 4, 202, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-05-10T16:26:33', '1', '2026-08-14T01:49:42', 'false'),
(209, '商品中心', '', 1, 60, 449, 'product', 'fa:product-hunt', NULL, NULL, 0, 'true', 'true', 'true', '', '2022-07-29T15:53:53', '1', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(210, '商品分类', '', 2, 2, 209, 'category', 'ep:cellphone', 'mall/product/category/index', 'ProductCategory', 0, 'true', 'true', 'true', '', '2022-07-29T15:53:53', '1', '2026-08-14T01:49:42', 'false'),
(211, '分类查询', 'product:category:query', 3, 1, 210, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-29T15:53:53', '', '2026-08-14T01:49:42', 'false'),
(212, '分类创建', 'product:category:create', 3, 2, 210, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-29T15:53:53', '', '2026-08-14T01:49:42', 'false'),
(213, '分类更新', 'product:category:update', 3, 3, 210, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-29T15:53:53', '', '2026-08-14T01:49:42', 'false'),
(214, '分类删除', 'product:category:delete', 3, 4, 210, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-29T15:53:53', '', '2026-08-14T01:49:42', 'false'),
(215, '商品品牌', '', 2, 3, 209, 'brand', 'ep:chicken', 'mall/product/brand/index', 'ProductBrand', 0, 'true', 'true', 'true', '', '2022-07-30T13:52:44', '1', '2026-08-14T01:49:42', 'false'),
(216, '品牌查询', 'product:brand:query', 3, 1, 215, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T13:52:44', '', '2026-08-14T01:49:42', 'false'),
(217, '品牌创建', 'product:brand:create', 3, 2, 215, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T13:52:44', '', '2026-08-14T01:49:42', 'false'),
(218, '品牌更新', 'product:brand:update', 3, 3, 215, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T13:52:44', '', '2026-08-14T01:49:42', 'false'),
(219, '品牌删除', 'product:brand:delete', 3, 4, 215, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T13:52:44', '', '2026-08-14T01:49:42', 'false'),
(220, '商品列表', '', 2, 1, 209, 'spu', 'ep:apple', 'mall/product/spu/index', 'ProductSpu', 0, 'true', 'true', 'true', '', '2022-07-30T14:22:58', '1', '2026-08-14T01:49:42', 'false'),
(221, '商品查询', 'product:spu:query', 3, 1, 220, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T14:22:58', '', '2026-08-14T01:49:42', 'false'),
(222, '商品创建', 'product:spu:create', 3, 2, 220, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T14:22:58', '', '2026-08-14T01:49:42', 'false'),
(223, '商品更新', 'product:spu:update', 3, 3, 220, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T14:22:58', '', '2026-08-14T01:49:42', 'false'),
(224, '商品删除', 'product:spu:delete', 3, 4, 220, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T14:22:58', '', '2026-08-14T01:49:42', 'false'),
(225, '商品属性', '', 2, 4, 209, 'property', 'ep:cold-drink', 'mall/product/property/index', 'ProductProperty', 0, 'true', 'true', 'true', '', '2022-08-01T14:55:35', '1', '2026-08-14T01:49:42', 'false'),
(226, '规格查询', 'product:property:query', 3, 1, 225, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-08-01T14:55:35', '', '2026-08-14T01:49:42', 'false'),
(227, '规格创建', 'product:property:create', 3, 2, 225, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-08-01T14:55:35', '', '2026-08-14T01:49:42', 'false'),
(228, '规格更新', 'product:property:update', 3, 3, 225, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-08-01T14:55:35', '', '2026-08-14T01:49:42', 'false'),
(229, '规格删除', 'product:property:delete', 3, 4, 225, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-08-01T14:55:35', '', '2026-08-14T01:49:42', 'false'),
(230, 'Banner', '', 2, 100, 470, 'banner', 'fa:bandcamp', 'mall/promotion/banner/index', NULL, 0, 'true', 'true', 'true', '', '2022-08-01T14:56:14', '1', '2026-08-14T01:49:42', 'false'),
(231, 'Banner查询', 'promotion:banner:query', 3, 1, 230, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-08-01T14:56:14', '1', '2026-08-14T01:49:42', 'false'),
(232, 'Banner创建', 'promotion:banner:create', 3, 2, 230, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-08-01T14:56:14', '1', '2026-08-14T01:49:42', 'false'),
(233, 'Banner更新', 'promotion:banner:update', 3, 3, 230, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-08-01T14:56:14', '1', '2026-08-14T01:49:42', 'false'),
(234, 'Banner删除', 'promotion:banner:delete', 3, 4, 230, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-08-01T14:56:14', '1', '2026-08-14T01:49:42', 'false'),
(235, '营销中心', '', 1, 70, 449, 'promotion', 'ep:present', NULL, NULL, 0, 'true', 'true', 'true', '1', '2022-10-31T21:25:09', '1', '2026-08-14T01:49:42', 'false'),
(236, '优惠劵列表', '', 2, 1, 452, 'template', 'ep:discount', 'mall/promotion/coupon/template/index', 'PromotionCouponTemplate', 0, 'true', 'true', 'true', '', '2022-10-31T22:27:14', '1', '2026-08-14T01:49:42', 'false'),
(237, '优惠劵模板查询', 'promotion:coupon-template:query', 3, 1, 236, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-10-31T22:27:14', '', '2026-08-14T01:49:42', 'false'),
(238, '优惠劵模板创建', 'promotion:coupon-template:create', 3, 2, 236, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-10-31T22:27:14', '', '2026-08-14T01:49:42', 'false'),
(239, '优惠劵模板更新', 'promotion:coupon-template:update', 3, 3, 236, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-10-31T22:27:14', '', '2026-08-14T01:49:42', 'false'),
(240, '优惠劵模板删除', 'promotion:coupon-template:delete', 3, 4, 236, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-10-31T22:27:14', '', '2026-08-14T01:49:42', 'false'),
(241, '领取记录', '', 2, 2, 452, 'list', 'ep:collection-tag', 'mall/promotion/coupon/index', 'PromotionCoupon', 0, 'true', 'true', 'true', '', '2022-11-03T23:21:31', '1', '2026-08-14T01:49:42', 'false'),
(242, '优惠劵查询', 'promotion:coupon:query', 3, 1, 241, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-03T23:21:31', '', '2026-08-14T01:49:42', 'false'),
(243, '优惠劵删除', 'promotion:coupon:delete', 3, 4, 241, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-03T23:21:31', '', '2026-08-14T01:49:42', 'false'),
(244, '满减送', '', 2, 10, 473, 'reward-activity', 'ep:goblet-square-full', 'mall/promotion/rewardActivity/index', 'PromotionRewardActivity', 0, 'true', 'true', 'true', '', '2022-11-04T23:47:49', '1', '2026-08-14T01:49:42', 'false'),
(245, '满减送活动查询', 'promotion:reward-activity:query', 3, 1, 244, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-04T23:47:49', '', '2026-08-14T01:49:42', 'false'),
(246, '满减送活动创建', 'promotion:reward-activity:create', 3, 2, 244, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-04T23:47:49', '', '2026-08-14T01:49:42', 'false'),
(247, '满减送活动更新', 'promotion:reward-activity:update', 3, 3, 244, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-04T23:47:50', '', '2026-08-14T01:49:42', 'false'),
(248, '满减送活动删除', 'promotion:reward-activity:delete', 3, 4, 244, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-04T23:47:50', '', '2026-08-14T01:49:42', 'false'),
(249, '满减送活动关闭', 'promotion:reward-activity:close', 3, 5, 244, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2022-11-05T10:42:53', '1', '2026-08-14T01:49:42', 'false'),
(250, '限时折扣', '', 2, 7, 473, 'discount-activity', 'ep:timer', 'mall/promotion/discountActivity/index', 'PromotionDiscountActivity', 0, 'true', 'true', 'true', '', '2022-11-05T17:12:15', '1', '2026-08-14T01:49:42', 'false'),
(251, '限时折扣活动查询', 'promotion:discount-activity:query', 3, 1, 250, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-05T17:12:15', '', '2026-08-14T01:49:42', 'false'),
(252, '限时折扣活动创建', 'promotion:discount-activity:create', 3, 2, 250, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-05T17:12:15', '', '2026-08-14T01:49:42', 'false'),
(253, '限时折扣活动更新', 'promotion:discount-activity:update', 3, 3, 250, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-05T17:12:16', '', '2026-08-14T01:49:42', 'false'),
(254, '限时折扣活动删除', 'promotion:discount-activity:delete', 3, 4, 250, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-05T17:12:16', '', '2026-08-14T01:49:42', 'false'),
(255, '限时折扣活动关闭', 'promotion:discount-activity:close', 3, 5, 250, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-05T17:12:16', '', '2026-08-14T01:49:42', 'false'),
(256, '秒杀商品', '', 2, 2, 372, 'activity', 'ep:basketball', 'mall/promotion/seckill/activity/index', 'PromotionSeckillActivity', 0, 'true', 'true', 'true', '', '2022-11-06T22:24:49', '1', '2026-08-14T01:49:42', 'false'),
(257, '秒杀活动查询', 'promotion:seckill-activity:query', 3, 1, 256, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-06T22:24:49', '', '2026-08-14T01:49:42', 'false'),
(258, '秒杀活动创建', 'promotion:seckill-activity:create', 3, 2, 256, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-06T22:24:49', '', '2026-08-14T01:49:42', 'false'),
(259, '秒杀活动更新', 'promotion:seckill-activity:update', 3, 3, 256, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-06T22:24:49', '', '2026-08-14T01:49:42', 'false'),
(260, '秒杀活动删除', 'promotion:seckill-activity:delete', 3, 4, 256, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-06T22:24:49', '', '2026-08-14T01:49:42', 'false'),
(261, '秒杀时段', '', 2, 1, 372, 'config', 'ep:baseball', 'mall/promotion/seckill/config/index', 'PromotionSeckillConfig', 0, 'true', 'true', 'true', '', '2022-11-15T19:46:50', '1', '2026-08-14T01:49:42', 'false'),
(262, '秒杀时段查询', 'promotion:seckill-config:query', 3, 1, 261, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-11-15T19:46:51', '1', '2026-08-14T01:49:42', 'false'),
(263, '秒杀时段创建', 'promotion:seckill-config:create', 3, 2, 261, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-11-15T19:46:51', '1', '2026-08-14T01:49:42', 'false'),
(264, '秒杀时段更新', 'promotion:seckill-config:update', 3, 3, 261, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-11-15T19:46:51', '1', '2026-08-14T01:49:42', 'false'),
(265, '秒杀时段删除', 'promotion:seckill-config:delete', 3, 4, 261, '', '', '', '', 0, 'true', 'true', 'true', '', '2022-11-15T19:46:51', '1', '2026-08-14T01:49:42', 'false'),
(266, '订单中心', '', 1, 65, 449, 'trade', 'ep:eleme', NULL, NULL, 0, 'true', 'true', 'true', '1', '2022-11-19T18:57:19', '1', '2026-08-14T01:49:42', 'false'),
(267, '售后退款', '', 2, 2, 266, 'after-sale', 'ep:refrigerator', 'mall/trade/afterSale/index', 'TradeAfterSale', 0, 'true', 'true', 'true', '', '2022-11-19T20:15:32', '1', '2026-08-14T01:49:42', 'false'),
(268, '售后查询', 'trade:after-sale:query', 3, 1, 267, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-11-19T20:15:33', '1', '2026-08-14T01:49:42', 'false'),
(269, '秒杀活动关闭', 'promotion:seckill-activity:close', 3, 5, 256, '', '', '', '', 0, 'true', 'true', 'true', '1', '2022-11-28T20:20:15', '1', '2026-08-14T01:49:42', 'false'),
(270, '订单列表', '', 2, 1, 266, 'order', 'ep:list', 'mall/trade/order/index', 'TradeOrder', 0, 'true', 'true', 'true', '1', '2022-12-10T21:05:44', '1', '2026-08-14T01:49:42', 'false'),
(271, '地区管理', '', 2, 14, 1, 'area', 'fa:map-marker', 'system/area/index', 'SystemArea', 0, 'true', 'true', 'true', '1', '2022-12-23T17:35:05', '1', '2026-08-14T01:49:42', 'false'),
(318, '邮箱管理', '', 2, 2, 772, 'mail', 'fa-solid:mail-bulk', NULL, NULL, 0, 'true', 'true', 'true', '1', '2023-01-25T17:27:44', '1', '2026-08-14T01:49:42', 'false'),
(319, '邮箱账号', '', 2, 0, 318, 'mail-account', 'fa:universal-access', 'system/mail/account/index', 'SystemMailAccount', 0, 'true', 'true', 'true', '', '2023-01-25T09:33:48', '1', '2026-08-14T01:49:42', 'false'),
(320, '账号查询', 'system:mail-account:query', 3, 1, 319, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T09:33:48', '', '2026-08-14T01:49:42', 'false'),
(321, '账号创建', 'system:mail-account:create', 3, 2, 319, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T09:33:48', '', '2026-08-14T01:49:42', 'false'),
(322, '账号更新', 'system:mail-account:update', 3, 3, 319, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T09:33:48', '', '2026-08-14T01:49:42', 'false'),
(323, '账号删除', 'system:mail-account:delete', 3, 4, 319, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T09:33:48', '', '2026-08-14T01:49:42', 'false'),
(324, '邮件模版', '', 2, 0, 318, 'mail-template', 'fa:tag', 'system/mail/template/index', 'SystemMailTemplate', 0, 'true', 'true', 'true', '', '2023-01-25T12:05:31', '1', '2026-08-14T01:49:42', 'false'),
(325, '模版查询', 'system:mail-template:query', 3, 1, 324, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T12:05:31', '', '2026-08-14T01:49:42', 'false'),
(326, '模版创建', 'system:mail-template:create', 3, 2, 324, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T12:05:31', '', '2026-08-14T01:49:42', 'false'),
(327, '模版更新', 'system:mail-template:update', 3, 3, 324, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T12:05:31', '', '2026-08-14T01:49:42', 'false'),
(328, '模版删除', 'system:mail-template:delete', 3, 4, 324, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-25T12:05:31', '', '2026-08-14T01:49:42', 'false'),
(329, '邮件记录', '', 2, 0, 318, 'mail-log', 'fa:edit', 'system/mail/log/index', 'SystemMailLog', 0, 'true', 'true', 'true', '', '2023-01-26T02:16:50', '1', '2026-08-14T01:49:42', 'false'),
(330, '日志查询', 'system:mail-log:query', 3, 1, 329, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-26T02:16:50', '', '2026-08-14T01:49:42', 'false'),
(331, '发送测试邮件', 'system:mail-template:send-mail', 3, 5, 324, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2023-01-26T23:29:15', '1', '2026-08-14T01:49:42', 'false'),
(332, '站内信管理', '', 1, 3, 772, 'notify', 'ep:message-box', NULL, NULL, 0, 'true', 'true', 'true', '1', '2023-01-28T10:25:18', '1', '2026-08-14T01:49:42', 'false'),
(333, '模板管理', '', 2, 0, 332, 'notify-template', 'fa:archive', 'system/notify/template/index', 'SystemNotifyTemplate', 0, 'true', 'true', 'true', '', '2023-01-28T02:26:42', '1', '2026-08-14T01:49:42', 'false'),
(334, '站内信模板查询', 'system:notify-template:query', 3, 1, 333, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-28T02:26:42', '', '2026-08-14T01:49:42', 'false'),
(335, '站内信模板创建', 'system:notify-template:create', 3, 2, 333, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-28T02:26:42', '', '2026-08-14T01:49:42', 'false'),
(336, '站内信模板更新', 'system:notify-template:update', 3, 3, 333, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-28T02:26:42', '', '2026-08-14T01:49:42', 'false'),
(337, '站内信模板删除', 'system:notify-template:delete', 3, 4, 333, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-28T02:26:42', '', '2026-08-14T01:49:42', 'false'),
(338, '发送测试站内信', 'system:notify-template:send-notify', 3, 5, 333, '', '', '', NULL, 0, 'true', 'true', 'true', '1', '2023-01-28T10:54:43', '1', '2026-08-14T01:49:42', 'false'),
(339, '消息记录', '', 2, 0, 332, 'notify-message', 'fa:edit', 'system/notify/message/index', 'SystemNotifyMessage', 0, 'true', 'true', 'true', '', '2023-01-28T04:28:22', '1', '2026-08-14T01:49:42', 'false'),
(340, '站内信消息查询', 'system:notify-message:query', 3, 1, 339, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-01-28T04:28:22', '', '2026-08-14T01:49:42', 'false'),
(347, 'Boot 开发文档', '', 1, 1, 0, 'https://doc.iocoder.cn/', 'ep:document', NULL, NULL, 0, 'true', 'true', 'true', '1', '2023-02-10T22:46:28', '1', '2026-09-14T09:25:03', 'true'),
(348, 'Cloud 开发文档', '', 1, 2, 0, 'https://cloud.iocoder.cn', 'ep:document-copy', NULL, NULL, 0, 'true', 'true', 'true', '1', '2023-02-10T22:47:07', '1', '2026-09-14T09:25:15', 'true'),
(349, '接入示例', '', 1, 99, 114, 'demo', 'fa-solid:dragon', 'pay/demo/index', NULL, 0, 'true', 'true', 'true', '', '2023-02-11T14:21:42', '1', '2026-08-14T01:49:42', 'false'),
(350, '商品导出', 'product:spu:export', 3, 5, 220, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2022-07-30T14:22:58', '', '2026-08-14T01:49:42', 'false'),
(351, '配送管理', '', 1, 3, 266, 'delivery', 'ep:shopping-cart', '', '', 0, 'true', 'true', 'true', '1', '2023-05-18T09:18:02', '1', '2026-08-14T01:49:42', 'false'),
(352, '快递发货', '', 1, 0, 351, 'express', 'ep:bicycle', '', '', 0, 'true', 'true', 'true', '1', '2023-05-18T09:22:06', '1', '2026-08-14T01:49:42', 'false'),
(353, '门店自提', '', 1, 1, 351, 'pick-up-store', 'ep:add-location', '', '', 0, 'true', 'true', 'true', '1', '2023-05-18T09:23:14', '1', '2026-08-14T01:49:42', 'false'),
(354, '快递公司', '', 2, 0, 352, 'express', 'ep:compass', 'mall/trade/delivery/express/index', 'Express', 0, 'true', 'true', 'true', '1', '2023-05-18T09:27:21', '1', '2026-08-14T01:49:42', 'false'),
(355, '快递公司查询', 'trade:delivery:express:query', 3, 1, 354, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-18T09:37:53', '', '2026-08-14T01:49:42', 'false'),
(356, '快递公司创建', 'trade:delivery:express:create', 3, 2, 354, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-18T09:37:53', '', '2026-08-14T01:49:42', 'false'),
(357, '快递公司更新', 'trade:delivery:express:update', 3, 3, 354, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-18T09:37:53', '', '2026-08-14T01:49:42', 'false'),
(358, '快递公司删除', 'trade:delivery:express:delete', 3, 4, 354, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-18T09:37:53', '', '2026-08-14T01:49:42', 'false'),
(359, '快递公司导出', 'trade:delivery:express:export', 3, 5, 354, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-18T09:37:53', '', '2026-08-14T01:49:42', 'false'),
(360, '运费模版', 'trade:delivery:express-template:query', 2, 1, 352, 'express-template', 'ep:coordinate', 'mall/trade/delivery/expressTemplate/index', 'ExpressTemplate', 0, 'true', 'true', 'true', '1', '2023-05-20T06:48:10', '1', '2026-08-14T01:49:42', 'false'),
(361, '快递运费模板查询', 'trade:delivery:express-template:query', 3, 1, 360, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-20T06:49:53', '', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(362, '快递运费模板创建', 'trade:delivery:express-template:create', 3, 2, 360, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-20T06:49:53', '', '2026-08-14T01:49:42', 'false'),
(363, '快递运费模板更新', 'trade:delivery:express-template:update', 3, 3, 360, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-20T06:49:53', '', '2026-08-14T01:49:42', 'false'),
(364, '快递运费模板删除', 'trade:delivery:express-template:delete', 3, 4, 360, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-20T06:49:53', '', '2026-08-14T01:49:42', 'false'),
(365, '快递运费模板导出', 'trade:delivery:express-template:export', 3, 5, 360, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-20T06:49:53', '', '2026-08-14T01:49:42', 'false'),
(366, '门店管理', '', 2, 1, 353, 'pick-up-store', 'ep:basketball', 'mall/trade/delivery/pickUpStore/index', 'PickUpStore', 0, 'true', 'true', 'true', '1', '2023-05-25T10:50', '1', '2026-08-14T01:49:42', 'false'),
(367, '自提门店查询', 'trade:delivery:pick-up-store:query', 3, 1, 366, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-25T10:53:29', '', '2026-08-14T01:49:42', 'false'),
(368, '自提门店创建', 'trade:delivery:pick-up-store:create', 3, 2, 366, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-25T10:53:29', '', '2026-08-14T01:49:42', 'false'),
(369, '自提门店更新', 'trade:delivery:pick-up-store:update', 3, 3, 366, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-25T10:53:29', '', '2026-08-14T01:49:42', 'false'),
(370, '自提门店删除', 'trade:delivery:pick-up-store:delete', 3, 4, 366, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-25T10:53:29', '', '2026-08-14T01:49:42', 'false'),
(371, '自提门店导出', 'trade:delivery:pick-up-store:export', 3, 5, 366, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-05-25T10:53:29', '', '2026-08-14T01:49:42', 'false'),
(372, '秒杀活动', '', 2, 3, 235, 'seckill', 'ep:place', '', '', 0, 'true', 'true', 'true', '1', '2023-06-24T17:39:13', '1', '2026-08-14T01:49:42', 'false'),
(373, '会员中心', '', 1, 55, 449, 'member', 'ep:bicycle', NULL, NULL, 0, 'true', 'true', 'true', '1', '2023-06-10T00:42:03', '1', '2026-11-10T15:12:52', 'false'),
(374, '会员配置', '', 2, 0, 373, 'config', 'fa:archive', 'member/config/index', 'MemberConfig', 0, 'true', 'true', 'true', '', '2023-06-10T02:07:44', '1', '2026-08-14T01:49:42', 'false'),
(375, '会员配置查询', 'member:config:query', 3, 1, 374, '', '', '', '', 0, 'true', 'true', 'true', '', '2023-06-10T02:07:44', '1', '2026-08-14T01:49:42', 'false'),
(376, '会员配置保存', 'member:config:save', 3, 2, 374, '', '', '', '', 0, 'true', 'true', 'true', '', '2023-06-10T02:07:44', '1', '2026-08-14T01:49:42', 'false'),
(377, '签到配置', '', 2, 2, 387, 'config', 'ep:calendar', 'member/signin/config/index', 'SignInConfig', 0, 'true', 'true', 'true', '', '2023-06-10T03:26:12', '1', '2026-08-14T01:49:42', 'false'),
(378, '积分签到规则查询', 'point:sign-in-config:query', 3, 1, 377, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T03:26:12', '', '2026-08-14T01:49:42', 'false'),
(379, '积分签到规则创建', 'point:sign-in-config:create', 3, 2, 377, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T03:26:12', '', '2026-08-14T01:49:42', 'false'),
(380, '积分签到规则更新', 'point:sign-in-config:update', 3, 3, 377, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T03:26:12', '', '2026-08-14T01:49:42', 'false'),
(381, '积分签到规则删除', 'point:sign-in-config:delete', 3, 4, 377, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T03:26:12', '', '2026-08-14T01:49:42', 'false'),
(382, '会员积分', '', 2, 10, 373, 'record', 'fa:asterisk', 'member/point/record/index', 'PointRecord', 0, 'true', 'true', 'true', '', '2023-06-10T04:18:50', '1', '2026-08-14T01:49:42', 'false'),
(383, '用户积分记录查询', 'point:record:query', 3, 1, 382, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T04:18:50', '', '2026-08-14T01:49:42', 'false'),
(384, '签到记录', '', 2, 3, 387, 'record', 'ep:chicken', 'member/signin/record/index', 'SignInRecord', 0, 'true', 'true', 'true', '', '2023-06-10T04:48:22', '1', '2026-08-14T01:49:42', 'false'),
(385, '用户签到积分查询', 'point:sign-in-record:query', 3, 1, 384, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T04:48:22', '', '2026-08-14T01:49:42', 'false'),
(386, '用户签到积分删除', 'point:sign-in-record:delete', 3, 4, 384, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-06-10T04:48:22', '', '2026-08-14T01:49:42', 'false'),
(387, '会员签到', '', 1, 11, 373, 'signin', 'ep:alarm-clock', '', '', 0, 'true', 'true', 'true', '1', '2023-06-27T22:49:53', '1', '2026-08-14T01:49:42', 'false'),
(388, '回调通知', '', 2, 5, 114, 'notify', 'ep:mute-notification', 'pay/notify/index', 'PayNotify', 0, 'true', 'true', 'true', '', '2023-07-20T04:41:32', '1', '2026-08-14T01:49:42', 'false'),
(389, '支付通知查询', 'pay:notify:query', 3, 1, 388, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-07-20T04:41:32', '', '2026-08-14T01:49:42', 'false'),
(390, '拼团活动', '', 2, 3, 235, 'combination', 'fa:group', '', '', 0, 'true', 'true', 'true', '1', '2023-08-12T17:19:54', '1', '2026-08-14T01:49:42', 'false'),
(391, '拼团商品', '', 2, 1, 390, 'acitivity', 'ep:apple', 'mall/promotion/combination/activity/index', 'PromotionCombinationActivity', 0, 'true', 'true', 'true', '1', '2023-08-12T17:22:03', '1', '2026-08-14T01:49:42', 'false'),
(392, '拼团活动查询', 'promotion:combination-activity:query', 3, 1, 391, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-12T17:54:32', '1', '2026-08-14T01:49:42', 'false'),
(393, '拼团活动创建', 'promotion:combination-activity:create', 3, 2, 391, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-12T17:54:49', '1', '2026-08-14T01:49:42', 'false'),
(394, '拼团活动更新', 'promotion:combination-activity:update', 3, 3, 391, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-12T17:55:04', '1', '2026-08-14T01:49:42', 'false'),
(395, '拼团活动删除', 'promotion:combination-activity:delete', 3, 4, 391, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-12T17:55:23', '1', '2026-08-14T01:49:42', 'false'),
(396, '拼团活动关闭', 'promotion:combination-activity:close', 3, 5, 391, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-12T17:55:37', '1', '2026-08-14T01:49:42', 'false'),
(397, '砍价活动', '', 2, 4, 235, 'bargain', 'ep:box', '', '', 0, 'true', 'true', 'true', '1', '2023-08-13T00:27:25', '1', '2026-08-14T01:49:42', 'false'),
(398, '砍价商品', '', 2, 1, 397, 'activity', 'ep:burger', 'mall/promotion/bargain/activity/index', 'PromotionBargainActivity', 0, 'true', 'true', 'true', '1', '2023-08-13T00:28:49', '1', '2026-08-14T01:49:42', 'false'),
(399, '砍价活动查询', 'promotion:bargain-activity:query', 3, 1, 398, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-13T00:32:30', '1', '2026-08-14T01:49:42', 'false'),
(400, '砍价活动创建', 'promotion:bargain-activity:create', 3, 2, 398, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-13T00:32:44', '1', '2026-08-14T01:49:42', 'false'),
(401, '砍价活动更新', 'promotion:bargain-activity:update', 3, 3, 398, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-13T00:32:55', '1', '2026-08-14T01:49:42', 'false'),
(402, '砍价活动删除', 'promotion:bargain-activity:delete', 3, 4, 398, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-13T00:34:50', '1', '2026-08-14T01:49:42', 'false'),
(403, '砍价活动关闭', 'promotion:bargain-activity:close', 3, 5, 398, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-13T00:35:02', '1', '2026-08-14T01:49:42', 'false'),
(404, '会员管理', '', 2, 0, 373, 'user', 'ep:avatar', 'member/user/index', 'MemberUser', 0, 'true', 'true', 'true', '', '2023-08-19T04:12:15', '1', '2026-08-14T01:49:42', 'false'),
(405, '会员用户查询', 'member:user:query', 3, 1, 404, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-19T04:12:15', '', '2026-08-14T01:49:42', 'false'),
(406, '会员用户更新', 'member:user:update', 3, 3, 404, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-19T04:12:15', '', '2026-08-14T01:49:42', 'false'),
(407, '会员标签', '', 2, 1, 373, 'tag', 'ep:collection-tag', 'member/tag/index', 'MemberTag', 0, 'true', 'true', 'true', '', '2023-08-20T01:03:08', '1', '2026-08-14T01:49:42', 'false'),
(408, '会员标签查询', 'member:tag:query', 3, 1, 407, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-20T01:03:08', '', '2026-08-14T01:49:42', 'false'),
(409, '会员标签创建', 'member:tag:create', 3, 2, 407, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-20T01:03:08', '', '2026-08-14T01:49:42', 'false'),
(410, '会员标签更新', 'member:tag:update', 3, 3, 407, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-20T01:03:08', '', '2026-08-14T01:49:42', 'false'),
(411, '会员标签删除', 'member:tag:delete', 3, 4, 407, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-20T01:03:08', '', '2026-08-14T01:49:42', 'false'),
(412, '会员等级', '', 2, 2, 373, 'level', 'fa:level-up', 'member/level/index', 'MemberLevel', 0, 'true', 'true', 'true', '', '2023-08-22T12:41:01', '1', '2026-08-14T01:49:42', 'false'),
(413, '会员等级查询', 'member:level:query', 3, 1, 412, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T12:41:02', '', '2026-08-14T01:49:42', 'false'),
(414, '会员等级创建', 'member:level:create', 3, 2, 412, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T12:41:02', '', '2026-08-14T01:49:42', 'false'),
(415, '会员等级更新', 'member:level:update', 3, 3, 412, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T12:41:02', '', '2026-08-14T01:49:42', 'false'),
(416, '会员等级删除', 'member:level:delete', 3, 4, 412, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T12:41:02', '', '2026-08-14T01:49:42', 'false'),
(417, '会员分组', '', 2, 3, 373, 'group', 'fa:group', 'member/group/index', 'MemberGroup', 0, 'true', 'true', 'true', '', '2023-08-22T13:50:06', '1', '2026-08-14T01:49:42', 'false'),
(418, '用户分组查询', 'member:group:query', 3, 1, 417, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T13:50:06', '', '2026-08-14T01:49:42', 'false'),
(419, '用户分组创建', 'member:group:create', 3, 2, 417, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T13:50:06', '', '2026-08-14T01:49:42', 'false'),
(420, '用户分组更新', 'member:group:update', 3, 3, 417, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T13:50:06', '', '2026-08-14T01:49:42', 'false'),
(421, '用户分组删除', 'member:group:delete', 3, 4, 417, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-22T13:50:06', '', '2026-08-14T01:49:42', 'false'),
(422, '用户等级修改', 'member:user:update-level', 3, 5, 404, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-08-23T16:49:05', '', '2026-08-14T01:49:42', 'false'),
(423, '商品评论', '', 2, 5, 209, 'comment', 'ep:comment', 'mall/product/comment/index', 'ProductComment', 0, 'true', 'true', 'true', '1', '2023-08-26T11:03', '1', '2026-08-14T01:49:42', 'false'),
(424, '评论查询', 'product:comment:query', 3, 1, 423, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-26T11:04:01', '1', '2026-08-14T01:49:42', 'false'),
(425, '添加自评', 'product:comment:create', 3, 2, 423, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-26T11:04:23', '1', '2026-08-14T01:49:42', 'false'),
(426, '商家回复', 'product:comment:update', 3, 3, 423, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-26T11:04:37', '1', '2026-08-14T01:49:42', 'false'),
(427, '显隐评论', 'product:comment:update', 3, 4, 423, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-08-26T11:04:55', '1', '2026-08-14T01:49:42', 'false'),
(428, '优惠劵发送', 'promotion:coupon:send', 3, 2, 241, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-09-02T00:03:14', '1', '2026-08-14T01:49:42', 'false'),
(429, '交易配置', '', 2, 0, 266, 'config', 'ep:setting', 'mall/trade/config/index', 'TradeConfig', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(430, '交易中心配置查询', 'trade:config:query', 3, 1, 429, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(431, '交易中心配置保存', 'trade:config:save', 3, 2, 429, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(432, '分销管理', '', 1, 4, 266, 'brokerage', 'fa-solid:project-diagram', '', '', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(433, '分销用户', '', 2, 0, 432, 'brokerage-user', 'fa-solid:user-tie', 'mall/trade/brokerage/user/index', 'TradeBrokerageUser', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(434, '分销用户查询', 'trade:brokerage-user:query', 3, 1, 433, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(435, '分销用户推广人查询', 'trade:brokerage-user:user-query', 3, 2, 433, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(436, '分销用户推广订单查询', 'trade:brokerage-user:order-query', 3, 3, 433, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(437, '分销用户修改推广资格', 'trade:brokerage-user:update-brokerage-enable', 3, 4, 433, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(438, '修改推广员', 'trade:brokerage-user:update-bind-user', 3, 5, 433, '', '', '', '', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(439, '清除推广员', 'trade:brokerage-user:clear-bind-user', 3, 6, 433, '', '', '', '', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(440, '佣金记录', '', 2, 1, 432, 'brokerage-record', 'fa:money', 'mall/trade/brokerage/record/index', 'TradeBrokerageRecord', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(441, '佣金记录查询', 'trade:brokerage-record:query', 3, 1, 440, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(442, '佣金提现', '', 2, 2, 432, 'brokerage-withdraw', 'fa:credit-card', 'mall/trade/brokerage/withdraw/index', 'TradeBrokerageWithdraw', 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '1', '2026-08-14T01:49:42', 'false'),
(443, '佣金提现查询', 'trade:brokerage-withdraw:query', 3, 1, 442, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(444, '佣金提现审核', 'trade:brokerage-withdraw:audit', 3, 2, 442, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-28T02:46:22', '', '2026-08-14T01:49:42', 'false'),
(445, '统计中心', '', 1, 75, 449, 'statistics', 'ep:data-line', '', '', 0, 'true', 'true', 'true', '', '2023-09-30T03:22:40', '1', '2026-08-14T01:49:42', 'false'),
(446, '交易统计', '', 2, 4, 445, 'trade', 'fa-solid:credit-card', 'mall/statistics/trade/index', 'TradeStatistics', 0, 'true', 'true', 'true', '', '2023-09-30T03:22:40', '1', '2026-08-14T01:49:42', 'false'),
(447, '交易统计查询', 'statistics:trade:query', 3, 1, 446, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-30T03:22:40', '', '2026-08-14T01:49:42', 'false'),
(448, '交易统计导出', 'statistics:trade:export', 3, 2, 446, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-09-30T03:22:40', '', '2026-08-14T01:49:42', 'false'),
(449, '园区商城', '', 1, 60, 0, '/mall', 'ep:shop', '', '', 0, 'true', 'true', 'true', '1', '2023-09-30T11:52:02', '1', '2026-11-12T11:13:26', 'false'),
(450, '用户积分修改', 'member:user:update-point', 3, 6, 404, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-01T14:39:43', '', '2026-08-14T01:49:42', 'false'),
(451, '用户余额修改', 'pay:wallet:update-balance', 3, 7, 404, '', '', '', '', 0, 'true', 'true', 'true', '', '2023-10-01T14:39:43', '1', '2026-08-14T01:49:42', 'false'),
(452, '优惠劵', '', 1, 2, 235, 'coupon', 'fa-solid:disease', '', '', 0, 'true', 'true', 'true', '1', '2023-10-03T12:39:15', '1', '2026-08-14T01:49:42', 'false'),
(453, '砍价记录', '', 2, 2, 397, 'record', 'ep:list', 'mall/promotion/bargain/record/index', 'PromotionBargainRecord', 0, 'true', 'true', 'true', '', '2023-10-05T02:49:06', '1', '2026-08-14T01:49:42', 'false'),
(454, '砍价记录查询', 'promotion:bargain-record:query', 3, 1, 453, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-05T02:49:06', '', '2026-08-14T01:49:42', 'false'),
(455, '助力记录查询', 'promotion:bargain-help:query', 3, 2, 453, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-10-05T12:27:49', '1', '2026-08-14T01:49:42', 'false'),
(456, '拼团记录', 'promotion:combination-record:query', 2, 2, 390, 'record', 'ep:avatar', 'mall/promotion/combination/record/index.vue', 'PromotionCombinationRecord', 0, 'true', 'true', 'true', '1', '2023-10-08T07:10:22', '1', '2026-08-14T01:49:42', 'false'),
(457, '会员统计', '', 2, 2, 445, 'member', 'ep:avatar', 'mall/statistics/member/index', 'MemberStatistics', 0, 'true', 'true', 'true', '', '2023-10-11T04:39:24', '1', '2026-08-14T01:49:42', 'false'),
(458, '会员统计查询', 'statistics:member:query', 3, 1, 457, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-11T04:39:24', '', '2026-08-14T01:49:42', 'false'),
(459, '订单核销', 'trade:order:pick-up', 3, 10, 270, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-10-14T17:11:58', '1', '2026-08-14T01:49:42', 'false'),
(460, '文章分类', '', 2, 0, 470, 'article/category', 'fa:certificate', 'mall/promotion/article/category/index', 'ArticleCategory', 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '1', '2026-08-14T01:49:42', 'false'),
(461, '分类查询', 'promotion:article-category:query', 3, 1, 460, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(462, '分类创建', 'promotion:article-category:create', 3, 2, 460, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(463, '分类更新', 'promotion:article-category:update', 3, 3, 460, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(464, '分类删除', 'promotion:article-category:delete', 3, 4, 460, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(465, '文章列表', '', 2, 2, 470, 'article', 'ep:connection', 'mall/promotion/article/index', 'Article', 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '1', '2026-08-14T01:49:42', 'false'),
(466, '文章管理查询', 'promotion:article:query', 3, 1, 465, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(467, '文章管理创建', 'promotion:article:create', 3, 2, 465, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(468, '文章管理更新', 'promotion:article:update', 3, 3, 465, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(469, '文章管理删除', 'promotion:article:delete', 3, 4, 465, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-16T01:26:18', '', '2026-08-14T01:49:42', 'false'),
(470, '内容管理', '', 1, 1, 235, 'content', 'ep:collection', '', '', 0, 'true', 'true', 'true', '1', '2023-10-16T09:37:31', '1', '2026-08-14T01:49:42', 'false'),
(471, '商城首页', '', 2, 1, 449, 'home', 'ep:home-filled', 'mall/home/index', 'MallHome', 0, 'true', 'true', 'true', '', '2023-10-16T12:10:33', '', '2026-08-14T01:49:42', 'false'),
(472, '核销订单', '', 2, 2, 353, 'pick-up-order', 'ep:list', 'mall/trade/delivery/pickUpOrder/index', 'PickUpOrder', 0, 'true', 'true', 'true', '', '2023-10-19T16:09:51', '', '2026-08-14T01:49:42', 'false'),
(473, '优惠活动', '', 1, 99, 235, 'youhui', 'ep:aim', '', '', 0, 'true', 'true', 'true', '1', '2023-10-21T19:23:49', '1', '2026-08-14T01:49:42', 'false'),
(474, '客户管理', '', 2, 10, 480, 'customer', 'fa:address-book-o', 'crm/customer/index', 'CrmCustomer', 0, 'true', 'true', 'true', '', '2023-10-29T09:04:21', '1', '2026-08-14T01:49:42', 'false'),
(475, '客户查询', 'crm:customer:query', 3, 1, 474, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T09:04:21', '', '2026-08-14T01:49:42', 'false'),
(476, '客户创建', 'crm:customer:create', 3, 2, 474, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T09:04:21', '', '2026-08-14T01:49:42', 'false'),
(477, '客户更新', 'crm:customer:update', 3, 3, 474, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T09:04:21', '', '2026-08-14T01:49:42', 'false'),
(478, '客户删除', 'crm:customer:delete', 3, 4, 474, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T09:04:21', '', '2026-08-14T01:49:42', 'false'),
(479, '客户导出', 'crm:customer:export', 3, 5, 474, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T09:04:21', '', '2026-08-14T01:49:42', 'false'),
(480, '园区招商', '', 1, 10, 0, '/crm', 'simple-icons:civicrm', '', '', 0, 'true', 'true', 'true', '1', '2023-10-29T17:08:30', '1', '2026-11-11T09:55:51', 'false'),
(481, '合同管理', '', 2, 50, 480, 'contract', 'ep:notebook', 'crm/contract/index', 'CrmContract', 0, 'true', 'true', 'true', '', '2023-10-29T10:50:41', '1', '2026-08-14T01:49:42', 'false'),
(482, '合同查询', 'crm:contract:query', 3, 1, 481, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T10:50:41', '', '2026-08-14T01:49:42', 'false'),
(483, '合同创建', 'crm:contract:create', 3, 2, 481, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T10:50:41', '', '2026-08-14T01:49:42', 'false'),
(484, '合同更新', 'crm:contract:update', 3, 3, 481, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T10:50:41', '', '2026-08-14T01:49:42', 'false'),
(485, '合同删除', 'crm:contract:delete', 3, 4, 481, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T10:50:41', '', '2026-08-14T01:49:42', 'false'),
(486, '合同导出', 'crm:contract:export', 3, 5, 481, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T10:50:41', '', '2026-08-14T01:49:42', 'false'),
(487, '线索管理', '', 2, 8, 480, 'clue', 'fa:pagelines', 'crm/clue/index', 'CrmClue', 0, 'true', 'true', 'true', '', '2023-10-29T11:06:29', '1', '2026-08-14T01:49:42', 'false'),
(488, '线索查询', 'crm:clue:query', 3, 1, 487, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:06:29', '', '2026-08-14T01:49:42', 'false'),
(489, '线索创建', 'crm:clue:create', 3, 2, 487, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:06:29', '', '2026-08-14T01:49:42', 'false'),
(490, '线索更新', 'crm:clue:update', 3, 3, 487, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:06:29', '', '2026-08-14T01:49:42', 'false'),
(491, '线索删除', 'crm:clue:delete', 3, 4, 487, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:06:29', '', '2026-08-14T01:49:42', 'false'),
(492, '线索导出', 'crm:clue:export', 3, 5, 487, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:06:29', '', '2026-08-14T01:49:42', 'false'),
(493, '商机管理', '', 2, 40, 480, 'business', 'fa:bus', 'crm/business/index', 'CrmBusiness', 0, 'true', 'true', 'true', '', '2023-10-29T11:12:35', '1', '2026-08-14T01:49:42', 'false'),
(494, '商机查询', 'crm:business:query', 3, 1, 493, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:12:35', '', '2026-08-14T01:49:42', 'false'),
(495, '商机创建', 'crm:business:create', 3, 2, 493, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:12:35', '', '2026-08-14T01:49:42', 'false'),
(496, '商机更新', 'crm:business:update', 3, 3, 493, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:12:35', '', '2026-08-14T01:49:42', 'false'),
(497, '商机删除', 'crm:business:delete', 3, 4, 493, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:12:35', '', '2026-08-14T01:49:42', 'false'),
(498, '商机导出', 'crm:business:export', 3, 5, 493, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:12:35', '', '2026-08-14T01:49:42', 'false'),
(499, '联系人管理', '', 2, 20, 480, 'contact', 'fa:address-book-o', 'crm/contact/index', 'CrmContact', 0, 'true', 'true', 'true', '', '2023-10-29T11:14:56', '1', '2026-08-14T01:49:42', 'false'),
(500, '联系人查询', 'crm:contact:query', 3, 1, 499, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:14:56', '', '2026-08-14T01:49:42', 'false'),
(501, '联系人创建', 'crm:contact:create', 3, 2, 499, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:14:56', '', '2026-08-14T01:49:42', 'false'),
(502, '联系人更新', 'crm:contact:update', 3, 3, 499, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:14:56', '', '2026-08-14T01:49:42', 'false'),
(503, '联系人删除', 'crm:contact:delete', 3, 4, 499, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:14:56', '', '2026-08-14T01:49:42', 'false'),
(504, '联系人导出', 'crm:contact:export', 3, 5, 499, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:14:56', '', '2026-08-14T01:49:42', 'false'),
(505, '回款管理', '', 2, 60, 480, 'receivable', 'ep:money', 'crm/receivable/index', 'CrmReceivable', 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '1', '2026-08-14T01:49:42', 'false'),
(506, '回款管理查询', 'crm:receivable:query', 3, 1, 505, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(507, '回款管理创建', 'crm:receivable:create', 3, 2, 505, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(508, '回款管理更新', 'crm:receivable:update', 3, 3, 505, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(509, '回款管理删除', 'crm:receivable:delete', 3, 4, 505, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(510, '回款管理导出', 'crm:receivable:export', 3, 5, 505, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(511, '回款计划', '', 2, 61, 480, 'receivable-plan', 'fa:money', 'crm/receivable/plan/index', 'CrmReceivablePlan', 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '1', '2026-08-14T01:49:42', 'false'),
(512, '回款计划查询', 'crm:receivable-plan:query', 3, 1, 511, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(513, '回款计划创建', 'crm:receivable-plan:create', 3, 2, 511, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(514, '回款计划更新', 'crm:receivable-plan:update', 3, 3, 511, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(515, '回款计划删除', 'crm:receivable-plan:delete', 3, 4, 511, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(516, '回款计划导出', 'crm:receivable-plan:export', 3, 5, 511, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T11:18:09', '', '2026-08-14T01:49:42', 'false'),
(517, '商城装修', '', 2, 20, 235, 'diy-template', 'fa6-solid:brush', 'mall/promotion/diy/template/index', '', 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '1', '2026-08-14T01:49:42', 'false'),
(518, '装修模板', '', 2, 1, 517, 'diy-template', 'fa6-solid:brush', 'mall/promotion/diy/template/index', 'DiyTemplate', 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(519, '装修模板查询', 'promotion:diy-template:query', 3, 1, 518, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(520, '装修模板创建', 'promotion:diy-template:create', 3, 2, 518, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(521, '装修模板更新', 'promotion:diy-template:update', 3, 3, 518, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(522, '装修模板删除', 'promotion:diy-template:delete', 3, 4, 518, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(523, '装修模板使用', 'promotion:diy-template:use', 3, 5, 518, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(524, '装修页面', '', 2, 2, 517, 'diy-page', 'foundation:page-edit', 'mall/promotion/diy/page/index', 'DiyPage', 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(525, '装修页面查询', 'promotion:diy-page:query', 3, 1, 524, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:25', '', '2026-08-14T01:49:42', 'false'),
(526, '装修页面创建', 'promotion:diy-page:create', 3, 2, 524, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:26', '', '2026-08-14T01:49:42', 'false'),
(527, '装修页面更新', 'promotion:diy-page:update', 3, 3, 524, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:26', '', '2026-08-14T01:49:42', 'false'),
(528, '装修页面删除', 'promotion:diy-page:delete', 3, 4, 524, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-10-29T14:19:26', '', '2026-08-14T01:49:42', 'false'),
(529, '三方登录', '', 1, 10, 1, 'social', 'fa:rocket', '', '', 0, 'true', 'true', 'true', '1', '2023-11-04T12:12:01', '1', '2026-08-14T01:49:42', 'false'),
(530, '三方应用', '', 2, 1, 529, 'client', 'ep:set-up', 'system/social/client/index.vue', 'SocialClient', 0, 'true', 'true', 'true', '1', '2023-11-04T12:17:19', '1', '2026-08-14T01:49:42', 'false'),
(531, '三方应用查询', 'system:social-client:query', 3, 1, 530, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-11-04T12:43:12', '1', '2026-08-14T01:49:42', 'false'),
(532, '三方应用创建', 'system:social-client:create', 3, 2, 530, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-11-04T12:43:58', '1', '2026-08-14T01:49:42', 'false'),
(533, '三方应用更新', 'system:social-client:update', 3, 3, 530, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-11-04T12:44:27', '1', '2026-08-14T01:49:42', 'false'),
(534, '三方应用删除', 'system:social-client:delete', 3, 4, 530, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-11-04T12:44:43', '1', '2026-08-14T01:49:42', 'false'),
(535, '三方用户', 'system:social-user:query', 2, 2, 529, 'user', 'ep:avatar', 'system/social/user/index.vue', 'SocialUser', 0, 'true', 'true', 'true', '1', '2023-11-04T14:01:05', '1', '2026-08-14T01:49:42', 'false'),
(536, '主子表（内嵌）', '', 2, 12, 83, 'demo03-inner', 'fa:power-off', 'infra/demo/demo03/inner/index', 'Demo03StudentInner', 0, 'true', 'true', 'true', '', '2023-11-13T04:39:51', '1', '2026-08-14T01:49:42', 'false'),
(537, '单表（增删改查）', '', 2, 1, 83, 'demo01-contact', 'ep:bicycle', 'infra/demo/demo01/index', 'Demo01Contact', 0, 'true', 'true', 'true', '', '2023-11-15T14:42:30', '1', '2026-08-14T01:49:42', 'false'),
(538, '示例联系人查询', 'infra:demo01-contact:query', 3, 1, 537, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-15T14:42:30', '', '2026-08-14T01:49:42', 'false'),
(539, '示例联系人创建', 'infra:demo01-contact:create', 3, 2, 537, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-15T14:42:30', '', '2026-08-14T01:49:42', 'false'),
(540, '示例联系人更新', 'infra:demo01-contact:update', 3, 3, 537, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-15T14:42:30', '', '2026-08-14T01:49:42', 'false'),
(541, '示例联系人删除', 'infra:demo01-contact:delete', 3, 4, 537, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-15T14:42:30', '', '2026-08-14T01:49:42', 'false'),
(542, '示例联系人导出', 'infra:demo01-contact:export', 3, 5, 537, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-15T14:42:30', '', '2026-08-14T01:49:42', 'false'),
(543, '树表（增删改查）', '', 2, 2, 83, 'demo02-category', 'fa:tree', 'infra/demo/demo02/index', 'Demo02Category', 0, 'true', 'true', 'true', '', '2023-11-16T12:18:27', '1', '2026-08-14T01:49:42', 'false'),
(544, '示例分类查询', 'infra:demo02-category:query', 3, 1, 543, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:18:27', '', '2026-08-14T01:49:42', 'false'),
(545, '示例分类创建', 'infra:demo02-category:create', 3, 2, 543, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:18:27', '', '2026-08-14T01:49:42', 'false'),
(546, '示例分类更新', 'infra:demo02-category:update', 3, 3, 543, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:18:27', '', '2026-08-14T01:49:42', 'false'),
(547, '示例分类删除', 'infra:demo02-category:delete', 3, 4, 543, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:18:27', '', '2026-08-14T01:49:42', 'false'),
(548, '示例分类导出', 'infra:demo02-category:export', 3, 5, 543, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:18:27', '', '2026-08-14T01:49:42', 'false'),
(549, '主子表（标准）', '', 2, 10, 83, 'demo03-normal', 'fa:battery-3', 'infra/demo/demo03/normal/index', 'Demo03StudentNormal', 0, 'true', 'true', 'true', '', '2023-11-16T12:53:37', '1', '2026-08-14T01:49:42', 'false'),
(550, '学生查询', 'infra:demo03-student:query', 3, 1, 549, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:53:37', '', '2026-08-14T01:49:42', 'false'),
(551, '学生创建', 'infra:demo03-student:create', 3, 2, 549, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:53:37', '', '2026-08-14T01:49:42', 'false'),
(552, '学生更新', 'infra:demo03-student:update', 3, 3, 549, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:53:37', '', '2026-08-14T01:49:42', 'false'),
(553, '学生删除', 'infra:demo03-student:delete', 3, 4, 549, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:53:37', '', '2026-08-14T01:49:42', 'false'),
(554, '学生导出', 'infra:demo03-student:export', 3, 5, 549, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-16T12:53:37', '', '2026-08-14T01:49:42', 'false'),
(555, '主子表（ERP）', '', 2, 11, 83, 'demo03-erp', 'ep:calendar', 'infra/demo/demo03/erp/index', 'Demo03StudentERP', 0, 'true', 'true', 'true', '', '2023-11-16T15:50:59', '1', '2026-08-14T01:49:42', 'false'),
(556, '客户公海配置', '', 2, 0, 564, 'customer-pool-config', 'ep:data-analysis', 'crm/customer/poolConfig/index', 'CrmCustomerPoolConfig', 0, 'true', 'true', 'true', '', '2023-11-18T13:33:31', '1', '2026-08-14T01:49:42', 'false'),
(557, '客户公海配置保存', 'crm:customer-pool-config:update', 3, 1, 556, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-18T13:33:31', '', '2026-08-14T01:49:42', 'false'),
(558, '客户限制配置', '', 2, 1, 564, 'customer-limit-config', 'ep:avatar', 'crm/customer/limitConfig/index', 'CrmCustomerLimitConfig', 0, 'true', 'true', 'true', '', '2023-11-18T13:33:53', '1', '2026-08-14T01:49:42', 'false'),
(559, '客户限制配置查询', 'crm:customer-limit-config:query', 3, 1, 558, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-18T13:33:53', '', '2026-08-14T01:49:42', 'false'),
(560, '客户限制配置创建', 'crm:customer-limit-config:create', 3, 2, 558, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-18T13:33:53', '', '2026-08-14T01:49:42', 'false'),
(561, '客户限制配置更新', 'crm:customer-limit-config:update', 3, 3, 558, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-18T13:33:53', '', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(562, '客户限制配置删除', 'crm:customer-limit-config:delete', 3, 4, 558, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-18T13:33:53', '', '2026-08-14T01:49:42', 'false'),
(563, '客户限制配置导出', 'crm:customer-limit-config:export', 3, 5, 558, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-11-18T13:33:53', '', '2026-08-14T01:49:42', 'false'),
(564, '系统配置', '', 1, 999, 480, 'config', 'ep:connection', '', '', 0, 'true', 'true', 'true', '1', '2023-11-18T21:58', '1', '2026-08-14T01:49:42', 'false'),
(565, 'WebSocket', '', 2, 5, 2, 'websocket', 'ep:connection', 'infra/webSocket/index', 'InfraWebSocket', 0, 'true', 'true', 'true', '1', '2023-11-23T19:41:55', '1', '2026-08-14T01:49:42', 'false'),
(566, '产品管理', '', 2, 80, 480, 'product', 'fa:product-hunt', 'crm/product/index', 'CrmProduct', 0, 'true', 'true', 'true', '1', '2023-12-05T22:45:26', '1', '2026-08-14T01:49:42', 'false'),
(567, '产品查询', 'crm:product:query', 3, 1, 566, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-05T22:47:16', '1', '2026-08-14T01:49:42', 'false'),
(568, '产品创建', 'crm:product:create', 3, 2, 566, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-05T22:47:41', '1', '2026-08-14T01:49:42', 'false'),
(569, '产品更新', 'crm:product:update', 3, 3, 566, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-05T22:48:03', '1', '2026-08-14T01:49:42', 'false'),
(570, '产品删除', 'crm:product:delete', 3, 4, 566, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-05T22:48:17', '1', '2026-08-14T01:49:42', 'false'),
(571, '产品导出', 'crm:product:export', 3, 5, 566, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-05T22:48:29', '1', '2026-08-14T01:49:42', 'false'),
(572, '产品分类配置', '', 2, 3, 564, 'product/category', 'fa-solid:window-restore', 'crm/product/category/index', 'CrmProductCategory', 0, 'true', 'true', 'true', '1', '2023-12-06T12:52:36', '1', '2026-08-14T01:49:42', 'false'),
(573, '产品分类查询', 'crm:product-category:query', 3, 1, 572, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-06T12:53:23', '1', '2026-08-14T01:49:42', 'false'),
(574, '产品分类创建', 'crm:product-category:create', 3, 2, 572, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-06T12:53:41', '1', '2026-08-14T01:49:42', 'false'),
(575, '产品分类更新', 'crm:product-category:update', 3, 3, 572, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-06T12:53:59', '1', '2026-08-14T01:49:42', 'false'),
(576, '产品分类删除', 'crm:product-category:delete', 3, 4, 572, '', '', '', '', 0, 'true', 'true', 'true', '1', '2023-12-06T12:54:14', '1', '2026-08-14T01:49:42', 'false'),
(577, '关联商机', 'crm:contact:create-business', 3, 10, 499, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-01-02T17:28:25', '1', '2026-08-14T01:49:42', 'false'),
(578, '取关商机', 'crm:contact:delete-business', 3, 11, 499, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-01-02T17:28:43', '1', '2026-08-14T01:49:42', 'false'),
(579, '商品统计', '', 2, 3, 445, 'product', 'fa:product-hunt', 'mall/statistics/product/index', 'ProductStatistics', 0, 'true', 'true', 'true', '', '2023-12-15T18:54:28', '1', '2026-08-14T01:49:42', 'false'),
(580, '客户公海', '', 2, 30, 480, 'customer/pool', 'fa-solid:swimming-pool', 'crm/customer/pool/index', 'CrmCustomerPool', 0, 'true', 'true', 'true', '1', '2024-01-15T21:29:34', '1', '2026-08-14T01:49:42', 'false'),
(581, '订单查询', 'trade:order:query', 3, 1, 270, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-01-16T08:52', '1', '2026-08-14T01:49:42', 'false'),
(582, '订单更新', 'trade:order:update', 3, 2, 270, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-01-16T08:52:21', '1', '2026-08-14T01:49:42', 'false'),
(583, '支付&退款案例', '', 2, 1, 349, 'order', 'fa:paypal', 'pay/demo/order/index', '', 0, 'true', 'true', 'true', '1', '2024-01-18T23:45', '1', '2026-08-14T01:49:42', 'false'),
(584, '提现转账案例', '', 2, 2, 349, 'transfer', 'fa:transgender-alt', 'pay/demo/withdraw/index', '', 0, 'true', 'true', 'true', '1', '2024-01-18T23:51:16', '1', '2026-08-14T01:49:42', 'false'),
(585, '钱包管理', '', 1, 4, 114, 'wallet', 'ep:wallet', '', '', 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '1', '2026-08-14T01:49:42', 'false'),
(586, '充值套餐', '', 2, 2, 585, 'wallet-recharge-package', 'fa:leaf', 'pay/wallet/rechargePackage/index', 'WalletRechargePackage', 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(587, '钱包充值套餐查询', 'pay:wallet-recharge-package:query', 3, 1, 586, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(588, '钱包充值套餐创建', 'pay:wallet-recharge-package:create', 3, 2, 586, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(589, '钱包充值套餐更新', 'pay:wallet-recharge-package:update', 3, 3, 586, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(590, '钱包充值套餐删除', 'pay:wallet-recharge-package:delete', 3, 4, 586, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(591, '钱包余额', '', 2, 1, 585, 'wallet-balance', 'fa:leaf', 'pay/wallet/balance/index', 'WalletBalance', 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(592, '钱包余额查询', 'pay:wallet:query', 3, 1, 591, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(593, '转账订单', '', 2, 3, 114, 'transfer', 'ep:credit-card', 'pay/transfer/index', 'PayTransfer', 0, 'true', 'true', 'true', '', '2023-12-29T02:32:54', '', '2026-08-14T01:49:42', 'false'),
(594, '数据统计', '', 1, 200, 480, 'statistics', 'ep:data-line', '', '', 0, 'true', 'true', 'true', '1', '2024-01-26T22:50:35', '1', '2026-08-14T01:49:42', 'false'),
(595, '排行榜', 'crm:statistics-rank:query', 2, 1, 594, 'ranking', 'fa:area-chart', 'crm/statistics/rank/index', 'CrmStatisticsRank', 0, 'true', 'true', 'true', '1', '2024-01-26T22:52:09', '1', '2026-08-14T01:49:42', 'false'),
(596, '客户导入', 'crm:customer:import', 3, 6, 474, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-01T13:09', '1', '2026-08-14T01:49:42', 'false'),
(735, '待办事项', '', 2, 0, 480, 'backlog', 'fa-solid:tasks', 'crm/backlog/index', 'CrmBacklog', 0, 'true', 'true', 'true', '1', '2024-02-17T17:17:11', '1', '2026-08-14T01:49:42', 'false'),
(737, '商机状态配置', '', 2, 4, 564, 'business-status', 'fa-solid:charging-station', 'crm/business/status/index', 'CrmBusinessStatus', 0, 'true', 'true', 'true', '1', '2024-02-21T20:15:17', '1', '2026-08-14T01:49:42', 'false'),
(738, '商机状态查询', 'crm:business-status:query', 3, 1, 737, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-21T20:35:36', '1', '2026-08-14T01:49:42', 'false'),
(739, '商机状态创建', 'crm:business-status:create', 3, 2, 737, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-21T20:35:57', '1', '2026-08-14T01:49:42', 'false'),
(740, '商机状态更新', 'crm:business-status:update', 3, 3, 737, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-21T20:36:21', '1', '2026-08-14T01:49:42', 'false'),
(741, '商机状态删除', 'crm:business-status:delete', 3, 4, 737, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-21T20:36:36', '1', '2026-08-14T01:49:42', 'false'),
(742, '合同配置', '', 2, 5, 564, 'contract-config', 'ep:connection', 'crm/contract/config/index', 'CrmContractConfig', 0, 'true', 'true', 'true', '1', '2024-02-24T16:44:40', '1', '2026-08-14T01:49:42', 'false'),
(743, '客户公海配置查询', 'crm:customer-pool-config:query', 3, 2, 556, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-24T16:45:19', '1', '2026-08-14T01:49:42', 'false'),
(744, '合同配置更新', 'crm:contract-config:update', 3, 1, 742, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-24T16:45:56', '1', '2026-08-14T01:49:42', 'false'),
(745, '合同配置查询', 'crm:contract-config:query', 3, 2, 742, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-02-24T16:46:16', '1', '2026-08-14T01:49:42', 'false'),
(746, '客户分析', 'crm:statistics-customer:query', 2, 0, 594, 'customer', 'ep:avatar', 'crm/statistics/customer/index.vue', 'CrmStatisticsCustomer', 0, 'true', 'true', 'true', '1', '2024-03-09T16:43:56', '1', '2026-08-14T01:49:42', 'false'),
(747, '抄送我的', 'bpm:process-instance-cc:query', 2, 30, 163, 'copy', 'ep:copy-document', 'bpm/task/copy/index', 'BpmProcessInstanceCopy', 0, 'true', 'true', 'true', '1', '2024-03-17T21:50:23', '1', '2026-08-14T01:49:42', 'false'),
(748, '流程分类', '', 2, 3, 149, 'category', 'fa:object-ungroup', 'bpm/category/index', 'BpmCategory', 0, 'true', 'true', 'true', '', '2024-03-08T02:00:51', '1', '2026-08-14T01:49:42', 'false'),
(749, '分类查询', 'bpm:category:query', 3, 1, 748, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-03-08T02:00:51', '1', '2026-08-14T01:49:42', 'false'),
(750, '分类创建', 'bpm:category:create', 3, 2, 748, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-03-08T02:00:51', '1', '2026-08-14T01:49:42', 'false'),
(751, '分类更新', 'bpm:category:update', 3, 3, 748, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-03-08T02:00:51', '1', '2026-08-14T01:49:42', 'false'),
(752, '分类删除', 'bpm:category:delete', 3, 4, 748, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-03-08T02:00:51', '1', '2026-08-14T01:49:42', 'false'),
(753, '发起流程', '', 2, 0, 163, 'create', 'fa-solid:grin-stars', 'bpm/processInstance/create/index', 'BpmProcessInstanceCreate', 0, 'true', 'false', 'true', '1', '2024-03-19T19:46:05', '1', '2026-08-14T01:49:42', 'false'),
(754, '流程实例', '', 2, 10, 149, 'process-instance/manager', 'fa:square', 'bpm/processInstance/manager/index', 'BpmProcessInstanceManager', 0, 'true', 'true', 'true', '1', '2024-03-21T23:57:30', '1', '2026-08-14T01:49:42', 'false'),
(755, '流程实例的查询（管理员）', 'bpm:process-instance:manager-query', 3, 1, 754, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-03-22T08:18:27', '1', '2026-08-14T01:49:42', 'false'),
(756, '流程实例的取消（管理员）', 'bpm:process-instance:cancel-by-admin', 3, 2, 754, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-03-22T08:19:25', '1', '2026-08-14T01:49:42', 'false'),
(757, '流程任务', '', 2, 11, 149, 'process-tasnk', 'ep:collection-tag', 'bpm/task/manager/index', 'BpmManagerTask', 0, 'true', 'true', 'true', '1', '2024-03-22T08:43:22', '1', '2026-08-14T01:49:42', 'false'),
(758, '流程任务的查询（管理员）', 'bpm:task:manager-query', 3, 1, 757, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-03-22T08:43:49', '1', '2026-08-14T01:49:42', 'false'),
(759, '流程监听器', '', 2, 5, 149, 'process-listener', 'fa:assistive-listening-systems', 'bpm/processListener/index', 'BpmProcessListener', 0, 'true', 'true', 'true', '', '2024-03-09T16:05:34', '1', '2026-08-14T01:49:42', 'false'),
(760, '流程监听器查询', 'bpm:process-listener:query', 3, 1, 759, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T16:05:34', '', '2026-08-14T01:49:42', 'false'),
(761, '流程监听器创建', 'bpm:process-listener:create', 3, 2, 759, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T16:05:34', '', '2026-08-14T01:49:42', 'false'),
(762, '流程监听器更新', 'bpm:process-listener:update', 3, 3, 759, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T16:05:34', '', '2026-08-14T01:49:42', 'false'),
(763, '流程监听器删除', 'bpm:process-listener:delete', 3, 4, 759, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T16:05:34', '', '2026-08-14T01:49:42', 'false'),
(764, '流程表达式', '', 2, 6, 149, 'process-expression', 'fa:wpexplorer', 'bpm/processExpression/index', 'BpmProcessExpression', 0, 'true', 'true', 'true', '', '2024-03-09T22:35:08', '1', '2026-08-14T01:49:42', 'false'),
(765, '流程表达式查询', 'bpm:process-expression:query', 3, 1, 764, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T22:35:08', '', '2026-08-14T01:49:42', 'false'),
(766, '流程表达式创建', 'bpm:process-expression:create', 3, 2, 764, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T22:35:08', '', '2026-08-14T01:49:42', 'false'),
(767, '流程表达式更新', 'bpm:process-expression:update', 3, 3, 764, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T22:35:08', '', '2026-08-14T01:49:42', 'false'),
(768, '流程表达式删除', 'bpm:process-expression:delete', 3, 4, 764, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-03-09T22:35:08', '', '2026-08-14T01:49:42', 'false'),
(769, '员工业绩', 'crm:statistics-performance:query', 2, 3, 594, 'performance', 'ep:dish-dot', 'crm/statistics/performance/index', 'CrmStatisticsPerformance', 0, 'true', 'true', 'true', '1', '2024-04-05T13:49:20', '1', '2026-08-14T01:49:42', 'false'),
(770, '客户画像', 'crm:statistics-portrait:query', 2, 4, 594, 'portrait', 'ep:picture', 'crm/statistics/portrait/index', 'CrmStatisticsPortrait', 0, 'true', 'true', 'true', '1', '2024-04-05T13:57:40', '1', '2026-08-14T01:49:42', 'false'),
(771, '销售漏斗', 'crm:statistics-funnel:query', 2, 5, 594, 'funnel', 'ep:grape', 'crm/statistics/funnel/index', 'CrmStatisticsFunnel', 0, 'true', 'true', 'true', '1', '2024-04-13T10:53:26', '1', '2026-08-14T01:49:42', 'false'),
(772, '消息中心', '', 1, 7, 1, 'messages', 'ep:chat-dot-round', '', '', 0, 'true', 'true', 'true', '1', '2024-04-22T23:54:30', '1', '2026-08-14T01:49:42', 'false'),
(773, '监控中心', '', 1, 10, 2, 'monitors', 'ep:monitor', '', '', 0, 'true', 'true', 'true', '1', '2024-04-23T00:04:44', '1', '2026-08-14T01:49:42', 'false'),
(774, '领取公海客户', 'crm:customer:receive', 3, 1, 580, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:47:45', '1', '2026-08-14T01:49:42', 'false'),
(775, '分配公海客户', 'crm:customer:distribute', 3, 2, 580, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:48:05', '1', '2026-08-14T01:49:42', 'false'),
(776, '商品统计查询', 'statistics:product:query', 3, 1, 579, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:50:05', '1', '2026-08-14T01:49:42', 'false'),
(777, '商品统计导出', 'statistics:product:export', 3, 2, 579, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:50:26', '1', '2026-08-14T01:49:42', 'false'),
(778, '支付渠道查询', 'pay:channel:query', 3, 10, 118, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:53:01', '1', '2026-08-14T01:49:42', 'false'),
(779, '支付渠道创建', 'pay:channel:create', 3, 11, 118, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:53:18', '1', '2026-08-14T01:49:42', 'false'),
(780, '支付渠道更新', 'pay:channel:update', 3, 12, 118, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:53:32', '1', '2026-08-14T01:49:42', 'false'),
(781, '支付渠道删除', 'pay:channel:delete', 3, 13, 118, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:54:34', '1', '2026-08-14T01:49:42', 'false'),
(782, '商品收藏查询', 'product:favorite:query', 3, 10, 220, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:55:47', '1', '2026-08-14T01:49:42', 'false'),
(783, '商品浏览查询', 'product:browse-history:query', 3, 20, 220, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:57:43', '1', '2026-08-14T01:49:42', 'false'),
(784, '售后同意', 'trade:after-sale:agree', 3, 2, 267, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:58:40', '1', '2026-08-14T01:49:42', 'false'),
(785, '售后不同意', 'trade:after-sale:disagree', 3, 3, 267, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T19:59:03', '1', '2026-08-14T01:49:42', 'false'),
(786, '售后确认退货', 'trade:after-sale:receive', 3, 4, 267, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T20:00:07', '1', '2026-08-14T01:49:42', 'false'),
(787, '售后确认退款', 'trade:after-sale:refund', 3, 5, 267, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T20:00:24', '1', '2026-08-14T01:49:42', 'false'),
(789, '会员等级记录查询', 'member:level-record:query', 3, 10, 412, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T20:02:32', '1', '2026-08-14T01:49:42', 'false'),
(790, '会员经验记录查询', 'member:experience-record:query', 3, 11, 412, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-04-24T20:02:51', '1', '2026-08-14T01:49:42', 'false'),
(830, '客服中心', '', 2, 100, 449, 'kefu', 'fa-solid:user-alt', 'mall/promotion/kefu/index', 'KeFu', 0, 'true', 'true', 'true', '1', '2024-07-17T23:49:05', '1', '2026-08-14T01:49:42', 'false'),
(835, '会话查询', 'promotion:kefu-conversation:query', 3, 1, 830, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-08-31T09:17:52', '1', '2026-08-14T01:49:42', 'false'),
(836, '会话更新', 'promotion:kefu-conversation:update', 3, 2, 830, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-08-31T09:18:15', '1', '2026-08-14T01:49:42', 'false'),
(837, '消息查询', 'promotion:kefu-message:query', 3, 10, 830, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-08-31T09:18:42', '1', '2026-08-14T01:49:42', 'false'),
(838, '会话删除', 'promotion:kefu-conversation:delete', 3, 3, 830, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-08-31T09:19:51', '1', '2026-08-14T01:49:42', 'false'),
(839, '消息发送', 'promotion:kefu-message:send', 3, 12, 830, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-08-31T09:20:06', '1', '2026-08-14T01:49:42', 'false'),
(840, '消息更新', 'promotion:kefu-message:update', 3, 11, 830, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-08-31T09:20:22', '1', '2026-08-14T01:49:42', 'false'),
(841, '积分商城', '', 2, 5, 235, 'point-activity', 'ep:bowl', 'mall/promotion/point/activity/index', 'PointActivity', 0, 'true', 'true', 'true', '', '2024-09-21T05:36:42', '1', '2026-08-14T01:49:42', 'false'),
(842, '积分商城活动查询', 'promotion:point-activity:query', 3, 1, 841, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-21T05:36:42', '1', '2026-08-14T01:49:42', 'false'),
(843, '积分商城活动创建', 'promotion:point-activity:create', 3, 2, 841, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-21T05:36:42', '1', '2026-08-14T01:49:42', 'false'),
(844, '积分商城活动更新', 'promotion:point-activity:update', 3, 3, 841, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-21T05:36:42', '1', '2026-08-14T01:49:42', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(845, '积分商城活动删除', 'promotion:point-activity:delete', 3, 4, 841, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-21T05:36:42', '1', '2026-08-14T01:49:42', 'false'),
(846, '积分商城活动导出', 'promotion:point-activity:export', 3, 5, 841, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-21T05:36:42', '1', '2026-08-14T01:49:42', 'false'),
(847, '创建推广员', 'trade:brokerage-user:create', 3, 7, 433, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-12-01T14:32:39', '1', '2026-08-14T01:49:42', 'false'),
(848, '流程清理', 'bpm:model:clean', 3, 7, 156, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-01-17T19:32:06', '1', '2026-08-14T01:49:42', 'false'),
(849, '积分商城活动关闭', 'promotion:point-activity:close', 3, 6, 841, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-01-23T20:23:34', '1', '2026-08-14T01:49:42', 'false'),
(860, '智慧物联', '', 1, 500, 0, '/iot', 'fa-solid:hdd', '', '', 0, 'true', 'true', 'true', '1', '2024-08-10T09:55:28', '1', '2026-11-10T18:06:30', 'false'),
(861, '设备接入', '', 1, 2, 860, 'device', 'ep:platform', '', '', 0, 'true', 'true', 'true', '1', '2024-08-10T09:57:56', '1', '2026-08-14T01:49:42', 'false'),
(862, '产品管理', '', 2, 1, 861, 'product', 'fa-solid:tools', 'iot/product/product/index', 'IoTProduct', 0, 'true', 'true', 'true', '', '2024-08-10T02:38:02', '1', '2026-08-14T01:49:42', 'false'),
(863, '产品查询', 'iot:product:query', 3, 1, 862, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-08-10T02:38:02', '', '2026-08-14T01:49:42', 'false'),
(864, '产品创建', 'iot:product:create', 3, 2, 862, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-08-10T02:38:02', '', '2026-08-14T01:49:42', 'false'),
(865, '产品更新', 'iot:product:update', 3, 3, 862, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-08-10T02:38:02', '', '2026-08-14T01:49:42', 'false'),
(866, '产品删除', 'iot:product:delete', 3, 4, 862, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-08-10T02:38:02', '', '2026-08-14T01:49:42', 'false'),
(867, '产品导出', 'iot:product:export', 3, 5, 862, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-08-10T02:38:02', '', '2026-08-14T01:49:42', 'false'),
(868, '设备管理', '', 2, 2, 861, 'device', 'fa:mobile', 'iot/device/device/index', 'IoTDevice', 0, 'true', 'true', 'true', '', '2024-09-16T18:48:19', '1', '2026-08-14T01:49:42', 'false'),
(869, '设备查询', 'iot:device:query', 3, 1, 868, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-16T18:48:19', '1', '2026-08-14T01:49:42', 'false'),
(870, '设备创建', 'iot:device:create', 3, 2, 868, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-16T18:48:19', '1', '2026-08-14T01:49:42', 'false'),
(871, '设备更新', 'iot:device:update', 3, 3, 868, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-16T18:48:19', '1', '2026-08-14T01:49:42', 'false'),
(872, '设备删除', 'iot:device:delete', 3, 4, 868, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-16T18:48:19', '1', '2026-08-14T01:49:42', 'false'),
(873, '设备导出', 'iot:device:export', 3, 5, 868, '', '', '', '', 0, 'true', 'true', 'true', '', '2024-09-16T18:48:19', '1', '2026-08-14T01:49:42', 'false'),
(874, '产品分类', '', 2, 3, 861, 'product-category', 'ep:notebook', 'iot/product/category/index', 'IotProductCategory', 0, 'true', 'true', 'true', '', '2024-12-07T16:01:35', '1', '2026-08-14T01:49:42', 'false'),
(875, '产品分类查询', 'iot:product-category:query', 3, 1, 874, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-07T16:01:35', '', '2026-08-14T01:49:42', 'false'),
(876, '产品分类创建', 'iot:product-category:create', 3, 2, 874, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-07T16:01:35', '', '2026-08-14T01:49:42', 'false'),
(877, '产品分类更新', 'iot:product-category:update', 3, 3, 874, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-07T16:01:35', '', '2026-08-14T01:49:42', 'false'),
(878, '产品分类删除', 'iot:product-category:delete', 3, 4, 874, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-07T16:01:35', '', '2026-08-14T01:49:42', 'false'),
(885, '设备分组', '', 2, 3, 861, 'device-group', 'fa-solid:layer-group', 'iot/device/group/index', 'IotDeviceGroup', 0, 'true', 'true', 'true', '', '2024-12-14T17:08:29', '1', '2026-08-14T01:49:42', 'false'),
(886, '设备分组查询', 'iot:device-group:query', 3, 1, 885, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-14T17:08:29', '', '2026-08-14T01:49:42', 'false'),
(887, '设备分组创建', 'iot:device-group:create', 3, 2, 885, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-14T17:08:29', '', '2026-08-14T01:49:42', 'false'),
(888, '设备分组更新', 'iot:device-group:update', 3, 3, 885, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-14T17:08:29', '', '2026-08-14T01:49:42', 'false'),
(889, '设备分组删除', 'iot:device-group:delete', 3, 4, 885, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-14T17:08:29', '', '2026-08-14T01:49:42', 'false'),
(890, '设备导入', 'iot:device:import', 3, 6, 868, '', '', '', '', 0, 'true', 'true', 'true', '1', '2024-12-15T10:35:47', '1', '2026-08-14T01:49:42', 'false'),
(891, '产品物模型', '', 2, 99, 861, 'thing-model', 'ep:mostly-cloudy', 'iot/thingmodel/index', 'IoTThingModel', 0, 'false', 'false', 'false', '', '2024-12-16T17:17:50', '1', '2026-08-14T01:49:42', 'false'),
(892, '产品物模型功能查询', 'iot:thing-model:query', 3, 1, 891, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-16T17:17:51', '', '2026-08-14T01:49:42', 'false'),
(893, '产品物模型功能创建', 'iot:thing-model:create', 3, 2, 891, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-16T17:17:52', '', '2026-08-14T01:49:42', 'false'),
(894, '产品物模型功能更新', 'iot:thing-model:update', 3, 3, 891, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-16T17:17:52', '', '2026-08-14T01:49:42', 'false'),
(895, '产品物模型功能删除', 'iot:thing-model:delete', 3, 4, 891, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-16T17:17:52', '', '2026-08-14T01:49:42', 'false'),
(896, '产品物模型功能导出', 'iot:thing-model:export', 3, 5, 891, '', '', '', NULL, 0, 'true', 'true', 'true', '', '2024-12-16T17:17:53', '', '2026-08-14T01:49:42', 'false'),
(897, '设备消息发送', 'iot:device:message-send', 3, 12, 868, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-01-28T04:40:16', '1', '2026-08-14T01:49:42', 'false'),
(898, '设备属性查询', 'iot:device:property-query', 3, 10, 868, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-01-28T11:52:54', '1', '2026-08-14T01:49:42', 'false'),
(899, '设备消息查询', 'iot:device:message-query', 3, 11, 868, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-01-28T11:53:22', '1', '2026-08-14T01:49:42', 'false'),
(901, '运维管理', '', 1, 4, 860, 'operation', 'fa:align-center', '', '', 0, 'true', 'true', 'true', '1', '2025-02-05T22:21:37', '"1"', '2026-08-14T01:49:42', 'false'),
(902, '规则引擎', '', 1, 3, 860, 'rule', 'fa-solid:cogs', '', '', 0, 'true', 'true', 'true', '1', '2025-02-11T14:10:54', '1', '2026-08-14T01:49:42', 'false'),
(903, '场景联动', '', 2, 1, 902, 'scene', 'ep:link', 'iot/rule/scene/index', 'IoTSceneRule', 0, 'true', 'true', 'true', '1', '2025-02-11T14:12:44', '"1"', '2026-08-14T01:49:42', 'false'),
(904, 'IoT 首页', '', 2, 1, 860, 'home', 'ep:home-filled', 'iot/home/index', 'IotHome', 0, 'true', 'true', 'true', '1', '2025-02-27T08:39:35', '1', '2026-08-14T01:49:42', 'false'),
(905, '数据流转', '', 2, 2, 902, 'data-rule', 'ep:guide', 'iot/rule/data/index', 'IoTDataRule', 0, 'true', 'true', 'true', '', '2025-03-09T13:47:11', '"1"', '2026-08-14T01:49:42', 'false'),
(906, '数据流转规则查询', 'iot:data-rule:query', 3, 1, 905, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-03-09T13:47:11', '1', '2026-08-14T01:49:42', 'false'),
(907, '数据流转规则创建', 'iot:data-rule:create', 3, 2, 905, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-03-09T13:47:11', '1', '2026-08-14T01:49:42', 'false'),
(908, '数据流转规则更新', 'iot:data-rule:update', 3, 3, 905, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-03-09T13:47:11', '1', '2026-08-14T01:49:42', 'false'),
(909, '数据流转规则删除', 'iot:data-rule:delete', 3, 4, 905, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-03-09T13:47:12', '1', '2026-08-14T01:49:42', 'false'),
(920, '租户切换', 'system:tenant:visit', 3, 999, 129, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-05-05T15:25:32', '1', '2026-08-14T01:49:42', 'false'),
(921, '转账订单查询', 'pay:transfer:query', 3, 1, 593, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-05-08T12:46:53', '1', '2026-08-14T01:49:42', 'false'),
(922, '转账订单导出', 'pay:transfer:export', 3, 2, 593, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-05-10T17:00:28', '1', '2026-08-14T01:49:42', 'false'),
(923, '场景联动查询', 'iot:rule-scene:query', 3, 1, 903, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-20T16:53:01', '1', '2026-08-14T01:49:42', 'false'),
(924, '场景联动创建', 'iot:rule-scene:create', 3, 2, 903, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-20T16:54:31', '1', '2026-08-14T01:49:42', 'false'),
(925, '场景联动更新', 'iot:rule-scene:update', 3, 3, 903, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-20T16:54:47', '1', '2026-08-14T01:49:42', 'false'),
(926, '场景联动删除', 'iot:rule-scene:delete', 3, 4, 903, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-20T16:55:04', '1', '2026-08-14T01:49:42', 'false'),
(927, '场景联动导出', 'iot:rule-scene:export', 3, 5, 903, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-20T16:57:56', '1', '2026-08-14T01:49:42', 'false'),
(928, '数据流转目的查询', 'iot:data-sink:query', 3, 11, 905, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-24T20:48:40', '1', '2026-08-14T01:49:42', 'false'),
(929, '数据流转目的创建', 'iot:data-sink:create', 3, 12, 905, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-24T20:48:57', '1', '2026-08-14T01:49:42', 'false'),
(930, '数据流转目的更新', 'iot:data-sink:update', 3, 13, 905, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-24T20:49:10', '1', '2026-08-14T01:49:42', 'false'),
(931, '数据流转目的删除', 'iot:data-sink:delete', 3, 14, 905, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-06-24T20:49:23', '1', '2026-08-14T01:49:42', 'false'),
(932, '告警配置', '', 2, 1, 938, 'config', 'fa:connectdevelop', 'iot/alert/config/index', 'IotAlertConfig', 0, 'true', 'true', 'true', '', '2025-06-27T14:28:59', '1', '2026-08-14T01:49:42', 'false'),
(933, '告警配置查询', 'iot:alert-config:query', 3, 1, 932, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-27T14:28:59', '1', '2026-08-14T01:49:42', 'false'),
(934, '告警配置创建', 'iot:alert-config:create', 3, 2, 932, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-27T14:28:59', '1', '2026-08-14T01:49:42', 'false'),
(935, '告警配置更新', 'iot:alert-config:update', 3, 3, 932, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-27T14:28:59', '1', '2026-08-14T01:49:42', 'false'),
(936, '告警配置删除', 'iot:alert-config:delete', 3, 4, 932, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-27T14:29', '1', '2026-08-14T01:49:42', 'false'),
(938, '告警中心', '', 1, 3, 860, 'alert', 'fa:soundcloud', '', '', 0, 'true', 'true', 'true', '1', '2025-06-27T22:30:04', '1', '2026-08-14T01:49:42', 'false'),
(939, '告警记录', '', 2, 2, 938, 'record', 'fa-solid:record-vinyl', 'iot/alert/record/index', 'IotAlertRecord', 0, 'true', 'true', 'true', '', '2025-06-28T07:59:32', '1', '2026-08-14T01:49:42', 'false'),
(940, '告警记录查询', 'iot:alert-record:query', 3, 1, 939, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-28T07:59:32', '1', '2026-08-14T01:49:42', 'false'),
(941, '告警记录处理', 'iot:alert-record:process', 3, 2, 939, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-28T07:59:32', '1', '2026-08-14T01:49:42', 'false'),
(942, 'OTA 固件', '', 2, 1, 901, 'ota/firmware', 'fa-solid:award', 'iot/ota/firmware/index', 'IoTOtaFirmware', 0, 'true', 'true', 'true', '', '2025-06-30T07:50:29', '"1"', '2026-08-14T01:49:42', 'false'),
(943, 'OTA 固件查询', 'iot:ota-firmware:query', 3, 1, 942, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-30T07:50:29', '"1"', '2026-08-14T01:49:42', 'false'),
(944, 'OTA 固件创建', 'iot:ota-firmware:create', 3, 2, 942, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-30T07:50:29', '"1"', '2026-08-14T01:49:42', 'false'),
(945, 'OTA 固件更新', 'iot:ota-firmware:update', 3, 3, 942, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-30T07:50:29', '"1"', '2026-08-14T01:49:42', 'false'),
(946, 'OTA 固件删除', 'iot:ota-firmware:delete', 3, 4, 942, '', '', '', '', 0, 'true', 'true', 'true', '', '2025-06-30T07:50:29', '"1"', '2026-08-14T01:49:42', 'false'),
(947, 'OTA 升级任务查询', 'iot:ota-task:query', 3, 11, 942, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-07-02T23:56:56', '1', '2026-08-14T01:49:42', 'false'),
(948, 'OTA 升级任务取消', 'iot:ota-task:cancel', 3, 13, 942, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-07-02T23:57:26', '1', '2026-08-14T01:49:42', 'false'),
(949, 'OTA 升级任务创建', 'iot:ota-task:create', 3, 12, 942, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-07-02T23:57:52', '1', '2026-08-14T01:49:42', 'false'),
(950, 'OTA 升级记录查询', 'iot:ota-task-record:query', 3, 21, 942, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-07-02T23:58:30', '1', '2026-08-14T01:49:42', 'false'),
(951, 'OTA 升级记录取消', 'iot:ota-task-record:cancel', 3, 23, 942, '', '', '', '', 0, 'true', 'true', 'true', '1', '2025-07-02T23:59:18', '1', '2026-08-14T01:49:42', 'false'),
(1449, '产品分析', 'crm:statistics-product:query', 2, 6, 594, 'product', 'ep:goods', 'crm/statistics/product/index', 'CrmStatisticsProduct', 0, 'true', 'true', 'true', '1', '2026-07-04T19:23:02', '1', '2026-08-14T01:49:42', 'false'),
(1450, '业绩达成', 'crm:statistics-performance-target:query', 2, 7, 594, 'performance-target', 'ep:aim', 'crm/statistics/performanceTarget/index', 'CrmStatisticsPerformanceTarget', 0, 'true', 'true', 'true', '1', '2026-07-04T19:23:02', '1', '2026-08-14T01:49:42', 'false'),
(1451, '业绩目标设置', 'crm:performance-config:query', 2, 6, 564, 'performance-config', 'ep:setting', 'crm/performance/config/index', 'CrmPerformanceConfig', 0, 'true', 'true', 'true', '1', '2026-07-05T00:00', '1', '2026-08-14T01:49:42', 'false'),
(1452, '业绩目标查询', 'crm:performance-config:query', 3, 1, 1451, '', '', '', '', 0, 'true', 'true', 'true', '1', '2026-07-05T00:00', '1', '2026-08-14T01:49:42', 'false'),
(1453, '业绩目标创建', 'crm:performance-config:create', 3, 2, 1451, '', '', '', '', 0, 'true', 'true', 'true', '1', '2026-07-05T00:00', '1', '2026-08-14T01:49:42', 'false'),
(1454, '业绩目标更新', 'crm:performance-config:update', 3, 3, 1451, '', '', '', '', 0, 'true', 'true', 'true', '1', '2026-07-05T00:00', '1', '2026-08-14T01:49:42', 'false'),
(1455, '业绩目标删除', 'crm:performance-config:delete', 3, 4, 1451, '', '', '', '', 0, 'true', 'true', 'true', '1', '2026-07-05T00:00', '1', '2026-08-14T01:49:42', 'false'),
(1895, '账簿管理', '', 1, 20, 1894, 'ledger', 'ep:notebook', NULL, NULL, 0, 'true', 'true', 'true', '1', '2026-08-02T01:30:15', '1', '2026-08-14T01:49:42', 'false'),
(1951, '设置管理', '', 1, 50, 1894, 'config', 'ep:setting', NULL, NULL, 0, 'true', 'true', 'true', '1', '2026-08-03T10:51:34', '1', '2026-08-14T01:49:42', 'false'),
(1952, '凭证管理', '', 1, 10, 1894, 'voucher', 'ep:tickets', NULL, NULL, 0, 'true', 'true', 'true', '1', '2026-08-02T03:20:47', '1', '2026-08-14T01:49:42', 'false'),
(1987, '报表管理', '', 1, 30, 1894, 'report', 'ep:data-analysis', NULL, NULL, 0, 'true', 'true', 'true', '1', '2026-08-02T05:05:18', '1', '2026-08-14T01:49:42', 'false'),
(2003, '结账管理', '', 1, 40, 1894, 'closing', 'ep:circle-check', NULL, NULL, 0, 'true', 'true', 'true', '1', '2026-08-02T05:33:38', '1', '2026-08-14T01:49:42', 'false'),
(2027, '园区资产', '', 1, 1, 0, '/property', 'fa:bank', '', '', 0, 'true', 'true', 'true', '1', '2026-11-11T10:39:04', '1', '2026-11-11T14:41:13', 'false'),
(2028, '园区管理', '', 2, 1, 2027, 'Campus', '', 'village/Campus/index', 'Campus', 0, 'true', 'true', 'true', '1', '2026-11-11T10:41:08', '1', '2026-11-12T11:27:39', 'false'),
(2029, '建筑管理', '', 2, 2, 2027, 'architecture', '', 'village/Architecture/index', 'architecture', 0, 'true', 'true', 'true', '1', '2026-11-11T10:41:55', '1', '2026-11-11T10:41:55', 'false'),
(2030, '房间管理', '', 2, 10, 2027, 'Room', '', 'village/Room/index', 'Room', 0, 'true', 'true', 'true', '1', '2026-11-11T16:12:53', '1', '2026-11-12T10:57:43', 'false'),
(2031, '访客通行', '', 1, 59, 0, '/visit', 'ep:avatar', '', '', 0, 'true', 'true', 'true', '1', '2026-11-11T16:57:29', '1', '2026-11-12T11:12:12', 'false'),
(2032, '访客管理', '', 2, 1, 2031, 'VisitorAppointment', '', 'views/visitor/VisitorAppointment/index', 'VisitorAppointment', 0, 'true', 'true', 'true', '1', '2026-11-11T16:58:07', '1', '2026-11-11T17:06:38', 'false'),
(2033, '物业工单', '', 1, 30, 0, '/work-order', 'ep:tools', NULL, NULL, 0, 'true', 'true', 'true', 'admin', '2026-11-11T21:25:23', '1', '2026-11-12T11:13:19', 'false'),
(2034, '工单管理', '', 2, 1, 2033, 'index', 'ep:tickets', 'workOrder/WorkOrder/index', 'WorkOrder', 0, 'true', 'true', 'true', 'admin', '2026-11-11T21:25:23', '1', '2026-11-12T11:12:59', 'false'),
(2035, '查询', 'bus:work-order:query', 3, 1, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false');
INSERT INTO `system_menu` (`id`, `name`, `permission`, `type`, `sort`, `parent_id`, `path`, `icon`, `component`, `component_name`, `status`, `visible`, `keep_alive`, `always_show`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(2036, '新增', 'bus:work-order:create', 3, 2, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2037, '修改', 'bus:work-order:update', 3, 3, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2038, '删除', 'bus:work-order:delete', 3, 4, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2039, '导出', 'bus:work-order:export', 3, 5, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2040, '派单', 'bus:work-order:dispatch', 3, 6, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2041, '接单', 'bus:work-order:accept', 3, 7, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2042, '开始处理', 'bus:work-order:start', 3, 8, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2043, '处理完成', 'bus:work-order:finish', 3, 9, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2044, '验收关闭', 'bus:work-order:close', 3, 10, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2045, '取消', 'bus:work-order:cancel', 3, 11, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2046, '退回', 'bus:work-order:reject', 3, 12, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2047, '评价', 'bus:work-order:evaluate', 3, 13, 2034, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T21:25:23', 'admin', '2026-11-11T21:25:23', 'false'),
(2050, '客户管理', '', 1, 5, 0, '/customer', 'ep:office-building', NULL, NULL, 0, 'true', 'true', 'false', 'admin', '2026-11-11T22:24:23', '1', '2026-11-13T09:01:04', 'false'),
(2051, '客户列表', '', 2, 1, 2050, 'index', 'ep:list', 'customer/Customer/index', 'Customer', 0, 'true', 'true', 'false', 'admin', '2026-11-11T22:24:23', 'admin', '2026-11-11T22:24:23', 'false'),
(2052, '查询', 'bus:customer:query', 3, 1, 2051, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T22:24:23', 'admin', '2026-11-11T22:24:23', 'false'),
(2053, '新增', 'bus:customer:create', 3, 2, 2051, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T22:24:23', 'admin', '2026-11-11T22:24:23', 'false'),
(2054, '修改', 'bus:customer:update', 3, 3, 2051, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T22:24:23', 'admin', '2026-11-11T22:24:23', 'false'),
(2055, '删除', 'bus:customer:delete', 3, 4, 2051, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-11T22:24:23', 'admin', '2026-11-11T22:24:23', 'false'),
(2059, '测试', '', 2, 1, 2050, '11', '', '1', '1', 1, 'true', 'true', 'true', '1', '2026-11-12T11:38:09', '1', '2026-11-13T11:37:55', 'true'),
(2060, '财务管理', '', 1, 20, 0, '/bill', 'fa:asterisk', '', '', 0, 'true', 'true', 'true', '1', '2026-11-13T11:36:37', '1', '2026-11-14T15:55:35', 'false'),
(2061, '账单类型', '', 2, 2, 2060, 'bill-category', '', 'bus/billcategory/index', 'bill-category', 0, 'true', 'true', 'true', '1', '2026-11-13T11:37:22', '1', '2026-11-13T15:22:04', 'false'),
(2062, '账单列表', '', 2, 1, 2060, 'bill', '', 'bus/bill/index', 'bill', 0, 'true', 'true', 'true', '1', '2026-11-13T15:21:57', '1', '2026-11-13T15:21:57', 'false'),
(2063, '合同管理', '', 1, 15, 0, '/contract', 'ep:document', NULL, NULL, 0, 'true', 'true', 'false', 'admin', '2026-11-14T03:43:40', '1', '2026-11-14T18:15:28', 'false'),
(2064, '合同列表', '', 2, 1, 2063, 'index', 'ep:list', 'bus/contract/index', 'BusContract', 0, 'true', 'true', 'false', 'admin', '2026-11-14T03:43:41', 'admin', '2026-11-14T03:43:41', 'false'),
(2065, '查询', 'bus:contract:query', 3, 1, 2064, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-14T03:43:41', 'admin', '2026-11-14T03:43:41', 'false'),
(2066, '新增', 'bus:contract:create', 3, 2, 2064, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-14T03:43:41', 'admin', '2026-11-14T03:43:41', 'false'),
(2067, '修改', 'bus:contract:update', 3, 3, 2064, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-14T03:43:41', 'admin', '2026-11-14T03:43:41', 'false'),
(2068, '删除', 'bus:contract:delete', 3, 4, 2064, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-14T03:43:41', 'admin', '2026-11-14T03:43:41', 'false'),
(2069, '审核', 'bus:contract:audit', 3, 5, 2064, '', '', '', '', 0, 'true', 'false', 'false', 'admin', '2026-11-14T03:43:41', 'admin', '2026-11-14T03:43:41', 'false'),
(2070, '可视化大屏', '', 1, 10, 0, 'http://127.0.0.1:61074/screen/', 'fa-solid:chart-bar', '', '', 0, 'true', 'true', 'true', '1', '2026-11-19T18:04:50', '1', '2026-11-23T09:16:35', 'false');

-- ----------------------------
-- Table: system_notice
-- ----------------------------
DROP TABLE IF EXISTS `system_notice`;
CREATE TABLE `system_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '公告内容',
  `type` tinyint NOT NULL COMMENT '公告类型（1通知 2公告）',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='通知公告表';

-- ----------------------------
-- Table: system_notify_message
-- ----------------------------
DROP TABLE IF EXISTS `system_notify_message`;
CREATE TABLE `system_notify_message` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `template_id` bigint NOT NULL COMMENT '模版编号',
  `template_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板编码',
  `template_nickname` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模版发送人名称',
  `template_content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模版内容',
  `template_type` int NOT NULL COMMENT '模版类型',
  `template_params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模版参数',
  `read_status` bit(1) NOT NULL COMMENT '是否已读',
  `read_time` datetime DEFAULT NULL COMMENT '阅读时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id_user_type_read_status` (`user_id`,`user_type`,`read_status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='站内信消息表';

-- ----------------------------
-- Table: system_notify_template
-- ----------------------------
DROP TABLE IF EXISTS `system_notify_template`;
CREATE TABLE `system_notify_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板名称',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模版编码',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '发送人名称',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模版内容',
  `type` tinyint NOT NULL COMMENT '类型',
  `params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '参数数组',
  `status` tinyint NOT NULL COMMENT '状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='站内信模板表';

-- ----------------------------
-- Table: system_oauth2_access_token
-- ----------------------------
DROP TABLE IF EXISTS `system_oauth2_access_token`;
CREATE TABLE `system_oauth2_access_token` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `user_info` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户信息',
  `access_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '访问令牌',
  `refresh_token` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '刷新令牌',
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端编号',
  `scopes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '授权范围',
  `expires_time` datetime NOT NULL COMMENT '过期时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_access_token` (`access_token`) USING BTREE,
  KEY `idx_refresh_token` (`refresh_token`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='OAuth2 访问令牌';

-- ----------------------------
-- Table: system_oauth2_approve
-- ----------------------------
DROP TABLE IF EXISTS `system_oauth2_approve`;
CREATE TABLE `system_oauth2_approve` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端编号',
  `scope` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '授权范围',
  `approved` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否接受',
  `expires_time` datetime NOT NULL COMMENT '过期时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id_user_type_client_id` (`user_id`,`user_type`,`client_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='OAuth2 批准表';

-- ----------------------------
-- Table: system_oauth2_client
-- ----------------------------
DROP TABLE IF EXISTS `system_oauth2_client`;
CREATE TABLE `system_oauth2_client` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端编号',
  `secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端密钥',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用名',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用图标',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '应用描述',
  `status` tinyint NOT NULL COMMENT '状态',
  `access_token_validity_seconds` int NOT NULL COMMENT '访问令牌的有效期',
  `refresh_token_validity_seconds` int NOT NULL COMMENT '刷新令牌的有效期',
  `redirect_uris` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '可重定向的 URI 地址',
  `authorized_grant_types` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '授权类型',
  `scopes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '授权范围',
  `auto_approve_scopes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '自动通过的授权范围',
  `authorities` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '权限',
  `resource_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '资源',
  `additional_information` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '附加信息',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_client_id` (`client_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='OAuth2 客户端表';

INSERT INTO `system_oauth2_client` (`id`, `client_id`, `secret`, `name`, `logo`, `description`, `status`, `access_token_validity_seconds`, `refresh_token_validity_seconds`, `redirect_uris`, `authorized_grant_types`, `scopes`, `auto_approve_scopes`, `authorities`, `resource_ids`, `additional_information`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(1, 'default', 'admin123', '芋道源码', 'http://test.yudao.iocoder.cn/20250502/sort2_1746189740718.png', '我是描述', 0, 1800, 2592000, '["https://www.iocoder.cn","https://doc.iocoder.cn"]', '["password","authorization_code","implicit","refresh_token","client_credentials"]', '["user.read","user.write"]', '[]', '["user.read","user.write"]', '[]', '{}', '1', '2022-05-11T21:47:12', '1', '2025-12-07T20:07:09', 'false'),
(40, 'test', 'test2', 'biubiu', 'http://test.yudao.iocoder.cn/20251227/javayuanma_1766829882970.jpg', '啦啦啦啦', 0, 1800, 43200, '["https://www.iocoder.cn"]', '["password","authorization_code","implicit"]', '["user_info","projects"]', '["user_info"]', '[]', '[]', '{}', '1', '2022-05-12T00:28:20', '1', '2025-12-27T18:04:44', 'false'),
(41, 'yudao-sso-demo-by-code', 'test', '基于授权码模式，如何实现 SSO 单点登录？', 'http://test.yudao.iocoder.cn/it/20250502/sign_1746181948685.png', NULL, 0, 1800, 43200, '["http://127.0.0.1:18080"]', '["authorization_code","refresh_token"]', '["user.read","user.write"]', '[]', '[]', '[]', NULL, '1', '2022-09-29T13:28:31', '1', '2025-05-02T18:32:30', 'false'),
(42, 'yudao-sso-demo-by-password', 'test', '基于密码模式，如何实现 SSO 单点登录？', 'http://test.yudao.iocoder.cn/oauth2/20260615/iShot_2026-05-31_23.18.10.png', NULL, 0, 1800, 43200, '["http://127.0.0.1:18080"]', '["password","refresh_token"]', '["user.read","user.write"]', '[]', '[]', '[]', NULL, '1', '2022-10-04T17:40:16', '1', '2026-06-15T18:58:30', 'false');

-- ----------------------------
-- Table: system_oauth2_code
-- ----------------------------
DROP TABLE IF EXISTS `system_oauth2_code`;
CREATE TABLE `system_oauth2_code` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '授权码',
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端编号',
  `scopes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '授权范围',
  `expires_time` datetime NOT NULL COMMENT '过期时间',
  `redirect_uri` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '可重定向的 URI 地址',
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_code` (`code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='OAuth2 授权码表';

-- ----------------------------
-- Table: system_oauth2_refresh_token
-- ----------------------------
DROP TABLE IF EXISTS `system_oauth2_refresh_token`;
CREATE TABLE `system_oauth2_refresh_token` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `refresh_token` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '刷新令牌',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端编号',
  `scopes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '授权范围',
  `expires_time` datetime NOT NULL COMMENT '过期时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_refresh_token` (`refresh_token`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='OAuth2 刷新令牌';

-- ----------------------------
-- Table: system_operate_log
-- ----------------------------
DROP TABLE IF EXISTS `system_operate_log`;
CREATE TABLE `system_operate_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `trace_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '链路追踪编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '用户类型',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作模块类型',
  `sub_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '操作名',
  `biz_id` bigint NOT NULL COMMENT '操作数据模块编号',
  `action` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '操作内容',
  `success` bit(1) NOT NULL DEFAULT b'1' COMMENT '操作结果',
  `extra` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '拓展字段',
  `request_method` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '请求方法名',
  `request_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '请求地址',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户 IP',
  `user_agent` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '浏览器 UA',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志记录 V2 版本';

-- ----------------------------
-- Table: system_post
-- ----------------------------
DROP TABLE IF EXISTS `system_post`;
CREATE TABLE `system_post` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '岗位编码',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '岗位名称',
  `sort` int NOT NULL COMMENT '显示顺序',
  `status` tinyint NOT NULL COMMENT '状态（0正常 1停用）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='岗位信息表';

INSERT INTO `system_post` (`id`, `code`, `name`, `sort`, `status`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(2, 'se', '项目经理', 2, 0, '', 'admin', '2021-01-05T17:03:48', '1', '2025-12-15T22:38:43', 'false', 1),
(4, 'user', '普通员工', 4, 0, '111222', 'admin', '2021-01-05T17:03:48', '1', '2025-03-24T21:32:40', 'false', 1),
(5, 'HR', '人力资源', 5, 0, '`', '1', '2024-03-24T20:45:40', '1', '2025-03-29T19:08:10', 'false', 1);

-- ----------------------------
-- Table: system_role
-- ----------------------------
DROP TABLE IF EXISTS `system_role`;
CREATE TABLE `system_role` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色权限字符串',
  `sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` tinyint NOT NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `data_scope_dept_ids` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '数据范围(指定部门数组)',
  `status` tinyint NOT NULL COMMENT '角色状态（0正常 1停用）',
  `type` tinyint NOT NULL COMMENT '角色类型',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色信息表';

INSERT INTO `system_role` (`id`, `name`, `code`, `sort`, `data_scope`, `data_scope_dept_ids`, `status`, `type`, `remark`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(1, '超级管理员', 'super_admin', 1, 1, '', 0, 1, '超级管理员', 'admin', '2021-01-05T17:03:48', '', '2022-02-22T05:08:21', 'false', 1),
(2, '普通角色', 'common', 2, 2, '', 0, 1, '普通角色', 'admin', '2021-01-05T17:03:48', '', '2022-02-22T05:08:20', 'false', 1),
(3, 'CRM 管理员', 'crm_admin', 2, 1, '', 0, 1, 'CRM 专属角色', '1', '2024-02-24T10:51:13', '1', '2024-02-24T02:51:32', 'false', 1);

-- ----------------------------
-- Table: system_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `system_role_menu`;
CREATE TABLE `system_role_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增编号',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_role_id` (`role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8710 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色和菜单关联表';

INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(263, 109, 1, '1', '2022-02-22T00:56:14', '1', '2026-08-14T01:49:42', 'false', 121),
(434, 2, 1, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(454, 2, 98, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(455, 2, 99, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(460, 2, 104, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(467, 2, 111, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(476, 2, 114, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(477, 2, 4, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(478, 2, 5, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(479, 2, 6, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(480, 2, 118, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(481, 2, 7, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(483, 2, 8, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(485, 2, 9, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(488, 2, 11, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(490, 2, 12, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(492, 2, 13, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(498, 2, 129, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(523, 2, 181, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(524, 2, 182, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(541, 2, 21, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(543, 2, 22, '1', '2022-02-22T13:09:12', '1', '2026-08-14T01:49:42', 'false', 1),
(675, 2, 2, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(689, 2, 85, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(690, 2, 86, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(692, 2, 88, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(693, 2, 89, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(699, 2, 95, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(703, 2, 10, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(704, 2, 14, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(705, 2, 15, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(706, 2, 16, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(707, 2, 17, '1', '2022-02-22T13:16:57', '1', '2026-08-14T01:49:42', 'false', 1),
(1296, 110, 1, '110', '2022-02-23T00:23:55', '110', '2026-08-14T01:49:42', 'false', 121),
(1729, 109, 4, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1730, 109, 5, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1731, 109, 78, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1732, 109, 79, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1733, 109, 23, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1734, 109, 80, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1735, 109, 24, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1736, 109, 25, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1737, 109, 26, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1738, 109, 27, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1739, 109, 28, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1740, 109, 29, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1741, 109, 30, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1742, 109, 31, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1743, 109, 32, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1744, 109, 33, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1745, 109, 34, '1', '2022-09-21T22:08:51', '1', '2026-08-14T01:49:42', 'false', 121),
(1763, 109, 4, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1764, 109, 5, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1765, 109, 78, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1766, 109, 79, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1767, 109, 23, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1768, 109, 80, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1769, 109, 24, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1770, 109, 25, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1771, 109, 26, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1772, 109, 27, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1773, 109, 28, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1774, 109, 29, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1775, 109, 30, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1776, 109, 31, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1777, 109, 32, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1778, 109, 33, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1779, 109, 34, '1', '2022-09-21T22:08:53', '1', '2026-08-14T01:49:42', 'false', 121),
(1797, 109, 4, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1798, 109, 5, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1799, 109, 78, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1800, 109, 79, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1801, 109, 23, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1802, 109, 80, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1803, 109, 24, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1804, 109, 25, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1805, 109, 26, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1806, 109, 27, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1807, 109, 28, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1808, 109, 29, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1809, 109, 30, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1810, 109, 31, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1811, 109, 32, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1812, 109, 33, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1813, 109, 34, '1', '2022-09-21T22:08:55', '1', '2026-08-14T01:49:42', 'false', 121),
(1831, 109, 7, '1', '2022-09-21T22:43:23', '1', '2026-08-14T01:49:42', 'false', 121),
(1832, 109, 39, '1', '2022-09-21T22:43:23', '1', '2026-08-14T01:49:42', 'false', 121),
(1833, 109, 40, '1', '2022-09-21T22:43:23', '1', '2026-08-14T01:49:42', 'false', 121),
(1834, 109, 41, '1', '2022-09-21T22:43:23', '1', '2026-08-14T01:49:42', 'false', 121),
(1835, 109, 42, '1', '2022-09-21T22:43:23', '1', '2026-08-14T01:49:42', 'false', 121),
(1841, 109, 58, '1', '2022-09-21T22:48:13', '1', '2026-08-14T01:49:42', 'false', 121),
(1842, 109, 59, '1', '2022-09-21T22:48:13', '1', '2026-08-14T01:49:42', 'false', 121),
(1843, 109, 60, '1', '2022-09-21T22:48:13', '1', '2026-08-14T01:49:42', 'false', 121),
(1844, 109, 61, '1', '2022-09-21T22:48:13', '1', '2026-08-14T01:49:42', 'false', 121),
(1845, 109, 11, '1', '2022-09-21T22:48:13', '1', '2026-08-14T01:49:42', 'false', 121),
(1991, 2, 46, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1992, 2, 47, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1993, 2, 48, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1994, 2, 49, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1995, 2, 50, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(1996, 2, 51, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1997, 2, 52, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1998, 2, 53, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(1999, 2, 54, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2000, 2, 55, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2001, 2, 56, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2002, 2, 57, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2003, 2, 58, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2004, 2, 59, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2005, 2, 60, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2006, 2, 61, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2007, 2, 62, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2008, 2, 63, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2009, 2, 64, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2010, 2, 65, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2011, 2, 66, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2012, 2, 67, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2013, 2, 68, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2014, 2, 69, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2015, 2, 70, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2016, 2, 71, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2017, 2, 72, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2018, 2, 73, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2019, 2, 74, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2020, 2, 75, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2021, 2, 271, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2022, 2, 76, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2023, 2, 77, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2024, 2, 78, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2025, 2, 79, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2026, 2, 80, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2027, 2, 81, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2028, 2, 82, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2029, 2, 83, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2034, 2, 84, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2036, 2, 87, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2037, 2, 90, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2038, 2, 91, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2039, 2, 92, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2040, 2, 93, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2041, 2, 94, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2042, 2, 96, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2043, 2, 97, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2044, 2, 100, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2045, 2, 101, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2046, 2, 102, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2047, 2, 103, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2048, 2, 105, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2049, 2, 106, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2050, 2, 107, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2051, 2, 108, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2052, 2, 109, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2053, 2, 110, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2054, 2, 112, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2055, 2, 113, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2061, 2, 119, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2062, 2, 120, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2063, 2, 121, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2064, 2, 122, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2066, 2, 123, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2067, 2, 124, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2068, 2, 125, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2069, 2, 126, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2070, 2, 127, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2071, 2, 128, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2072, 2, 18, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2073, 2, 130, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2074, 2, 19, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2075, 2, 131, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2076, 2, 20, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2077, 2, 132, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2078, 2, 133, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2079, 2, 134, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2080, 2, 135, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2081, 2, 136, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2082, 2, 137, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2086, 2, 141, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2087, 2, 142, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2088, 2, 143, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2092, 2, 147, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2099, 2, 183, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2100, 2, 184, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2101, 2, 185, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2102, 2, 186, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2103, 2, 187, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2104, 2, 188, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2105, 2, 189, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2106, 2, 190, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2107, 2, 191, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2108, 2, 192, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2109, 2, 193, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2116, 2, 194, '1', '2023-01-25T08:42:52', '1', '2026-09-13T21:24:53', 'true', 1),
(2117, 2, 195, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2118, 2, 196, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2119, 2, 197, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2120, 2, 198, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2121, 2, 199, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2122, 2, 200, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2123, 2, 201, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2124, 2, 202, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(2125, 2, 203, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2126, 2, 204, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2127, 2, 205, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2128, 2, 206, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2129, 2, 23, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2130, 2, 24, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2131, 2, 25, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2132, 2, 26, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2133, 2, 27, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2134, 2, 28, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2135, 2, 29, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2136, 2, 30, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2137, 2, 31, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2138, 2, 32, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2139, 2, 33, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2140, 2, 34, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2141, 2, 35, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2143, 2, 37, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2145, 2, 39, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2146, 2, 40, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2147, 2, 41, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2148, 2, 42, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2149, 2, 43, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2150, 2, 44, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2151, 2, 45, '1', '2023-01-25T08:42:52', '1', '2026-08-14T01:49:42', 'false', 1),
(2154, 2, 209, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2155, 2, 210, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2156, 2, 211, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2157, 2, 212, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2158, 2, 213, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2159, 2, 214, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2160, 2, 215, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2161, 2, 216, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2162, 2, 217, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2163, 2, 218, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2164, 2, 219, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2170, 2, 225, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2171, 2, 226, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2172, 2, 227, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2173, 2, 228, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2174, 2, 229, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2175, 2, 230, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2177, 2, 232, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2178, 2, 233, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2179, 2, 234, '1', '2023-01-25T08:42:58', '1', '2026-08-14T01:49:42', 'false', 1),
(2180, 2, 220, '1', '2023-01-25T08:43:12', '1', '2026-08-14T01:49:42', 'false', 1),
(2181, 2, 221, '1', '2023-01-25T08:43:12', '1', '2026-08-14T01:49:42', 'false', 1),
(2182, 2, 222, '1', '2023-01-25T08:43:12', '1', '2026-08-14T01:49:42', 'false', 1),
(2183, 2, 223, '1', '2023-01-25T08:43:12', '1', '2026-08-14T01:49:42', 'false', 1),
(2184, 2, 224, '1', '2023-01-25T08:43:12', '1', '2026-08-14T01:49:42', 'false', 1),
(2929, 109, 181, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2930, 109, 182, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2931, 109, 183, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2932, 109, 184, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2933, 109, 185, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2934, 109, 186, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2935, 109, 129, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2936, 109, 130, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2937, 109, 131, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2938, 109, 132, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2939, 109, 133, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2940, 109, 134, '1', '2023-12-02T23:19:40', '1', '2026-08-14T01:49:42', 'false', 121),
(2993, 109, 2, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(2994, 109, 53, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(2995, 109, 54, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(2996, 109, 55, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(2997, 109, 56, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(2998, 109, 57, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(2999, 109, 68, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3000, 109, 69, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3001, 109, 70, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3002, 109, 71, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3003, 109, 72, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3004, 109, 73, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3005, 109, 74, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3006, 109, 75, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3007, 109, 76, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3008, 109, 77, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3009, 109, 81, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3010, 109, 82, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3011, 109, 83, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3012, 109, 84, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3014, 109, 85, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3015, 109, 86, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3016, 109, 87, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3017, 109, 88, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3018, 109, 89, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3019, 109, 90, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3020, 109, 91, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3021, 109, 92, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3022, 109, 93, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3023, 109, 94, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3024, 109, 95, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3025, 109, 96, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3026, 109, 97, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3027, 109, 10, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3028, 109, 14, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3029, 109, 15, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3030, 109, 16, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3031, 109, 17, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(3032, 109, 18, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3033, 109, 19, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3034, 109, 20, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3035, 109, 536, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3036, 109, 537, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3037, 109, 538, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3038, 109, 539, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3039, 109, 540, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3040, 109, 541, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3041, 109, 542, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3042, 109, 543, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3043, 109, 544, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3044, 109, 545, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3045, 109, 546, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3046, 109, 547, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3047, 109, 548, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3048, 109, 549, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3049, 109, 550, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3050, 109, 551, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3051, 109, 552, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3052, 109, 553, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3053, 109, 554, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3054, 109, 555, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3055, 109, 187, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3056, 109, 188, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3057, 109, 189, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3058, 109, 190, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3059, 109, 191, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3060, 109, 192, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3061, 109, 193, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3062, 109, 565, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3063, 109, 195, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3064, 109, 196, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3065, 109, 197, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3066, 109, 198, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3067, 109, 199, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3068, 109, 200, '1', '2023-12-02T23:41:02', '1', '2026-08-14T01:49:42', 'false', 121),
(3221, 109, 6, '1', '2023-12-30T11:42:36', '1', '2026-08-14T01:49:42', 'false', 121),
(3222, 109, 35, '1', '2023-12-30T11:42:36', '1', '2026-08-14T01:49:42', 'false', 121),
(3223, 109, 36, '1', '2023-12-30T11:42:36', '1', '2026-08-14T01:49:42', 'false', 121),
(3224, 109, 37, '1', '2023-12-30T11:42:36', '1', '2026-08-14T01:49:42', 'false', 121),
(3225, 109, 38, '1', '2023-12-30T11:42:36', '1', '2026-08-14T01:49:42', 'false', 121),
(4163, 109, 3, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4164, 109, 115, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4165, 109, 116, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4166, 109, 117, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4167, 109, 747, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4168, 109, 748, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4169, 109, 749, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4170, 109, 750, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4171, 109, 751, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4172, 109, 752, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4173, 109, 753, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4174, 109, 148, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4175, 109, 754, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4176, 109, 149, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4177, 109, 755, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4178, 109, 150, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4179, 109, 756, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4180, 109, 151, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4181, 109, 757, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4182, 109, 152, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4183, 109, 758, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4184, 109, 153, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4185, 109, 759, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4186, 109, 154, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4187, 109, 760, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4188, 109, 155, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4189, 109, 761, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4190, 109, 156, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4191, 109, 762, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4192, 109, 157, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4193, 109, 763, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4194, 109, 158, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4195, 109, 764, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4197, 109, 765, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4198, 109, 160, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4199, 109, 766, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4200, 109, 161, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4201, 109, 767, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4202, 109, 162, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4203, 109, 768, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4204, 109, 163, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4205, 109, 164, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4206, 109, 165, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4207, 109, 166, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4208, 109, 167, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4209, 109, 168, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4210, 109, 169, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4211, 109, 170, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4212, 109, 171, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4213, 109, 172, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4214, 109, 173, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4215, 109, 174, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4216, 109, 175, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4217, 109, 176, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4218, 109, 177, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4219, 109, 178, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4220, 109, 179, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121),
(4221, 109, 180, '1', '2024-03-30T17:53:17', '1', '2026-08-14T01:49:42', 'false', 121);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(5779, 2, 772, '1', '2024-07-07T20:39:38', '1', '2026-08-14T01:49:42', 'false', 1),
(5780, 2, 773, '1', '2024-07-07T20:39:38', '1', '2026-08-14T01:49:42', 'false', 1),
(5783, 2, 449, '1', '2024-07-07T20:39:38', '1', '2026-08-14T01:49:42', 'false', 1),
(5784, 2, 470, '1', '2024-07-07T20:39:38', '1', '2026-08-14T01:49:42', 'false', 1),
(5785, 2, 235, '1', '2024-07-07T20:39:38', '1', '2026-08-14T01:49:42', 'false', 1),
(5789, 109, 772, '1', '2024-07-13T22:37:24', '1', '2026-08-14T01:49:42', 'false', 121),
(5790, 109, 773, '1', '2024-07-13T22:37:24', '1', '2026-08-14T01:49:42', 'false', 121),
(6053, 155, 860, '1', '2025-04-01T13:48:26', '1', '2026-08-14T01:49:42', 'false', 1),
(6097, 155, 904, '1', '2025-04-01T13:48:26', '1', '2026-08-14T01:49:42', 'false', 1),
(6104, 155, 886, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6105, 155, 887, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6106, 155, 888, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6107, 155, 889, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6108, 155, 890, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6109, 155, 891, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6110, 155, 892, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6111, 155, 893, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6112, 155, 894, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6113, 155, 895, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6114, 155, 896, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6115, 155, 897, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6116, 155, 898, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6117, 155, 899, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6119, 155, 861, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6120, 155, 862, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6121, 155, 863, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6122, 155, 864, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6123, 155, 865, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6124, 155, 866, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6125, 155, 867, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6126, 155, 868, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6127, 155, 869, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6128, 155, 870, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6129, 155, 871, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6130, 155, 872, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6131, 155, 873, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6132, 155, 874, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6133, 155, 875, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6134, 155, 876, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6135, 155, 877, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6136, 155, 878, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6137, 155, 885, '1', '2025-04-01T13:49:30', '1', '2026-08-14T01:49:42', 'false', 1),
(6139, 109, 114, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6140, 109, 118, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6141, 109, 119, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6142, 109, 120, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6143, 109, 121, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6144, 109, 122, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6145, 109, 123, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6146, 109, 124, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6147, 109, 125, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6148, 109, 126, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6149, 109, 127, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6150, 109, 128, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6151, 109, 349, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6152, 109, 135, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6153, 109, 136, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6154, 109, 137, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6155, 109, 141, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6156, 109, 142, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6157, 109, 143, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6158, 109, 147, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6159, 109, 778, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6160, 109, 779, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6161, 109, 780, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6162, 109, 781, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6163, 109, 388, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6164, 109, 389, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6165, 109, 921, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6166, 109, 922, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6167, 109, 583, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6168, 109, 584, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6169, 109, 585, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6170, 109, 586, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6171, 109, 587, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6172, 109, 588, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6173, 109, 589, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6174, 109, 590, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6175, 109, 591, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6176, 109, 592, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6177, 109, 593, '1', '2025-09-06T20:52:12', '1', '2026-08-14T01:49:42', 'false', 121),
(6217, 109, 789, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6218, 109, 790, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6219, 109, 373, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6220, 109, 374, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6221, 109, 375, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6222, 109, 376, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6223, 109, 377, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6224, 109, 378, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6225, 109, 379, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6226, 109, 380, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6227, 109, 381, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6228, 109, 382, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6229, 109, 383, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6230, 109, 384, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6231, 109, 385, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6232, 109, 386, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6233, 109, 387, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6234, 109, 404, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6235, 109, 405, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(6236, 109, 406, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6237, 109, 407, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6238, 109, 408, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6239, 109, 409, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6240, 109, 410, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6241, 109, 411, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6242, 109, 412, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6243, 109, 413, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6244, 109, 414, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6245, 109, 415, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6246, 109, 416, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6247, 109, 417, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6248, 109, 418, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6249, 109, 419, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6250, 109, 420, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6251, 109, 421, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6252, 109, 422, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6253, 109, 450, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6254, 109, 451, '1', '2025-09-06T20:52:25', '1', '2026-08-14T01:49:42', 'false', 121),
(6293, 2, 3, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6294, 2, 115, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6295, 2, 116, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6296, 2, 117, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6297, 2, 747, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6298, 2, 748, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6299, 2, 749, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6300, 2, 750, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6301, 2, 751, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6302, 2, 752, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6303, 2, 753, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6304, 2, 148, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6305, 2, 754, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6306, 2, 149, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6307, 2, 755, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6308, 2, 150, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6309, 2, 756, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6310, 2, 151, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6311, 2, 757, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6312, 2, 152, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6313, 2, 758, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6314, 2, 153, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6315, 2, 759, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6316, 2, 154, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6317, 2, 760, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6318, 2, 155, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6319, 2, 761, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6320, 2, 156, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6321, 2, 762, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6322, 2, 157, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6323, 2, 763, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6324, 2, 158, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6325, 2, 764, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6326, 2, 765, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6327, 2, 160, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6328, 2, 766, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6329, 2, 161, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6330, 2, 767, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6331, 2, 162, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6332, 2, 768, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6333, 2, 163, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6334, 2, 164, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6335, 2, 165, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6336, 2, 166, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6337, 2, 167, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6338, 2, 168, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6339, 2, 169, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6340, 2, 170, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6341, 2, 171, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6342, 2, 172, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6343, 2, 173, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6344, 2, 174, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6345, 2, 175, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6346, 2, 176, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6347, 2, 177, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6348, 2, 178, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6349, 2, 179, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6350, 2, 180, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6351, 2, 848, '1', '2026-01-04T18:09:41', '1', '2026-08-14T01:49:42', 'false', 1),
(6381, 111, 1, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6382, 111, 2, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6383, 111, 3, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6384, 111, 53, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6385, 111, 54, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6386, 111, 55, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6387, 111, 56, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6388, 111, 57, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6389, 111, 58, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6390, 111, 59, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6391, 111, 60, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6392, 111, 61, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6393, 111, 68, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6394, 111, 69, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6395, 111, 70, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6396, 111, 71, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6397, 111, 72, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6398, 111, 73, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6399, 111, 74, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6400, 111, 75, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6401, 111, 76, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6402, 111, 77, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(6403, 111, 78, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6404, 111, 79, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6405, 111, 80, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6406, 111, 81, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6407, 111, 82, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6408, 111, 83, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6409, 111, 84, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6410, 111, 85, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6411, 111, 86, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6412, 111, 87, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6413, 111, 88, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6414, 111, 89, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6415, 111, 90, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6416, 111, 91, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6417, 111, 92, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6418, 111, 93, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6419, 111, 94, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6420, 111, 95, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6421, 111, 96, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6422, 111, 97, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6423, 111, 114, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6424, 111, 115, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6425, 111, 116, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6426, 111, 117, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6427, 111, 4, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6428, 111, 5, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6429, 111, 6, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6430, 111, 118, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6431, 111, 7, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6432, 111, 119, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6433, 111, 120, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6434, 111, 121, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6435, 111, 10, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6436, 111, 122, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6437, 111, 11, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6438, 111, 123, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6439, 111, 124, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6440, 111, 14, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6441, 111, 125, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6442, 111, 15, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6443, 111, 126, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6444, 111, 16, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6445, 111, 127, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6446, 111, 17, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6447, 111, 128, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6448, 111, 349, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6449, 111, 18, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6450, 111, 129, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6451, 111, 130, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6452, 111, 19, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6453, 111, 131, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6454, 111, 20, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6455, 111, 132, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6456, 111, 133, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6457, 111, 134, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6458, 111, 135, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6459, 111, 136, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6460, 111, 137, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6461, 111, 141, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6462, 111, 142, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6463, 111, 143, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6464, 111, 747, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6465, 111, 748, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6466, 111, 147, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6467, 111, 749, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6468, 111, 750, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6469, 111, 751, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6470, 111, 752, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6471, 111, 753, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6472, 111, 754, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6473, 111, 148, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6474, 111, 755, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6475, 111, 149, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6476, 111, 150, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6477, 111, 756, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6478, 111, 151, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6479, 111, 757, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6480, 111, 152, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6481, 111, 758, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6482, 111, 153, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6483, 111, 759, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6484, 111, 154, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6485, 111, 760, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6486, 111, 155, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6487, 111, 761, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6488, 111, 762, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6489, 111, 156, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6490, 111, 157, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6491, 111, 763, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6492, 111, 158, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6493, 111, 764, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6494, 111, 765, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6495, 111, 160, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6496, 111, 766, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6497, 111, 161, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6498, 111, 767, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6499, 111, 162, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6500, 111, 768, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6501, 111, 163, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6502, 111, 164, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(6503, 111, 165, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6504, 111, 772, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6505, 111, 773, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6506, 111, 166, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6507, 111, 167, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6508, 111, 168, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6509, 111, 778, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6510, 111, 169, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6511, 111, 779, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6512, 111, 170, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6513, 111, 780, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6514, 111, 171, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6515, 111, 781, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6516, 111, 172, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6517, 111, 173, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6518, 111, 174, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6519, 111, 175, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6520, 111, 176, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6521, 111, 177, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6522, 111, 178, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6523, 111, 789, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6524, 111, 179, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6525, 111, 790, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6526, 111, 180, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6527, 111, 181, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6528, 111, 182, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6529, 111, 183, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6530, 111, 184, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6531, 111, 185, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6532, 111, 186, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6533, 111, 187, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6534, 111, 188, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6535, 111, 373, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6536, 111, 189, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6537, 111, 190, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6538, 111, 191, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6539, 111, 192, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6540, 111, 193, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6541, 111, 374, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6542, 111, 375, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6543, 111, 376, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6544, 111, 195, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6545, 111, 196, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6546, 111, 197, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6547, 111, 377, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6548, 111, 198, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6549, 111, 378, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6550, 111, 199, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6551, 111, 379, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6552, 111, 200, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6553, 111, 380, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6554, 111, 381, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6555, 111, 382, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6556, 111, 383, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6557, 111, 384, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6558, 111, 385, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6559, 111, 386, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6560, 111, 387, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6561, 111, 388, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6562, 111, 389, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6563, 111, 404, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6564, 111, 405, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6565, 111, 406, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6566, 111, 407, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6567, 111, 408, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6568, 111, 409, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6569, 111, 410, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6570, 111, 411, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6571, 111, 412, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6572, 111, 413, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6573, 111, 414, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6574, 111, 415, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6575, 111, 416, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6576, 111, 417, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6577, 111, 418, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6578, 111, 419, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6579, 111, 420, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6580, 111, 421, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6581, 111, 422, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6582, 111, 450, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6583, 111, 451, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6584, 111, 921, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6585, 111, 922, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6586, 111, 536, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6587, 111, 537, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6588, 111, 538, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6589, 111, 539, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6590, 111, 540, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6591, 111, 541, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6592, 111, 542, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6593, 111, 543, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6594, 111, 544, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6595, 111, 545, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6596, 111, 546, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6597, 111, 547, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6598, 111, 548, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6599, 111, 549, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6600, 111, 550, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6601, 111, 551, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6602, 111, 552, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122);
INSERT INTO `system_role_menu` (`id`, `role_id`, `menu_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(6603, 111, 553, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6604, 111, 554, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6605, 111, 555, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6606, 111, 565, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6607, 111, 23, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6608, 111, 24, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6609, 111, 25, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6610, 111, 26, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6611, 111, 27, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6612, 111, 28, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6613, 111, 29, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6614, 111, 30, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6615, 111, 31, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6616, 111, 32, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6617, 111, 33, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6618, 111, 34, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6619, 111, 35, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6620, 111, 583, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6621, 111, 36, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6622, 111, 584, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6623, 111, 37, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6624, 111, 585, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6625, 111, 38, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6626, 111, 586, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6627, 111, 39, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6628, 111, 587, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6629, 111, 40, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6630, 111, 588, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6631, 111, 41, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6632, 111, 589, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6633, 111, 42, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6634, 111, 590, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6635, 111, 591, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6636, 111, 592, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122),
(6637, 111, 593, '1', '2026-06-01T23:29:35', '1', '2026-08-14T01:49:42', 'false', 122);

-- ----------------------------
-- Table: system_sms_channel
-- ----------------------------
DROP TABLE IF EXISTS `system_sms_channel`;
CREATE TABLE `system_sms_channel` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `signature` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信签名',
  `code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '渠道编码',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `api_key` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信 API 的账号',
  `api_secret` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信 API 的秘钥',
  `callback_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信发送回调 URL',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信渠道';

-- ----------------------------
-- Table: system_sms_code
-- ----------------------------
DROP TABLE IF EXISTS `system_sms_code`;
CREATE TABLE `system_sms_code` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机号',
  `code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '验证码',
  `create_ip` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '创建 IP',
  `scene` tinyint NOT NULL COMMENT '发送场景',
  `today_index` tinyint NOT NULL COMMENT '今日发送的第几条',
  `used` tinyint NOT NULL COMMENT '是否使用',
  `used_time` datetime DEFAULT NULL COMMENT '使用时间',
  `used_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '使用 IP',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_mobile` (`mobile`) USING BTREE COMMENT '手机号'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='手机验证码';

-- ----------------------------
-- Table: system_sms_log
-- ----------------------------
DROP TABLE IF EXISTS `system_sms_log`;
CREATE TABLE `system_sms_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `channel_id` bigint NOT NULL COMMENT '短信渠道编号',
  `channel_code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信渠道编码',
  `template_id` bigint NOT NULL COMMENT '模板编号',
  `template_code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板编码',
  `template_type` tinyint NOT NULL COMMENT '短信类型',
  `template_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信内容',
  `template_params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信参数',
  `api_template_id` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信 API 的模板编号',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机号',
  `user_id` bigint DEFAULT NULL COMMENT '用户编号',
  `user_type` tinyint DEFAULT NULL COMMENT '用户类型',
  `send_status` tinyint NOT NULL DEFAULT '0' COMMENT '发送状态',
  `send_time` datetime DEFAULT NULL COMMENT '发送时间',
  `api_send_code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信 API 发送结果的编码',
  `api_send_msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信 API 发送失败的提示',
  `api_request_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信 API 发送返回的唯一请求 ID',
  `api_serial_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '短信 API 发送返回的序号',
  `receive_status` tinyint NOT NULL DEFAULT '0' COMMENT '接收状态',
  `receive_time` datetime DEFAULT NULL COMMENT '接收时间',
  `api_receive_code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'API 接收结果的编码',
  `api_receive_msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'API 接收结果的说明',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信日志';

-- ----------------------------
-- Table: system_sms_template
-- ----------------------------
DROP TABLE IF EXISTS `system_sms_template`;
CREATE TABLE `system_sms_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `type` tinyint NOT NULL COMMENT '模板类型',
  `status` tinyint NOT NULL COMMENT '开启状态',
  `code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板编码',
  `name` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板名称',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板内容',
  `params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '参数数组',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `api_template_id` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信 API 的模板编号',
  `channel_id` bigint NOT NULL COMMENT '短信渠道编号',
  `channel_code` varchar(63) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '短信渠道编码',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='短信模板';

-- ----------------------------
-- Table: system_social_client
-- ----------------------------
DROP TABLE IF EXISTS `system_social_client`;
CREATE TABLE `system_social_client` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用名',
  `social_type` tinyint NOT NULL COMMENT '社交平台的类型',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端编号',
  `client_secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户端密钥',
  `agent_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '代理编号',
  `public_key` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'publicKey 公钥',
  `status` tinyint NOT NULL COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社交客户端表';

-- ----------------------------
-- Table: system_social_user
-- ----------------------------
DROP TABLE IF EXISTS `system_social_user`;
CREATE TABLE `system_social_user` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键(自增策略)',
  `type` tinyint NOT NULL COMMENT '社交平台的类型',
  `openid` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '社交 openid',
  `token` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '社交 token',
  `raw_token_info` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原始 Token 数据，一般是 JSON 格式',
  `nickname` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户头像',
  `raw_user_info` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '原始用户数据，一般是 JSON 格式',
  `code` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '最后一次的认证 code',
  `state` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '最后一次的认证 state',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_type_openid` (`type`,`openid`) USING BTREE,
  KEY `idx_type_code_state` (`type`,`code`,`state`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社交用户表';

-- ----------------------------
-- Table: system_social_user_bind
-- ----------------------------
DROP TABLE IF EXISTS `system_social_user_bind`;
CREATE TABLE `system_social_user_bind` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键(自增策略)',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `social_type` tinyint NOT NULL COMMENT '社交平台的类型',
  `social_user_id` bigint NOT NULL COMMENT '社交用户的编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_type_social_user_id` (`user_type`,`social_user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='社交绑定表';

-- ----------------------------
-- Table: system_tenant
-- ----------------------------
DROP TABLE IF EXISTS `system_tenant`;
CREATE TABLE `system_tenant` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '租户编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '租户名',
  `contact_user_id` bigint DEFAULT NULL COMMENT '联系人的用户编号',
  `contact_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系人',
  `contact_mobile` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系手机',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '租户状态',
  `websites` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '绑定域名数组',
  `package_id` bigint NOT NULL COMMENT '租户套餐编号',
  `expire_time` datetime NOT NULL COMMENT '过期时间',
  `account_count` int NOT NULL COMMENT '账号数量',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=162 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='租户表';

INSERT INTO `system_tenant` (`id`, `name`, `contact_user_id`, `contact_name`, `contact_mobile`, `status`, `websites`, `package_id`, `expire_time`, `account_count`, `creator`, `create_time`, `updater`, `update_time`, `deleted`) VALUES
(1, '智慧园区管理系统', NULL, '智慧园区管理系统', '13800138000', 0, 'www.iocoder.cn,127.0.0.1:3000,wx0000000000000000', 0, '2099-02-19T17:14:16', 9999, '1', '2021-01-05T17:03:47', '1', '2026-09-13T21:08:51', 'false');

-- ----------------------------
-- Table: system_tenant_package
-- ----------------------------
DROP TABLE IF EXISTS `system_tenant_package`;
CREATE TABLE `system_tenant_package` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '套餐编号',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '套餐名',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '租户状态（0正常 1停用）',
  `remark` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '备注',
  `menu_ids` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '关联的菜单编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='租户套餐表';


-- ----------------------------
-- Table: system_user_post
-- ----------------------------
DROP TABLE IF EXISTS `system_user_post`;
CREATE TABLE `system_user_post` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT '用户ID',
  `post_id` bigint NOT NULL DEFAULT '0' COMMENT '岗位ID',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=130 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户岗位表';


-- ----------------------------
-- Table: system_user_role
-- ----------------------------
DROP TABLE IF EXISTS `system_user_role`;
CREATE TABLE `system_user_role` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增编号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户和角色关联表';

INSERT INTO `system_user_role` (`id`, `user_id`, `role_id`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(1, 1, 1, '', '2022-01-11T13:19:45', '', '2022-05-12T12:35:17', 'false', 1),
(18, 1, 2, '1', '2022-05-12T20:39:29', '1', '2022-05-12T20:39:29', 'false', 1);

-- ----------------------------
-- Table: system_users
-- ----------------------------
DROP TABLE IF EXISTS `system_users`;
CREATE TABLE `system_users` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '密码',
  `nickname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户昵称',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `post_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '岗位编号数组',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '用户邮箱',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '手机号码',
  `sex` tinyint DEFAULT '0' COMMENT '用户性别',
  `avatar` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '头像地址',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `login_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_username` (`username`) USING BTREE,
  KEY `idx_mobile` (`mobile`) USING BTREE,
  KEY `idx_email` (`email`) USING BTREE,
  KEY `idx_dept_id` (`dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=249 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户信息表';

INSERT INTO `system_users` (`id`, `username`, `password`, `nickname`, `remark`, `dept_id`, `post_ids`, `email`, `mobile`, `sex`, `avatar`, `status`, `login_ip`, `login_date`, `creator`, `create_time`, `updater`, `update_time`, `deleted`, `tenant_id`) VALUES
(1, 'user', '$2a$04$Fizq5XmOPAUIPjOPwv8VkuPl/LrbR8kw.7jhLJecG0CG3bQ4eB5HC', '智慧园区', '管理员', 103, '[1,2]', 'admin@example.com', '13800138000', 1, 'http://127.0.0.1:61074/admin-api/infra/file/29/get/20261123/blob.png', 0, '127.0.0.1', '2026-11-23T09:21:15', 'admin', '2021-01-05T17:03:47', '1', '2026-11-23T11:03:07', 'false', 1);

-- ----------------------------
-- Table: tag_village
-- ----------------------------
DROP TABLE IF EXISTS `tag_village`;
CREATE TABLE `tag_village` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标签名称',
  `desc_village` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标签描述',
  `color` json DEFAULT NULL COMMENT '标签样式',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '状态，1启用，0禁用',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_org_id` (`org_id`) USING BTREE,
  KEY `idx_deleted` (`deleted`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目标签表';

-- ----------------------------
-- Table: trade_after_sale
-- ----------------------------
DROP TABLE IF EXISTS `trade_after_sale`;
CREATE TABLE `trade_after_sale` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '售后编号',
  `no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '售后单号',
  `type` tinyint DEFAULT NULL COMMENT '售后类型',
  `status` int NOT NULL DEFAULT '0' COMMENT '售后状态',
  `way` tinyint NOT NULL COMMENT '售后方式',
  `user_id` bigint unsigned NOT NULL COMMENT '用户编号',
  `apply_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '申请原因',
  `apply_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '补充描述',
  `apply_pic_urls` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '补充凭证图片',
  `order_id` bigint unsigned NOT NULL COMMENT '订单编号',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '订单流水号',
  `order_item_Id` bigint unsigned NOT NULL COMMENT '订单项编号',
  `spu_id` bigint unsigned NOT NULL COMMENT '商品 SPU 编号',
  `spu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品 SPU 名称',
  `sku_id` bigint unsigned NOT NULL COMMENT '商品 SKU 编号',
  `properties` json DEFAULT NULL COMMENT '商品属性数组，JSON 格式',
  `pic_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '商品图片',
  `count` int NOT NULL COMMENT '购买数量',
  `audit_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '审批时间',
  `audit_user_id` bigint unsigned DEFAULT NULL COMMENT '审批人',
  `audit_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '审批备注',
  `refund_price` int NOT NULL DEFAULT '0' COMMENT '退款金额，单位：分',
  `pay_refund_id` bigint unsigned DEFAULT NULL COMMENT '支付退款编号',
  `refund_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '退款时间',
  `logistics_id` bigint DEFAULT NULL COMMENT '退货物流公司编号',
  `logistics_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '退货物流单号',
  `delivery_time` datetime DEFAULT NULL COMMENT '退货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '收货时间',
  `receive_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '收货备注',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='售后订单';

-- ----------------------------
-- Table: trade_after_sale_log
-- ----------------------------
DROP TABLE IF EXISTS `trade_after_sale_log`;
CREATE TABLE `trade_after_sale_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL COMMENT '用户类型',
  `after_sale_id` bigint NOT NULL COMMENT '售后编号',
  `before_status` tinyint DEFAULT NULL COMMENT '售后状态（之前）',
  `after_status` tinyint NOT NULL COMMENT '售后状态（之后）',
  `operate_type` tinyint NOT NULL COMMENT '操作类型',
  `content` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '操作明细',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_after_sale_id` (`after_sale_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='售后订单日志';

-- ----------------------------
-- Table: trade_brokerage_record
-- ----------------------------
DROP TABLE IF EXISTS `trade_brokerage_record`;
CREATE TABLE `trade_brokerage_record` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `biz_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '业务编号',
  `biz_type` tinyint NOT NULL DEFAULT '0' COMMENT '业务类型：1-订单，2-提现',
  `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '标题',
  `price` int NOT NULL DEFAULT '0' COMMENT '金额',
  `total_price` int NOT NULL DEFAULT '0' COMMENT '当前总佣金',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '说明',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0-待结算，1-已结算，2-已取消',
  `frozen_days` int NOT NULL DEFAULT '0' COMMENT '冻结时间（天）',
  `unfreeze_time` datetime DEFAULT NULL COMMENT '解冻时间',
  `source_user_level` int NOT NULL DEFAULT '0' COMMENT '来源用户等级',
  `source_user_id` bigint NOT NULL DEFAULT '0' COMMENT '来源用户编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE COMMENT '用户编号',
  KEY `idx_biz_type_biz_id` (`biz_type`,`biz_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='佣金记录';

-- ----------------------------
-- Table: trade_brokerage_user
-- ----------------------------
DROP TABLE IF EXISTS `trade_brokerage_user`;
CREATE TABLE `trade_brokerage_user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户编号',
  `bind_user_id` bigint DEFAULT NULL COMMENT '推广员编号',
  `bind_user_time` datetime DEFAULT NULL COMMENT '推广员绑定时间',
  `brokerage_enabled` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否成为推广员',
  `brokerage_time` datetime DEFAULT NULL COMMENT '成为分销员时间',
  `brokerage_price` int NOT NULL DEFAULT '0' COMMENT '可用佣金',
  `frozen_price` int NOT NULL DEFAULT '0' COMMENT '冻结佣金',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_bind_user_id` (`bind_user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='分销用户';

-- ----------------------------
-- Table: trade_brokerage_withdraw
-- ----------------------------
DROP TABLE IF EXISTS `trade_brokerage_withdraw`;
CREATE TABLE `trade_brokerage_withdraw` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `price` int NOT NULL DEFAULT '0' COMMENT '提现金额',
  `fee_price` int NOT NULL DEFAULT '0' COMMENT '提现手续费',
  `total_price` int NOT NULL DEFAULT '0' COMMENT '当前总佣金',
  `type` tinyint NOT NULL DEFAULT '0' COMMENT '提现类型',
  `user_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '真实姓名',
  `user_account` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `bank_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '银行名称',
  `bank_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '开户地址',
  `qr_code_url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收款码',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态：0-审核中，10-审核通过 20-审核不通过；11 - 提现成功；21-提现失败',
  `audit_reason` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '审核驳回原因',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `pay_transfer_id` bigint DEFAULT NULL COMMENT '转账订单编号',
  `transfer_channel_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '转账渠道',
  `transfer_time` datetime DEFAULT NULL COMMENT '转账支付时间',
  `transfer_error_msg` varchar(4096) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '转账错误提示',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE COMMENT '用户编号'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='佣金提现';

-- ----------------------------
-- Table: trade_cart
-- ----------------------------
DROP TABLE IF EXISTS `trade_cart`;
CREATE TABLE `trade_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，唯一自增。',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `spu_id` bigint NOT NULL COMMENT '商品 SPU 编号',
  `sku_id` bigint NOT NULL COMMENT '商品 SKU 编号',
  `count` int NOT NULL COMMENT '商品购买数量',
  `selected` bit(1) NOT NULL DEFAULT b'1' COMMENT '是否选中',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id_sku_id` (`user_id`,`sku_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='购物车的商品信息';

-- ----------------------------
-- Table: trade_config
-- ----------------------------
DROP TABLE IF EXISTS `trade_config`;
CREATE TABLE `trade_config` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `after_sale_refund_reasons` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '售后退款理由',
  `after_sale_return_reasons` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '售后退货理由',
  `delivery_express_free_enabled` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否启用全场包邮',
  `delivery_express_free_price` int NOT NULL DEFAULT '0' COMMENT '全场包邮的最小金额，单位：分',
  `delivery_pick_up_enabled` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否开启自提',
  `brokerage_enabled` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否启用分佣',
  `brokerage_enabled_condition` tinyint NOT NULL DEFAULT '1' COMMENT '分佣模式：1-人人分销 2-指定分销',
  `brokerage_bind_mode` tinyint NOT NULL DEFAULT '1' COMMENT '分销关系绑定模式: 1-没有推广人，2-新用户, 3-扫码覆盖',
  `brokerage_poster_urls` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '分销海报图地址数组',
  `brokerage_first_percent` int NOT NULL DEFAULT '0' COMMENT '一级返佣比例',
  `brokerage_second_percent` int NOT NULL DEFAULT '0' COMMENT '二级返佣比例',
  `brokerage_withdraw_min_price` int NOT NULL DEFAULT '0' COMMENT '用户提现最低金额',
  `brokerage_withdraw_fee_percent` int NOT NULL DEFAULT '0' COMMENT '提现手续费百分比',
  `brokerage_frozen_days` int NOT NULL DEFAULT '7' COMMENT '佣金冻结时间(天)',
  `brokerage_withdraw_types` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1,2,3,4' COMMENT '提现方式：1-钱包；2-银行卡；3-微信；4-支付宝',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易中心配置';

-- ----------------------------
-- Table: trade_delivery_express
-- ----------------------------
DROP TABLE IF EXISTS `trade_delivery_express`;
CREATE TABLE `trade_delivery_express` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '快递公司编码',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '快递公司名称',
  `logo` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '快递公司 logo',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递公司';

-- ----------------------------
-- Table: trade_delivery_express_template
-- ----------------------------
DROP TABLE IF EXISTS `trade_delivery_express_template`;
CREATE TABLE `trade_delivery_express_template` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '模板名称',
  `charge_mode` tinyint NOT NULL COMMENT '配送计费方式',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递运费模板';

-- ----------------------------
-- Table: trade_delivery_express_template_charge
-- ----------------------------
DROP TABLE IF EXISTS `trade_delivery_express_template_charge`;
CREATE TABLE `trade_delivery_express_template_charge` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，自增',
  `template_id` bigint NOT NULL COMMENT '快递运费模板编号',
  `area_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配送区域 id',
  `charge_mode` tinyint NOT NULL COMMENT '配送计费方式',
  `start_count` double NOT NULL COMMENT '首件数量',
  `start_price` int NOT NULL COMMENT '起步价，单位：分',
  `extra_count` double NOT NULL COMMENT '续件数量',
  `extra_price` int NOT NULL COMMENT '额外价，单位：分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_template_id` (`template_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递运费模板计费配置';

-- ----------------------------
-- Table: trade_delivery_express_template_free
-- ----------------------------
DROP TABLE IF EXISTS `trade_delivery_express_template_free`;
CREATE TABLE `trade_delivery_express_template_free` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `template_id` bigint NOT NULL COMMENT '快递运费模板编号',
  `area_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '包邮区域 id',
  `free_price` int NOT NULL COMMENT '包邮金额，单位：分',
  `free_count` int NOT NULL DEFAULT '0' COMMENT '包邮件数,',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_template_id` (`template_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='快递运费模板包邮配置';

-- ----------------------------
-- Table: trade_delivery_pick_up_store
-- ----------------------------
DROP TABLE IF EXISTS `trade_delivery_pick_up_store`;
CREATE TABLE `trade_delivery_pick_up_store` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '门店名称',
  `introduction` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '门店简介',
  `phone` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '门店手机',
  `area_id` int NOT NULL COMMENT '区域编号',
  `detail_address` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '门店详细地址',
  `logo` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '门店 logo',
  `opening_time` time NOT NULL COMMENT '营业开始时间',
  `closing_time` time NOT NULL COMMENT '营业结束时间',
  `latitude` double NOT NULL COMMENT '纬度',
  `longitude` double NOT NULL COMMENT '经度',
  `verify_user_ids` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '核销用户编号数组',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '门店状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='自提门店';

-- ----------------------------
-- Table: trade_order
-- ----------------------------
DROP TABLE IF EXISTS `trade_order`;
CREATE TABLE `trade_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单编号',
  `no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '订单流水号',
  `type` int NOT NULL DEFAULT '0' COMMENT '订单类型',
  `terminal` int NOT NULL COMMENT '订单来源终端',
  `user_id` bigint unsigned NOT NULL COMMENT '用户编号',
  `user_ip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '用户 IP',
  `user_remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '用户备注',
  `status` int NOT NULL DEFAULT '0' COMMENT '订单状态',
  `product_count` int NOT NULL COMMENT '购买的商品数量',
  `cancel_type` int DEFAULT NULL COMMENT '取消类型',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '商家备注',
  `comment_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否评价',
  `brokerage_user_id` bigint DEFAULT NULL COMMENT '推广人编号',
  `pay_order_id` bigint DEFAULT NULL COMMENT '支付订单编号',
  `pay_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否已支付：[0:未支付 1:已经支付过]',
  `pay_time` datetime DEFAULT NULL COMMENT '订单支付时间',
  `pay_channel_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '支付成功的支付渠道',
  `finish_time` datetime DEFAULT NULL COMMENT '订单完成时间',
  `cancel_time` datetime DEFAULT NULL COMMENT '订单取消时间',
  `total_price` int NOT NULL DEFAULT '0' COMMENT '商品原价（总），单位：分',
  `discount_price` int NOT NULL DEFAULT '0' COMMENT '订单优惠（总），单位：分',
  `delivery_price` int NOT NULL DEFAULT '0' COMMENT '运费金额，单位：分',
  `adjust_price` int NOT NULL DEFAULT '0' COMMENT '订单调价（总），单位：分',
  `pay_price` int NOT NULL DEFAULT '0' COMMENT '应付金额（总），单位：分',
  `delivery_type` tinyint NOT NULL COMMENT '配送类型',
  `logistics_id` bigint DEFAULT NULL COMMENT '发货物流公司编号',
  `logistics_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '物流公司单号',
  `delivery_time` datetime DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '收货时间',
  `receiver_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '收件人名称',
  `receiver_mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '收件人手机',
  `receiver_area_id` int DEFAULT NULL COMMENT '收件人地区编号',
  `receiver_detail_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '收件人详细地址',
  `pick_up_store_id` bigint DEFAULT NULL COMMENT '自提门店编号',
  `pick_up_verify_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '自提核销码',
  `refund_status` tinyint NOT NULL DEFAULT '0' COMMENT '售后状态',
  `refund_price` int NOT NULL DEFAULT '0' COMMENT '退款金额，单位：分',
  `coupon_id` bigint unsigned DEFAULT NULL COMMENT '优惠劵编号',
  `coupon_price` int NOT NULL DEFAULT '0' COMMENT '优惠劵减免金额，单位：分',
  `use_point` int NOT NULL DEFAULT '0' COMMENT '使用的积分',
  `point_price` int NOT NULL DEFAULT '0' COMMENT '积分抵扣的金额',
  `give_point` int NOT NULL DEFAULT '0' COMMENT '赠送的积分',
  `refund_point` int NOT NULL DEFAULT '0' COMMENT '退还的使用的积分',
  `vip_price` int NOT NULL DEFAULT '0' COMMENT 'VIP 减免金额，单位：分',
  `give_coupon_template_counts` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '赠送的优惠劵',
  `give_coupon_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '赠送的优惠劵编号',
  `seckill_activity_id` bigint DEFAULT NULL COMMENT '秒杀活动编号',
  `bargain_activity_id` bigint DEFAULT NULL COMMENT '砍价活动编号',
  `bargain_record_id` bigint DEFAULT NULL COMMENT '砍价记录编号',
  `combination_activity_id` bigint DEFAULT NULL COMMENT '拼团活动编号',
  `combination_head_id` bigint DEFAULT NULL COMMENT '拼团团长编号',
  `combination_record_id` bigint DEFAULT NULL COMMENT '拼团记录编号',
  `point_activity_id` bigint DEFAULT NULL COMMENT '积分活动编号',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_user_id` (`user_id`) USING BTREE,
  KEY `idx_status_create_time` (`status`,`create_time`) USING BTREE,
  KEY `idx_pick_up_verify_code` (`pick_up_verify_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='交易订单表';

-- ----------------------------
-- Table: trade_order_item
-- ----------------------------
DROP TABLE IF EXISTS `trade_order_item`;
CREATE TABLE `trade_order_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单项编号',
  `user_id` bigint unsigned NOT NULL COMMENT '用户编号',
  `order_id` bigint unsigned NOT NULL COMMENT '订单编号',
  `cart_id` bigint unsigned DEFAULT NULL COMMENT '购物车项编号',
  `spu_id` bigint unsigned NOT NULL COMMENT '商品 SPU 编号',
  `spu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品 SPU 名称',
  `sku_id` bigint unsigned NOT NULL COMMENT '商品 SKU 编号',
  `properties` json DEFAULT NULL COMMENT '商品属性数组，JSON 格式',
  `pic_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '商品图片',
  `count` int NOT NULL COMMENT '购买数量',
  `comment_status` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否评价',
  `price` int NOT NULL DEFAULT '0' COMMENT '商品原价（单），单位：分',
  `discount_price` int NOT NULL DEFAULT '0' COMMENT '商品级优惠（总），单位：分',
  `delivery_price` int NOT NULL DEFAULT '0' COMMENT '运费金额，单位：分',
  `adjust_price` int NOT NULL DEFAULT '0' COMMENT '订单调价（总），单位：分',
  `pay_price` int NOT NULL DEFAULT '0' COMMENT '子订单实付金额（总），不算主订单分摊金额，单位：分',
  `coupon_price` int NOT NULL DEFAULT '0' COMMENT '优惠劵减免金额，单位：分',
  `point_price` int NOT NULL DEFAULT '0' COMMENT '积分抵扣的金额',
  `use_point` int NOT NULL DEFAULT '0' COMMENT '使用的积分',
  `give_point` int NOT NULL DEFAULT '0' COMMENT '赠送的积分',
  `vip_price` int NOT NULL DEFAULT '0' COMMENT 'VIP 减免金额，单位：分',
  `after_sale_id` bigint unsigned DEFAULT NULL COMMENT '售后订单编号',
  `after_sale_status` int NOT NULL DEFAULT '0' COMMENT '售后状态',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='交易订单明细表';

-- ----------------------------
-- Table: trade_order_log
-- ----------------------------
DROP TABLE IF EXISTS `trade_order_log`;
CREATE TABLE `trade_order_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `user_id` bigint NOT NULL COMMENT '用户编号',
  `user_type` tinyint NOT NULL DEFAULT '0' COMMENT '用户类型',
  `order_id` bigint NOT NULL COMMENT '订单号',
  `before_status` tinyint DEFAULT NULL COMMENT '操作前状态',
  `after_status` tinyint DEFAULT NULL COMMENT '操作后状态',
  `operate_type` int NOT NULL DEFAULT '0' COMMENT '操作类型',
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '操作内容',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_order_id` (`order_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易订单日志';

-- ----------------------------
-- Table: trade_statistics
-- ----------------------------
DROP TABLE IF EXISTS `trade_statistics`;
CREATE TABLE `trade_statistics` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号，主键自增',
  `time` datetime NOT NULL COMMENT '统计日期',
  `order_create_count` int NOT NULL DEFAULT '0' COMMENT '创建订单数',
  `order_pay_count` int NOT NULL DEFAULT '0' COMMENT '支付订单商品数',
  `order_pay_price` int NOT NULL DEFAULT '0' COMMENT '总支付金额，单位：分',
  `after_sale_count` int NOT NULL DEFAULT '0' COMMENT '退款订单数',
  `after_sale_refund_price` int NOT NULL DEFAULT '0' COMMENT '总退款金额，单位：分',
  `brokerage_settlement_price` int NOT NULL DEFAULT '0' COMMENT '佣金金额（已结算），单位：分',
  `wallet_pay_price` int NOT NULL DEFAULT '0' COMMENT '总支付金额（余额），单位：分',
  `recharge_pay_count` int NOT NULL DEFAULT '0' COMMENT '充值订单数',
  `recharge_pay_price` int NOT NULL DEFAULT '0' COMMENT '充值金额，单位：分',
  `recharge_refund_count` int NOT NULL DEFAULT '0' COMMENT '充值退款订单数',
  `recharge_refund_price` int NOT NULL DEFAULT '0' COMMENT '充值退款金额，单位：分',
  `creator` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updater` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` bit(1) NOT NULL DEFAULT b'0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_time` (`time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='交易统计表';

-- ----------------------------
-- Table: village
-- ----------------------------
DROP TABLE IF EXISTS `village`;
CREATE TABLE `village` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目名称',
  `short_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目名称缩写',
  `describe` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目介绍',
  `logo` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目LOGO',
  `detail_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '项目详情',
  `district_txt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目省市区地址',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目详细地址',
  `lng` decimal(10,6) DEFAULT NULL COMMENT '落座经度（gcj02）',
  `lat` decimal(10,6) DEFAULT NULL COMMENT '落座纬度（gcj02）',
  `management_area` decimal(16,2) DEFAULT '0.00' COMMENT '管理面积',
  `rentable_area` decimal(16,2) DEFAULT '0.00' COMMENT '可招商面积',
  `room_rentable_count` int DEFAULT '0' COMMENT '可招商房源数量',
  `room_count` int DEFAULT '0' COMMENT '总房源数量',
  `tag_id_arr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '标签（数组存储）',
  `wechat_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目公众号的微信号',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '数据状态',
  `three_dimensional_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '3D模型',
  `three_dimensional_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '3D模型物体ID',
  `dimensional_bg_img` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼宇图片',
  `room_status_color` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '房源到期的颜色值数组',
  `org_id` bigint DEFAULT NULL COMMENT '当前管理的机构ID',
  `country_id` bigint DEFAULT NULL COMMENT '国家ID',
  `province_id` bigint NOT NULL DEFAULT '0' COMMENT '省份ID',
  `city_id` bigint NOT NULL DEFAULT '0' COMMENT '城市ID',
  `district_id` bigint NOT NULL DEFAULT '0' COMMENT '区县ID',
  `street_id` bigint NOT NULL DEFAULT '0' COMMENT '街道/乡镇ID',
  `community_id` bigint NOT NULL DEFAULT '0' COMMENT '社区/村ID',
  `room_min_price` decimal(10,2) DEFAULT NULL COMMENT '房间最低单价（月）',
  `room_average_price` decimal(10,2) DEFAULT NULL COMMENT '房间平均单价（月）',
  `traffic_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '附近公共交通相关信息',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '业态',
  `extra_config` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '额外扩展配置',
  `vr_link` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'vr链接',
  `video` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '视频地址',
  `vr_video_sort` tinyint NOT NULL DEFAULT '0' COMMENT 'VR视频导致的排序（VR和视频30，VR20，视频10，没有0）',
  `month_hits` int NOT NULL DEFAULT '0' COMMENT '月浏览数（计划任务统计）',
  `sort` int DEFAULT NULL COMMENT '排序值',
  `micro_service_config` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '围绕项目服务的子项目配置信息，例如人脸识别设备',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `street_code` char(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '街道编码',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '权限部门ID',
  `group_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '1：园区，2：企业',
  `park_overview` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '园区概况图片，用于大屏展示',
  `village_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一值',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_org_id` (`org_id`) USING BTREE,
  KEY `idx_type` (`type`) USING BTREE,
  KEY `idx_sort` (`sort`) USING BTREE,
  KEY `idx_country_id` (`country_id`) USING BTREE,
  KEY `idx_province_id` (`province_id`) USING BTREE,
  KEY `idx_city_id` (`city_id`) USING BTREE,
  KEY `idx_district_id` (`district_id`) USING BTREE,
  KEY `idx_street_id` (`street_id`) USING BTREE,
  KEY `idx_community_id` (`community_id`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9030425862295132121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='社区表';

-- ----------------------------
-- Table: village_build
-- ----------------------------
DROP TABLE IF EXISTS `village_build`;
CREATE TABLE `village_build` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `build_number` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼栋编号',
  `build_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼栋名称',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼宇lOGO',
  `zone_id` bigint DEFAULT NULL COMMENT '分区ID',
  `village_id` bigint DEFAULT NULL COMMENT '项目ID',
  `have_unit` tinyint NOT NULL DEFAULT '0' COMMENT '有没有单元，1有，0没有',
  `district_txt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目省市区地址',
  `country_id` bigint DEFAULT NULL COMMENT '国家ID',
  `province_id` bigint NOT NULL DEFAULT '0' COMMENT '省份ID',
  `city_id` bigint NOT NULL DEFAULT '0' COMMENT '城市ID',
  `district_id` bigint NOT NULL DEFAULT '0' COMMENT '区县ID',
  `street_id` bigint NOT NULL DEFAULT '0' COMMENT '街道/乡镇ID',
  `community_id` bigint NOT NULL DEFAULT '0' COMMENT '社区/村ID',
  `lng` decimal(10,6) DEFAULT NULL COMMENT '落座经度（gcj02）',
  `lat` decimal(10,6) DEFAULT NULL COMMENT '落座纬度（gcj02）',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `floor_height` decimal(11,2) DEFAULT NULL COMMENT '标准层高',
  `property_right` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产权性质',
  `build_area` decimal(11,2) DEFAULT NULL COMMENT '建筑面积',
  `property_area` decimal(11,2) DEFAULT NULL COMMENT '产权面积',
  `rentable_area` decimal(11,2) DEFAULT NULL COMMENT '可租面积',
  `self_use_area` decimal(11,2) DEFAULT NULL COMMENT '自用面积',
  `supporting_area` decimal(11,2) DEFAULT NULL COMMENT '配套面积',
  `property_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产权编号',
  `land_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '土地编号',
  `estate_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '不动产证编号',
  `parking_area` decimal(11,2) DEFAULT NULL COMMENT '车位面积',
  `parking_count` int DEFAULT NULL COMMENT '车位数量',
  `management_area` decimal(11,2) DEFAULT NULL COMMENT '管理面积',
  `room_count` int NOT NULL DEFAULT '0' COMMENT '房间总数',
  `rent_in_area` decimal(11,2) DEFAULT '0.00' COMMENT '在租面积',
  `rent_in_room` int NOT NULL DEFAULT '0' COMMENT '在租房间数',
  `rent_in_contract` int NOT NULL DEFAULT '0' COMMENT '在租合同数',
  `invitation_room_count` int NOT NULL DEFAULT '0' COMMENT '招商房间总数',
  `revenue_target` json DEFAULT NULL COMMENT '营收目标(数组存储)',
  `account_default` int DEFAULT NULL COMMENT '默认收支账户',
  `extra_config` json DEFAULT NULL COMMENT '默认配置',
  `tag_info` json DEFAULT NULL COMMENT '楼宇标签',
  `is_hot` tinyint NOT NULL DEFAULT '0' COMMENT '是否热门',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序，越大越前',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '数据状态(1使用，0隐藏)',
  `three_dimensional_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '3D模型',
  `three_dimensional_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '3D模型物体ID',
  `dimensional_bg_img` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '实景图',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `org_id` bigint DEFAULT NULL COMMENT '当前管理的机构ID',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  `build_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一值',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_zone_id` (`zone_id`) USING BTREE,
  KEY `idx_village_id` (`village_id`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9207160759198817910 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目楼栋表';

-- ----------------------------
-- Table: village_layer
-- ----------------------------
DROP TABLE IF EXISTS `village_layer`;
CREATE TABLE `village_layer` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `layer_number` int DEFAULT NULL COMMENT '楼层编号',
  `layer_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼层名称',
  `unit_id` bigint DEFAULT NULL COMMENT '单元ID',
  `build_id` bigint DEFAULT NULL COMMENT '楼栋ID',
  `zone_id` bigint DEFAULT NULL COMMENT '分区ID',
  `village_id` bigint DEFAULT NULL COMMENT '项目ID',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序，越大越前',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '数据状态(1使用，0隐藏)',
  `three_dimensional_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '3D模型',
  `three_dimensional_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '3D模型物体ID',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  `layer_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一值',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_unit_id` (`unit_id`) USING BTREE,
  KEY `idx_build_id` (`build_id`) USING BTREE,
  KEY `idx_zone_id` (`zone_id`) USING BTREE,
  KEY `idx_village_id` (`village_id`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9145971959104078339 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目楼层表';

-- ----------------------------
-- Table: village_phone
-- ----------------------------
DROP TABLE IF EXISTS `village_phone`;
CREATE TABLE `village_phone` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构ID',
  `village_id` bigint DEFAULT NULL COMMENT '项目ID',
  `cat_id` bigint DEFAULT NULL COMMENT '分类ID',
  `phone_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '号码名称',
  `phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '号码',
  `sort` int unsigned NOT NULL DEFAULT '0' COMMENT '排序值',
  `status` tinyint unsigned NOT NULL DEFAULT '1' COMMENT '状态（1正常，0隐藏）',
  `urgent` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '紧急电话（1是，0否）',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_org_id` (`org_id`) USING BTREE,
  KEY `idx_village_id` (`village_id`) USING BTREE,
  KEY `idx_cat_id` (`cat_id`) USING BTREE,
  KEY `idx_sort` (`sort`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目电话表';

-- ----------------------------
-- Table: village_phone_category
-- ----------------------------
DROP TABLE IF EXISTS `village_phone_category`;
CREATE TABLE `village_phone_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `org_id` bigint DEFAULT NULL COMMENT '机构ID',
  `village_id` bigint DEFAULT NULL COMMENT '项目ID',
  `cat_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  `sort` int unsigned NOT NULL DEFAULT '0' COMMENT '排序值',
  `status` tinyint unsigned NOT NULL DEFAULT '1' COMMENT '状态（1正常，0隐藏）',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_org_id` (`org_id`) USING BTREE,
  KEY `idx_village_id` (`village_id`) USING BTREE,
  KEY `idx_sort` (`sort`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目电话类型';

-- ----------------------------
-- Table: village_room
-- ----------------------------
DROP TABLE IF EXISTS `village_room`;
CREATE TABLE `village_room` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `room_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '房间编号',
  `room_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间名称',
  `room_alias_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '房间管理编号',
  `parent_room_id` bigint DEFAULT NULL COMMENT '父级房间编号',
  `sub_room_count` smallint DEFAULT '0' COMMENT '子房间总数',
  `sub_room_rent_count` smallint DEFAULT '0' COMMENT '子房间已租总数',
  `build_area` decimal(12,2) DEFAULT NULL COMMENT '建筑面积',
  `inside_area` decimal(12,2) DEFAULT NULL COMMENT '套内面积（实际使用面积）',
  `rental_area` decimal(12,2) DEFAULT NULL COMMENT '计租面积',
  `rental_area_in` decimal(12,2) DEFAULT NULL COMMENT '计租面积（在租）',
  `charging_area` decimal(12,2) DEFAULT NULL COMMENT '计费面积',
  `charging_area_in` decimal(12,2) DEFAULT NULL COMMENT '计费面积（在租）',
  `lease_start` datetime DEFAULT NULL COMMENT '租赁开始时间',
  `lease_end` datetime DEFAULT NULL COMMENT '租赁结束时间',
  `deliver_time` datetime DEFAULT NULL COMMENT '交付时间',
  `invitation_status` tinyint DEFAULT NULL COMMENT '1招商，0不招商（出租后默认设置不招商）',
  `investment_policy` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '招商政策',
  `investment_conditions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '招商条件',
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '图集数组',
  `price_unit` enum('square_month','square_day','month','day','year') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '价格单位',
  `price_unit_min` enum('square_month','square_day','month','day','year') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '底价单位',
  `pre_unit_price` decimal(10,2) DEFAULT NULL COMMENT '预租单价',
  `pre_unit_price_min` decimal(10,2) DEFAULT NULL COMMENT '最低价格',
  `tag_id_arr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '房源标签ID数组',
  `contract_info` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '合同情况，记录时间、执行情况，用于判断是否逾期',
  `contract_count` int DEFAULT '0' COMMENT '在租合同数',
  `decoration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `property_right` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产权性质',
  `floor_height` decimal(10,4) DEFAULT NULL COMMENT '标准层高',
  `load_max` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '荷载值',
  `layer_id` bigint DEFAULT NULL COMMENT '楼层ID',
  `unit_id` bigint DEFAULT NULL COMMENT '单元ID',
  `build_id` bigint DEFAULT NULL COMMENT '楼栋ID',
  `zone_id` bigint DEFAULT NULL COMMENT '分区ID',
  `village_id` bigint DEFAULT NULL COMMENT '项目ID',
  `sort` int DEFAULT '0' COMMENT '排序，越大越前',
  `status` tinyint unsigned DEFAULT '1' COMMENT '数据状态(1公开，2隐藏，0关闭)',
  `three_dimensional_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '3D模型物体ID',
  `room_status` tinyint DEFAULT '10' COMMENT '状态(<10空置状态，<20已预订，<30出租中)',
  `house_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房源类型',
  `record_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房源备案号',
  `promoter_money` decimal(10,2) DEFAULT NULL COMMENT '推广佣金',
  `promoter_money_unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推广佣金单位',
  `extra_config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '额外扩展配置',
  `vr_link` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'vr链接',
  `video` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '视频地址',
  `vr_video_sort` tinyint DEFAULT '0' COMMENT 'VR视频导致的排序（VR和视频30，VR20，视频10，没有0）',
  `month_hits` int DEFAULT '0' COMMENT '月浏览数（计划任务统计）',
  `split_parent_area` tinyint DEFAULT '0' COMMENT '是否占用了父房间的面积',
  `is_lock` tinyint DEFAULT '0' COMMENT '是否锁定房源(1锁定，0正常(取消锁定))',
  `is_unreal` smallint DEFAULT '0' COMMENT '0=真实房间;1=非真实房间',
  `extra_lock` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '锁定房源面积信息',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `vacant_start_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '空置开始时间(通过触发器控制)',
  `total_vacant_duration` bigint DEFAULT '0' COMMENT '累计空置时间(秒,通过触发器控制)',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '权限部门ID',
  `split_room_ids` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '拆分房间id',
  `merge_room_ids` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '合并房间id',
  `room_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一值',
  `column_spacing` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '柱间距',
  `is_upward_driving` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '是否可上行车0=否1=是',
  `tonnage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '行车吨位',
  `freight_elevator_load_capacity` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '货梯承重',
  `supporting_facilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '配套设施',
  `bearing` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间承重',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_layer_id` (`layer_id`) USING BTREE,
  KEY `idx_unit_id` (`unit_id`) USING BTREE,
  KEY `idx_build_id` (`build_id`) USING BTREE,
  KEY `idx_zone_id` (`zone_id`) USING BTREE,
  KEY `idx_village_id` (`village_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_contract_count` (`contract_count`) USING BTREE,
  KEY `idx_room_status` (`room_status`) USING BTREE,
  KEY `idx_creator` (`creator`) USING BTREE,
  KEY `idx_is_lock` (`is_lock`) USING BTREE,
  KEY `idx_parent_room_id` (`parent_room_id`) USING BTREE,
  KEY `idx_room_alias_id` (`room_alias_id`) USING BTREE,
  KEY `idx_is_unreal` (`is_unreal`) USING BTREE,
  KEY `idx_deliver_time` (`deliver_time`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9211824560987915283 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目房间表';

-- ----------------------------
-- Table: village_zone
-- ----------------------------
DROP TABLE IF EXISTS `village_zone`;
CREATE TABLE `village_zone` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '编号',
  `zone_number` int DEFAULT NULL COMMENT '分区编号',
  `zone_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分区名称',
  `village_id` bigint DEFAULT NULL COMMENT '项目ID',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序，越大越前',
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '数据状态，0隐藏，1展示',
  `creator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `updater` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) unsigned zerofill NOT NULL DEFAULT '0' COMMENT '是否删除',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户编号',
  `auth_dept_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '权限部门ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_village_id` (`village_id`) USING BTREE,
  KEY `idx_auth_dept_id` (`auth_dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9081843053923457624 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='项目分区表';

SET FOREIGN_KEY_CHECKS = 1;
