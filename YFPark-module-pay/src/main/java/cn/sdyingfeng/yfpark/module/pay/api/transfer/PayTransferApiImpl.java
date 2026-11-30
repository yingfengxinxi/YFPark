/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.pay.api.transfer;

import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.pay.framework.pay.core.client.impl.weixin.WxPayClientConfig;
import cn.sdyingfeng.yfpark.module.pay.api.transfer.dto.PayTransferCreateReqDTO;
import cn.sdyingfeng.yfpark.module.pay.api.transfer.dto.PayTransferCreateRespDTO;
import cn.sdyingfeng.yfpark.module.pay.api.transfer.dto.PayTransferRespDTO;
import cn.sdyingfeng.yfpark.module.pay.dal.dataobject.channel.PayChannelDO;
import cn.sdyingfeng.yfpark.module.pay.dal.dataobject.transfer.PayTransferDO;
import cn.sdyingfeng.yfpark.module.pay.service.channel.PayChannelService;
import cn.sdyingfeng.yfpark.module.pay.service.transfer.PayTransferService;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

/**
 * 转账单 API 实现类
 *
 * @author YFPark
 */
@Service
@Validated
public class PayTransferApiImpl implements PayTransferApi {

    @Resource
    private PayTransferService payTransferService;
    @Resource
    private PayChannelService payChannelService;

    @Override
    public PayTransferCreateRespDTO createTransfer(PayTransferCreateReqDTO reqDTO) {
        return payTransferService.createTransfer(reqDTO);
    }

    @Override
    public PayTransferRespDTO getTransfer(Long id) {
        PayTransferDO transfer = payTransferService.getTransfer(id);
        if (transfer == null) {
            return null;
        }
        PayChannelDO channel = payChannelService.getChannel(transfer.getChannelId());
        String mchId = null;
        if (channel != null && channel.getConfig() instanceof WxPayClientConfig) {
            mchId = ((WxPayClientConfig) channel.getConfig()).getMchId();
        }
        return BeanUtils.toBean(transfer, PayTransferRespDTO.class).setChannelMchId(mchId);
    }

}
