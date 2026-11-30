/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.contract;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract.ContractDO;
import cn.sdyingfeng.yfpark.module.bus.enums.contract.ContractStatusEnum;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import org.apache.ibatis.annotations.Mapper;

import java.time.LocalDate;
import java.util.Collection;

/**
 * 园区合同 Mapper
 * 注意：类名不能为 ContractMapper，避免与 CRM 模块的 contractMapper Bean 名称冲突
 */
@Mapper
public interface BusContractMapper extends BaseMapperX<ContractDO> {

    default PageResult<ContractDO> selectPage(ContractPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<ContractDO>()
                .likeIfPresent(ContractDO::getContractNo, reqVO.getContractNo())
                .likeIfPresent(ContractDO::getContractName, reqVO.getContractName())
                .eqIfPresent(ContractDO::getContractType, reqVO.getContractType())
                .eqIfPresent(ContractDO::getStatus, reqVO.getStatus())
                .eqIfPresent(ContractDO::getCustomerId, reqVO.getCustomerId())
                .betweenIfPresent(ContractDO::getSignDate, reqVO.getSignDate())
                .orderByDesc(ContractDO::getId));
    }

    /**
     * 将已过结束日期但仍为生效状态的合同批量置为已到期（查询时触发，替代定时任务）
     */
    default int updateExpired(LocalDate today) {
        return update(null, new LambdaUpdateWrapper<ContractDO>()
                .eq(ContractDO::getStatus, ContractStatusEnum.EFFECTIVE.getStatus())
                .lt(ContractDO::getEndDate, today)
                .set(ContractDO::getStatus, ContractStatusEnum.EXPIRED.getStatus()));
    }

    /**
     * 统计房间下指定状态的合同数量，excludeId 用于排除自身
     */
    default Long selectCountByRoomIdAndStatusIn(Long roomId, Collection<String> statuses, Long excludeId) {
        return selectCount(new LambdaQueryWrapperX<ContractDO>()
                .eq(ContractDO::getRoomId, roomId)
                .in(ContractDO::getStatus, statuses)
                .neIfPresent(ContractDO::getId, excludeId));
    }

}
