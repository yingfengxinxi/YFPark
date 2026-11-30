/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.application;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.application.VisitorAppointmentDO;
import jakarta.validation.Valid;

/**
 * 访客预约记录 Service 接口
 */
public interface VisitorAppointmentService {

    /**
     * 创建访客预约记录
     */
    Long createVisitorAppointment(@Valid VisitorAppointmentSaveReqVO createReqVO);

    /**
     * 更新访客预约记录
     */
    void updateVisitorAppointment(@Valid VisitorAppointmentSaveReqVO updateReqVO);

    /**
     * 删除访客预约记录
     */
    void deleteVisitorAppointment(Long id);

    /**
     * 获得访客预约记录
     */
    VisitorAppointmentDO getVisitorAppointment(Long id);

    /**
     * 获得访客预约记录分页
     */
    PageResult<VisitorAppointmentDO> getVisitorAppointmentPage(VisitorAppointmentPageReqVO pageReqVO);
}
