<template>
  <!-- 数字滚动：从 0 缓动增长到目标值 -->
  <span class="count-up">{{ display }}</span>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, ref, watch } from 'vue'

const props = defineProps({
  value: { type: [Number, String], required: true },
  duration: { type: Number, default: 1600 }
})

const target = computed(() => Number(props.value) || 0)
// 按传入值的小数位数格式化，保持展示精度一致
const decimals = computed(() => {
  const text = String(props.value)
  const dot = text.indexOf('.')
  return dot === -1 ? 0 : text.length - dot - 1
})

const current = ref(0)
const display = computed(() => current.value.toFixed(decimals.value))

let raf = null

// 缓动滚动动画
const run = () => {
  cancelAnimationFrame(raf)
  const total = target.value
  const start = performance.now()
  const tick = (now) => {
    const progress = Math.min((now - start) / props.duration, 1)
    const eased = 1 - Math.pow(1 - progress, 3)
    current.value = total * eased
    if (progress < 1) {
      raf = requestAnimationFrame(tick)
    } else {
      current.value = total
    }
  }
  raf = requestAnimationFrame(tick)
}

onMounted(run)
watch(target, run)
onBeforeUnmount(() => cancelAnimationFrame(raf))
</script>
