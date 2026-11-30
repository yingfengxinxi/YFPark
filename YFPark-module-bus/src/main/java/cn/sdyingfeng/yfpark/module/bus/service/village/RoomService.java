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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import jakarta.validation.Valid;

/**
 * 项目房间 Service 接口
 */
public interface RoomService {

    /**
     * 创建项目房间
     */
    Long createRoom(@Valid RoomSaveReqVO createReqVO);

    /**
     * 更新项目房间
     */
    void updateRoom(@Valid RoomSaveReqVO updateReqVO);

    /**
     * 删除项目房间
     */
    void deleteRoom(Long id);

    /**
     * 获得项目房间
     */
    RoomDO getRoom(Long id);

    /**
     * 获得项目房间分页
     */
    PageResult<RoomDO> getRoomPage(RoomPageReqVO pageReqVO);
}
