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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildDO;
import jakarta.validation.Valid;

import java.util.List;

/**
 * 项目楼栋 Service 接口
 */
public interface BuildService {

    /**
     * 创建项目楼栋
     */
    Long createBuild(@Valid BuildSaveReqVO createReqVO);

    /**
     * 更新项目楼栋
     */
    void updateBuild(@Valid BuildSaveReqVO updateReqVO);

    /**
     * 删除项目楼栋（同时删除楼层与房间）
     */
    void deleteBuild(Long id);

    /**
     * 获得项目楼栋
     */
    BuildRespVO getBuild(Long id);

    /**
     * 获得项目楼栋分页
     */
    PageResult<BuildDO> getBuildPage(BuildPageReqVO pageReqVO);

    /**
     * 获得项目楼栋分页（含项目名称）
     */
    PageResult<BuildRespVO> getBuildVOPage(BuildPageReqVO pageReqVO);

    /**
     * 根据项目 id 集合批量获得楼栋
     */
    List<BuildDO> getBatchBuildList(String villageIds);
}
