<template>
  <!-- 新建/编辑楼层 -->
  <el-drawer v-model="visible" :append-to-body="true" direction="rtl" size="400px" :title="title">
    <el-form
      ref="formRef"
      :model="formData"
      label-position="top"
      :rules="formRules"
      label-width="100px"
      v-loading="formLoading"
    >
      <el-form-item prop="layerNumber">
        <template #label>
          楼层数字编号
          <el-tooltip
            content="用于楼层列表进行排序,以及未来智能设备等第三方对接使用。地下室使用负数表示"
            placement="top"
          >
            <Icon icon="fa:question-circle-o" />
          </el-tooltip>
        </template>
        <el-input-number
          v-model="formData.layerNumber"
          :step="1"
          :precision="0"
          controls-position="right"
          placeholder="请输入楼层数字编号"
          class="!w-100%"
        />
      </el-form-item>
      <el-form-item label="楼层名称" prop="layerName">
        <el-input v-model="formData.layerName" placeholder="请输入楼层名称" />
      </el-form-item>
      <el-form-item label="显示顺序" prop="sort">
        <el-input type="number" v-model="formData.sort" placeholder="请输入显示顺序" />
      </el-form-item>
    </el-form>
    <template #footer>
      <div style="flex: auto">
        <el-button @click="visible = false">取消</el-button>
        <el-button type="primary" @click="confirmClick">保存</el-button>
      </div>
    </template>
  </el-drawer>
</template>
<script setup lang="ts">
import { FloorApi } from '@/api/bus/village/floor'

defineOptions({ name: 'AddFloor' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const visible = ref(false)
const title = ref('添加楼层')
const formLoading = ref(false)
const formType = ref('') // create - 新增；update - 修改
const buildId = ref<number>()
const villageId = ref<number>()

const formData = ref<any>({})
const formRules = reactive({
  layerNumber: [{ required: true, message: '楼层数字编号不能为空', trigger: 'blur' }],
  layerName: [{ required: true, message: '楼层名称不能为空', trigger: 'blur' }],
  sort: [{ required: true, message: '显示顺序不能为空', trigger: 'blur' }]
})
const formRef = ref()

/** 打开抽屉 */
const open = (status: string, village?: number, id?: number, form?: any) => {
  formType.value = status
  buildId.value = id
  villageId.value = village
  visible.value = true
  resetForm()
  if (status === 'create') {
    title.value = '添加楼层'
  } else {
    title.value = '编辑楼层'
    formData.value = { ...form }
  }
}

const emit = defineEmits(['success']) // 定义 success 事件，用于操作成功后的回调
const confirmClick = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    // 楼层归属楼栋，园区允许为空
    const data = { ...formData.value, buildId: buildId.value, villageId: villageId.value }
    if (formType.value === 'create') {
      await FloorApi.createlayer(data)
      message.success(t('common.createSuccess'))
    } else {
      await FloorApi.updatelayer(data)
      message.success(t('common.updateSuccess'))
    }
    visible.value = false
    emit('success', formType.value)
  } finally {
    formLoading.value = false
  }
}

/** 重置表单 */
const resetForm = () => {
  formData.value = { id: undefined, layerNumber: undefined, layerName: undefined, status: 1, sort: 0 }
  formRef.value?.resetFields()
}

defineExpose({ open }) // 提供 open 方法，用于打开弹窗
</script>
