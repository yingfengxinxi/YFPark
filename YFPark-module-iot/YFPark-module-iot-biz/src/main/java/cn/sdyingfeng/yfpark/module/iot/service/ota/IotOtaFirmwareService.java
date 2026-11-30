/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.service.ota;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.iot.controller.admin.ota.vo.firmware.IotOtaFirmwareCreateReqVO;
import cn.sdyingfeng.yfpark.module.iot.controller.admin.ota.vo.firmware.IotOtaFirmwarePageReqVO;
import cn.sdyingfeng.yfpark.module.iot.controller.admin.ota.vo.firmware.IotOtaFirmwareUpdateReqVO;
import cn.sdyingfeng.yfpark.module.iot.dal.dataobject.ota.IotOtaFirmwareDO;
import jakarta.validation.Valid;

import java.util.Collection;
import java.util.List;
import java.util.Map;

import static cn.sdyingfeng.yfpark.framework.common.util.collection.CollectionUtils.convertMap;

/**
 * OTA 固件管理 Service 接口
 *
 * @author YFPark
 */
public interface IotOtaFirmwareService {

    /**
     * 创建 OTA 固件
     *
     * @param saveReqVO 固件信息
     * @return 固件编号
     */
    Long createOtaFirmware(@Valid IotOtaFirmwareCreateReqVO saveReqVO);

    /**
     * 更新 OTA 固件信息
     *
     * @param updateReqVO 固件信息
     */
    void updateOtaFirmware(@Valid IotOtaFirmwareUpdateReqVO updateReqVO);

    /**
     * 获取 OTA 固件信息
     *
     * @param id 固件编号
     * @return 固件信息
     */
    IotOtaFirmwareDO getOtaFirmware(Long id);

    /**
     * 根据产品、版本号，获取 OTA 固件信息
     *
     * @param productId 产品编号
     * @param version 版本号
     * @return OTA 固件信息
     */
    IotOtaFirmwareDO getOtaFirmwareByProductIdAndVersion(Long productId, String version);

    /**
     * 获取 OTA 固件信息列表
     *
     * @param ids 固件编号集合
     * @return 固件信息列表
     */
    List<IotOtaFirmwareDO> getOtaFirmwareList(Collection<Long> ids);

    /**
     * 获取 OTA 固件信息 Map
     *
     * @param ids 固件编号集合
     * @return 固件信息 Map
     */
    default Map<Long, IotOtaFirmwareDO> getOtaFirmwareMap(Collection<Long> ids) {
        return convertMap(getOtaFirmwareList(ids), IotOtaFirmwareDO::getId);
    }

    /**
     * 分页查询 OTA 固件信息
     *
     * @param pageReqVO 分页查询条件
     * @return 分页结果
     */
    PageResult<IotOtaFirmwareDO> getOtaFirmwarePage(@Valid IotOtaFirmwarePageReqVO pageReqVO);

    /**
     * 验证 OTA 固件是否存在
     *
     * @param id  固件编号
     * @return 固件信息
     */
    IotOtaFirmwareDO validateFirmwareExists(Long id);

}
