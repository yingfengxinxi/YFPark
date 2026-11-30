<template>
  <el-dialog v-model="mapDialog" title="详细地址" width="800">
    <el-select
      v-model="selectModel"
      filterable
      remote
      reserve-keyword
      placeholder="请选择详细地址"
      :remote-method="getSelectList"
      @change="setMarkerPoint"
    >
      <el-option
        v-for="item in selectOption"
        :key="item.id"
        :label="item.location.name"
        :value="item.id"
      >
        <span>{{ item.location.name }}</span>
      </el-option>
    </el-select>
    <div class="h-[400px] mt-[10px] zh_yq_map__yf">
      <MapView :center="mapCenter" :zoom="zoom" :markers="markers" @click="clickMap" />
    </div>
    <template #footer>
      <div class="dialog-footer zh_yq_df__yf">
        <el-button @click="close">取消</el-button>
        <el-button type="primary" @click="submit"> 确认 </el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script lang="ts" setup>
import { ref, computed } from 'vue'
import { BuildingApi } from '@/api/bus/village/building'
import MapView from '@/components/MapView/index.vue'
import { getMapClientConfig } from '@/utils/map'
const message = useMessage()
const emit = defineEmits(['success'])
const mapDialog = ref(false)
const point = ref<undefined | { lng: number; lat: number; address?: string }>(undefined)
const zoom = ref(13)
const mapCenter = computed(() => ({
  lng: point.value?.lng ?? 116.404,
  lat: point.value?.lat ?? 39.915
}))
const geometries = ref<Array<{ styleId: string; position: { lng: number; lat: number } }>>([
  { styleId: 'marker', position: { lng: 116.404, lat: 39.915 } }
])
const markers = computed(() =>
  geometries.value.map((item) => ({
    lat: item.position.lat,
    lng: item.position.lng,
    size: 24
  }))
)
const clickMap = (e) => {
  point.value = e.latLng
  geometries.value = [{ styleId: 'marker', position: e.latLng }]
}
defineExpose({
  open
})
const regionList = ref([])
///打开弹窗数据
async function open(res) {
  const config = await getMapClientConfig()
  // 地图服务关闭时静默降级，不提示也不阻塞页面（地址可手动填写）
  if (!config?.enabled) return
  if (res?.lng && res?.lat) {
    point.value = {
      lng: res.lng,
      lat: res.lat
    }
  } else if (res?.address) {
    point.value = {
      lng: res.lng,
      lat: res.lat,
      address: res.name
    }
  } else {
    point.value = undefined
  }
  const districtTxtList = res.districtTxt.replace(/\s*/g, '')
  regionList.value = districtTxtList.split('/')
  getSelectList(regionList.value[2])
  selectModel.value = undefined
  mapDialog.value = true
}
//提交事件
const submit = async () => {
  if (!point.value) {
    message.error('请点击地图选择详细地址')
    return
  } else {
    console.log(point.value, 'point.value')
    if (point.value.address) {
      mapDialog.value = false
      emit('success', point.value)
      return false
    }
    //逆向解析地址
    const { result } = await BuildingApi.getAddressByLngLat({
      lat: point.value.lat,
      lng: point.value.lng
    })
    const address = {
      lat: result.location.lat,
      lng: result.location.lng,
      address: result.address
    }
    mapDialog.value = false
    emit('success', address)
  }
}
const close = () => {
  mapDialog.value = false
  point.value = undefined
}
//输入框输入内容
const selectModel = ref<undefined | string>('')
const selectOption = ref<
  Array<{ id: string; location: { name: string; latLng: { lng: number; lat: number } } }>
>([])
const time = ref<undefined | NodeJS.Timeout>(undefined)

const getSelectList = async (params) => {
  if (!params) {
    return
  }
  if (time.value) {
    clearTimeout(time.value)
  }

  time.value = setTimeout(async () => {
    const res = await BuildingApi.getLngLatByAddress({
      region: regionList.value[1],
      keyword: params
    })
    selectOption.value = res
  }, 300)
}
//选中后设置marker点
const setMarkerPoint = (val) => {
  if (val) {
    const item: any = selectOption.value.find((item) => item.id === val)
    if (item) {
      point.value = { ...item.location.latLng, address: item.address }
      geometries.value = [{ styleId: 'marker', position: item.location.latLng }]
      console.log(item, 'item')
      console.log(point.value, 'point')
    }
  }
}
</script>
