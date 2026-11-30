<template>
  <el-dialog v-model="visible" title="派单" width="520px" :close-on-click-modal="false">
    <el-form ref="formRef" v-loading="formLoading" :model="formData" :rules="formRules" label-width="90px">
      <el-form-item label="工单编号">
        <span>{{ orderNo }}</span>
      </el-form-item>
      <el-form-item label="处理人" prop="handlerId">
        <el-select v-model="formData.handlerId" placeholder="请选择处理人" filterable class="!w-[100%]">
          <el-option v-for="user in userList" :key="user.id" :label="user.nickname" :value="user.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="派单备注" prop="remark">
        <el-input v-model="formData.remark" type="textarea" :rows="3" placeholder="请输入派单备注" />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" :loading="formLoading" @click="submitForm">确定</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { WorkOrderApi } from '@/api/bus/workOrder'
import { getSimpleUserList } from '@/api/system/user'

defineOptions({ name: 'WorkOrderDispatchDialog' })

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
const userList = ref<any[]>([])
const orderNo = computed(() => props.workOrder?.orderNo || '')

const formRules = reactive({
  handlerId: [{ required: true, message: '请选择处理人', trigger: 'change' }]
})

watch(
  () => props.modelValue,
  async (val) => {
    if (!val) return
    formData.value = {}
    userList.value = await getSimpleUserList()
  }
)

/** 提交派单 */
const submitForm = async () => {
  await formRef.value.validate()
  const handler = userList.value.find((user) => user.id === formData.value.handlerId)
  formLoading.value = true
  try {
    await WorkOrderApi.dispatchWorkOrder({
      id: props.workOrder.id,
      handlerId: formData.value.handlerId,
      handlerName: handler?.nickname,
      remark: formData.value.remark
    })
    message.success('派单成功')
    visible.value = false
    emit('success')
  } finally {
    formLoading.value = false
  }
}
</script>
