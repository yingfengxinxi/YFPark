<template>
  <div class="yf_pa_rk-info map-view">
    <div ref="container" class="map-view__canvas yf_pa_rk-cs"></div>
    <div v-if="loading" class="map-view__tip yf_pa_rk-tip">地图加载中…</div>
    <div v-else-if="errorMessage" class="yf_pa_rk-tip map-view__tip">{{ errorMessage }}</div>
  </div>
</template>

<script setup>
import { onBeforeUnmount, onMounted, ref, watch } from 'vue'
import { createMapAdapter } from '@/utils/map'

defineOptions({ name: 'MapView' })

const props = defineProps({
  center: {
    type: Object,
    default: () => ({ lng: 116.404, lat: 39.915 })
  },
  zoom: {
    type: Number,
    default: 13
  },
  markers: {
    type: Array,
    default: () => []
  },
  circle: {
    type: Object,
    default: null
  }
})

const emit = defineEmits(['click', 'marker-click'])

const container = ref(null)
const loading = ref(true)
const errorMessage = ref('')
let adapter = null
let markerHandles = []
let circleHandle = null

const normalizeLatLng = (event) => {
  const point = event?.latLng || event?.lnglat || event?.latlng
  if (!point) return null
  const lat =
    typeof point.getLat === 'function' ? point.getLat() : point.lat
  const lng =
    typeof point.getLng === 'function' ? point.getLng() : point.lng
  if (lat === undefined || lng === undefined) return null
  return { lat: Number(lat), lng: Number(lng) }
}

const markerHtml = (marker) => {
  if (marker.html) return marker.html
  const size = marker.size || 16
  const color = marker.color || '#17a1e6'
  return `<div style="width:${size}px;height:${size}px;border-radius:50%;background:${color};border:2px solid #fff;box-shadow:0 1px 4px rgba(0,0,0,.3)"></div>`
}

const renderMarkers = () => {
  if (!adapter) return
  markerHandles.forEach((handle) => handle.remove())
  markerHandles = []
  props.markers.forEach((marker, index) => {
    const size = marker.size || 16
    markerHandles.push(
      adapter.addLabel({
        position: { lat: marker.lat, lng: marker.lng },
        html: markerHtml(marker),
        style: {
          width: `${size}px`,
          height: `${size}px`,
          padding: 0,
          borderWidth: 0,
          translate: `-${size / 2}px -${size / 2}px`,
          cursor: marker.onClick ? 'pointer' : 'default'
        },
        onClick: () => emit('marker-click', marker, index)
      })
    )
  })
}

const renderCircle = () => {
  if (!adapter) return
  if (circleHandle) {
    circleHandle.remove()
    circleHandle = null
  }
  if (!props.circle || !props.circle.center || !props.circle.radius) return
  circleHandle = adapter.addCircle({
    center: props.circle.center,
    radius: props.circle.radius,
    style: props.circle.style
  })
}

onMounted(async () => {
  try {
    adapter = await createMapAdapter(container.value, props.center, {
      zoom: props.zoom
    })
  } catch (e) {
    console.error('[MapView] 地图初始化失败', e)
    errorMessage.value = e?.message || '地图加载失败'
  } finally {
    loading.value = false
  }
  if (!adapter) {
    // 地图服务关闭时静默降级，不打扰用户
    return
  }
  adapter.on('click', (event) => {
    const latLng = normalizeLatLng(event)
    if (latLng) emit('click', { latLng })
  })
  renderMarkers()
  renderCircle()
})

watch(
  () => props.center,
  (center) => {
    if (adapter && center) adapter.setCenter(center)
  },
  { deep: true }
)

watch(
  () => props.zoom,
  (zoom) => {
    if (adapter && zoom) adapter.zoomTo(zoom)
  }
)

watch(() => props.markers, renderMarkers, { deep: true })

watch(() => props.circle, renderCircle, { deep: true })

onBeforeUnmount(() => {
  markerHandles = []
  circleHandle = null
  if (adapter) {
    adapter.destroy()
    adapter = null
  }
})
</script>

<style scoped>
.map-view {
  position: relative;
  width: 100%;
  height: 100%;
}

.map-view__canvas {
  width: 100%;
  height: 100%;
}

.map-view__tip {
  position: absolute;
  inset: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0 20px;
  font-size: 13px;
  color: #909399;
  text-align: center;
  background: #fafafa;
}
</style>
