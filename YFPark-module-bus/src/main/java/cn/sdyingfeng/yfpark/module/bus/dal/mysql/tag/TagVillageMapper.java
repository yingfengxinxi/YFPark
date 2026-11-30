/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.tag;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillagePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.tag.TagVillageDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目标签 Mapper
 */
@Mapper
public interface TagVillageMapper extends BaseMapperX<TagVillageDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<TagVillageDO> selectPage(TagVillagePageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<TagVillageDO>()
                .eqIfPresent(TagVillageDO::getOrgId, reqVO.getOrgId())
                .likeIfPresent(TagVillageDO::getName, reqVO.getName())
                .eqIfPresent(TagVillageDO::getDescVillage, reqVO.getDescVillage())
                .eqIfPresent(TagVillageDO::getColor, reqVO.getColor())
                .eqIfPresent(TagVillageDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(TagVillageDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(TagVillageDO::getCreateTime));
    }

}
