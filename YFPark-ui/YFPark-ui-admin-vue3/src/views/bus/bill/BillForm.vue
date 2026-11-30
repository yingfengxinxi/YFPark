<template>
  <Dialog v-model="dialogVisible" :title="dialogTitle" width="800">
    <el-form
      ref="formRef"
      v-loading="formLoading"
      :model="formData"
      :rules="formRules"
      label-width="110px"
    >
      <!-- 基础信息 -->
      <div class="form-section">基础信息</div>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="费用类型" prop="feeCategoryId">
            <el-tree-select
              v-model="formData.feeCategoryId"
              :data="categoryTree"
              :props="defaultProps"
              check-strictly
              node-key="id"
              clearable
              placeholder="请选择费用类型"
              class="w-full"
            />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="计税规则" prop="taxRule">
            <el-select
              v-model="formData.taxRule"
              placeholder="请选择计税规则"
              class="w-full"
              @change="recalculate"
            >
              <el-option
                v-for="dict in getIntDictOptions(DICT_TYPE.BUS_BILL_TAX_RULE)"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 项目、房间、企业 -->
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="所属项目" prop="villageId">
            <el-select
              v-model="formData.villageId"
              placeholder="请选择所属项目"
              class="w-full"
              clearable
              filterable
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
        <el-col :span="12">
          <el-form-item label="房间" prop="roomId">
            <el-select
              v-model="formData.roomId"
              placeholder="请先选择所属项目"
              class="w-full"
              clearable
              filterable
              :disabled="!formData.villageId"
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
        <el-col :span="12">
          <el-form-item label="企业" prop="customerId">
            <el-select
              v-model="formData.customerId"
              placeholder="请先选择所属项目"
              class="w-full"
              clearable
              filterable
              :disabled="!formData.villageId"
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
          <el-form-item label="状态" prop="status">
            <el-select v-model="formData.status" placeholder="请选择状态" class="w-full">
              <el-option
                v-for="dict in getIntDictOptions(DICT_TYPE.BUS_BILL_STATUS)"
                :key="dict.value"
                :label="dict.label"
                :value="dict.value"
              />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 账期与付款日：一行三列，单独收窄标签宽度保证日期完整显示 -->
      <div class="form-section">账期信息</div>
      <el-row :gutter="20">
        <el-col :span="8">
          <el-form-item label="账期开始" prop="billStartDate" label-width="96px">
            <el-date-picker
              v-model="formData.billStartDate"
              value-format="YYYY-MM-DD"
              type="date"
              placeholder="开始日期"
              class="w-full"
            />
          </el-form-item>
        </el-col>
        <el-col :span="8">
          <el-form-item label="账期结束" prop="billEndDate" label-width="96px">
            <el-date-picker
              v-model="formData.billEndDate"
              value-format="YYYY-MM-DD"
              type="date"
              placeholder="结束日期"
              class="w-full"
            />
          </el-form-item>
        </el-col>
        <el-col :span="8">
          <el-form-item label="付款日" prop="payDate" label-width="96px">
            <el-date-picker
              v-model="formData.payDate"
              value-format="YYYY-MM-DD"
              type="date"
              placeholder="付款日期"
              class="w-full"
            />
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 金额信息：录入一侧自动计算另一侧与税额 -->
      <div class="form-section">金额信息</div>
      <div class="amount-panel">
        <el-row :gutter="20">
          <el-col :span="12">
            <!-- 含税规则下录入含税金额 -->
            <el-form-item v-if="formData.taxRule === 1" label="应付含税金额" prop="amountWithTax">
              <el-input-number
                v-model="formData.amountWithTax"
                :min="0"
                :precision="2"
                controls-position="right"
                class="w-full"
                @change="recalculate"
              />
            </el-form-item>
            <!-- 不含税规则下录入不含税金额 -->
            <el-form-item v-else label="不含税金额" prop="amountWithoutTax">
              <el-input-number
                v-model="formData.amountWithoutTax"
                :min="0"
                :precision="2"
                controls-position="right"
                class="w-full"
                @change="recalculate"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <!-- 另一金额与税额自动计算，只读展示 -->
            <el-form-item v-if="formData.taxRule === 1" label="不含税金额">
              <el-input :model-value="formatAmount(formData.amountWithoutTax)" disabled />
            </el-form-item>
            <el-form-item v-else label="应付含税金额">
              <el-input :model-value="formatAmount(formData.amountWithTax)" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="税率(%)" prop="taxRate">
              <el-input-number
                v-model="formData.taxRate"
                :min="0"
                :max="100"
                :precision="2"
                controls-position="right"
                class="w-full"
                @change="recalculate"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="税额(元)">
              <el-input :model-value="formatAmount(formData.taxAmount)" disabled />
            </el-form-item>
          </el-col>
        </el-row>
        <!-- 计算规则说明 -->
        <div class="amount-tip">· 录入一侧金额后，另一侧金额与税额按税率自动换算，无需手动填写</div>
      </div>

      <!-- 其他信息 -->
      <div class="form-section">其他信息</div>
      <el-form-item label="备注" prop="remark">
        <el-input
          v-model="formData.remark"
          type="textarea"
          :rows="3"
          maxlength="255"
          show-word-limit
          placeholder="请输入备注"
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
import { DICT_TYPE, getIntDictOptions } from '@/utils/dict'
import { defaultProps, handleTree } from '@/utils/tree'
import { formatDate } from '@/utils/formatTime'
import * as BillApi from '@/api/bus/bill'
import * as BillCategoryApi from '@/api/bus/billcategory'
import { CustomerApi } from '@/api/bus/customer'
import { BuildApi } from '@/api/bus/village'
import { FormRules } from 'element-plus'

defineOptions({ name: 'BusBillForm' })

const { t } = useI18n() // 国际化
const message = useMessage() // 消息弹窗

const dialogVisible = ref(false) // 弹窗的是否展示
const dialogTitle = ref('') // 弹窗的标题
const formLoading = ref(false) // 表单的加载中：1）修改时的数据加载；2）提交的按钮禁用
const formType = ref('') // 表单的类型：create - 新增；update - 修改
const formData = ref({
  id: undefined,
  villageId: undefined,
  roomId: undefined,
  customerId: undefined,
  feeCategoryId: undefined,
  billStartDate: undefined,
  billEndDate: undefined,
  payDate: undefined,
  taxRule: 1,
  taxRate: 0,
  amountWithTax: undefined,
  amountWithoutTax: undefined,
  taxAmount: undefined,
  status: 0,
  remark: undefined
})
const formRules = reactive<FormRules>({
  feeCategoryId: [{ required: true, message: '费用类型不能为空', trigger: 'blur' }],
  taxRule: [{ required: true, message: '计税规则不能为空', trigger: 'blur' }],
  taxRate: [{ required: true, message: '税率不能为空', trigger: 'blur' }],
  status: [{ required: true, message: '状态不能为空', trigger: 'blur' }],
  // 金额按计税规则二选一必填，隐藏的表单项不会参与校验
  amountWithTax: [{ required: true, message: '应付含税金额不能为空', trigger: 'blur' }],
  amountWithoutTax: [{ required: true, message: '不含税金额不能为空', trigger: 'blur' }]
})
const formRef = ref() // 表单 Ref
const categoryTree = ref<any[]>([]) // 费用类型树
const villageList = ref<any[]>([]) // 项目列表（下拉）
const roomList = ref<any[]>([]) // 房间列表（按项目过滤）
const customerList = ref<any[]>([]) // 企业列表（按项目过滤）

/** 打开弹窗 */
const open = async (type: string, id?: number) => {
  dialogVisible.value = true
  dialogTitle.value = t('action.' + type)
  formType.value = type
  resetForm()
  // 修改时，设置数据
  if (id) {
    formLoading.value = true
    try {
      formData.value = await BillApi.getBill(id)
      // 后端 LocalDate 返回数组格式，转换为字符串供日期选择器回显
      formData.value.billStartDate = formatDate(formData.value.billStartDate, 'YYYY-MM-DD') || undefined
      formData.value.billEndDate = formatDate(formData.value.billEndDate, 'YYYY-MM-DD') || undefined
      formData.value.payDate = formatDate(formData.value.payDate, 'YYYY-MM-DD') || undefined
    } finally {
      formLoading.value = false
    }
  }
  // 加载费用类型树
  if (categoryTree.value.length === 0) {
    const data = await BillCategoryApi.getBillCategoryList({})
    categoryTree.value = handleTree(data)
  }
  // 加载项目列表（首次）
  if (villageList.value.length === 0) {
    const data = await BuildApi.getVillageWithoutPage()
    villageList.value = data.list || []
  }
  // 编辑时按已选项目加载房间、企业下拉
  if (formData.value.villageId) {
    await loadRoomAndCustomer(formData.value.villageId)
  }
}

/** 切换项目：清空房间、企业选择并重新加载下拉数据 */
const handleVillageChange = async (villageId?: number) => {
  formData.value.roomId = undefined
  formData.value.customerId = undefined
  roomList.value = []
  customerList.value = []
  if (villageId) {
    await loadRoomAndCustomer(villageId)
  }
}

/** 按项目加载房间、企业下拉数据 */
const loadRoomAndCustomer = async (villageId: number) => {
  // status=1：只能选择启用的房间
  const roomData = await BuildApi.getRoomPage({ pageNo: 1, pageSize: 100, villageId, status: 1 })
  roomList.value = roomData.list || []
  customerList.value = (await CustomerApi.getCustomerSimpleList(villageId)) || []
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗

/** 金额联动计算（前端实时预览，后端保存时统一计算） */
const recalculate = () => {
  const taxRate = Number(formData.value.taxRate || 0)
  const factor = 1 + taxRate / 100
  if (formData.value.taxRule === 1) {
    // 含税录入：不含税 = 含税 / (1 + 税率%)，税额 = 含税 - 不含税
    const withTax = Number(formData.value.amountWithTax || 0)
    const withoutTax = withTax / factor
    formData.value.amountWithoutTax = Number(withoutTax.toFixed(2))
    formData.value.taxAmount = Number((withTax - withoutTax).toFixed(2))
  } else {
    // 不含税录入：含税 = 不含税 * (1 + 税率%)，税额 = 含税 - 不含税
    const withoutTax = Number(formData.value.amountWithoutTax || 0)
    const withTax = withoutTax * factor
    formData.value.amountWithTax = Number(withTax.toFixed(2))
    formData.value.taxAmount = Number((withTax - withoutTax).toFixed(2))
  }
}

/** 金额格式化展示 */
const formatAmount = (value: any) =>
  value === undefined || value === null ? '-' : Number(value).toFixed(2)

/** 提交表单 */
const emit = defineEmits(['success']) // 定义 success 事件，用于操作成功后的回调
const submitForm = async () => {
  // 校验表单
  if (!formRef) return
  const valid = await formRef.value.validate()
  if (!valid) return
  // 提交前再按后端口径计算一遍，保证金额一致
  recalculate()
  // 提交请求
  formLoading.value = true
  try {
    const data = formData.value as unknown as BillApi.BillVO
    if (formType.value === 'create') {
      await BillApi.createBill(data)
      message.success(t('common.createSuccess'))
    } else {
      await BillApi.updateBill(data)
      message.success(t('common.updateSuccess'))
    }
    dialogVisible.value = false
    // 发送操作成功的事件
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
    roomId: undefined,
    customerId: undefined,
    feeCategoryId: undefined,
    billStartDate: undefined,
    billEndDate: undefined,
    payDate: undefined,
    taxRule: 1,
    taxRate: 0,
    amountWithTax: undefined,
    amountWithoutTax: undefined,
    taxAmount: undefined,
    status: 0,
    remark: undefined
  }
  formRef.value?.resetFields()
}
</script>

<style lang="scss" scoped>
/* 分组标题：左侧主题色竖条 */
.form-section {
  display: flex;
  align-items: center;
  margin: 20px 0 14px;
  padding-left: 10px;
  border-left: 3px solid var(--el-color-primary);
  font-size: 14px;
  font-weight: 600;
  line-height: 16px;
  letter-spacing: 0.5px;
  color: var(--el-text-color-primary);
}

/* 首个分组标题贴近顶部 */
.form-section:first-of-type {
  margin-top: 4px;
}

/* 表单标签统一样式，视觉更轻盈 */
:deep(.el-form-item__label) {
  font-weight: 500;
  color: var(--el-text-color-regular);
}

/* 金额区域：浅底 + 描边 + 圆角，与基础信息区分 */
.amount-panel {
  margin-bottom: 4px;
  padding: 16px 16px 10px;
  background: var(--el-fill-color-lighter);
  border: 1px solid var(--el-border-color-lighter);
  border-radius: 8px;
}

/* 金额计算规则说明 */
.amount-tip {
  padding: 8px 2px 0;
  font-size: 12px;
  line-height: 18px;
  color: var(--el-text-color-secondary);
}
</style>
