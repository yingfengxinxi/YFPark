<template>
  <!-- 园区大屏主页面 -->
  <div class="screen-page">
    <img class="screen-bg" :src="screenBg" alt="园区实景" />
    <div class="bg-mask"></div>
    <!-- 氛围光、网格与扫光，增强科技感层次 -->
    <div class="ambient"></div>
    <div class="grid-layer"></div>
    <div class="scan-beam"></div>

    <ScreenHeader />

    <main class="screen-main">
      <!-- 左侧：园区概况 / 产业分布 / 园区功能 -->
      <aside class="column">
        <div class="h-lg"><ParkOverview /></div>
        <div class="h-lg"><IndustryDistribution /></div>
        <div class="h-sm"><ParkFunctions /></div>
      </aside>

      <!-- 中部：核心指标 / 实景导览 / 配套服务 -->
      <section class="center">
        <div class="kpi-row">
          <div v-for="(item, i) in kpiList" :key="item.label" class="kpi-card">
            <span class="kpi-index">{{ String(i + 1).padStart(2, '0') }}</span>
            <span class="kpi-label">{{ item.label }}</span>
            <div class="kpi-value">
              <CountUp class="num" :value="item.value" />
              <em>{{ item.unit }}</em>
            </div>
            <i class="kpi-line"></i>
          </div>
        </div>

        <div class="map-box">
          <ParkMap />
        </div>

        <ServiceFacilities />
      </section>

      <!-- 右侧：入驻企业 / 运营趋势 / 园区动态 -->
      <aside class="column">
        <div class="h-lg"><EnterpriseStats /></div>
        <div class="h-lg"><OperationTrend /></div>
        <div class="h-sm"><ParkNews /></div>
      </aside>
    </main>

    <ScreenFooter />
  </div>
</template>

<script setup>
import screenBg from '@/assets/images/pageBg.png'
import ScreenHeader from '@/components/ScreenHeader.vue'
import ScreenFooter from '@/components/ScreenFooter.vue'
import ParkMap from '@/components/ParkMap.vue'
import CountUp from '@/components/CountUp.vue'
import ParkOverview from '@/views/components/ParkOverview.vue'
import IndustryDistribution from '@/views/components/IndustryDistribution.vue'
import ParkFunctions from '@/views/components/ParkFunctions.vue'
import EnterpriseStats from '@/views/components/EnterpriseStats.vue'
import OperationTrend from '@/views/components/OperationTrend.vue'
import ServiceFacilities from '@/views/components/ServiceFacilities.vue'
import ParkNews from '@/views/components/ParkNews.vue'
import { kpiList } from '@/config/parkData'
</script>

<style scoped>
.screen-page {
  position: relative;
  width: 100%;
  height: 100%;
  overflow: hidden;
}

.screen-bg {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* 背景压暗，保证面板内容清晰 */
.bg-mask {
  position: absolute;
  inset: 0;
  background: radial-gradient(ellipse at 50% 54%, rgba(2, 12, 22, 0) 0%, rgba(2, 12, 22, 0.36) 56%, rgba(1, 8, 15, 0.82) 100%),
    linear-gradient(180deg, rgba(1, 8, 15, 0.82) 0%, rgba(1, 8, 15, 0.2) 24%, rgba(1, 8, 15, 0.15) 60%, rgba(1, 8, 15, 0.82) 100%);
}

/* 氛围光：多处冷光晕缓慢呼吸（分步刷新，降低整屏重绘频率） */
.ambient {
  position: absolute;
  inset: 0;
  z-index: 1;
  pointer-events: none;
  background: radial-gradient(680px 460px at 16% 20%, rgba(47, 143, 255, 0.16), transparent 70%),
    radial-gradient(760px 520px at 84% 26%, rgba(75, 225, 255, 0.1), transparent 72%),
    radial-gradient(900px 540px at 50% 104%, rgba(30, 140, 230, 0.14), transparent 72%);
  animation: ambientPulse 9s steps(24, end) infinite alternate;
}

/* 细网格缓慢漂移，中心区域渐隐：外扩一格由 transform 平移，避免整屏重绘 */
.grid-layer {
  position: absolute;
  inset: -80px;
  z-index: 1;
  pointer-events: none;
  background-image: linear-gradient(rgba(75, 225, 255, 0.045) 1px, transparent 1px),
    linear-gradient(90deg, rgba(75, 225, 255, 0.045) 1px, transparent 1px);
  background-size: 80px 80px;
  -webkit-mask-image: radial-gradient(ellipse 78% 68% at 50% 50%, #000 10%, transparent 80%);
  mask-image: radial-gradient(ellipse 78% 68% at 50% 50%, #000 10%, transparent 80%);
  will-change: transform;
  /* 分步位移：每步 1px，观感几乎不变但重绘次数大幅下降 */
  animation: gridMove 36s steps(80, end) infinite;
}

/* 全屏横向扫光：用 transform 平移画布宽度，避免逐帧布局 */
.scan-beam {
  position: absolute;
  top: 0;
  bottom: 0;
  left: 0;
  width: 200px;
  z-index: 2;
  pointer-events: none;
  background: linear-gradient(90deg, transparent, rgba(75, 225, 255, 0.05), rgba(140, 235, 255, 0.09), rgba(75, 225, 255, 0.05), transparent);
  will-change: transform;
  animation: beamMove 16s linear infinite;
  mix-blend-mode: screen;
}

.screen-main {
  position: absolute;
  top: 96px;
  right: 0;
  bottom: var(--footer-h);
  left: 0;
  z-index: 5;
  display: flex;
  gap: var(--gap);
  padding: 0 20px;
}

/* 模块逐级上浮入场，错峰更丝滑 */
.column > *,
.center > * {
  animation: moduleIn 0.9s cubic-bezier(0.22, 0.68, 0.3, 1) backwards;
}

.column > *:nth-child(1) {
  animation-delay: 0.1s;
}

.column > *:nth-child(2) {
  animation-delay: 0.2s;
}

.column > *:nth-child(3) {
  animation-delay: 0.3s;
}

.center > *:nth-child(1) {
  animation-delay: 0.15s;
}

.center > *:nth-child(2) {
  animation-delay: 0.25s;
}

.center > *:nth-child(3) {
  animation-delay: 0.35s;
}

.column {
  display: flex;
  flex-direction: column;
  flex-shrink: 0;
  gap: var(--gap);
  width: 24%;
}

/* 三块面板按比例分配列高，随屏幕高度自适应 */
.h-lg {
  flex: 1 1 0;
  min-height: 0;
}

.h-sm {
  flex: 0.932 1 0;
  min-height: 0;
}

.center {
  display: flex;
  flex: 1;
  flex-direction: column;
  gap: var(--gap);
  min-width: 0;
}

/* 核心指标 */
.kpi-row {
  display: grid;
  flex-shrink: 0;
  grid-template-columns: repeat(4, 1fr);
  gap: var(--gap);
  height: 108px;
}

.kpi-card {
  position: relative;
  display: flex;
  flex-direction: column;
  justify-content: center;
  gap: 7px;
  overflow: hidden;
  padding: 0 20px;
  border-radius: 12px;
  background: linear-gradient(135deg, rgba(150, 215, 255, 0.14), rgba(15, 60, 100, 0.32) 46%, rgba(4, 26, 46, 0.42));
  border: 1px solid rgba(140, 205, 245, 0.22);
  box-shadow: inset 0 1px 0 rgba(200, 240, 255, 0.2), 0 8px 22px rgba(0, 0, 0, 0.24);
  -webkit-backdrop-filter: blur(7px) saturate(150%);
  backdrop-filter: blur(7px) saturate(150%);
  transition: transform 0.35s cubic-bezier(0.22, 0.68, 0.3, 1), border-color 0.35s, box-shadow 0.35s;
}

.kpi-card:hover {
  transform: translateY(-4px);
  border-color: rgba(150, 225, 255, 0.55);
  box-shadow: inset 0 1px 0 rgba(210, 245, 255, 0.26), 0 14px 30px rgba(0, 0, 0, 0.36),
    0 0 24px rgba(75, 225, 255, 0.18);
}

/* 卡片右上角序号水印 */
.kpi-index {
  position: absolute;
  top: 8px;
  right: 12px;
  font-family: var(--font-number);
  font-size: calc(26px * var(--fs));
  line-height: 1;
  letter-spacing: 1px;
  color: rgba(120, 220, 255, 0.16);
}

/* 卡片底部渐变光线 */
.kpi-line {
  position: absolute;
  right: 0;
  bottom: 0;
  left: 0;
  height: 1px;
  background: linear-gradient(90deg, rgba(75, 225, 255, 0.85), rgba(75, 225, 255, 0.12) 60%, transparent);
}

.kpi-card::before {
  content: '';
  position: absolute;
  top: 16px;
  bottom: 16px;
  left: 7px;
  width: 3px;
  border-radius: 999px;
  background: linear-gradient(180deg, var(--cyan), rgba(75, 225, 255, 0.08));
  box-shadow: 0 0 12px rgba(75, 225, 255, 0.7);
}

.kpi-card::after {
  content: '';
  position: absolute;
  top: -46px;
  right: -30px;
  width: 100px;
  height: 100px;
  background: radial-gradient(circle, rgba(75, 225, 255, 0.18), transparent 70%);
  border-radius: 50%;
}

.kpi-label {
  font-size: calc(13px * var(--fs));
  letter-spacing: 1px;
  color: #9fc2da;
}

.kpi-value {
  display: flex;
  align-items: baseline;
  gap: 6px;
}

.kpi-value .num {
  font-size: calc(38px * var(--fs));
  line-height: 1;
  letter-spacing: 1px;
}

.kpi-value em {
  font-style: normal;
  font-size: calc(13px * var(--fs));
  color: #9fc2da;
}

.map-box {
  flex: 1;
  min-height: 0;
}
</style>
