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
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.contract.BusContractMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.RoomMapper;
import cn.sdyingfeng.yfpark.module.bus.enums.contract.ContractStatusEnum;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.util.Arrays;

import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.ROOM_HAS_CONTRACT;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.ROOM_NOT_EXISTS;
import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;

/**
 * 项目房间 Service 实现类
 */
@Service
@Validated
public class RoomServiceImpl implements RoomService {

    @Resource
    private RoomMapper roomMapper;

    @Resource
    private BusContractMapper busContractMapper;

    @Override
    public Long createRoom(RoomSaveReqVO createReqVO) {
        RoomDO room = BeanUtils.toBean(createReqVO, RoomDO.class);
        roomMapper.insert(room);
        return room.getId();
    }

    @Override
    public void updateRoom(RoomSaveReqVO updateReqVO) {
        validateRoomExists(updateReqVO.getId());
        RoomDO updateObj = BeanUtils.toBean(updateReqVO, RoomDO.class);
        roomMapper.updateById(updateObj);
    }

    @Override
    public void deleteRoom(Long id) {
        validateRoomExists(id);
        // 房间存在审核中或已生效的合同时禁止删除
        Long contractCount = busContractMapper.selectCountByRoomIdAndStatusIn(id, Arrays.asList(
                ContractStatusEnum.AUDITING.getStatus(), ContractStatusEnum.EFFECTIVE.getStatus()), null);
        if (contractCount != null && contractCount > 0) {
            throw exception(ROOM_HAS_CONTRACT);
        }
        roomMapper.deleteById(id);
    }

    @Override
    public RoomDO getRoom(Long id) {
        return roomMapper.selectById(id);
    }

    @Override
    public PageResult<RoomDO> getRoomPage(RoomPageReqVO pageReqVO) {
        return roomMapper.selectPage(pageReqVO);
    }

    private void validateRoomExists(Long id) {
        if (roomMapper.selectById(id) == null) {
            throw exception(ROOM_NOT_EXISTS);
        }
    }
}
