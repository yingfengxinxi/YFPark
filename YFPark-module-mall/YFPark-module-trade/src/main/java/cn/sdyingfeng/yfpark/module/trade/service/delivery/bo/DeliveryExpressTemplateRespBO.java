/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.trade.service.delivery.bo;

import cn.sdyingfeng.yfpark.module.trade.enums.delivery.DeliveryExpressChargeModeEnum;
import lombok.Data;

/**
 * 运费模板配置 Resp BO
 *
 * @author YFPark
 */
@Data
public class DeliveryExpressTemplateRespBO {

    /**
     * 配送计费方式
     *
     * 枚举 {@link DeliveryExpressChargeModeEnum}
     */
    private Integer chargeMode;

    /**
     * 运费模板快递运费设置
     */
    private Charge charge;

    /**
     * 运费模板包邮设置
     */
    private Free free;

    /**
     * 快递运费模板费用配置 BO
     *
     * @author YFPark
     */
    @Data
    public static class Charge {

        /**
         * 首件数量(件数,重量，或体积)
         */
        private Double startCount;
        /**
         * 起步价，单位：分
         */
        private Integer startPrice;
        /**
         * 续件数量(件, 重量，或体积)
         */
        private Double extraCount;
        /**
         * 额外价，单位：分
         */
        private Integer extraPrice;
    }

    /**
     * 快递运费模板包邮配置 BO
     *
     * @author YFPark
     */
    @Data
    public static class Free {

        /**
         * 包邮金额，单位：分
         *
         * 订单总金额 >= 包邮金额时，才免运费
         */
        private Integer freePrice;

        /**
         * 包邮件数
         *
         * 订单总件数 >= 包邮件数时，才免运费
         */
        private Integer freeCount;
    }

}
