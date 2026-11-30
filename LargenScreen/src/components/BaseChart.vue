<template>
  <!-- ECharts 图表容器 -->
  <div ref="chartRef" class="base-chart"></div>
</template>

<script setup>
// 按需引入 ECharts：只注册用到的图表与组件，减小打包体积
import { init, use } from 'echarts/core'
import { CanvasRenderer } from 'echarts/renderers'
import { BarChart, LineChart, PieChart } from 'echarts/charts'
import { GridComponent, LegendComponent, TooltipComponent } from 'echarts/components'
import { onBeforeUnmount, onMounted, ref, watch } from 'vue'

use([CanvasRenderer, BarChart, LineChart, PieChart, GridComponent, LegendComponent, TooltipComponent])

const props = defineProps({
  option: { type: Object, required: true }
})

const chartRef = ref(null)
let chart = null
let observer = null
let resizeTimer = null

onMounted(() => {
  chart = init(chartRef.value)
  chart.setOption(props.option)
  // 容器尺寸变化后延迟重绘，避免拖动窗口时图表连续闪烁
  observer = new ResizeObserver(() => {
    clearTimeout(resizeTimer)
    resizeTimer = setTimeout(() => chart && chart.resize({ animation: { duration: 0 } }), 120)
  })
  observer.observe(chartRef.value)
})

// 配置变化时重新渲染
watch(
  () => props.option,
  (option) => chart && chart.setOption(option, true),
  { deep: true }
)

onBeforeUnmount(() => {
  clearTimeout(resizeTimer)
  observer && observer.disconnect()
  chart && chart.dispose()
  chart = null
})
</script>

<style scoped>
.base-chart {
  width: 100%;
  height: 100%;
}
</style>
