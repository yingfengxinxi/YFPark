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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.*;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.countNum.CountDataVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.countNum.ProjectOverviewVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildTreeRespVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import com.alibaba.fastjson.JSONObject;
import jakarta.validation.Valid;

import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 社区 Service 接口
 */
public interface VillageService {

    /**
     * 创建社区
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Long createVillage(@Valid VillageSaveReqVO createReqVO) throws Exception;

    /**
     * 更新社区
     *
     * @param updateReqVO 更新信息
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void updateVillage(@Valid VillageSaveReqVO updateReqVO) throws Exception;

    /**
     * 删除社区
     *
     * @param id 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void deleteVillage(Long id);

    /**
     * 获得社区
     *
     * @param id 编号
     * @return 社区
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    VillageDO getVillage(Long id);

    /**
     *
     * @param id
     * @return
     */
    VillageDO getByIdVillage(Long id);

    /**
     * @param name
     * @return
     */
    public VillageDO getVillageName(String name);

    /**
     * 获得社区分页
     *
     * @param pageReqVO 分页查询
     * @return 社区分页
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    PageResult<VillageDO> getVillagePage(VillagePageReqVO pageReqVO);

    /**
     *
     * @return
     */
    List<VillageDO>getVisitorVillageList();

    /**
     * @param pageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    PageResult<VillageDO> page(VillagePageReqVO pageReqVO);

    /**
     * 保存创建社区
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    String saveVillage(@Valid VillageInsertReqVO createReqVO);

    /**
     * 获取项目和楼宇列表
     *
     * @param reqVO
     * @return cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrRespVO
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    BuildArrRespVO getVillageAndBuild(BuildArrReqVO reqVO);


    /**
     * 获取全部项目和楼宇列表，不接受查询条件 不分页
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<VillageDO> getAllVillageAndBuild();

    /**
     * 根据园区名称获取id
     *
     * @param parkName
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Long getParkNameId(String parkName);

    /**
     * 获取项目楼宇列表
     *
     * @param villageReqVO
     * @param code
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    BuildArrRespVO villageAndBuildList(VillageReqVO villageReqVO, int code);


    /**
     * 获取所有项目楼宇列表
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    BuildArrRespVO villageAndBuildAllList();

    /**
     * 获取楼宇树选择器数据（仅返回 id + name，高性能轻量接口）
     *
     * @return 园区-楼宇树结构
     * @author YFPark
     */
    List<BuildTreeRespVO> getBuildTree();

    /**
     * 获取园区列表统计
     *
     * @param villageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    CountDataVO projectManage(VillageReqVO villageReqVO);

    /**
     * 获取项目概况统计
     *
     * @param id
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    ProjectOverviewVO projectOverview(Long id);

    /**
     * 获取项目概况统计
     *
     * @param id
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    ProjectOverviewVO projectOverviewForV2(Long id);

    /**
     * @param ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Map<Long, String> selectVillageNameByIds(List<Long> ids);

    /**
     *
     * @param ids
     * @return
     */
    List<VillageReqVO> selectVillageByIdList(List<Long> ids);

    /**
     * 获取不隔离的项目名称
     *
     * @param ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Map<Long, String> selectNotIsolationVillageNameByIds(List<Long> ids);

    /**
     * @param names
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Map<String, Long> getVillageIdMapByName(List<String> names);

    /**
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<VillageDO> villageListNoQuarantine();

    /**
     * 获取我的项目楼宇列表
     *
     * @return cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrRespVO
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    BuildArrRespVO getMyVillageAndBuildListExDate(VillageReqVO villageReqVO);

    /**
     * 获取全部建筑树 园区类型->园区->建筑
     *
     * @return java.util.List<cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.AllVillageTypeVO>
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<AllVillageTypeVO> getAllBuildTree();

    /**
     * 根据园区名称集合查询园区ids
     *
     * @param villageNameSet 园区名称集合
     * @return java.util.Map<java.lang.String, java.lang.Long>
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Map<String, Long> getVillageIdsByNames(Set<String> villageNameSet);
}
