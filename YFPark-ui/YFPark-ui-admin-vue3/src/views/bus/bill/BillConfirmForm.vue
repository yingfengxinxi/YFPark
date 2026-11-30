<template>
  <Dialog v-model="dialogVisible" title="确认收款" width="480">
    <el-form
      ref="formRef"
      v-loading="formLoading"
      :model="formData"
      :rules="formRules"
      label-width="110px"
    >
      <!-- 应付含税金额只读展示 -->
      <el-form-item label="应付含税金额">
        <el-input :model-value="formatAmount(bill?.amountWithTax)" disabled />
      </el-form-item>
      <el-form-item label="实际收款金额" prop="actualAmount">
        <el-input-number
          v-model="formData.actualAmount"
          :min="0"
          :precision="2"
          controls-position="right"
          class="w-full"
        />
      </el-form-item>
      <el-form-item label="实际收款日期" prop="actualPayDate">
        <el-date-picker
          v-model="formData.actualPayDate"
          value-format="YYYY-MM-DD"
          type="date"
          placeholder="请选择实际收款日期"
          class="w-full"
        />
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button :disabled="formLoading" @click="dialogVisible = false">取 消</el-button>
      <el-button type="primary" :loading="formLoading" @click="submitForm">确 定</el-button>
    </template>
  </Dialog>
</template>
<script lang="ts" setup>
import { formatDate } from '@/utils/formatTime'
import * as BillApi from '@/api/bus/bill'
import { FormRules } from 'element-plus'

defineOptions({ name: 'BusBillConfirmForm' })

const message = useMessage() // 消息弹窗

const dialogVisible = ref(false) // 弹窗的是否展示
const formLoading = ref(false) // 提交的按钮禁用
const bill = ref<BillApi.BillVO>() // 当前操作的账单（用于展示应付含税金额）
const formData = ref({
  id: undefined as number | undefined,
  actualAmount: undefined as number | undefined,
  actualPayDate: undefined as string | undefined
})
const formRules = reactive<FormRules>({
  actualAmount: [{ required: true, message: '实际收款金额不能为空', trigger: 'blur' }],
  actualPayDate: [{ required: true, message: '实际收款日期不能为空', trigger: 'blur' }]
})
const formRef = ref() // 表单 Ref

/** 打开弹窗，bill 为当前操作的账单行数据 */
const open = (row: BillApi.BillVO) => {
  dialogVisible.value = true
  bill.value = row
  // 默认实际收款金额 = 应付含税金额，实际收款日期 = 今天
  formData.value = {
    id: row.id,
    actualAmount: row.amountWithTax ? Number(row.amountWithTax) : undefined,
    actualPayDate: formatDate(new Date(), 'YYYY-MM-DD')
  }
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗

/** 金额格式化展示 */
const formatAmount = (value: any) =>
  value === undefined || value === null ? '-' : Number(value).toFixed(2)

/** 提交表单：调用确认收款接口 */
const emit = defineEmits(['success']) // 定义 success 事件，用于操作成功后的回调
const submitForm = async () => {
  // 校验表单
  if (!formRef) return
  const valid = await formRef.value.validate()
  if (!valid) return
  formLoading.value = true
  try {
    await BillApi.confirmPayment(formData.value as unknown as BillApi.BillVO)
    message.success('确认收款成功')
    dialogVisible.value = false
    // 发送操作成功的事件
    emit('success')
  } finally {
    formLoading.value = false
  }
}
</script>
