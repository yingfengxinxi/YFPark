<template>
  <!-- 新建/编辑建筑 -->
  <el-drawer
    v-model="visible"
    direction="rtl"
    size="50%"
    :title="title"
    :close-on-click-modal="false"
  >
    <el-form
      ref="formRef"
      :model="formData"
      label-position="top"
      :rules="formRules"
      label-width="100px"
      v-loading="formLoading"
    >
      <el-tabs v-model="activeIndex">
        <el-tab-pane label="基础配置" name="0">
          <div>
            <div class="Line_title mt-[10px]">基础信息</div>
            <el-row :gutter="20">
              <el-col :span="8">
                <el-form-item label="所属园区" prop="villageId">
                  <el-select
                    v-model="formData.villageId"
                    placeholder="请选择所属园区"
                    class="!w-[100%]"
                    :disabled="formType !== 'create'"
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
              <el-col :span="8">
                <el-form-item label="建筑编号" prop="buildNumber">
                  <el-input v-model="formData.buildNumber" placeholder="请输入建筑编号" />
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="建筑名称" prop="buildName">
                  <el-input v-model="formData.buildName" placeholder="请输入建筑名称" />
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="产权性质" prop="propertyRight">
                  <el-input v-model="formData.propertyRight" placeholder="请输入产权性质" />
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="不动产编号">
                  <el-input v-model="formData.estateNumber" placeholder="请输入..." />
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="产权编号">
                  <el-input v-model="formData.propertyNumber" placeholder="请输入..." />
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="土地编号">
                  <el-input v-model="formData.landNumber" placeholder="请输入..." />
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="排序值" prop="sort">
                  <el-input
                    type="number"
                    v-model="formData.sort"
                    class="!w-[100%]"
                    placeholder="排序值越大展示越靠前"
                  />
                </el-form-item>
              </el-col>
            </el-row>
          </div>
          <div>
            <div class="Line_title mt-[10px]">建筑面积</div>
            <el-row :gutter="20">
              <el-col :span="8">
                <el-form-item label="建筑面积" prop="buildArea">
                  <el-input type="number" v-model="formData.buildArea" placeholder="请输入...">
                    <template #append>㎡</template>
                  </el-input>
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="产权面积" prop="propertyArea">
                  <el-input type="number" v-model="formData.propertyArea" placeholder="请输入...">
                    <template #append>㎡</template>
                  </el-input>
                </el-form-item>
              </el-col>
              <!-- <el-col :span="8">
                <el-form-item label="可租面积">
                  <el-input type="number" v-model="formData.rentableArea" placeholder="请输入...">
                    <template #append>㎡</template>
                  </el-input>
                </el-form-item>
              </el-col> -->
              <!-- <el-col :span="8">
                <el-form-item label="自用面积">
                  <el-input type="number" v-model="formData.selfUseArea" placeholder="请输入...">
                    <template #append>㎡</template>
                  </el-input>
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="配套面积">
                  <el-input type="number" v-model="formData.supportingArea" placeholder="请输入...">
                    <template #append>㎡</template>
                  </el-input>
                </el-form-item>
              </el-col> -->
              <el-col :span="8">
                <el-form-item label="车位面积">
                  <el-input type="number" v-model="formData.parkingArea" placeholder="请输入...">
                    <template #append>㎡</template>
                  </el-input>
                </el-form-item>
              </el-col>
              <el-col :span="8">
                <el-form-item label="标准层高">
                  <el-input type="number" v-model="formData.floorHeight" placeholder="请输入...">
                    <template #append>m</template>
                  </el-input>
                </el-form-item>
              </el-col>
            </el-row>
          </div>
        </el-tab-pane>
        <el-tab-pane label="拓展信息" name="1">
          <div>
            <div class="Line_title mt-[10px]">拓展信息</div>
            <el-row :gutter="20" justify="space-between">
              <el-col :span="8">
                <el-form-item label="总楼层">
                  <el-input
                    type="number"
                    :min="0"
                    v-model="formData.extraConfig.totalLayer"
                    placeholder="请输入..."
                  />
                </el-form-item>
              </el-col>
              <el-col :span="24">
                <el-form-item>
                  <template #label>
                    <span class="isRevise">
                      图片
                      <el-tooltip content="建议上传4:3的图片" placement="top">
                        <Icon icon="fa:question-circle-o" />
                      </el-tooltip>
                    </span>
                  </template>
                  <UploadImg v-model="formData.logo" :limit="1" />
                </el-form-item>
              </el-col>
              <el-col :span="24">
                <el-form-item label="建筑介绍">
                  <Editor v-model="formData.extraConfig.info" height="150px" />
                </el-form-item>
              </el-col>
            </el-row>
          </div>
        </el-tab-pane>
        <el-tab-pane label="营收目标" name="2">
          <div class="flex justify-end pb-[10px]">
            <el-button type="primary" @click="addTableData">
              <Icon class="mr-[5px]" icon="ep:plus" />添加目标
            </el-button>
          </div>
          <el-table :data="tableData" border style="width: 100%; margin: 0 auto">
            <el-table-column prop="year" label="年份" align="center" width="180">
              <template #default="scope">
                <el-select
                  v-if="scope.row.status"
                  v-model="scope.row.year"
                  placeholder="YYYY"
                  @visible-change="yearChange"
                  clearable
                >
                  <el-option v-for="item in years" :key="item.value" :label="item.label" :value="item.value" />
                </el-select>
                <span v-else>{{ scope.row.year }}</span>
              </template>
            </el-table-column>
            <el-table-column prop="target" label="营收目标(万元)" align="center">
              <template #default="scope">
                <el-input v-if="scope.row.status" v-model="scope.row.target">
                  <template #append>万元</template>
                </el-input>
                <span v-else>{{ scope.row.target }}</span>
              </template>
            </el-table-column>
            <el-table-column label="操作" align="center" fixed="right" width="180">
              <template #default="scope">
                <template v-if="scope.row.status">
                  <el-button @click="EndTableData(scope.row)" link type="primary">完成</el-button>
                  <el-button @click="deleteTableData(scope.row)" link type="primary">取消</el-button>
                </template>
                <el-button v-else @click="deleteTableData(scope.row)" link type="danger">
                  删除
                </el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>
      </el-tabs>
    </el-form>
    <template #footer>
      <div class="flex justify-between">
        <div>
          <el-button plain :disabled="activeIndex == '0'" @click="tabSelect(0)">上一项</el-button>
          <el-button type="primary" :disabled="activeIndex == '2'" @click="tabSelect(1)">
            下一项
          </el-button>
        </div>
        <div style="flex: auto">
          <el-button @click="cancelClick">取消</el-button>
          <el-button type="primary" @click="confirmClick">保存</el-button>
        </div>
      </div>
    </template>
  </el-drawer>
</template>
<script setup lang="ts">
import { BuildApi } from '@/api/bus/village'

defineOptions({ name: 'AddBuilding' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const visible = ref(false)
const title = ref('新建建筑')
const activeIndex = ref('0')
const formLoading = ref(false)
const formType = ref('') // create - 新增；update - 修改
const formRef = ref()
const villageList = ref<any[]>([]) // 园区列表

/** 查询园区列表（不区分子园区，取全部） */
const getVillageList = async () => {
  villageList.value = await BuildApi.getVillageList({})
}

/** 空表单 */
const emptyForm = () => ({
  id: undefined,
  villageId: undefined,
  buildNumber: undefined,
  buildName: undefined,
  logo: undefined,
  haveUnit: 0,
  countryId: 0,
  streetId: 1,
  communityId: 1,
  propertyRight: undefined,
  buildArea: undefined,
  propertyArea: undefined,
  rentableArea: undefined,
  selfUseArea: undefined,
  supportingArea: undefined,
  propertyNumber: undefined,
  landNumber: undefined,
  estateNumber: undefined,
  parkingArea: undefined,
  parkingCount: undefined,
  managementArea: undefined,
  roomCount: undefined,
  rentInArea: undefined,
  rentInRoom: undefined,
  revenueTarget: undefined,
  extraConfig: { totalLayer: '', installation: [], info: '' } as any,
  tagInfo: undefined,
  sort: undefined,
  status: 1,
  threeDimensionalFile: undefined,
  threeDimensionalId: undefined,
  dimensionalBgImg: undefined
})
const formData = ref<any>(emptyForm())

const formRules = reactive({
  villageId: [{ required: true, message: '所属园区不能为空', trigger: 'change' }],
  buildNumber: [{ required: true, message: '楼栋编号不能为空', trigger: 'blur' }],
  buildName: [{ required: true, message: '建筑名称不能为空', trigger: 'blur' }],
  propertyRight: [{ required: true, message: '产权性质不能为空', trigger: 'blur' }],
  buildArea: [{ required: true, message: '建筑面积不能为空', trigger: 'blur' }],
  propertyArea: [{ required: true, message: '产权面积不能为空', trigger: 'blur' }],
  sort: [{ required: true, message: '显示顺序不能为空', trigger: 'blur' }]
})

/** 打开抽屉 */
const open = async (status: string, _id?: number, row?: any) => {
  formType.value = status
  activeIndex.value = '0'
  tableData.value = []
  formData.value = emptyForm()
  getVillageList() // 加载园区下拉
  if (status === 'create') {
    title.value = '新建建筑'
  } else {
    title.value = '编辑建筑'
    formData.value = { ...row }
    if (formData.value.tagInfo && typeof formData.value.tagInfo !== 'object') {
      formData.value.tagInfo = JSON.parse(formData.value.tagInfo)
    }
    if (formData.value.revenueTarget && typeof formData.value.revenueTarget !== 'object') {
      tableData.value = JSON.parse(formData.value.revenueTarget)
      tableData.value.forEach((item: any) => (item.status = false))
    }
    if (formData.value.extraConfig && typeof formData.value.extraConfig !== 'object') {
      formData.value.extraConfig = JSON.parse(formData.value.extraConfig)
    }
    if (!formData.value.extraConfig) {
      formData.value.extraConfig = { totalLayer: '', installation: [], info: '' }
    }
  }
  formRef.value?.clearValidate()
  visible.value = true
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗

const emit = defineEmits(['success'])
const confirmClick = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    const data = JSON.parse(JSON.stringify(formData.value))
    data.extraConfig = JSON.stringify(data.extraConfig || {})
    data.tagInfo = JSON.stringify(data.tagInfo)
    // 营收目标仅保留已完成的记录
    data.revenueTarget = tableData.value
      .filter((item: any) => !item.status)
      .map((item: any) => ({ year: item.year, target: item.target }))
    data.revenueTarget = JSON.stringify(data.revenueTarget)
    delete data.tagIdArr
    if (formType.value === 'create') {
      await BuildApi.createBuild(data)
      message.success(t('common.createSuccess'))
    } else {
      await BuildApi.updateBuild(data)
      message.success(t('common.updateSuccess'))
    }
    visible.value = false
    emit('success', formType.value)
  } finally {
    formLoading.value = false
    activeIndex.value = '0'
    tableData.value = []
  }
}

const cancelClick = () => {
  visible.value = false
  activeIndex.value = '0'
  tableData.value = []
}

// 切换选项卡
const tabSelect = (step: number) => {
  activeIndex.value = step === 1 ? String(Number(activeIndex.value) + 1) : String(Number(activeIndex.value) - 1)
}

// 营收目标
const tableData = ref<any[]>([])
const years = ref<any[]>([])
const yearChange = () => {
  const startYear = new Date().getFullYear()
  years.value = []
  for (let i = startYear; i <= startYear + 20; i++) {
    years.value.push({ value: i, label: i })
  }
}
const addTableData = () => {
  yearChange()
  tableData.value.push({ year: new Date().getFullYear(), target: null, status: true })
}
const deleteTableData = (row: any) => {
  const index = tableData.value.indexOf(row)
  if (index !== -1) tableData.value.splice(index, 1)
}
const EndTableData = (row: any) => {
  if (!row.year || !row.target) {
    return message.warning('请填写年份和营收目标~')
  }
  const years = tableData.value.map((item: any) => item.year)
  if (new Set(years).size !== years.length) {
    return message.warning(row.year + '年份的营收目标您已经添加过了哦~')
  }
  row.status = false
}
</script>
