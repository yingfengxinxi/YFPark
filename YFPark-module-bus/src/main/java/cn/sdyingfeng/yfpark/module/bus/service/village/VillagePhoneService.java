/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.village;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhoneSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillagePhoneDO;
import jakarta.validation.Valid;

/**
 * 项目电话 Service 接口
 */
public interface VillagePhoneService {

    /**
     * 创建项目电话
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Long createVillagePhone(@Valid VillagePhoneSaveReqVO createReqVO);

    /**
     * 更新项目电话
     *
     * @param updateReqVO 更新信息
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void updateVillagePhone(@Valid VillagePhoneSaveReqVO updateReqVO);

    /**
     * 删除项目电话
     *
     * @param id 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void deleteVillagePhone(Long id);

    /**
     * 获得项目电话
     *
     * @param id 编号
     * @return 项目电话
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    VillagePhoneDO getVillagePhone(Long id);

    /**
     * 获得项目电话分页
     *
     * @param pageReqVO 分页查询
     * @return 项目电话分页
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    PageResult<VillagePhoneDO> getVillagePhonePage(VillagePhonePageReqVO pageReqVO);

}
