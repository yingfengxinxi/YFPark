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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.LayerDO;
import jakarta.validation.Valid;

import java.util.List;
import java.util.Map;

/**
 * 项目楼层 Service 接口
 */
public interface LayerService {

    /**
     * 创建项目楼层
     */
    Long createLayer(@Valid LayerSaveReqVO createReqVO);

    /**
     * 更新项目楼层
     */
    void updateLayer(@Valid LayerSaveReqVO updateReqVO);

    /**
     * 删除项目楼层（同时删除楼层下房间）
     */
    void deleteLayer(Long id);

    /**
     * 获得项目楼层
     */
    LayerDO getLayer(Long id);

    /**
     * 获得项目楼层分页
     */
    PageResult<LayerDO> getLayerPage(LayerPageReqVO pageReqVO);

    /**
     * 获得项目楼层列表（含房间统计）
     */
    List<LayerRespVO> getLayerList(LayerPageReqVO pageReqVO);

    /**
     * 获得项目楼层列表（不做数据隔离）
     */
    List<LayerRespVO> getLayerListWithoutLogin(LayerPageReqVO pageReqVO);

    /**
     * 根据楼层 id 集合查询楼层名称映射
     */
    Map<Long, String> getLayerNameMapByIds(List<Long> ids);
}
