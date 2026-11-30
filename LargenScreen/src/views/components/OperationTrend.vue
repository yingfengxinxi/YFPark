<template>
  <BasePanel title="运营趋势" subtitle="OPERATION TREND">
    <BaseChart :option="option" />
  </BasePanel>
</template>

<script setup>
import { computed } from 'vue'
import { graphic } from 'echarts/core'
import BasePanel from '@/components/BasePanel.vue'
import BaseChart from '@/components/BaseChart.vue'
import { trendData } from '@/config/parkData'

const option = computed(() => ({
  animationDuration: 1600,
  animationEasing: 'cubicOut',
  tooltip: {
    trigger: 'axis',
    axisPointer: { type: 'shadow', shadowStyle: { color: 'rgba(75, 225, 255, 0.06)' } },
    backgroundColor: 'rgba(3, 22, 40, 0.92)',
    borderColor: 'rgba(75, 225, 255, 0.45)',
    textStyle: { color: '#dff5ff', fontSize: 12 },
    extraCssText: 'border-radius:10px;box-shadow:0 10px 26px rgba(0,0,0,.42);'
  },
  legend: {
    right: 0,
    top: 0,
    itemWidth: 12,
    itemHeight: 6,
    itemGap: 16,
    textStyle: { color: '#a9cbe4', fontSize: 12 },
    data: ['园区产值(亿元)', '企业入驻率(%)']
  },
  grid: { top: 42, right: 42, bottom: 26, left: 44 },
  xAxis: {
    type: 'category',
    data: trendData.months,
    axisTick: { show: false },
    axisLine: { lineStyle: { color: 'rgba(90, 160, 220, 0.35)' } },
    axisLabel: { color: '#8fb8d8', fontSize: 12 }
  },
  yAxis: [
    {
      type: 'value',
      name: '亿元',
      nameTextStyle: { color: '#7fa6c4', fontSize: 11 },
      axisLabel: { color: '#8fb8d8', fontSize: 11 },
      axisLine: { show: false },
      axisTick: { show: false },
      splitLine: { lineStyle: { color: 'rgba(90, 160, 220, 0.14)', type: 'dashed' } }
    },
    {
      type: 'value',
      name: '%',
      min: 80,
      max: 100,
      nameTextStyle: { color: '#7fa6c4', fontSize: 11 },
      axisLabel: { color: '#8fb8d8', fontSize: 11 },
      axisLine: { show: false },
      axisTick: { show: false },
      splitLine: { show: false }
    }
  ],
  series: [
    {
      name: '园区产值(亿元)',
      type: 'bar',
      barWidth: 15,
      data: trendData.output,
      // 柱子依次生长，节奏更顺滑
      animationDelay: (idx) => idx * 110,
      itemStyle: {
        borderRadius: [8, 8, 2, 2],
        shadowBlur: 14,
        shadowColor: 'rgba(75, 225, 255, 0.4)',
        color: new graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: '#6ff0ff' },
          { offset: 1, color: 'rgba(47, 143, 255, 0.12)' }
        ])
      }
    },
    {
      name: '企业入驻率(%)',
      type: 'line',
      yAxisIndex: 1,
      smooth: true,
      symbol: 'circle',
      symbolSize: 7,
      data: trendData.occupancy,
      lineStyle: { width: 2.5, color: '#6ff0c8', shadowBlur: 14, shadowColor: 'rgba(111, 240, 200, 0.55)' },
      itemStyle: { color: '#6ff0c8', borderColor: 'rgba(111, 240, 200, 0.35)', borderWidth: 5 },
      areaStyle: {
        color: new graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: 'rgba(111, 240, 200, 0.26)' },
          { offset: 1, color: 'rgba(111, 240, 200, 0)' }
        ])
      }
    }
  ]
}))
</script>
