/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village;

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 项目房间 DO
 */
@TableName("village_room")
@KeySequence("village_room_seq") // 用于 Oracle、PostgreSQL、Kingbase、DB2、H2 数据库的主键自增。如果是 MySQL 等数据库，可不写。
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RoomDO extends TenantBaseDO {

    /**
     * 编号
     */
    @TableId
    private Long id;
    /**
     * 房间编号
     */
    private String roomNumber;
    /**
     * 房间名称
     */
    private String roomName;
    /**
     * 房间管理编号
     */
    private String roomAliasId;
    /**
     * 父级房间编号
     */
    private Long parentRoomId;
    /**
     * 子房间总数
     */
    private Short subRoomCount;
    /**
     * 子房间已租总数
     */
    private Short subRoomRentCount;
    /**
     * 建筑面积
     */
    private BigDecimal buildArea;
    /**
     * 套内面积（实际使用面积）
     */
    private BigDecimal insideArea;
    /**
     * 计租面积
     */
    private BigDecimal rentalArea;
    /**
     * 计租面积（在租）
     */
    private BigDecimal rentalAreaIn;
    /**
     * 计费面积
     */
    private BigDecimal chargingArea;
    /**
     * 计费面积（在租）
     */
    private BigDecimal chargingAreaIn;
    /**
     * 租赁开始时间
     */
    private LocalDateTime leaseStart;
    /**
     * 租赁结束时间
     */
    private LocalDateTime leaseEnd;
    /**
     * 交付时间
     */
    private LocalDateTime deliverTime;
    /**
     * 1招商，0不招商（出租后默认设置不招商）
     */
    private Integer invitationStatus;
    /**
     * 招商政策
     */
    private String investmentPolicy;
    /**
     * 招商条件
     */
    private String investmentConditions;
    /**
     * 图集数组
     */
    private String images;
    /**
     * 价格单位
     */
    private String priceUnit;
    /**
     * 底价单位
     */
    private String priceUnitMin;
    /**
     * 预租单价
     */
    private BigDecimal preUnitPrice;
    /**
     * 最低价格
     */
    private BigDecimal preUnitPriceMin;
    /**
     * 房源标签ID数组
     */
    private String tagIdArr;
    /**
     * 合同情况，记录时间、执行情况，用于判断是否逾期
     */
    private String contractInfo;
    /**
     * 在租合同数
     */
    private Integer contractCount;
    /**
     * 装修情况
     */
    private String decoration;
    /**
     * 产权性质
     */
    private String propertyRight;
    /**
     * 标准层高
     */
    private BigDecimal floorHeight;
    /**
     * 荷载值
     */
    private String loadMax;
    /**
     * 楼层ID
     */
    private Long layerId;
    /**
     * 单元ID
     */
    private Long unitId;
    /**
     * 楼栋ID
     */
    private Long buildId;
    /**
     * 分区ID
     */
    private Long zoneId;
    /**
     * 项目ID
     */
    private Long villageId;
    /**
     * 排序，越大越前
     */
    private Integer sort;
    /**
     * 数据状态(1使用，0隐藏)
     */
    private Integer status;
    /**
     * 3D模型物体ID
     */
    private String threeDimensionalId;
    /**
     * 状态(<10空置状态，<20已预订，<30出租中)
     */
    private Integer roomStatus;
    /**
     * 房源类型
     */
    private String houseType;
    /**
     * 房源备案号
     */
    private String recordNo;
    /**
     * 推广佣金
     */
    private BigDecimal promoterMoney;
    /**
     * 推广佣金单位
     */
    private String promoterMoneyUnit;
    /**
     * 额外扩展配置
     */
    private String extraConfig;
    /**
     * vr链接
     */
    private String vrLink;
    /**
     * 视频地址
     */
    private String video;
    /**
     * VR视频导致的排序（VR和视频30，VR20，视频10，没有0）
     */
    private Integer vrVideoSort;
    /**
     * 月浏览数（计划任务统计）
     */
    private Integer monthHits;
    /**
     * 是否占用了父房间的面积
     */
    private Integer splitParentArea;
    /**
     * 是否锁定房源(1锁定，0正常(取消锁定))
     */
    private Integer isLock;
    /**
     * 0=真实房间;1=非真实房间
     */
    private Short isUnreal;
    /**
     * 锁定房源面积信息
     */
    private String extraLock;

    /**
     * 累计空置时间
     */
    private Long totalVacantDuration;

    /**
     * 空置开始时间(通过触发器控制)
     */
    private LocalDateTime vacantStartTime;

    /**
     * 拆分房间id
     */
    private String splitRoomIds;

    /**
     * 被合并房间id
     */
    private String mergeRoomIds;

    /**
     * 唯一值
     */
    private String roomCode;

    /**
     * 配套设施
     */
    private String supportingFacilities;


    /**
     * 柱间距
     */
    private String columnSpacing;


    /**
     * 是否可上行车0=否1=是
     */
    private String isUpwardDriving;


    /**
     * 行车吨位
     */
    private String tonnage;


    /**
     * 货梯承重
     */
    private String freightElevatorLoadCapacity;

    /**
     * 房间承重
     */
    private String bearing;
}
