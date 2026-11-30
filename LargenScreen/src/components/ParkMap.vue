<template>
  <!-- 中央园区实景导览：楼栋光点 + 悬浮信息 -->
  <div class="park-map">
    <div class="map-title"><span></span>园区实景导览</div>
    <div class="compass">
      <b>N</b>
      <i></i>
    </div>

    <!-- 雷达扫掠 + 扫描线，增强实景导览科技感 -->
    <div class="radar"></div>
    <div class="map-scan"></div>
    <div class="map-vignette"></div>

    <div
      v-for="item in buildings"
      :key="item.name"
      class="hotspot"
      :style="{ left: item.left, top: item.top }"
    >
      <span class="ring"></span>
      <span class="dot"></span>
      <span class="label">{{ item.name }}</span>
      <div class="tip">
        <h4>{{ item.name }}</h4>
        <p>{{ item.desc }}</p>
        <p>建筑面积：{{ item.area }}</p>
        <p>入驻率：<b>{{ item.occupancy }}%</b></p>
      </div>
    </div>

    <p class="map-hint">悬停楼栋光点查看载体信息</p>
  </div>
</template>

<script setup>
import { buildings } from '@/config/parkData'
</script>

<style scoped>
.park-map {
  position: relative;
  width: 100%;
  height: 100%;
  overflow: hidden;
  border: 1px solid rgba(140, 205, 245, 0.2);
  border-radius: 14px;
  background-image: linear-gradient(rgba(75, 225, 255, 0.045) 1px, transparent 1px),
    linear-gradient(90deg, rgba(75, 225, 255, 0.045) 1px, transparent 1px);
  background-size: 44px 44px;
  box-shadow: inset 0 0 70px rgba(6, 46, 82, 0.5), 0 14px 34px rgba(0, 0, 0, 0.32);
}

/* 雷达扫掠：以中心为原点缓慢旋转 */
.radar {
  position: absolute;
  inset: -20%;
  z-index: 1;
  pointer-events: none;
  background: conic-gradient(from 0deg, rgba(75, 225, 255, 0.22), rgba(75, 225, 255, 0.05) 46deg, transparent 72deg, transparent 360deg);
  -webkit-mask-image: radial-gradient(circle at 50% 50%, #000 6%, transparent 62%);
  mask-image: radial-gradient(circle at 50% 50%, #000 6%, transparent 62%);
  animation: radarSpin 9s linear infinite;
}

/* 横向扫描光带自上而下移动 */
.map-scan {
  position: absolute;
  top: -140px;
  right: 0;
  left: 0;
  z-index: 1;
  height: 140px;
  pointer-events: none;
  background: linear-gradient(180deg, transparent, rgba(75, 225, 255, 0.12), transparent);
  animation: mapScan 7s linear infinite;
}

/* 四周暗角，突出中心实景 */
.map-vignette {
  position: absolute;
  inset: 0;
  z-index: 2;
  pointer-events: none;
  background: radial-gradient(circle at 50% 50%, transparent 44%, rgba(1, 10, 18, 0.48) 100%);
}

.map-title {
  position: absolute;
  top: 20px;
  left: 26px;
  z-index: 3;
  display: flex;
  align-items: center;
  gap: 9px;
  font-family: var(--font-title);
  font-size: calc(19px * var(--fs));
  letter-spacing: 2px;
  color: #e2f6ff;
  text-shadow: 0 0 12px rgba(75, 225, 255, 0.6);
}

.map-title span {
  width: 4px;
  height: 16px;
  border-radius: 2px;
  background: var(--cyan);
  box-shadow: 0 0 10px var(--cyan);
}

.compass {
  position: absolute;
  top: 18px;
  right: 24px;
  z-index: 3;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 4px;
  width: 40px;
  height: 40px;
  border: 1px solid rgba(75, 225, 255, 0.45);
  border-radius: 50%;
  background: rgba(3, 24, 42, 0.45);
  color: #a9e9ff;
}

.compass b {
  font-size: calc(13px * var(--fs));
  line-height: 1;
}

.compass i {
  width: 0;
  height: 0;
  border-right: 4px solid transparent;
  border-bottom: 7px solid var(--cyan);
  border-left: 4px solid transparent;
}

/* 楼栋光点 */
.hotspot {
  position: absolute;
  z-index: 4;
  width: 0;
  height: 0;
}

.hotspot .dot {
  position: absolute;
  top: -4px;
  left: -4px;
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #ffffff;
  box-shadow: 0 0 10px #4be1ff, 0 0 20px rgba(75, 225, 255, 0.8);
}

.hotspot .ring {
  position: absolute;
  top: -14px;
  left: -14px;
  width: 28px;
  height: 28px;
  border: 1px solid rgba(75, 225, 255, 0.85);
  border-radius: 50%;
  animation: ripple 2.6s ease-out infinite;
}

.hotspot .label {
  position: absolute;
  top: -13px;
  left: 14px;
  white-space: nowrap;
  padding: 4px 12px;
  font-size: calc(12px * var(--fs));
  color: #d8f4ff;
  background: rgba(4, 30, 52, 0.6);
  border: 1px solid rgba(75, 225, 255, 0.42);
  border-radius: 999px;
  -webkit-backdrop-filter: blur(8px);
  backdrop-filter: blur(8px);
  transition: all 0.3s cubic-bezier(0.22, 0.68, 0.3, 1);
}

.hotspot:hover .label {
  color: #fff;
  background: rgba(22, 108, 168, 0.82);
  box-shadow: 0 0 16px rgba(75, 225, 255, 0.5);
  transform: translateY(-2px);
}

/* 楼栋信息卡片 */
.tip {
  position: absolute;
  bottom: 24px;
  left: -96px;
  width: 212px;
  padding: 12px 14px;
  opacity: 0;
  visibility: hidden;
  transform: translateY(8px) scale(0.97);
  transition: all 0.3s cubic-bezier(0.22, 0.68, 0.3, 1);
  background: linear-gradient(180deg, rgba(20, 70, 108, 0.7), rgba(3, 22, 40, 0.78));
  border: 1px solid rgba(140, 220, 255, 0.4);
  border-radius: 14px;
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.45), inset 0 1px 0 rgba(200, 240, 255, 0.2);
  -webkit-backdrop-filter: blur(8px) saturate(150%);
  backdrop-filter: blur(8px) saturate(150%);
  pointer-events: none;
}

.tip h4 {
  margin-bottom: 7px;
  font-family: var(--font-title);
  font-size: calc(15px * var(--fs));
  font-weight: normal;
  letter-spacing: 1px;
  color: var(--cyan);
}

.tip p {
  font-size: calc(12px * var(--fs));
  line-height: 1.7;
  color: #9fc2da;
}

.tip b {
  color: #6ff0c8;
}

.hotspot:hover .tip {
  opacity: 1;
  visibility: visible;
  transform: translateY(0) scale(1);
}

.map-hint {
  position: absolute;
  bottom: 16px;
  left: 50%;
  z-index: 3;
  padding: 5px 16px;
  font-size: calc(12px * var(--fs));
  letter-spacing: 1px;
  color: rgba(180, 220, 245, 0.72);
  background: rgba(3, 22, 40, 0.5);
  border: 1px solid rgba(70, 170, 235, 0.2);
  border-radius: 20px;
  transform: translateX(-50%);
}
</style>
