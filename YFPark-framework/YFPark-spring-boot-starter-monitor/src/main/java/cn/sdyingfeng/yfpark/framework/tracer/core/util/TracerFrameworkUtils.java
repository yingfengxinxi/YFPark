/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.framework.tracer.core.util;

import io.opentelemetry.api.trace.Span;
import io.opentelemetry.api.trace.StatusCode;

import java.io.PrintWriter;
import java.io.StringWriter;

/**
 * 链路追踪 Util
 *
 * @author YFPark
 */
public class TracerFrameworkUtils {

    /**
     * 将异常记录到 Span 中，参考自 com.aliyuncs.utils.TraceUtils
     *
     * @param throwable 异常
     * @param span Span
     */
    public static void onError(Throwable throwable, Span span) {
        // 忽略无效 Span
        if (span == null || !span.getSpanContext().isValid()) {
            return;
        }
        // 标记异常状态
        if (throwable == null) {
            span.setStatus(StatusCode.ERROR);
            return;
        }

        // 记录异常事件
        span.recordException(throwable);
        String message = throwable.getCause() != null ? throwable.getCause().getMessage() : throwable.getMessage();
        span.setStatus(StatusCode.ERROR, message == null ? "" : message);
        // 记录异常堆栈
        StringWriter sw = new StringWriter();
        throwable.printStackTrace(new PrintWriter(sw));
        span.setAttribute("error.stack", sw.toString());
    }

}
