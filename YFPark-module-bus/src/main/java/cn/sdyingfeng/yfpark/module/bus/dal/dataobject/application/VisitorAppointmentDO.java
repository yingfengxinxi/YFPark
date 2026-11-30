/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.application;

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.time.LocalDateTime;

/**
 * 访客预约记录 DO
 * <p>
 * 说明：表结构沿用 QY 的 application_visitor_appointment，deleted 逻辑删除字段由 BaseDO 提供
 */
@TableName("application_visitor_appointment")
@KeySequence("application_visitor_appointment_seq")
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VisitorAppointmentDO extends TenantBaseDO {

    /**
     * 主键
     */
    @TableId
    private Long id;
    /**
     * 机构id
     */
    private Long orgId;
    /**
     * 审批模板id
     */
    private Long formId;
    /**
     * 审批表单id
     */
    private Long approvalFormId;
    /**
     * 表单信息
     */
    private String formData;
    /**
     * 被访人用户id（system_users.id）
     */
    private Long villageUserId;
    /**
     * 访客用户id（system_users.id）
     */
    private Long visitorUserId;
    /**
     * 姓名
     */
    private String name;
    /**
     * 手机号码
     */
    private String mobile;
    /**
     * 身份证号
     */
    private String cardId;
    /**
     * 所属公司
     */
    private String company;
    /**
     * 申请事由
     */
    private String reason;
    /**
     * 项目id
     */
    private String villageIds;
    /**
     * 楼宇id
     */
    private String buildIds;
    /**
     * 房间id
     */
    private String roomIds;
    /**
     * 楼宇绑定信息
     */
    private String buildInfo;
    /**
     * 拜访开始时间
     */
    private LocalDateTime startTime;
    /**
     * 拜访结束时间
     */
    private LocalDateTime endTime;
    /**
     * 车牌号
     */
    private String numberplate;
    /**
     * 人脸图片
     */
    private String faceMsg;
    /**
     * 状态 0待审核 1同意 2拒绝 4撤销
     */
    private Integer status;
    /**
     * 通行证id
     */
    private Long passId;
    /**
     * 备注
     */
    private String remark;
    /**
     * 来源 0后台 1租客端
     */
    private Integer source;
    /**
     * 错误信息
     */
    private String errorMsg;
    /**
     * 是否已过期
     */
    private Integer isExpired;
    /**
     * 关联的车辆id列表，JSON格式
     */
    private String parkCarIds;
    /**
     * 下发的门禁设备id，JSON格式
     */
    private String deviceAccessControlIds;
    /**
     * 访客下发的停车场
     */
    private Long parkId;
    /**
     * 授权的车道id，JSON格式
     */
    private String parentGateIds;
    /**
     * 住户名称
     */
    private String householdName;
    /**
     * 住户手机号
     */
    private String householdMobile;

}
