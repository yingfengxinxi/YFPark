/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.topic.topo;

import cn.sdyingfeng.yfpark.module.iot.core.enums.IotDeviceMessageMethodEnum;
import cn.sdyingfeng.yfpark.module.iot.core.topic.IotDeviceIdentity;
import lombok.Data;

import java.util.List;

/**
 * IoT 设备拓扑关系获取 Response DTO
 * <p>
 * 用于 {@link IotDeviceMessageMethodEnum#TOPO_GET} 响应
 *
 * @author YFPark
 * @see <a href="https://help.aliyun.com/zh/marketplace/obtain-topological-relationship">阿里云 - 获取拓扑关系</a>
 */
@Data
public class IotDeviceTopoGetRespDTO {

    /**
     * 子设备列表
     */
    private List<IotDeviceIdentity> subDevices;

}
