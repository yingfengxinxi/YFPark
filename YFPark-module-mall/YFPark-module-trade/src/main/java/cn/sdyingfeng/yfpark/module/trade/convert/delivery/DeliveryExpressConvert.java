/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.trade.convert.delivery;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.delivery.vo.express.*;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.delivery.vo.express.DeliveryExpressCreateReqVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.delivery.vo.express.DeliveryExpressExcelVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.delivery.vo.express.DeliveryExpressRespVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.delivery.vo.express.DeliveryExpressUpdateReqVO;
import cn.sdyingfeng.yfpark.module.trade.controller.app.delivery.vo.express.AppDeliveryExpressRespVO;
import cn.sdyingfeng.yfpark.module.trade.dal.dataobject.delivery.DeliveryExpressDO;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

import java.util.List;

@Mapper
public interface DeliveryExpressConvert {

    DeliveryExpressConvert INSTANCE = Mappers.getMapper(DeliveryExpressConvert.class);

    DeliveryExpressDO convert(DeliveryExpressCreateReqVO bean);

    DeliveryExpressDO convert(DeliveryExpressUpdateReqVO bean);

    DeliveryExpressRespVO convert(DeliveryExpressDO bean);

    List<DeliveryExpressRespVO> convertList(List<DeliveryExpressDO> list);

    PageResult<DeliveryExpressRespVO> convertPage(PageResult<DeliveryExpressDO> page);

    List<DeliveryExpressExcelVO> convertList02(List<DeliveryExpressDO> list);

    List<DeliveryExpressSimpleRespVO> convertList1(List<DeliveryExpressDO> list);

    List<AppDeliveryExpressRespVO> convertList03(List<DeliveryExpressDO> list);

}
