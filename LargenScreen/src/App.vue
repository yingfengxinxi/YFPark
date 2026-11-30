<template>
  <!-- 按屏幕宽高比等比铺满：最小设计稿 1920x1080，多出的方向由布局拉伸，不出现黑边 -->
  <div class="screen-wrapper">
    <div class="screen" :style="screenStyle">
      <Index />
    </div>
  </div>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, ref } from 'vue'
import Index from '@/views/Index.vue'

const DESIGN_WIDTH = 1920
const DESIGN_HEIGHT = 1080
const scale = ref(1)
const layoutWidth = ref(DESIGN_WIDTH)
const layoutHeight = ref(DESIGN_HEIGHT)
let frame = null

// 计算缩放比例与画布尺寸：比例取宽高中较小者，保证两个方向都铺满
const calcScale = () => {
  frame = null
  const width = document.documentElement.clientWidth
  const height = document.documentElement.clientHeight
  if (!width || !height) return
  const nextScale = Math.round(Math.min(width / DESIGN_WIDTH, height / DESIGN_HEIGHT) * 1e5) / 1e5
  // 宽高比小于 16:9 时比例由宽度决定，全屏只增加高度不会改变比例，画布高度仍要同步更新
  const nextWidth = width / nextScale
  const nextHeight = height / nextScale
  if (nextScale === scale.value && nextWidth === layoutWidth.value && nextHeight === layoutHeight.value) return
  scale.value = nextScale
  // 画布尺寸换成分区像素，缩放后正好等于视口，避免反复换算产生抖动
  layoutWidth.value = nextWidth
  layoutHeight.value = nextHeight
}

// 合并 resize 事件，每帧最多计算一次，避免缩放过程中频繁重排
const onResize = () => {
  if (frame) return
  frame = requestAnimationFrame(calcScale)
}

// 全屏切换后视口尺寸可能晚一帧才生效，补算一次，避免底部留白
let fullscreenTimer = null
const onFullscreenChange = () => {
  onResize()
  clearTimeout(fullscreenTimer)
  fullscreenTimer = setTimeout(calcScale, 120)
}

const screenStyle = computed(() => ({
  width: `${layoutWidth.value}px`,
  height: `${layoutHeight.value}px`,
  transform: `scale(${scale.value})`,
  // 字号系数：屏幕放大时字号额外放大一点（最多 +8%），组件与图片尺寸保持不变
  '--fs': Math.min(1.08, 1 + Math.max(0, scale.value - 1) * 0.2).toFixed(3),
  // 画布宽度：供全屏扫光位移动画取距离
  '--canvas-w': `${layoutWidth.value}px`
}))

onMounted(() => {
  calcScale()
  window.addEventListener('resize', onResize)
  document.addEventListener('fullscreenchange', onFullscreenChange)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', onResize)
  document.removeEventListener('fullscreenchange', onFullscreenChange)
  clearTimeout(fullscreenTimer)
  if (frame) cancelAnimationFrame(frame)
})
</script>

<style scoped>
.screen-wrapper {
  position: relative;
  width: 100vw;
  height: 100vh;
  overflow: hidden;
  background: #010a12;
}

.screen {
  position: absolute;
  top: 0;
  left: 0;
  overflow: hidden;
  transform-origin: top left;
  backface-visibility: hidden;
  will-change: transform;
}
</style>
