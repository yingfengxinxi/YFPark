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

import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.json.JsonUtils;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.application.VisitorAppointmentDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.application.VisitorAppointmentMapper;
import com.fasterxml.jackson.databind.JsonNode;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.VISITOR_APPOINTMENT_NOT_EXISTS;

/**
 * 访客预约记录 Service 实现类
 */
@Service
@Validated
public class VisitorAppointmentServiceImpl implements VisitorAppointmentService {

    @Resource
    private VisitorAppointmentMapper visitorAppointmentMapper;

    @Override
    public Long createVisitorAppointment(VisitorAppointmentSaveReqVO createReqVO) {
        VisitorAppointmentDO appointment = BeanUtils.toBean(createReqVO, VisitorAppointmentDO.class);
        // 后台新增默认来源为后台，未指定状态时默认待审核
        if (appointment.getSource() == null) {
            appointment.setSource(0);
        }
        if (appointment.getStatus() == null) {
            appointment.setStatus(0);
        }
        // 车牌号字段为 JSON 类型，需转成 JSON 数组存储
        appointment.setNumberplate(wrapNumberplate(appointment.getNumberplate()));
        visitorAppointmentMapper.insert(appointment);
        return appointment.getId();
    }

    @Override
    public void updateVisitorAppointment(VisitorAppointmentSaveReqVO updateReqVO) {
        validateVisitorAppointmentExists(updateReqVO.getId());
        VisitorAppointmentDO updateObj = BeanUtils.toBean(updateReqVO, VisitorAppointmentDO.class);
        // 车牌号字段为 JSON 类型，需转成 JSON 数组存储
        updateObj.setNumberplate(wrapNumberplate(updateObj.getNumberplate()));
        visitorAppointmentMapper.updateById(updateObj);
    }

    @Override
    public void deleteVisitorAppointment(Long id) {
        validateVisitorAppointmentExists(id);
        // 逻辑删除，deleted 字段由 MyBatis-Plus 自动维护
        visitorAppointmentMapper.deleteById(id);
    }

    @Override
    public VisitorAppointmentDO getVisitorAppointment(Long id) {
        VisitorAppointmentDO appointment = visitorAppointmentMapper.selectById(id);
        if (appointment != null) {
            appointment.setNumberplate(unwrapNumberplate(appointment.getNumberplate()));
        }
        return appointment;
    }

    @Override
    public PageResult<VisitorAppointmentDO> getVisitorAppointmentPage(VisitorAppointmentPageReqVO pageReqVO) {
        PageResult<VisitorAppointmentDO> pageResult = visitorAppointmentMapper.selectPage(pageReqVO);
        // 列表回显时将 JSON 车牌转回纯文本
        pageResult.getList().forEach(item -> item.setNumberplate(unwrapNumberplate(item.getNumberplate())));
        return pageResult;
    }

    private void validateVisitorAppointmentExists(Long id) {
        if (id == null || visitorAppointmentMapper.selectById(id) == null) {
            throw exception(VISITOR_APPOINTMENT_NOT_EXISTS);
        }
    }

    /**
     * 纯文本车牌转 JSON 数组，兼容 QY 的 [{"carNumber":"鲁A12345"}] 格式
     */
    private String wrapNumberplate(String numberplate) {
        if (StrUtil.isBlank(numberplate)) {
            return null;
        }
        List<Map<String, String>> list = new ArrayList<>();
        for (String plate : numberplate.split("[,，]")) {
            if (StrUtil.isBlank(plate)) {
                continue;
            }
            Map<String, String> item = new HashMap<>();
            item.put("carNumber", plate.trim());
            list.add(item);
        }
        return list.isEmpty() ? null : JsonUtils.toJsonString(list);
    }

    /**
     * JSON 车牌转纯文本展示
     */
    private String unwrapNumberplate(String json) {
        if (StrUtil.isBlank(json)) {
            return null;
        }
        try {
            JsonNode node = JsonUtils.parseTree(json);
            if (!node.isArray()) {
                return json;
            }
            List<String> plates = new ArrayList<>();
            node.forEach(item -> {
                if (item.isTextual()) {
                    plates.add(item.asText());
                } else if (item.hasNonNull("carNumber")) {
                    plates.add(item.get("carNumber").asText());
                }
            });
            return String.join(",", plates);
        } catch (Exception e) {
            // 非 JSON 内容时原样返回，避免影响列表展示
            return json;
        }
    }
}
