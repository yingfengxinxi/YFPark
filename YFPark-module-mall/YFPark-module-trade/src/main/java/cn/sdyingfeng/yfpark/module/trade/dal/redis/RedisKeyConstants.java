/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.trade.dal.redis;

/**
 * 交易 Redis Key 枚举类
 *
 * @author YFPark
 */
public interface RedisKeyConstants {

    /**
     * 交易序号的缓存
     *
     * KEY 格式：trade_no:{prefix}
     * VALUE 数据格式：编号自增
     */
    String TRADE_NO = "trade_no:";

    /**
     * 交易序号的缓存
     *
     * KEY 格式：express_track:{code-logisticsNo-receiverMobile}
     * VALUE 数据格式 String, 物流信息集合
     */
    String EXPRESS_TRACK = "express_track";

}
