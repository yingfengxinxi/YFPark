/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.enums;

import cn.sdyingfeng.yfpark.framework.common.exception.ErrorCode;

/**
 * Bus 错误码枚举类
 * <p>
 * 说明：由 QY 项目迁移，仅保留「项目管理」相关错误码，错误码数值与提示语与 QY 保持一致
 */
public interface ErrorCodeConstants {

    // ========== 项目（园区）  ==========
    ErrorCode VILLAGE_NOT_EXISTS = new ErrorCode(2_001_001_032, "社区不存在");
    // ========== 项目楼栋  ==========
    ErrorCode BUILD_NOT_EXISTS = new ErrorCode(2_001_001_013, "项目楼栋不存在");
    // ========== 项目楼层  ==========
    ErrorCode LAYER_NOT_EXISTS = new ErrorCode(2_001_001_017, "项目楼层不存在");
    // ========== 项目房间  ==========
    ErrorCode ROOM_NOT_EXISTS = new ErrorCode(2_001_001_042, "项目房间不存在");
    // ========== 项目类型  ==========
    ErrorCode VILLAGE_TYPE_NOT_EXISTS = new ErrorCode(2_001_001_036, "项目类型不存在");
    ErrorCode VILLAGE_TYPE_DICT_NOT_EXISTS = new ErrorCode(2_001_001_037, "项目类型字典不存在");
    // ========== 项目标签  ==========
    ErrorCode TAG_VILLAGE_NOT_EXISTS = new ErrorCode(2_001_001_009, "项目标签不存在");
    // ========== 项目电话类型  ==========
    ErrorCode PHONE_CATEGORY_NOT_EXISTS = new ErrorCode(2_001_001_018, "项目电话类型不存在");
    // ========== 项目电话  ==========
    ErrorCode VILLAGE_PHONE_NOT_EXISTS = new ErrorCode(2_001_001_035, "项目电话不存在");
    // ========== 访客预约  ==========
    ErrorCode VISITOR_APPOINTMENT_NOT_EXISTS = new ErrorCode(2_001_001_043, "访客记录不存在");
    // ========== 报事报修工单  ==========
    ErrorCode WORK_ORDER_NOT_EXISTS = new ErrorCode(2_001_001_044, "工单不存在");
    ErrorCode WORK_ORDER_STATUS_CHANGED = new ErrorCode(2_001_001_045, "工单状态已变更，请刷新后重试");
    // ========== 账单类型  ==========
    ErrorCode BILL_CATEGORY_NOT_EXISTS = new ErrorCode(2_001_001_060, "账单类型不存在");
    ErrorCode BILL_CATEGORY_PARENT_NOT_EXITS = new ErrorCode(2_001_001_061, "父级账单类型不存在");
    ErrorCode BILL_CATEGORY_PARENT_ERROR = new ErrorCode(2_001_001_062, "不能设置自己为父账单类型");
    ErrorCode BILL_CATEGORY_PARENT_IS_CHILD = new ErrorCode(2_001_001_063, "不能设置自己的子类型为父账单类型");
    ErrorCode BILL_CATEGORY_CODE_DUPLICATE = new ErrorCode(2_001_001_064, "账单类型编码已存在");
    ErrorCode BILL_CATEGORY_EXITS_CHILDREN = new ErrorCode(2_001_001_065, "存在子账单类型，无法删除");
    // ========== 账单  ==========
    ErrorCode BILL_NOT_EXISTS = new ErrorCode(2_001_001_066, "账单不存在");
    ErrorCode BILL_FEE_CATEGORY_NOT_EXISTS = new ErrorCode(2_001_001_067, "费用类型不存在");
    ErrorCode BILL_DATE_RANGE_INVALID = new ErrorCode(2_001_001_068, "账期开始时间不能晚于账期结束时间");
    ErrorCode BILL_CONFIRM_STATUS_ERROR = new ErrorCode(2_001_001_069, "账单当前状态不允许确认收款");
    ErrorCode BILL_VOID_STATUS_ERROR = new ErrorCode(2_001_001_070, "账单当前状态不允许作废");
    ErrorCode WORK_ORDER_UPDATE_NOT_ALLOWED = new ErrorCode(2_001_001_046, "仅“已提交”状态的工单可编辑");
    ErrorCode WORK_ORDER_STATUS_NOT_ALLOWED = new ErrorCode(2_001_001_047, "当前状态不允许该操作");
    ErrorCode WORK_ORDER_EVALUATED = new ErrorCode(2_001_001_048, "该工单已评价，不可重复评价");
    ErrorCode WORK_ORDER_HANDLER_REQUIRED = new ErrorCode(2_001_001_049, "请选择处理人");
    ErrorCode WORK_ORDER_RATING_REQUIRED = new ErrorCode(2_001_001_050, "请填写评分");
    ErrorCode WORK_ORDER_NO_GENERATE_FAILED = new ErrorCode(2_001_001_051, "工单编号生成失败，请重试");

    // ========== 客户管理  ==========
    ErrorCode CUSTOMER_NOT_EXISTS = new ErrorCode(2_001_001_052, "客户不存在");

    // ========== 合同  ==========
    ErrorCode CONTRACT_NOT_EXISTS = new ErrorCode(2_001_001_071, "合同不存在");
    ErrorCode CONTRACT_STATUS_NOT_ALLOWED = new ErrorCode(2_001_001_072, "合同当前状态不允许该操作");
    ErrorCode CONTRACT_AUDIT_STATUS_ERROR = new ErrorCode(2_001_001_073, "合同当前状态不允许审核");
    ErrorCode CONTRACT_REJECT_REASON_REQUIRED = new ErrorCode(2_001_001_074, "请填写驳回原因");
    ErrorCode CONTRACT_NO_GENERATE_FAILED = new ErrorCode(2_001_001_075, "合同编号生成失败，请重试");
    ErrorCode CONTRACT_ROOM_OCCUPIED = new ErrorCode(2_001_001_076, "该房间已有审核中或已生效的合同");
    ErrorCode CONTRACT_BILL_PAID_EXISTS = new ErrorCode(2_001_001_077, "该合同存在已支付账单，请线下处理后操作");
    ErrorCode CONTRACT_DATE_RANGE_INVALID = new ErrorCode(2_001_001_078, "合同开始日期不能晚于结束日期");
    ErrorCode ROOM_HAS_CONTRACT = new ErrorCode(2_001_001_079, "该房间存在审核中或已生效的合同，无法删除");

    // ========== 项目保存  ==========
    ErrorCode NUMBER_OF_BUILDINGS = new ErrorCode(2_101_001_41, "楼宇数量不能超过3，请手动添加楼宇后在“房源管理”中使用excel表格导入房源。");
    ErrorCode CREATE_A_PROJECT = new ErrorCode(2_201_001_41, "项目创建失败，请重试");

}
