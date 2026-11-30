<template>
  <el-dialog
    v-model="visible"
    :title="workOrderId ? '编辑工单' : '新增工单'"
    width="760px"
    :close-on-click-modal="false"
  >
    <el-form ref="formRef" v-loading="formLoading" :model="formData" :rules="formRules" label-width="90px">
      <el-row :gutter="20">
        <el-col :span="24">
          <el-form-item label="工单标题" prop="title">
            <el-input v-model="formData.title" placeholder="请输入工单标题" maxlength="100" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="工单类型" prop="type">
            <el-select v-model="formData.type" placeholder="请选择工单类型" class="!w-[100%]">
              <el-option
                v-for="dict in getStrDictOptions(DICT_TYPE.BUS_WORK_ORDER_TYPE)"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="优先级" prop="priority">
            <el-select v-model="formData.priority" placeholder="请选择优先级" class="!w-[100%]">
              <el-option
                v-for="dict in getStrDictOptions(DICT_TYPE.BUS_WORK_ORDER_PRIORITY)"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属项目" prop="villageId">
            <el-select
              v-model="formData.villageId"
              placeholder="请选择项目"
              filterable
              clearable
              class="!w-[100%]"
              @change="handleVillageChange"
            >
              <el-option v-for="item in villageList" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属楼宇" prop="buildId">
            <el-select
              v-model="formData.buildId"
              :placeholder="formData.villageId ? '请选择楼宇' : '请先选择项目'"
              :disabled="!formData.villageId"
              filterable
              clearable
              class="!w-[100%]"
              @change="handleBuildChange"
            >
              <el-option v-for="item in buildList" :key="item.id" :label="item.buildName" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属房间" prop="roomId">
            <el-select
              v-model="formData.roomId"
              :placeholder="formData.buildId ? '请选择房间' : '请先选择楼宇'"
              :disabled="!formData.buildId"
              filterable
              clearable
              class="!w-[100%]"
            >
              <el-option v-for="item in roomList" :key="item.id" :label="item.roomName" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属企业" prop="customerId">
            <el-select
              v-model="formData.customerId"
              placeholder="请选择企业"
              filterable
              clearable
              class="!w-[100%]"
            >
              <el-option v-for="item in customerList" :key="item.id" :label="item.name" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="报修人" prop="reporterName">
            <el-input v-model="formData.reporterName" placeholder="请输入报修人姓名" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="联系电话" prop="reporterMobile">
            <el-input v-model="formData.reporterMobile" placeholder="请输入报修人电话" maxlength="20" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item label="问题描述" prop="description">
            <el-input v-model="formData.description" type="textarea" :rows="3" placeholder="请输入问题描述" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item label="备注" prop="remark">
            <el-input v-model="formData.remark" type="textarea" :rows="2" placeholder="请输入备注" />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" :loading="formLoading" @click="submitForm">保存</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { WorkOrderApi, WorkOrderVO } from '@/api/bus/workOrder'
import { BuildApi } from '@/api/bus/village'
import { RoomApi } from '@/api/bus/village/room'
import { CustomerApi } from '@/api/bus/customer'
import { DICT_TYPE, getStrDictOptions } from '@/utils/dict'

defineOptions({ name: 'WorkOrderForm' })

const props = defineProps<{ modelValue: boolean; workOrderId?: number }>()
const emit = defineEmits(['update:modelValue', 'success'])

const message = useMessage()
const visible = computed({
  get: () => props.modelValue,
  set: (val) => emit('update:modelValue', val)
})

const formRef = ref()
const formLoading = ref(false)
const formData = ref<WorkOrderVO>({})
const villageList = ref<any[]>([])
const buildList = ref<any[]>([])
const roomList = ref<any[]>([])
const customerList = ref<any[]>([])

const formRules = reactive({
  title: [{ required: true, message: '工单标题不能为空', trigger: 'blur' }],
  type: [{ required: true, message: '工单类型不能为空', trigger: 'change' }],
  priority: [{ required: true, message: '优先级不能为空', trigger: 'change' }],
  villageId: [{ required: true, message: '所属项目不能为空', trigger: 'change' }],
  reporterName: [{ required: true, message: '报修人不能为空', trigger: 'blur' }],
  reporterMobile: [{ required: true, message: '联系电话不能为空', trigger: 'blur' }]
})

/** 打开弹窗时加载数据 */
watch(
  () => props.modelValue,
  async (val) => {
    if (!val) return
    formData.value = {}
    formLoading.value = true
    try {
      villageList.value = await BuildApi.getVillageList({})
      await getCustomerList()
      if (props.workOrderId) {
        const data = await WorkOrderApi.getWorkOrder(props.workOrderId)
        formData.value = data
        await getBuildList(data.villageId)
        await getRoomList(data.buildId)
        // 编辑时按工单所属项目刷新企业下拉
        await getCustomerList(data.villageId)
      }
    } finally {
      formLoading.value = false
    }
  }
)

/** 项目切换 */
const handleVillageChange = async (villageId?: number) => {
  formData.value.buildId = undefined
  formData.value.roomId = undefined
  formData.value.customerId = undefined
  roomList.value = []
  await getBuildList(villageId)
  // 企业下拉按项目过滤
  await getCustomerList(villageId)
}

/** 楼宇切换 */
const handleBuildChange = async (buildId?: number) => {
  formData.value.roomId = undefined
  await getRoomList(buildId)
}

const getBuildList = async (villageId?: number) => {
  buildList.value = villageId ? await BuildApi.getBuildList({ villageId }) : []
}

const getRoomList = async (buildId?: number) => {
  if (!buildId) {
    roomList.value = []
    return
  }
  // status=1：只能选择启用的房间
  const data = await RoomApi.getRoomPage({ pageNo: 1, pageSize: 100, buildId, status: 1 })
  roomList.value = data.list
}

/** 查询启用状态的客户（可按项目过滤） */
const getCustomerList = async (villageId?: number) => {
  customerList.value = await CustomerApi.getCustomerSimpleList(villageId)
}

/** 提交表单 */
const submitForm = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    if (props.workOrderId) {
      await WorkOrderApi.updateWorkOrder({ ...formData.value, id: props.workOrderId })
    } else {
      await WorkOrderApi.createWorkOrder(formData.value)
    }
    message.success('保存成功')
    visible.value = false
    emit('success')
  } finally {
    formLoading.value = false
  }
}
</script>
