<template>
  <!-- 新增/编辑客户 -->
  <el-dialog
    v-model="dialogVisible"
    :title="formType === 'create' ? '新增客户' : '编辑客户'"
    width="720px"
    :close-on-click-modal="false"
  >
    <el-form
      ref="formRef"
      :model="formData"
      :rules="formRules"
      label-width="100px"
      v-loading="formLoading"
    >
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="所属园区" prop="villageId">
            <el-select v-model="formData.villageId" placeholder="请选择园区" class="!w-[100%]">
              <el-option
                v-for="item in villageList"
                :key="item.id"
                :label="item.name"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="企业名称" prop="name">
            <el-input v-model="formData.name" placeholder="请输入企业名称" maxlength="100" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="企业简称" prop="shortName">
            <el-input v-model="formData.shortName" placeholder="请输入企业简称" maxlength="50" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="信用代码" prop="creditCode">
            <el-input
              v-model="formData.creditCode"
              placeholder="请输入统一社会信用代码"
              maxlength="32"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="法人" prop="legalPerson">
            <el-input v-model="formData.legalPerson" placeholder="请输入法人" maxlength="32" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="主联系人" prop="contactPerson">
            <el-input
              v-model="formData.contactPerson"
              placeholder="请输入主联系人"
              maxlength="32"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="联系人电话" prop="contactMobile">
            <el-input
              v-model="formData.contactMobile"
              placeholder="请输入联系人电话"
              maxlength="20"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="企业邮箱" prop="email">
            <el-input v-model="formData.email" placeholder="请输入企业邮箱" maxlength="64" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="状态" prop="status">
            <el-select v-model="formData.status" placeholder="请选择状态" class="!w-[100%]">
              <el-option label="启用" :value="0" />
              <el-option label="禁用" :value="1" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item label="联系地址" prop="address">
            <el-input v-model="formData.address" placeholder="请输入联系地址" maxlength="255" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item label="备注" prop="remark">
            <el-input
              v-model="formData.remark"
              type="textarea"
              :rows="3"
              placeholder="请输入备注"
              maxlength="500"
            />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <el-button @click="dialogVisible = false">取消</el-button>
      <el-button type="primary" :loading="formLoading" @click="submitForm">保存</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { CustomerApi, CustomerVO } from '@/api/bus/customer'
import { BuildApi } from '@/api/bus/village'

defineOptions({ name: 'CustomerForm' })

const emit = defineEmits(['success'])
const message = useMessage()

const dialogVisible = ref(false)
const formType = ref('')
const formLoading = ref(false)
const villageList = ref<any[]>([])
const formRef = ref()

const formData = ref<CustomerVO>({
  id: undefined,
  villageId: undefined,
  name: '',
  shortName: '',
  creditCode: '',
  legalPerson: '',
  contactPerson: '',
  contactMobile: '',
  email: '',
  status: 0,
  address: '',
  remark: ''
})

const formRules = reactive({
  villageId: [{ required: true, message: '请选择所属园区', trigger: 'change' }],
  name: [{ required: true, message: '请输入企业名称', trigger: 'blur' }],
  email: [{ type: 'email', message: '请输入正确的邮箱地址', trigger: 'blur' }]
})

/** 打开弹窗 */
const open = async (type: string, id?: number) => {
  dialogVisible.value = true
  formType.value = type
  resetForm()
  villageList.value = await BuildApi.getVillageList({})
  if (id) {
    formLoading.value = true
    try {
      formData.value = await CustomerApi.getCustomer(id)
    } finally {
      formLoading.value = false
    }
  }
}
defineExpose({ open })

/** 提交表单 */
const submitForm = async () => {
  if (!formRef.value) return
  await formRef.value.validate()
  formLoading.value = true
  try {
    if (formType.value === 'create') {
      await CustomerApi.createCustomer(formData.value)
      message.success('新增成功')
    } else {
      await CustomerApi.updateCustomer(formData.value)
      message.success('修改成功')
    }
    dialogVisible.value = false
    emit('success')
  } finally {
    formLoading.value = false
  }
}

/** 重置表单 */
const resetForm = () => {
  formData.value = {
    id: undefined,
    villageId: undefined,
    name: '',
    shortName: '',
    creditCode: '',
    legalPerson: '',
    contactPerson: '',
    contactMobile: '',
    email: '',
    status: 0,
    address: '',
    remark: ''
  }
  formRef.value?.resetFields()
}
</script>
