/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.tag;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillagePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillageSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.tag.TagVillageDO;
import jakarta.validation.Valid;

/**
 * 项目标签 Service 接口
 */
public interface TagVillageService {

    /**
     * 创建项目标签
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Long createTagVillage(@Valid TagVillageSaveReqVO createReqVO);

    /**
     * 更新项目标签
     *
     * @param updateReqVO 更新信息
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void updateTagVillage(@Valid TagVillageSaveReqVO updateReqVO);

    /**
     * 删除项目标签
     *
     * @param id 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void deleteTagVillage(Long id);

    /**
     * 获得项目标签
     *
     * @param id 编号
     * @return 项目标签
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    TagVillageDO getTagVillage(Long id);

    /**
     * 获得项目标签分页
     *
     * @param pageReqVO 分页查询
     * @return 项目标签分页
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    PageResult<TagVillageDO> getTagVillagePage(TagVillagePageReqVO pageReqVO);

}
