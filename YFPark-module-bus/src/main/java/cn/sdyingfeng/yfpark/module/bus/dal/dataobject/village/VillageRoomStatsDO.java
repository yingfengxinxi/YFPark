/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village;

import lombok.Data;

import java.math.BigDecimal;

/**
 * 按项目分组统计房间面积与数量结果
 */
@Data
public class VillageRoomStatsDO {

    /**
     * 项目编号
     */
    private Long villageId;

    /**
     * 管理面积，所有房间租赁面积之和
     */
    private BigDecimal managementArea;

    /**
     * 可招商面积，可招商房间的建筑面积之和
     */
    private BigDecimal rentableArea;

    /**
     * 房间总数
     */
    private Integer roomCount;

    /**
     * 可招商房间数
     */
    private Integer roomRentableCount;
}
