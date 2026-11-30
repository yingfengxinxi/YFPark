<template>
  <el-drawer v-model="dialogVisible" :title="dialogTitle" :append-to-body="true">
    <el-form
      ref="formRef"
      :model="formData"
      label-position="top"
      :rules="formRules"
      label-width="100px"
      v-loading="formLoading"
    >
      <el-form-item label="联系人" prop="name">
        <el-input v-model="formData.name" placeholder="请输入联系人" />
      </el-form-item>
      <el-form-item label="号码" prop="phone">
        <el-input v-model="formData.phone" placeholder="请输入号码" />
      </el-form-item>
      <el-form-item label="园区" >
        <el-input v-model="formData.villageNames" disabled/>
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button @click="submitForm" type="primary" :disabled="formLoading">确 定</el-button>
      <el-button @click="dialogVisible = false">取 消</el-button>
    </template>
  </el-drawer>
</template>
<script setup lang="ts">
  import { commonPhoneApi, VO } from '@/api/bus/commonPhone'
  /** 常用电话管理 表单 */
  defineOptions({ name: 'Form' })

  const { t } = useI18n() // 国际化
  const message = useMessage() // 消息弹窗

  const dialogVisible = ref(false) // 弹窗的是否展示
  const dialogTitle = ref('') // 弹窗的标题
  const formLoading = ref(false) // 表单的加载中：1）修改时的数据加载；2）提交的按钮禁用
  const formType = ref('') // 表单的类型：create - 新增；update - 修改
  const formData = ref<Record<string, any>>({
    id: undefined,
    type: undefined,
    name: undefined,
    phone: undefined,
    status: undefined,
    villageIds: undefined
  })
  const formRules = reactive({
    type: [{ required: true, message: '类型不能为空', trigger: 'change' }],
    name: [{ required: true, message: '联系人不能为空', trigger: 'blur' }],
    phone: [
      { required: true, message: '手机号码不能为空', trigger: 'blur' },
      {
        validator: (_rule, value, callback) => {
          if (!/^1[3-9]\d{9}$/.test(value.trim())) {
            callback(new Error('请输入正确的手机号码'))
          } else {
            callback()
          }
        },
        trigger: 'blur'
      }
    ],
    villageIds: [{ required: true, message: '园区不能为空', trigger: 'change' }]
  })
  const formRef = ref() // 表单 Ref
  /** 打开弹窗 */
  const open = async (type: string, id?: number,villageId?: number,villageName?: string) => {

    dialogVisible.value = true
    dialogTitle.value = t('action.' + type)
    formType.value = type
    resetForm()

    // 修改时，设置数据
    if (id) {
      formLoading.value = true
      try {
        formData.value = await commonPhoneApi.get(id)
        if (formData.value.villageIds) {
          formData.value.villageIds = formData.value.villageIds.split(',')
        }
      } finally {
        formLoading.value = false
      }
    }
    formData.value.villageIds = villageId
    formData.value.villageNames = villageName
  }
  defineExpose({ open }) // 提供 open 方法，用于打开弹窗

  /** 提交表单 */
  const emit = defineEmits(['success']) // 定义 success 事件，用于操作成功后的回调
  const submitForm = async () => {
    // 校验表单
    await formRef.value.validate()
    // 提交请求
    formLoading.value = true
    try {
      const data = formData.value as unknown as VO
      if (data.villageIds) {
        data.villageIds = data.villageIds + ''
      }
      if (formType.value === 'create') {
        await commonPhoneApi.create(data)
        message.success(t('common.createSuccess'))
      } else {
        await commonPhoneApi.update(data)
        message.success(t('common.updateSuccess'))
      }
      dialogVisible.value = false
      // 发送操作成功的事件
      emit('success')
    } finally {
      formLoading.value = false
      if (formData.value.villageIds) {
        formData.value.villageIds = formData.value.villageIds.split(',')
      }
    }
  }

  /** 重置表单 */
  const resetForm = () => {
    formData.value = {
      id: undefined,
      type: undefined,
      name: undefined,
      phone: undefined,
      status: undefined,
      villageIds: undefined
    }
    formRef.value?.resetFields()
  }
</script>
