/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.framework.utils;


import cn.hutool.core.util.IdUtil;

import java.util.*;


public class UniqueIdGenerator {
    private static final String ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    private static final Random RANDOM = new Random();
    private static final int ID_LENGTH = 9;
    private static final int MAX_ITERATIONS = 1000;


    public static String generateUniqueId() {
        Set<String> usedIds = new HashSet<>();
        int iterations = 0;

        while (true) {
            StringBuilder idBuilder = new StringBuilder(ID_LENGTH);
            for (int i = 0; i < ID_LENGTH; i++) {
                if (RANDOM.nextBoolean()) {
                    // 随机选择数字
                    idBuilder.append(RANDOM.nextInt(10));
                } else {
                    // 随机选择大写字母
                    idBuilder.append(ALPHABET.charAt(RANDOM.nextInt(ALPHABET.length())));
                }
            }

            String id = idBuilder.toString();
            if (!usedIds.contains(id)) {
                usedIds.add(id);
                return id;
            }

            iterations++;
            if (iterations >= MAX_ITERATIONS) {
                throw new RuntimeException("Unable to generate unique ID after " + MAX_ITERATIONS + " attempts");
            }
        }
    }

    /**
     * @return
     */
    public static String generateOrderNumber() {
        return generateUniqueId() + "-" + IdUtil.getSnowflake().nextIdStr();
    }

    /**
     * 生成19位编号 1961365474326327296
     *
     * @return
     */
    public static String generateUUID19() {
        return IdUtil.getSnowflake().nextIdStr();
    }


    /**
     * 生成32位编号
     *
     * @return
     */
    public static String generateUUID32() {
        return UUID.randomUUID().toString().replace("-", "");
    }

}
