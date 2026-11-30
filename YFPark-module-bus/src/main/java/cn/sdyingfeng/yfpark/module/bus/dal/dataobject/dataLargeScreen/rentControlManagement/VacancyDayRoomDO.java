/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.dataLargeScreen.rentControlManagement;

import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * @version V1.0
 * @Description:
 * @Create on : 2025/5/30
 */
@Data
public class VacancyDayRoomDO {
    Long id;
    String roomName;
    LocalDateTime createTime;
    LocalDateTime leaseEnd;
    Byte roomStatus;
    BigDecimal rentalArea;
    Integer vacancyDays;
}
