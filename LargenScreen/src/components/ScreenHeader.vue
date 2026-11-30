<template>
  <!-- 顶部标题栏：时间天气 + 园区名称 + 功能按钮 -->
  <header class="screen-header">
    <div class="header-left">
      <div class="time-box">
        <span class="clock num">{{ time }}</span>
        <span class="date">{{ dateText }} {{ weekText }}</span>
      </div>
      <div class="weather">
        <svg viewBox="0 0 24 24" class="weather-icon">
          <circle cx="12" cy="12" r="5" fill="none" stroke="currentColor" stroke-width="1.6" />
          <path
            d="M12 2v2.5M12 19.5V22M2 12h2.5M19.5 12H22M4.9 4.9l1.8 1.8M17.3 17.3l1.8 1.8M19.1 4.9l-1.8 1.8M6.7 17.3l-1.8 1.8"
            stroke="currentColor"
            stroke-width="1.6"
            stroke-linecap="round"
          />
        </svg>
        <div class="weather-text">
          <span>晴 18℃</span>
          <em>空气质量 优</em>
        </div>
      </div>
    </div>

    <div class="header-center">
      <h1>{{ parkBase.name }}</h1>
      <p>{{ parkBase.enName }}</p>
    </div>

    <div class="header-right">
      <div class="hotline">
        <span>招商热线</span>
        <b>{{ parkBase.phone }}</b>
      </div>
      <button class="screen-btn" type="button" @click="toggleFullscreen">
        <svg viewBox="0 0 24 24">
          <path
            d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5"
            fill="none"
            stroke="currentColor"
            stroke-width="1.8"
            stroke-linecap="round"
            stroke-linejoin="round"
          />
        </svg>
        <span>{{ isFullscreen ? '退出全屏' : '全屏展示' }}</span>
      </button>
    </div>
  </header>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, ref } from 'vue'
import { parkBase } from '@/config/parkData'

const WEEK_DAYS = ['星期日', '星期一', '星期二', '星期三', '星期四', '星期五', '星期六']

const now = ref(new Date())
const isFullscreen = ref(false)
let timer = null

const pad = (value) => String(value).padStart(2, '0')

const time = computed(() => `${pad(now.value.getHours())}:${pad(now.value.getMinutes())}:${pad(now.value.getSeconds())}`)
const dateText = computed(() => `${now.value.getFullYear()}-${pad(now.value.getMonth() + 1)}-${pad(now.value.getDate())}`)
const weekText = computed(() => WEEK_DAYS[now.value.getDay()])

// 全屏切换
const toggleFullscreen = () => {
  if (document.fullscreenElement) {
    document.exitFullscreen()
  } else {
    document.documentElement.requestFullscreen()
  }
}

const syncFullscreen = () => {
  isFullscreen.value = !!document.fullscreenElement
}

onMounted(() => {
  timer = setInterval(() => (now.value = new Date()), 1000)
  document.addEventListener('fullscreenchange', syncFullscreen)
})

onBeforeUnmount(() => {
  clearInterval(timer)
  document.removeEventListener('fullscreenchange', syncFullscreen)
})
</script>

<style scoped>
.screen-header {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  z-index: 20;
  display: flex;
  align-items: center;
  height: var(--header-h);
  padding: 0 28px;
  background: url('@/assets/images/topTitleBg.png') center top / 100% 100% no-repeat;
}

.header-left,
.header-right {
  display: flex;
  align-items: center;
  flex: 1;
}

.header-left {
  gap: 34px;
}

.header-right {
  justify-content: flex-end;
  gap: 28px;
}

/* 固定时间区宽度：秒数变化时不再挤压右侧天气与分隔线 */
.time-box {
  display: flex;
  flex-direction: column;
  flex-shrink: 0;
  gap: 2px;
  width: 132px;
}

.clock {
  /* 固定字号：时间区宽度固定 132px，放大会撑出并挤压分隔线 */
  font-size: 26px;
  font-variant-numeric: tabular-nums;
  white-space: nowrap;
  letter-spacing: 2px;
  line-height: 1;
}

.date {
  font-size: calc(12px * var(--fs));
  color: var(--text-sub);
  letter-spacing: 1px;
}

.weather {
  display: flex;
  align-items: center;
  gap: 8px;
  padding-left: 26px;
  border-left: 1px solid rgba(90, 170, 230, 0.28);
}

.weather-icon {
  width: 30px;
  height: 30px;
  color: #ffd66b;
}

.weather-text {
  display: flex;
  flex-direction: column;
  gap: 2px;
  font-size: calc(13px * var(--fs));
}

.weather-text em {
  font-style: normal;
  font-size: calc(11px * var(--fs));
  color: var(--text-sub);
}

.header-center {
  position: relative;
  flex: 0 0 auto;
  text-align: center;
  padding: 0 30px;
}

/* 标题下方的光束与流动光点 */
.header-center::after {
  content: '';
  position: absolute;
  bottom: -4px;
  left: 50%;
  width: 320px;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(75, 225, 255, 0.9) 50%, transparent);
  box-shadow: 0 0 12px rgba(75, 225, 255, 0.7);
  transform: translateX(-50%);
}

.header-center h1 {
  font-family: var(--font-title);
  font-size: calc(46px * var(--fs));
  font-weight: normal;
  letter-spacing: 6px;
  line-height: 1.1;
  background: linear-gradient(180deg, #ffffff 20%, #8fe6ff 58%, #2f8fff 100%);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  /* 光晕改为静态：逐帧 filter 重绘开销大 */
  filter: drop-shadow(0 0 16px rgba(62, 200, 255, 0.55));
}

.header-center p {
  margin-top: 1px;
  font-size: calc(11px * var(--fs));
  letter-spacing: 7px;
  color: rgba(143, 200, 240, 0.75);
}

.hotline {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 3px;
  font-size: calc(11px * var(--fs));
  color: var(--text-sub);
}

.hotline b {
  font-family: var(--font-number);
  font-size: calc(20px * var(--fs));
  font-weight: normal;
  letter-spacing: 1px;
  color: var(--cyan);
  text-shadow: 0 0 10px rgba(75, 225, 255, 0.5);
}

.screen-btn {
  display: flex;
  align-items: center;
  gap: 7px;
  height: 34px;
  padding: 0 16px;
  font-size: calc(13px * var(--fs));
  color: #bfe9ff;
  cursor: pointer;
  background: rgba(20, 86, 140, 0.3);
  border: 1px solid rgba(140, 215, 255, 0.4);
  border-radius: 999px;
  -webkit-backdrop-filter: blur(8px);
  backdrop-filter: blur(8px);
  transition: all 0.3s cubic-bezier(0.22, 0.68, 0.3, 1);
}

.screen-btn:hover {
  color: #fff;
  background: rgba(38, 140, 210, 0.5);
  box-shadow: 0 0 16px rgba(75, 225, 255, 0.4);
  transform: translateY(-2px);
}

.screen-btn svg {
  width: 16px;
  height: 16px;
}
</style>
