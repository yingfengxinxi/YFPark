<template>
  <BasePanel title="产业分布" subtitle="INDUSTRY LAYOUT">
    <div class="chart-box">
      <BaseChart :option="option" />
      <!-- 饼图中心数字滚动 -->
      <div class="center-stat">
        <CountUp class="center-num" :value="186" />
        <span>入驻企业 / 家</span>
      </div>
    </div>
  </BasePanel>
</template>

<script setup>
import { computed } from 'vue'
import BasePanel from '@/components/BasePanel.vue'
import BaseChart from '@/components/BaseChart.vue'
import CountUp from '@/components/CountUp.vue'
import { industryData } from '@/config/parkData'

const COLORS = ['#4be1ff', '#2f8fff', '#6ff0c8', '#ffd66b', '#b48cff']

const option = computed(() => ({
  color: COLORS,
  animationDuration: 1600,
  animationEasing: 'cubicOut',
  tooltip: {
    trigger: 'item',
    backgroundColor: 'rgba(3, 22, 40, 0.92)',
    borderColor: 'rgba(75, 225, 255, 0.45)',
    textStyle: { color: '#dff5ff', fontSize: 12 },
    extraCssText: 'border-radius:10px;box-shadow:0 10px 26px rgba(0,0,0,.42);',
    formatter: '{b}：{c}%'
  },
  legend: {
    orient: 'vertical',
    right: 2,
    top: 'middle',
    itemGap: 15,
    itemWidth: 8,
    itemHeight: 8,
    icon: 'circle',
    textStyle: { color: '#a9cbe4', fontSize: 13 },
    formatter: (name) => {
      const item = industryData.find((row) => row.name === name)
      return `${name}  ${item ? item.value + '%' : ''}`
    }
  },
  series: [
    {
      type: 'pie',
      radius: ['48%', '72%'],
      center: ['32%', '50%'],
      avoidLabelOverlap: true,
      padAngle: 2,
      itemStyle: {
        borderColor: 'rgba(4, 20, 32, 0.9)',
        borderWidth: 2,
        borderRadius: 8,
        shadowBlur: 16,
        shadowColor: 'rgba(75, 225, 255, 0.3)'
      },
      label: { show: false },
      labelLine: { show: false },
      emphasis: {
        scale: true,
        scaleSize: 6,
        itemStyle: { shadowBlur: 26, shadowColor: 'rgba(75, 225, 255, 0.6)' }
      },
      data: industryData
    }
  ]
}))
</script>

<style scoped>
.chart-box {
  position: relative;
  height: 100%;
}

/* 饼图中心数字（替代 ECharts 静态标题） */
.center-stat {
  position: absolute;
  top: 50%;
  left: 32%;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 5px;
  pointer-events: none;
  transform: translate(-50%, -50%);
}

.center-num {
  font-family: var(--font-number);
  font-size: calc(32px * var(--fs));
  line-height: 1;
  color: #4be1ff;
  text-shadow: 0 0 14px rgba(75, 225, 255, 0.65);
}

.center-stat span {
  font-size: calc(12px * var(--fs));
  letter-spacing: 1px;
  color: #8fb8d8;
}
</style>
