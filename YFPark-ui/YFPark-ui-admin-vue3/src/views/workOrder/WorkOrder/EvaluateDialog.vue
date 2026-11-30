<template>
  <el-dialog
    v-model="visible"
    :title="readonly ? '查看评价' : '工单评价'"
    width="520px"
    :close-on-click-modal="false"
  >
    <el-form ref="formRef" v-loading="formLoading" :model="formData" :rules="formRules" label-width="90px">
      <el-form-item label="工单编号">
        <span>{{ workOrder?.orderNo }}</span>
      </el-form-item>
      <el-form-item label="评分" prop="rating">
        <el-rate v-model="formData.rating" :disabled="readonly" show-score />
      </el-form-item>
      <el-form-item label="评价内容" prop="evaluateComment">
        <el-input
          v-model="formData.evaluateComment"
          type="textarea"
          :rows="4"
          :disabled="readonly"
          maxlength="500"
          show-word-limit
          placeholder="请输入评价内容"
        />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="visible = false">{{ readonly ? '关闭' : '取消' }}</el-button>
      <el-button v-if="!readonly" type="primary" :loading="formLoading" @click="submitForm">提交评价</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { WorkOrderApi } from '@/api/bus/workOrder'

defineOptions({ name: 'WorkOrderEvaluateDialog' })

const props = defineProps<{ modelValue: boolean; workOrder: any }>()
const emit = defineEmits(['update:modelValue', 'success'])

const message = useMessage()
const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val)
})

const formRef = ref()
const formLoading = ref(false)
const formData = ref<any>({})
// 已有评分时仅查看
const readonly = computed(() => !!props.workOrder?.rating)
const workOrder = computed(() => props.workOrder)

const formRules = reactive({
  rating: [
    { required: true, message: '请选择评分', trigger: 'change' },
    {
      // 评分范围限制 1-5
      validator: (rule: any, value: any, callback: any) => {
        if (value < 1 || value > 5) {
          callback(new Error('评分范围为 1-5'))
        } else {
          callback()
        }
      },
      trigger: 'change'
    }
  ]
})

watch(
  () => props.modelValue,
  (val) => {
    if (!val) return
    formData.value = {
      rating: props.workOrder?.rating,
      evaluateComment: props.workOrder?.evaluateComment
    }
  }
)

/** 提交评价 */
const submitForm = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    await WorkOrderApi.evaluateWorkOrder({
      id: props.workOrder.id,
      rating: formData.value.rating,
      evaluateComment: formData.value.evaluateComment
    })
    message.success('评价成功')
    visible.value = false
    emit('success')
  } finally {
    formLoading.value = false
  }
}
</script>
