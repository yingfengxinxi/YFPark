<template>
  <el-dialog v-model="visible" title="工单详情" width="820px" :close-on-click-modal="false">
    <div v-loading="loading">
      <el-descriptions :column="3" border>
        <el-descriptions-item label="工单编号">{{ detail.orderNo || '--' }}</el-descriptions-item>
        <el-descriptions-item label="工单标题" :span="2">{{ detail.title || '--' }}</el-descriptions-item>
        <el-descriptions-item label="工单类型">
          <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_TYPE" :value="detail.type" />
        </el-descriptions-item>
        <el-descriptions-item label="优先级">
          <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_PRIORITY" :value="detail.priority" />
        </el-descriptions-item>
        <el-descriptions-item label="状态">
          <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_STATUS" :value="detail.status" />
        </el-descriptions-item>
        <el-descriptions-item label="所属项目">{{ detail.villageName || '--' }}</el-descriptions-item>
        <el-descriptions-item label="所属楼宇">{{ detail.buildName || '--' }}</el-descriptions-item>
        <el-descriptions-item label="所属房间">{{ detail.roomName || '--' }}</el-descriptions-item>
        <el-descriptions-item label="所属企业">{{ detail.customerName || '--' }}</el-descriptions-item>
        <el-descriptions-item label="报修人">{{ detail.reporterName || '--' }}</el-descriptions-item>
        <el-descriptions-item label="联系电话">{{ detail.reporterMobile || '--' }}</el-descriptions-item>
        <el-descriptions-item label="处理人">{{ detail.handlerName || '--' }}</el-descriptions-item>
        <el-descriptions-item label="提交时间">{{ formatTime(detail.submitTime) }}</el-descriptions-item>
        <el-descriptions-item label="完成时间">{{ formatTime(detail.finishTime) }}</el-descriptions-item>
        <el-descriptions-item label="评分">{{ detail.rating ? detail.rating + ' 分' : '--' }}</el-descriptions-item>
        <el-descriptions-item label="问题描述" :span="3">{{ detail.description || '--' }}</el-descriptions-item>
        <el-descriptions-item label="备注" :span="3">{{ detail.remark || '--' }}</el-descriptions-item>
        <el-descriptions-item label="评价内容" :span="3">{{ detail.evaluateComment || '--' }}</el-descriptions-item>
      </el-descriptions>

      <el-divider content-position="left">流转日志</el-divider>
      <el-timeline v-if="logList.length">
        <el-timeline-item
          v-for="log in logList"
          :key="log.id"
          :timestamp="formatTime(log.createTime)"
          placement="top"
        >
          <div class="log-title">
            <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_ACTION" :value="log.action" />
            <span class="log-status">
              {{ getDictLabel(DICT_TYPE.BUS_WORK_ORDER_STATUS, log.fromStatus) || '—' }}
              →
              {{ getDictLabel(DICT_TYPE.BUS_WORK_ORDER_STATUS, log.toStatus) }}
            </span>
          </div>
          <div class="log-desc">
            操作人：{{ log.operatorName || '--' }}
            <span v-if="log.remark">；备注：{{ log.remark }}</span>
          </div>
        </el-timeline-item>
      </el-timeline>
      <el-empty v-else description="暂无流转日志" :image-size="80" />
    </div>
    <template #footer>
      <el-button @click="visible = false">关闭</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { WorkOrderApi } from '@/api/bus/workOrder'
import { DICT_TYPE, getDictLabel } from '@/utils/dict'
import { formatDate } from '@/utils/formatTime'

defineOptions({ name: 'WorkOrderDetailDialog' })

const props = defineProps<{ modelValue: boolean; workOrderId?: number }>()
const emit = defineEmits(['update:modelValue'])

const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val)
})

const loading = ref(false)
const detail = ref<any>({})
const logList = ref<any[]>([])

watch(
  () => props.modelValue,
  async (val) => {
    if (!val || !props.workOrderId) return
    loading.value = true
    try {
      detail.value = await WorkOrderApi.getWorkOrder(props.workOrderId)
      logList.value = await WorkOrderApi.getWorkOrderLogList(props.workOrderId)
    } finally {
      loading.value = false
    }
  }
)

/** 时间格式化 */
const formatTime = (time?: number | string) => {
  if (!time) return '--'
  return formatDate(time, 'YYYY-MM-DD HH:mm:ss')
}
</script>

<style scoped>
.log-title {
  display: flex;
  align-items: center;
  gap: 8px;
}

.log-status {
  color: var(--el-text-color-secondary);
  font-size: 12px;
}

.log-desc {
  margin-top: 4px;
  color: var(--el-text-color-regular);
  font-size: 12px;
}
</style>
