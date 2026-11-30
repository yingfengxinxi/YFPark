/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder;

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.time.LocalDateTime;

/**
 * 报事报修工单 DO
 */
@TableName("bus_work_order")
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WorkOrderDO extends TenantBaseDO {

    /**
     * 主键
     */
    @TableId
    private Long id;
    /**
     * 工单编号
     */
    private String orderNo;
    /**
     * 工单标题
     */
    private String title;
    /**
     * 工单类型
     */
    private String type;
    /**
     * 优先级
     */
    private String priority;
    /**
     * 状态：0已提交 1已派单 2已接单 3处理中 4处理完成 5验收关闭 6已驳回 7已取消
     */
    private Integer status;
    /**
     * 项目id
     */
    private Long villageId;
    /**
     * 楼宇id
     */
    private Long buildId;
    /**
     * 房间id
     */
    private Long roomId;
    /**
     * 企业id（关联客户管理）
     */
    private Long customerId;
    /**
     * 企业名称（冗余）
     */
    private String customerName;
    /**
     * 报修人姓名
     */
    private String reporterName;
    /**
     * 报修人手机号
     */
    private String reporterMobile;
    /**
     * 处理人id
     */
    private Long handlerId;
    /**
     * 处理人姓名（冗余）
     */
    private String handlerName;
    /**
     * 问题描述
     */
    private String description;
    /**
     * 备注
     */
    private String remark;
    /**
     * 提交时间
     */
    private LocalDateTime submitTime;
    /**
     * 派单时间
     */
    private LocalDateTime dispatchTime;
    /**
     * 接单时间
     */
    private LocalDateTime acceptTime;
    /**
     * 开始处理时间
     */
    private LocalDateTime startTime;
    /**
     * 处理完成时间
     */
    private LocalDateTime finishTime;
    /**
     * 验收关闭时间
     */
    private LocalDateTime closeTime;
    /**
     * 取消时间
     */
    private LocalDateTime cancelTime;
    /**
     * 评分 1-5
     */
    private Integer rating;
    /**
     * 评价内容
     */
    private String evaluateComment;
    /**
     * 评价时间
     */
    private LocalDateTime evaluateTime;
    /**
     * 评价人id
     */
    private Long evaluatorId;
}
