/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.village;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.LayerDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目楼层 Mapper
 */
@Mapper
public interface LayerMapper extends BaseMapperX<LayerDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<LayerDO> selectPage(LayerPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<LayerDO>()
                .eqIfPresent(LayerDO::getLayerNumber, reqVO.getLayerNumber())
                .likeIfPresent(LayerDO::getLayerName, reqVO.getLayerName())
                .eqIfPresent(LayerDO::getUnitId, reqVO.getUnitId())
                .eqIfPresent(LayerDO::getBuildId, reqVO.getBuildId())
                .eqIfPresent(LayerDO::getZoneId, reqVO.getZoneId())
                .eqIfPresent(LayerDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(LayerDO::getSort, reqVO.getSort())
                .eqIfPresent(LayerDO::getStatus, reqVO.getStatus())
                .eqIfPresent(LayerDO::getThreeDimensionalFile, reqVO.getThreeDimensionalFile())
                .eqIfPresent(LayerDO::getThreeDimensionalId, reqVO.getThreeDimensionalId())
                .betweenIfPresent(LayerDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(LayerDO::getSort));
    }

}
