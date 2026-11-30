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
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillagePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillageSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.tag.TagVillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.tag.TagVillageMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.TAG_VILLAGE_NOT_EXISTS;

/**
 * 项目标签 Service 实现类
 */
@Service
@Validated
public class TagVillageServiceImpl implements TagVillageService {

    @Resource
    private TagVillageMapper tagVillageMapper;

    /**
     * 
     * @param createReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public Long createTagVillage(TagVillageSaveReqVO createReqVO) {
        // 插入
        TagVillageDO tagVillage = BeanUtils.toBean(createReqVO, TagVillageDO.class);
        tagVillageMapper.insert(tagVillage);
        // 返回
        return tagVillage.getId();
    }

    /**
     * 
     * @param updateReqVO 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void updateTagVillage(TagVillageSaveReqVO updateReqVO) {
        // 校验存在
        validateTagVillageExists(updateReqVO.getId());
        // 更新
        TagVillageDO updateObj = BeanUtils.toBean(updateReqVO, TagVillageDO.class);
        tagVillageMapper.updateById(updateObj);
    }

    /**
     * 
     * @param id 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void deleteTagVillage(Long id) {
        // 校验存在
        validateTagVillageExists(id);
        // 删除
        tagVillageMapper.deleteById(id);
    }

    /**
     * 
     * @param id 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    private void validateTagVillageExists(Long id) {
        if (tagVillageMapper.selectById(id) == null) {
            throw exception(TAG_VILLAGE_NOT_EXISTS);
        }
    }

    /**
     * 
     * @param id 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public TagVillageDO getTagVillage(Long id) {
        return tagVillageMapper.selectById(id);
    }

    /**
     * 
     * @param pageReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<TagVillageDO> getTagVillagePage(TagVillagePageReqVO pageReqVO) {
        return tagVillageMapper.selectPage(pageReqVO);
    }

}
