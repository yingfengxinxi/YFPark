<template>
  <Dialog v-model="dialogVisible" :title="dialogTitle" width="1200px" append-to-body>
    <el-steps :active="step" align-center class="mb-20px" finish-status="success">
      <el-step title="基础信息" />
      <el-step title="房源与账单" />
      <el-step title="附件与提交" />
    </el-steps>

    <!-- 第一步：基础信息 -->
    <el-form
      v-show="step === 0"
      ref="basicFormRef"
      v-loading="formLoading"
      :model="formData"
      :rules="formRules"
      label-width="100px"
    >
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="合同名称" prop="contractName">
            <el-input v-model="formData.contractName" maxlength="200" placeholder="请输入合同名称" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="合同类型" prop="contractType">
            <el-select v-model="formData.contractType" placeholder="请选择合同类型" class="w-full">
              <el-option
                v-for="dict in getStrDictOptions(DICT_TYPE.BUS_CONTRACT_TYPE)"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="客户" prop="customerId">
            <el-select
              v-model="formData.customerId"
              placeholder="请选择客户"
              filterable
              clearable
              class="w-full"
            >
              <el-option
                v-for="item in customerList"
                :key="item.id"
                :label="item.name"
                :value="item.id"
              />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="签约人" prop="signer">
            <el-input v-model="formData.signer" maxlength="64" placeholder="请输入签约人" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="8">
          <el-form-item label="签约日期" prop="signDate">
            <el-date-picker
              v-model="formData.signDate"
              type="date"
              value-format="YYYY-MM-DD"
              placeholder="签约日期"
              class="w-full"
            />
          </el-form-item>
        </el-col>
        <el-col :span="8">
          <el-form-item label="开始日期" prop="startDate">
            <el-date-picker
              v-model="formData.startDate"
              type="date"
              value-format="YYYY-MM-DD"
              placeholder="开始日期"
              class="w-full"
            />
          </el-form-item>
        </el-col>
        <el-col :span="8">
          <el-form-item label="结束日期" prop="endDate">
            <el-date-picker
              v-model="formData.endDate"
              type="date"
              value-format="YYYY-MM-DD"
              placeholder="结束日期"
              class="w-full"
            />
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>

    <!-- 第二步：房源与账单 -->
    <div v-show="step === 1">
      <el-form label-width="100px">
        <el-row :gutter="20">
          <el-col :span="6">
            <el-form-item label="项目">
              <el-select
                v-model="house.villageId"
                placeholder="请选择项目"
                filterable
                clearable
                class="w-full"
                @change="handleVillageChange"
              >
                <el-option
                  v-for="item in villageList"
                  :key="item.id"
                  :label="item.name"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="6">
            <el-form-item label="楼栋">
              <el-select
                v-model="house.buildId"
                placeholder="请选择楼栋"
                filterable
                clearable
                :disabled="!house.villageId"
                class="w-full"
                @change="handleBuildChange"
              >
                <el-option
                  v-for="item in buildList"
                  :key="item.id"
                  :label="item.buildName || item.buildNumber"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="6">
            <el-form-item label="楼层">
              <el-select
                v-model="house.layerId"
                placeholder="请选择楼层"
                filterable
                clearable
                :disabled="!house.buildId"
                class="w-full"
                @change="handleLayerChange"
              >
                <el-option
                  v-for="item in layerList"
                  :key="item.id"
                  :label="item.layerName"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="6">
            <el-form-item label="房间" required>
              <el-select
                v-model="formData.roomId"
                placeholder="请选择房间"
                filterable
                clearable
                :disabled="!house.villageId"
                class="w-full"
                @change="handleRoomChange"
              >
                <el-option
                  v-for="item in roomList"
                  :key="item.id"
                  :label="item.roomName"
                  :value="item.id"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="6">
            <el-form-item label="计租面积">
              <el-input :model-value="formData.rentalArea" disabled placeholder="选择房间后带入" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <div class="bill-header">
        <span class="form-section !mb-0">账单明细</span>
        <el-button plain size="small" type="primary" @click="addBillItem">添加账单</el-button>
      </div>
      <el-table :data="formData.billItems" border size="small" class="mt-10px">
        <el-table-column label="费用类型" width="180">
          <template #default="{ row }">
            <el-tree-select
              v-model="row.feeCategoryId"
              :data="categoryTree"
              :props="defaultProps"
              check-strictly
              node-key="id"
              clearable
              placeholder="选择费用类型"
              class="w-full"
            />
          </template>
        </el-table-column>
        <el-table-column label="账期开始" width="145">
          <template #default="{ row }">
            <el-date-picker
              v-model="row.billStartDate"
              type="date"
              value-format="YYYY-MM-DD"
              placeholder="开始"
              class="!w-full"
            />
          </template>
        </el-table-column>
        <el-table-column label="账期结束" width="145">
          <template #default="{ row }">
            <el-date-picker
              v-model="row.billEndDate"
              type="date"
              value-format="YYYY-MM-DD"
              placeholder="结束"
              class="!w-full"
            />
          </template>
        </el-table-column>
        <el-table-column label="付款日" width="145">
          <template #default="{ row }">
            <el-date-picker
              v-model="row.payDate"
              type="date"
              value-format="YYYY-MM-DD"
              placeholder="付款日"
              class="!w-full"
            />
          </template>
        </el-table-column>
        <el-table-column label="计税规则" width="110">
          <template #default="{ row }">
            <el-select v-model="row.taxRule" class="w-full" @change="recalcRow(row)">
              <el-option
                v-for="dict in getIntDictOptions(DICT_TYPE.BUS_BILL_TAX_RULE)"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </template>
        </el-table-column>
        <el-table-column label="税率%" width="105">
          <template #default="{ row }">
            <el-input-number
              v-model="row.taxRate"
              :min="0"
              :max="100"
              :precision="2"
              :controls="false"
              class="w-full"
              @change="recalcRow(row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="含税金额" width="125">
          <template #default="{ row }">
            <el-input-number
              v-model="row.amountWithTax"
              :min="0"
              :precision="2"
              :controls="false"
              :disabled="row.taxRule === 2"
              class="w-full"
              @change="recalcRow(row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="不含税金额" width="125">
          <template #default="{ row }">
            <el-input-number
              v-model="row.amountWithoutTax"
              :min="0"
              :precision="2"
              :controls="false"
              :disabled="row.taxRule === 1"
              class="w-full"
              @change="recalcRow(row)"
            />
          </template>
        </el-table-column>
        <el-table-column label="税额" width="110">
          <template #default="{ row }">
            <el-input-number
              v-model="row.taxAmount"
              :precision="2"
              :controls="false"
              disabled
              class="w-full"
            />
          </template>
        </el-table-column>
        <el-table-column label="备注" min-width="140">
          <template #default="{ row }">
            <el-input v-model="row.remark" placeholder="备注" />
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" width="70">
          <template #default="{ $index }">
            <el-button link type="danger" @click="removeBillItem($index)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <div class="bill-tip">
        未添加账单也可提交；合同审核通过后会按此处明细逐行生成未支付账单。
      </div>
    </div>

    <!-- 第三步：附件与备注 -->
    <div v-show="step === 2">
      <el-form label-width="100px">
        <el-form-item label="合同附件">
          <UploadFile v-model="formData.fileUrls" :limit="10" />
        </el-form-item>
        <el-form-item label="备注">
          <el-input
            v-model="formData.remark"
            type="textarea"
            :rows="3"
            maxlength="500"
            show-word-limit
            placeholder="请输入备注"
          />
        </el-form-item>
      </el-form>
      <el-alert
        :closable="false"
        show-icon
        title="暂存后为草稿状态，可在列表再次编辑或提交审核；提交则直接进入审核，审核通过后合同生效并生成账单"
        type="info"
      />
    </div>

    <template #footer>
      <el-button @click="dialogVisible = false">取 消</el-button>
      <el-button v-if="step > 0" @click="step--">上一步</el-button>
      <el-button v-if="step < 2" type="primary" @click="handleNext">下一步</el-button>
      <template v-else>
        <el-button :loading="formLoading" @click="saveDraft">暂 存</el-button>
        <el-button :loading="formLoading" type="primary" @click="submitForm">提 交</el-button>
      </template>
    </template>
  </Dialog>
</template>

<script lang="ts" setup>
import { DICT_TYPE, getIntDictOptions, getStrDictOptions } from '@/utils/dict'
import { defaultProps, handleTree } from '@/utils/tree'
import { formatDate } from '@/utils/formatTime'
import { UploadFile } from '@/components/UploadFile'
import * as ContractApi from '@/api/bus/contract'
import * as BillCategoryApi from '@/api/bus/billcategory'
import { CustomerApi } from '@/api/bus/customer'
import { BuildApi } from '@/api/bus/village'
import { FormRules } from 'element-plus'

defineOptions({ name: 'BusContractForm' })

const { t } = useI18n() // 国际化
const message = useMessage() // 消息弹窗

const dialogVisible = ref(false) // 弹窗是否展示
const dialogTitle = ref('') // 弹窗标题
const formLoading = ref(false) // 表单加载中
const formType = ref('') // create / update
const step = ref(0) // 当前步骤

const formData = ref<any>({
  id: undefined,
  contractName: undefined,
  contractType: 'rental',
  customerId: undefined,
  roomId: undefined,
  rentalArea: undefined,
  signer: undefined,
  signDate: undefined,
  startDate: undefined,
  endDate: undefined,
  remark: undefined,
  fileUrls: [],
  billItems: []
})
const house = reactive({
  villageId: undefined as number | undefined,
  buildId: undefined as number | undefined,
  layerId: undefined as number | undefined
})
const formRules = reactive<FormRules>({
  contractName: [{ required: true, message: '合同名称不能为空', trigger: 'blur' }],
  contractType: [{ required: true, message: '合同类型不能为空', trigger: 'change' }],
  customerId: [{ required: true, message: '客户不能为空', trigger: 'change' }],
  startDate: [{ required: true, message: '合同开始日期不能为空', trigger: 'change' }],
  endDate: [{ required: true, message: '合同结束日期不能为空', trigger: 'change' }]
})
const basicFormRef = ref() // 第一步表单 Ref
const villageList = ref<any[]>([]) // 项目列表
const buildList = ref<any[]>([]) // 楼栋列表
const layerList = ref<any[]>([]) // 楼层列表
const roomList = ref<any[]>([]) // 房间列表
const customerList = ref<any[]>([]) // 客户列表
const categoryTree = ref<any[]>([]) // 费用类型树

const emit = defineEmits(['success'])

/** 打开弹窗 */
const open = async (type: string, id?: number) => {
  dialogVisible.value = true
  dialogTitle.value = t('action.' + type)
  formType.value = type
  step.value = 0
  resetForm()
  // 基础下拉数据（首次加载）
  if (villageList.value.length === 0) {
    const data = await BuildApi.getVillageWithoutPage()
    villageList.value = data.list || []
  }
  if (customerList.value.length === 0) {
    customerList.value = (await CustomerApi.getCustomerSimpleList()) || []
  }
  if (categoryTree.value.length === 0) {
    const data = await BillCategoryApi.getBillCategoryList({})
    categoryTree.value = handleTree(data)
  }
  // 修改时回显
  if (id) {
    formLoading.value = true
    try {
      const data = await ContractApi.getContract(id)
      formData.value = {
        ...data,
        signDate: normalizeDate(data.signDate),
        startDate: normalizeDate(data.startDate),
        endDate: normalizeDate(data.endDate),
        fileUrls: data.fileUrls || [],
        billItems: (data.billItems || []).map((item) => ({
          ...item,
          billStartDate: normalizeDate(item.billStartDate),
          billEndDate: normalizeDate(item.billEndDate),
          payDate: normalizeDate(item.payDate)
        }))
      }
      // 根据房间反查四级联动
      if (data.roomId) {
        const room = await BuildApi.getRoom(data.roomId)
        if (room) {
          house.villageId = room.villageId
          house.buildId = room.buildId
          house.layerId = room.layerId
          await loadBuildOptions()
          await loadLayerOptions()
          await loadRoomOptions()
        }
      }
    } finally {
      formLoading.value = false
    }
  }
}
defineExpose({ open })

/** 日期归一化（兼容后端数组格式） */
const normalizeDate = (value: any) => {
  if (!value) return undefined
  const val = Array.isArray(value)
    ? `${value[0]}-${String(value[1]).padStart(2, '0')}-${String(value[2]).padStart(2, '0')}`
    : value
  return formatDate(val, 'YYYY-MM-DD')
}

/** 去掉 undefined，避免下拉请求携带空参数 */
const unwrapList = (data: any) => (Array.isArray(data) ? data : data?.list || [])

const loadBuildOptions = async () => {
  buildList.value = house.villageId
    ? unwrapList(await BuildApi.getBuildList({ villageId: house.villageId }))
    : []
}
const loadLayerOptions = async () => {
  layerList.value = house.buildId
    ? unwrapList(await BuildApi.getLayerList({ buildId: house.buildId }))
    : []
}
const loadRoomOptions = async () => {
  if (!house.villageId) {
    roomList.value = []
    return
  }
  // 走不分页列表接口，服务端内部 pageSize=-1，避免前端传 -1 触发参数校验
  const data = await BuildApi.getRoomList({
    villageId: house.villageId,
    // 未选楼栋/楼层时传 -1，表示查询全部
    buildId: house.buildId ?? -1,
    layerId: house.layerId ?? -1
  })
  roomList.value = data || []
}

/** 切换项目 */
const handleVillageChange = async () => {
  house.buildId = undefined
  house.layerId = undefined
  formData.value.roomId = undefined
  formData.value.rentalArea = undefined
  buildList.value = []
  layerList.value = []
  roomList.value = []
  await loadBuildOptions()
  await loadRoomOptions()
}

/** 切换楼栋 */
const handleBuildChange = async () => {
  house.layerId = undefined
  formData.value.roomId = undefined
  formData.value.rentalArea = undefined
  layerList.value = []
  roomList.value = []
  await loadLayerOptions()
  await loadRoomOptions()
}

/** 切换楼层 */
const handleLayerChange = async () => {
  formData.value.roomId = undefined
  formData.value.rentalArea = undefined
  roomList.value = []
  await loadRoomOptions()
}

/** 选择房间后带入面积 */
const handleRoomChange = (roomId: number) => {
  const room = roomList.value.find((item) => item.id === roomId)
  formData.value.rentalArea = room ? room.rentalArea : undefined
}

/** 添加账单行 */
const addBillItem = () => {
  formData.value.billItems.push({
    feeCategoryId: undefined,
    billStartDate: formData.value.startDate,
    billEndDate: formData.value.endDate,
    payDate: undefined,
    taxRule: 1,
    taxRate: 0,
    amountWithTax: undefined,
    amountWithoutTax: undefined,
    taxAmount: undefined,
    remark: undefined,
    sort: formData.value.billItems.length
  })
}

/** 删除账单行 */
const removeBillItem = (index: number) => {
  formData.value.billItems.splice(index, 1)
}

/** 金额联动计算（前端预览，后端保存时按同口径重算） */
const recalcRow = (row: any) => {
  const rate = Number(row.taxRate || 0)
  const factor = 1 + rate / 100
  if (row.taxRule === 2) {
    const withoutTax = Number(row.amountWithoutTax || 0)
    const withTax = withoutTax * factor
    row.amountWithTax = Number(withTax.toFixed(2))
    row.taxAmount = Number((withTax - withoutTax).toFixed(2))
  } else {
    const withTax = Number(row.amountWithTax || 0)
    const withoutTax = withTax / factor
    row.amountWithoutTax = Number(withoutTax.toFixed(2))
    row.taxAmount = Number((withTax - withoutTax).toFixed(2))
  }
}

/** 下一步 */
const handleNext = async () => {
  if (step.value === 0) {
    const valid = await basicFormRef.value?.validate().catch(() => false)
    if (!valid) return
  } else if (step.value === 1) {
    if (!formData.value.roomId) {
      message.error('请选择房间')
      return
    }
  }
  step.value++
}

/** 基础信息与房间校验（暂存/提交都需满足后端必填） */
const validateRequired = async (): Promise<boolean> => {
  const valid = await basicFormRef.value?.validate().catch(() => false)
  if (!valid) {
    step.value = 0
    return false
  }
  if (!formData.value.roomId) {
    message.error('请选择房间')
    step.value = 1
    return false
  }
  return true
}

/** 暂存为草稿 */
const saveDraft = async () => {
  if (!(await validateRequired())) return
  await saveContract(false)
}

/** 提交：保存后直接提交审核 */
const submitForm = async () => {
  if (!(await validateRequired())) return
  // 账单行校验
  for (const item of formData.value.billItems) {
    if (!item.feeCategoryId) {
      message.error('账单费用类型不能为空')
      return
    }
    if (!item.amountWithTax && !item.amountWithoutTax) {
      message.error('账单金额不能为空')
      return
    }
    recalcRow(item)
  }
  await saveContract(true)
}

/** 保存合同；submitAudit=true 时保存成功后接着提交审核 */
const saveContract = async (submitAudit: boolean) => {
  formLoading.value = true
  try {
    const data = formData.value as ContractApi.ContractVO
    let id = data.id
    if (formType.value === 'create') {
      id = await ContractApi.createContract(data)
    } else {
      await ContractApi.updateContract(data)
    }
    if (submitAudit && id) {
      // 草稿保存后立即提交审核
      await ContractApi.submitContractAudit(id)
      message.success('已提交审核')
    } else {
      message.success(
        formType.value === 'create' ? t('common.createSuccess') : t('common.updateSuccess')
      )
    }
    dialogVisible.value = false
    emit('success')
  } finally {
    formLoading.value = false
  }
}

/** 重置 */
const resetForm = () => {
  formData.value = {
    id: undefined,
    contractName: undefined,
    contractType: 'rental',
    customerId: undefined,
    roomId: undefined,
    rentalArea: undefined,
    signer: undefined,
    signDate: undefined,
    startDate: undefined,
    endDate: undefined,
    remark: undefined,
    fileUrls: [],
    billItems: []
  }
  house.villageId = undefined
  house.buildId = undefined
  house.layerId = undefined
  buildList.value = []
  layerList.value = []
  roomList.value = []
  basicFormRef.value?.resetFields()
}
</script>

<style lang="scss" scoped>
.form-section {
  display: flex;
  align-items: center;
  margin: 20px 0 14px;
  padding-left: 10px;
  border-left: 3px solid var(--el-color-primary);
  font-size: 14px;
  font-weight: 600;
  line-height: 16px;
  color: var(--el-text-color-primary);
}

.bill-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 8px;
}

.bill-tip {
  padding: 8px 2px 0;
  font-size: 12px;
  line-height: 18px;
  color: var(--el-text-color-secondary);
}

:deep(.el-form-item__label) {
  font-weight: 500;
  color: var(--el-text-color-regular);
}
</style>
