/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.trade.controller.admin.aftersale.vo;

import cn.sdyingfeng.yfpark.module.trade.controller.admin.aftersale.vo.log.AfterSaleLogRespVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.base.member.user.MemberUserRespVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.base.product.property.ProductPropertyValueDetailRespVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.order.vo.TradeOrderBaseVO;
import cn.sdyingfeng.yfpark.module.trade.controller.admin.order.vo.TradeOrderItemBaseVO;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.List;

@Schema(description = "管理后台 - 售后订单的详情 Response VO")
@Data
public class AfterSaleDetailRespVO extends AfterSaleBaseVO {

    @Schema(description = "售后编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "1024")
    private Long id;



    /**
     * 订单基本信息
     */
    private TradeOrderBaseVO order;
    /**
     * 订单项列表
     */
    private OrderItem orderItem;

    /**
     * 用户信息
     */
    private MemberUserRespVO user;

    /**
     * 售后日志
     */
    private List<AfterSaleLogRespVO> logs;

    @Schema(description = "管理后台 - 交易订单的详情的订单项目")
    @Data
    public static class OrderItem extends TradeOrderItemBaseVO {

        /**
         * 属性数组
         */
        private List<ProductPropertyValueDetailRespVO> properties;

    }

}
