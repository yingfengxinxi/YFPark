/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.workorder;

import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderLogDO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * 报事报修工单日志 Mapper
 *
 * 注意：类名加 Bus 前缀，避免与其他模块 bean 名冲突
 */
@Mapper
public interface BusWorkOrderLogMapper extends BaseMapperX<WorkOrderLogDO> {

    /**
     * 查询工单流转日志（按时间正序）
     */
    default List<WorkOrderLogDO> selectListByWorkOrderId(Long workOrderId) {
        return selectList(new LambdaQueryWrapperX<WorkOrderLogDO>()
                .eq(WorkOrderLogDO::getWorkOrderId, workOrderId)
                .orderByAsc(WorkOrderLogDO::getId));
    }
}
