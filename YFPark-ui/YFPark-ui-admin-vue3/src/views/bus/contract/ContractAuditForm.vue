<template>
  <Dialog v-model="dialogVisible" title="合同审核" width="600px" append-to-body>
    <el-form ref="formRef" v-loading="formLoading" :model="formData" :rules="formRules" label-width="100px">
      <el-form-item label="合同编号">
        <span>{{ detail.contractNo || '-' }}</span>
      </el-form-item>
      <el-form-item label="合同名称">
        <span>{{ detail.contractName || '-' }}</span>
      </el-form-item>
      <el-form-item label="客户">
        <span>{{ detail.customerName || '-' }}</span>
      </el-form-item>
      <el-form-item label="审核结果" prop="approved">
        <el-radio-group v-model="formData.approved">
          <el-radio :value="true">通过</el-radio>
          <el-radio :value="false">驳回</el-radio>
        </el-radio-group>
      </el-form-item>
      <el-form-item v-if="formData.approved === false" label="驳回原因" prop="rejectReason">
        <el-input
          v-model="formData.rejectReason"
          type="textarea"
          :rows="3"
          maxlength="500"
          show-word-limit
          placeholder="请输入驳回原因"
        />
      </el-form-item>
      <el-alert
        v-if="formData.approved === true"
        :closable="false"
        show-icon
        title="审核通过后合同生效，并按账单明细生成未支付账单，同时更新房间租控状态"
        type="warning"
      />
    </el-form>
    <template #footer>
      <el-button @click="dialogVisible = false">取 消</el-button>
      <el-button :loading="formLoading" type="primary" @click="submitForm">确 定</el-button>
    </template>
  </Dialog>
</template>

<script lang="ts" setup>
import type { FormInstance, FormRules } from 'element-plus'
import * as ContractApi from '@/api/bus/contract'

defineOptions({ name: 'BusContractAuditForm' })

const message = useMessage() // 消息弹窗
const emit = defineEmits(['success'])

const dialogVisible = ref(false) // 弹窗是否展示
const formLoading = ref(false) // 提交/加载中
const formRef = ref<FormInstance>() // 表单 Ref
const detail = ref<ContractApi.ContractVO>({}) // 合同概要
const formData = reactive({
  id: undefined as number | undefined,
  approved: true as boolean,
  rejectReason: undefined as string | undefined
})
// 驳回时必填校验
const formRules = reactive<FormRules>({
  rejectReason: [
    {
      validator: (_rule, value, callback) => {
        if (formData.approved === false && !value) {
          callback(new Error('驳回原因不能为空'))
        } else {
          callback()
        }
      },
      trigger: 'blur'
    }
  ]
})

/** 打开弹窗，加载合同概要 */
const open = async (id: number) => {
  dialogVisible.value = true
  formLoading.value = true
  formData.id = id
  formData.approved = true
  formData.rejectReason = undefined
  try {
    detail.value = await ContractApi.getContract(id)
  } finally {
    formLoading.value = false
  }
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗

/** 提交审核 */
const submitForm = async () => {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  formLoading.value = true
  try {
    await ContractApi.auditContract({
      id: formData.id!,
      approved: formData.approved,
      rejectReason: formData.approved ? undefined : formData.rejectReason
    })
    message.success('审核成功')
    dialogVisible.value = false
    emit('success')
  } finally {
    formLoading.value = false
  }
}
</script>
