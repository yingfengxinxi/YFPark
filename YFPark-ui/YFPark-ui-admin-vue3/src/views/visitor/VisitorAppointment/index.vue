<template>
  <ContentWrap>
    <!-- 状态标签：点击切换不同状态 -->
    <el-tabs v-model="activeStatus" @tab-change="handleStatusChange">
      <el-tab-pane label="全部" name="all" />
      <el-tab-pane
        v-for="item in statusList"
        :key="item.value"
        :label="item.label"
        :name="String(item.value)"
      />
    </el-tabs>
    <!-- 搜索工作栏 -->
    <el-form
      class="-mb-[15px]"
      :model="queryParams"
      ref="queryFormRef"
      :inline="true"
      label-width="76px"
    >
      <el-form-item label="姓名" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入姓名"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="手机号码" prop="mobile">
        <el-input
          v-model="queryParams.mobile"
          placeholder="请输入手机号码"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable class="!w-[200px]">
          <el-option v-for="item in statusList" :key="item.value" :label="item.label" :value="item.value" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button @click="handleQuery"><Icon icon="ep:search" class="mr-[5px]" /> 搜索</el-button>
        <el-button @click="resetQuery"><Icon icon="ep:refresh" class="mr-[5px]" /> 重置</el-button>
        <el-button type="primary" plain @click="openForm('create')">
          <Icon icon="ep:plus" class="mr-[5px]" /> 新增
        </el-button>
      </el-form-item>
    </el-form>
  </ContentWrap>

  <!-- 列表 -->
  <ContentWrap>
    <el-table v-loading="loading" :data="list" :stripe="true" :show-overflow-tooltip="true">
      <el-table-column label="姓名" align="center" prop="name" min-width="120" />
      <el-table-column label="手机号码" align="center" prop="mobile" min-width="140" />
      <el-table-column label="所属公司" align="center" prop="company" min-width="160" />
      <el-table-column label="拜访时间" align="center" min-width="300">
        <template #default="scope">
          {{ formatDate(scope.row.startTime, 'YYYY-MM-DD HH:mm') }} ~
          {{ formatDate(scope.row.endTime, 'YYYY-MM-DD HH:mm') }}
        </template>
      </el-table-column>
      <el-table-column label="车牌号" align="center" prop="numberplate" min-width="120" />
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template #default="scope">
          <el-tag :type="getStatusTagType(scope.row.status)">
            {{ getStatusText(scope.row.status) }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="createTime"
        :formatter="dateFormatter"
        width="180"
      />
      <el-table-column label="操作" align="center" fixed="right" width="160">
        <template #default="scope">
          <!-- <el-button link type="primary" @click="openForm('update', scope.row)">编辑</el-button> -->
          <!-- 待审核状态才可审批 -->
          <el-button v-if="scope.row.status === 0" link type="primary" @click="openAudit(scope.row)">
            审批
          </el-button>
          <el-button link type="danger" @click="handleDelete(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    <!-- 分页 -->
    <Pagination
      :total="total"
      v-model:page="queryParams.pageNo"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />
  </ContentWrap>

  <!-- 新增/编辑弹窗 -->
  <el-dialog v-model="formVisible" :title="formTitle" width="700px" :close-on-click-modal="false">
    <el-form ref="formRef" :model="formData" :rules="formRules" label-width="100px" v-loading="formLoading">
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="姓名" prop="name">
            <el-input v-model="formData.name" placeholder="请输入姓名" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="手机号码" prop="mobile">
            <el-input v-model="formData.mobile" placeholder="请输入手机号码" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="身份证号" prop="cardId">
            <el-input v-model="formData.cardId" placeholder="请输入身份证号" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属公司" prop="company">
            <el-input v-model="formData.company" placeholder="请输入所属公司" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="拜访开始时间" prop="startTime">
            <el-date-picker
              v-model="formData.startTime"
              type="datetime"
              value-format="x"
              placeholder="请选择开始时间"
              class="!w-[100%]"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="拜访结束时间" prop="endTime">
            <el-date-picker
              v-model="formData.endTime"
              type="datetime"
              value-format="x"
              placeholder="请选择结束时间"
              class="!w-[100%]"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="车牌号" prop="numberplate">
            <el-input v-model="formData.numberplate" placeholder="请输入车牌号，多个用英文逗号分隔" />
          </el-form-item>
        </el-col>
        <!-- 新增时固定为待审核，仅编辑可改状态 -->
        <el-col :span="12" v-if="formType === 'update'">
          <el-form-item label="状态" prop="status">
            <el-select v-model="formData.status" placeholder="请选择状态" class="!w-[100%]">
              <el-option v-for="item in statusList" :key="item.value" :label="item.label" :value="item.value" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="住户名称" prop="householdName">
            <el-input v-model="formData.householdName" placeholder="请输入住户名称" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="住户手机号" prop="householdMobile">
            <el-input v-model="formData.householdMobile" placeholder="请输入住户手机号" />
          </el-form-item>
        </el-col>
        <el-col :span="24">
          <el-form-item label="申请事由" prop="reason">
            <el-input v-model="formData.reason" type="textarea" :rows="2" placeholder="请输入申请事由" />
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
      <el-button @click="formVisible = false">取消</el-button>
      <el-button type="primary" :loading="formLoading" @click="submitForm">保存</el-button>
    </template>
  </el-dialog>

  <!-- 审批弹窗 -->
  <el-dialog v-model="auditVisible" title="审批访客预约" width="520px" :close-on-click-modal="false">
    <el-descriptions :column="1" border>
      <el-descriptions-item label="姓名">{{ auditRow.name }}</el-descriptions-item>
      <el-descriptions-item label="手机号码">{{ auditRow.mobile }}</el-descriptions-item>
      <el-descriptions-item label="所属公司">{{ auditRow.company || '--' }}</el-descriptions-item>
      <el-descriptions-item label="拜访时间">
        {{ formatDate(auditRow.startTime, 'YYYY-MM-DD HH:mm') }} ~
        {{ formatDate(auditRow.endTime, 'YYYY-MM-DD HH:mm') }}
      </el-descriptions-item>
      <el-descriptions-item label="申请事由">{{ auditRow.reason || '--' }}</el-descriptions-item>
    </el-descriptions>
    <template #footer>
      <el-button type="danger" :loading="auditLoading" @click="handleAudit(2)">拒绝</el-button>
      <el-button type="primary" :loading="auditLoading" @click="handleAudit(1)">同意</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { dateFormatter, formatDate } from '@/utils/formatTime'
import { VisitorAppointmentApi, VisitorAppointmentVO } from '@/api/bus/visitor/visitorAppointment'

defineOptions({ name: 'VisitorAppointment' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const loading = ref(true) // 列表的加载中
const list = ref<VisitorAppointmentVO[]>([]) // 列表数据
const total = ref(0) // 总条数
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  name: undefined,
  mobile: undefined,
  status: undefined
})
const queryFormRef = ref()

// 状态：0待审核 1同意 2拒绝 4撤销
const statusList = [
  { label: '待审核', value: 0 },
  { label: '同意', value: 1 },
  { label: '拒绝', value: 2 },
  // { label: '撤销', value: 4 }
]

/** 状态文案 */
const getStatusText = (status?: number) => {
  return statusList.find((item) => item.value === status)?.label ?? '--'
}

/** 状态标签颜色 */
const getStatusTagType = (status?: number) => {
  if (status === 1) return 'success'
  if (status === 2) return 'danger'
  if (status === 4) return 'info'
  return 'warning'
}

/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await VisitorAppointmentApi.getVisitorAppointmentPage(queryParams)
    list.value = data.list
    total.value = data.total
  } finally {
    loading.value = false
  }
}

/** 搜索按钮操作 */
const handleQuery = () => {
  queryParams.pageNo = 1
  getList()
}

// 当前选中的状态标签（all 表示全部）
const activeStatus = ref('all')

/** 切换状态标签 */
const handleStatusChange = (name: string | number) => {
  activeStatus.value = String(name)
  queryParams.status = name === 'all' ? undefined : Number(name)
  handleQuery()
}

/** 重置按钮操作 */
const resetQuery = () => {
  queryFormRef.value.resetFields()
  activeStatus.value = 'all'
  handleQuery()
}

// ========== 表单 ==========
const formVisible = ref(false)
const formTitle = ref('')
const formType = ref('') // create - 新增；update - 修改
const formLoading = ref(false)
const formRef = ref()
const formData = ref<VisitorAppointmentVO>({})

const formRules = reactive({
  name: [{ required: true, message: '姓名不能为空', trigger: 'blur' }],
  mobile: [{ required: true, message: '手机号码不能为空', trigger: 'blur' }],
  startTime: [{ required: true, message: '拜访开始时间不能为空', trigger: 'change' }],
  endTime: [{ required: true, message: '拜访结束时间不能为空', trigger: 'change' }]
})

/** 打开表单 */
const openForm = (type: string, row?: VisitorAppointmentVO) => {
  formType.value = type
  formVisible.value = true
  if (type === 'create') {
    formTitle.value = '新增访客记录'
    formData.value = { status: 0, source: 0 }
  } else {
    formTitle.value = '编辑访客记录'
    formData.value = { ...row }
  }
  formRef.value?.clearValidate()
}

/** 提交表单 */
const submitForm = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    const data = { ...formData.value }
    if (formType.value === 'create') {
      await VisitorAppointmentApi.createVisitorAppointment(data)
      message.success(t('common.createSuccess'))
    } else {
      await VisitorAppointmentApi.updateVisitorAppointment(data)
      message.success(t('common.updateSuccess'))
    }
    formVisible.value = false
    await getList()
  } finally {
    formLoading.value = false
  }
}

// 审批弹窗
const auditVisible = ref(false)
const auditLoading = ref(false)
const auditRow = ref<VisitorAppointmentVO>({})

/** 打开审批弹窗 */
const openAudit = (row: VisitorAppointmentVO) => {
  auditRow.value = { ...row }
  auditVisible.value = true
}

/** 审批：同意(1) / 拒绝(2) */
const handleAudit = async (status: number) => {
  auditLoading.value = true
  try {
    await VisitorAppointmentApi.updateVisitorAppointment({ ...auditRow.value, status })
    message.success(status === 1 ? '已同意' : '已拒绝')
    auditVisible.value = false
    await getList()
  } finally {
    auditLoading.value = false
  }
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    await message.delConfirm()
    await VisitorAppointmentApi.deleteVisitorAppointment(id)
    message.success(t('common.delSuccess'))
    await getList()
  } catch {}
}

/** 初始化 */
onMounted(() => {
  getList()
})
</script>
