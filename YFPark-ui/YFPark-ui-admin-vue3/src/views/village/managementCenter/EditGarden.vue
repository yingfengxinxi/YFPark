<!--
 * This file is part of YFPark SmartPark.
 *
 * @description  萤丰智慧园区
 * @link  https://sdyingfeng.com
 * @contact  https://sdyingfeng.com 7*12 9:00-21:00
-->
<template>
  <!-- 园区编辑 -->
  <el-drawer v-model="editGardenShow" direction="rtl" size="70%" :title="title">
    <!-- <template #header>
      <h4>s by slot</h4>
    </template> -->
    <template #default>
      <el-form ref="formRef" :model="formData" label-position="top" :rules="formRules" label-width="100px"
        v-loading="formLoading">
        <el-card class="!rounded-[4px] w-[100%] box-border font-size-[14px]"
          style="border: 1px solid #f0f0f0 !important" shadow="never">
          <template #header>
            <span class="font-size-[14px]"> 基本信息 </span>
          </template>
          <el-row :gutter="20">
            <el-col :span="12">
              <el-form-item label="项目名称" prop="name">
                <el-input v-model="formData.name" placeholder="请输入项目名称" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="项目简称" prop="shortName">
                <el-input v-model="formData.shortName" placeholder="请输入项目简称" />
              </el-form-item>
            </el-col>

            <el-col :span="12">
              <el-form-item label="归属地" prop="districtId">
                <el-cascader ref="mycascader" v-model="formData.districtId" :options="areaList" :props="defaultProps"
                  class="w-1/1" clearable filterable placeholder="请选择城市" @change="changeCasc()" />
              </el-form-item>
            </el-col>
            <!-- <el-col :span="12"><el-form-item label="项目标签">
                <el-select v-model="formData.tagIdArr" multiple placeholder="请选择项目标签">
                  <el-option v-for="item in typeList" :key="item.value" :label="item.label" :value="item.value" />
                  <template #footer>
                    <el-button type="primary" size="small" @click="add_tagInfo">添加</el-button>
                  </template>
                </el-select>
              </el-form-item>
            </el-col> -->
            <el-col :span="12">
              <el-form-item label="详细地址" prop="address">
                <div class="relative w-1/1">
                  <el-input v-model="formData.address" placeholder="请输入详细地址" />
                  <div v-if="mapEnabled" class="absolute top-0 right-0 w-[100%] h-full z-10 cursor-pointer"
                    @click="selectAddress"></div>
                </div>
              </el-form-item>
            </el-col>

            <!-- <el-col :span="12"><el-form-item label="集团子类型" prop="groupType">
                <el-select v-model="formData.groupType" placeholder="请选择集团子类型">
                  <el-option label="产业园区" value="1" />
                  <el-option label="实体企业" value="2" />
                </el-select>
              </el-form-item>
            </el-col> -->
            <el-col :span="12">
              <el-form-item label="显示顺序" prop="sort">
                <el-input type="number" v-model="formData.sort" placeholder="请输入显示顺序" />
              </el-form-item>
            </el-col>
            <el-col :span="12">
              <el-form-item label="项目介绍" prop="describe">
                <el-input :rows="3" type="textarea" v-model="formData.describe" placeholder="请输入项目简介" />
              </el-form-item>
            </el-col>
            <!-- <el-col :span="12">
              <el-form-item label="园区概况图片1" prop="parkOverview">
                <UploadImg v-model="formData.parkOverview" height="80px" width="80px" />
              </el-form-item>
            </el-col> -->
            <!-- <el-col :span="24">
              <el-form-item label="项目详细">
                <Editor v-model:modelValue="formData.detailText" />
              </el-form-item>
            </el-col> -->
          </el-row>
        </el-card>
        <el-form-item label="" prop="buildList" v-if="formType == 'create'">
          <el-card class="!rounded-[4px] w-[100%] box-border font-size-[14px] m-t-[20px]"
            style="border: 1px solid #f0f0f0 !important" shadow="never">
            <template #header>
              <span class="font-size-[14px]"><span style="color: red;margin-right: 4px;">*</span>楼宇管理 </span>
            </template>
            <el-row :gutter="10">
              <el-col :span="4" v-for="(item, index) in formData.buildList" :key="index"
                @click="editParkFloor(item, index)">
                <div
                  class="!flex justify-around flex-col !w-[100%] h-[100px] b-rd-[8px] border border-solid border-[#e5e5e5] cursor-pointer !p-[20px] box-border">
                  <div class="">{{ item.name }}</div>
                  <div class="text-right">{{ item.layerList.length }} 层</div>
                </div>
              </el-col>
              <el-col :span="4" class="">
                <div
                  class="!w-[100px] h-[100px] b-rd-[8px] flex justify-center flex-items-center border border-solid border-[#e5e5e5] cursor-pointer"
                  @click="addParkBuilding()">
                  <Icon class="" icon="ep:plus" :size="32" color="#666666" />
                </div>
              </el-col>
            </el-row>
            <el-drawer v-model="addParkBuildingShow" :title="ParkBuildingTitle" :append-to-body="true">
              <el-form ref="addParkBuildingFormRef" :model="addParkBuildingFormData" label-position="top"
                :rules="addParkBuildingFormRules" label-width="100px" v-loading="addParkformLoading">
                <el-form-item label="楼宇编号" prop="number">
                  <el-input v-model="addParkBuildingFormData.number" placeholder="请输入......" />
                </el-form-item>
                <el-form-item label="楼宇名称" prop="name">
                  <el-input v-model="addParkBuildingFormData.name" placeholder="请输入......" />
                </el-form-item>
                <el-form-item label="显示顺序" prop="sort">
                  <el-input type="number" v-model="addParkBuildingFormData.sort" placeholder="请输入......" />
                </el-form-item>
                <template v-if="!buildingDataList.length">
                  <el-form-item label="楼层" prop="ground">
                    <el-input v-model="addParkBuildingFormData.ground" placeholder="请输入......">
                      <template #prepend>
                        <span class="c-[#929292]">地面</span>
                      </template>
                      <template #append>
                        <span class="c-[#929292]">层</span>
                      </template>
                    </el-input>
                  </el-form-item>
                  <el-form-item label="" prop="underground">
                    <el-input v-model="addParkBuildingFormData.underground" placeholder="请输入......">
                      <template #prepend>
                        <span class="c-[#929292]">地下</span>
                      </template>
                      <template #append>
                        <span class="c-[#929292]">层</span>
                      </template>
                    </el-input>
                  </el-form-item>
                  <el-form-item label="每层房间数" prop="roomNumber">
                    <el-input v-model="addParkBuildingFormData.roomNumber" placeholder="请输入......" />
                  </el-form-item>
                  <el-form-item>
                    <el-button class="w-[100%] m-t-[20px]" type="primary" :disabled="addParkBuildingDisabled"
                      @click="generate">生成</el-button>
                  </el-form-item>
                </template>

                <div v-if="buildingDataList.length">
                  <el-row justify="space-between">
                    <el-col :span="10">楼层 </el-col>
                    <el-col :span="8" class="text-right"><el-link class="!c-[#3288F3]"
                        @click="resetBuillage">重新生成</el-link></el-col>
                  </el-row>
                  <div class="villageDataList p-[20px] bg-[#F7F7F7] b-rd-[8px] m-t-[20px]">
                    <div class="length">共{{ buildingDataList.length }}层</div>
                    <div class="item" v-for="(item, index) in buildingDataList" :key="index">
                      <el-row :gutter="20" class="m-t-[20px] bg-[#fff] p-[20px] p-t-[12px] p-b-[12px] b-rd-[8px]"
                        justify="space-between">
                        <el-col :span="16" class="icon flex flex-items-center">
                          <Icon icon="fa-solid:bars" :size="16" color="#666666" class="m-r-[10px]" />
                          {{ item.name }}
                        </el-col>
                        <el-col :span="2">
                          <div class="flex justify-end flex-items-center">
                            <el-popover placement="top" :visible="item.anotherNameShow" :width="400" trigger="click">
                              <template #reference>
                                <Icon icon="ep:edit-pen" :size="16" color="#3288F3" @click="showAnotherName(index)"
                                  class="m-r-[10px] cursor-pointer" />
                              </template>
                              <el-form label-width="auto" class="demo-ruleForm">
                                <el-form-item>
                                  <el-input v-model="anotherName" type="text" placeholder="自定义标题" autocomplete="off" />
                                </el-form-item>
                                <el-form-item>
                                  <el-button @click="anotherNameColse(index)">取消</el-button>
                                  <el-button type="primary" @click="anotherNameSubmit(index)">确定</el-button>
                                </el-form-item>
                              </el-form>
                            </el-popover>

                            <Icon icon="ep:close" :size="16" color="#3288F3" class="m-l-[15px] cursor-pointer"
                              @click="deleteBuillding(index)" />
                          </div>
                        </el-col>
                      </el-row>
                      <template v-if="item.roomList && item.roomList.length">
                        <div v-for="(itemRoom, indexRoom) in item.roomList" :key="indexRoom" class="m-l-[20px]">
                          <el-row :gutter="20" class="m-t-[20px] bg-[#fff] p-[20px] p-t-[12px] p-b-[12px] b-rd-[8px]"
                            justify="space-between">
                            <el-col :span="16" class="icon flex flex-items-center">
                              <Icon icon="fa:building" :size="16" color="#666666" class="m-r-[10px]" />
                              {{ itemRoom.name }}
                            </el-col>
                            <el-col :span="2">
                              <div class="flex justify-end flex-items-center">
                                <el-popover placement="top" :visible="itemRoom.anotherNameShow" :width="400"
                                  trigger="click">
                                  <template #reference>
                                    <Icon icon="ep:edit-pen" :size="16" color="#3288F3"
                                      @click.stop="showAnotherName(index, indexRoom)" class="m-r-[10px]" />
                                  </template>
                                  <el-form label-width="auto" class="demo-ruleForm">
                                    <el-form-item>
                                      <el-input v-model="anotherName" type="text" placeholder="自定义标题"
                                        autocomplete="off" />
                                    </el-form-item>
                                    <el-form-item>
                                      <el-button @click="anotherNameColse(index, indexRoom)">取消</el-button>
                                      <el-button type="primary"
                                        @click="anotherNameSubmit(index, indexRoom)">确定</el-button>
                                    </el-form-item>
                                  </el-form>
                                </el-popover>

                                <Icon icon="ep:close" :size="16" color="#3288F3" class="m-l-[15px]"
                                  @click="deleteBuillding(index, indexRoom)" />
                              </div>
                            </el-col>
                          </el-row>
                        </div>
                      </template>
                    </div>
                  </div>
                </div>
              </el-form>
              <template #footer>
                <div style="flex: auto">
                  <el-button @click="addParkBuildingShow = false">取消</el-button>
                  <el-button type="primary" @click="confirmClickBuild">保存</el-button>
                </div>
              </template>
            </el-drawer>
          </el-card>
        </el-form-item>

        <!-- <el-card class="!rounded-[4px] w-[100%] box-border font-size-[14px] m-t-[20px]"
          style="border: 1px solid #f0f0f0 !important" shadow="never">
          <template #header>
            <span class="font-size-[14px]">
              图片<span class="c-[#929292] m-l-[20px]">推荐上传16：9比例的图片，用于招商大厦封面图</span>
            </span>
          </template> -->
          <!-- 修复：使用 v-model 绑定一个确保存在的属性，通过 getter/setter 或确保 extraConfig 存在 -->
          <!-- <UploadImgs :drag="true" v-model="formData.extraConfig.iamges" height="100px" width="100px" />
        </el-card> -->
        <!-- <el-card
          class="!border-rd-4px w-100% box-border font-size-14px m-t-20px"
          style="border: 1px solid #f0f0f0 !important"
          shadow="never"
        >
          <el-tabs class="demo-tabs">
            <el-tab-pane label="3D模型" name="first">User</el-tab-pane>
            <el-tab-pane label="2D鸟瞰图" name="second">Config</el-tab-pane>
          </el-tabs>
        </el-card> -->
      </el-form>
    </template>
    <template #footer>
      <div style="flex: auto">
        <el-button @click="cancelClick" :loading="formLoading">取消</el-button>
        <el-button type="primary" :loading="formLoading" @click="confirmClick">保存</el-button>
      </div>
    </template>
  </el-drawer>
  <TagVillageForm ref="formRef_tagInfo" @success="getTypeList" />

  <InvestmenDialog ref="investmenDialogRef" @success="handleSuccess" />
  <BaiduMap ref="BaiduMapRef" @success="submitAddress" />
</template>
<script setup lang="ts">
defineOptions({ name: 'EditGarden' })
const message = useMessage() // 消息弹窗
import BaiduMap from '@/components/BaiduMap/index.vue'
import { getMapClientConfig, loadMapSdk } from '@/utils/map'
import * as AreaApi from '@/api/system/area'
import { defaultProps } from '@/utils/tree'
import InvestmenDialog from './InvestmenDialog.vue'
import { TagVillageApi } from '@/api/bus/tag/village'
import { BuildApi } from '@/api/bus/village'
import TagVillageForm from '@/views/setting/village/TagVillageForm.vue'
const { t } = useI18n() // 国际化
const editGardenShow = ref(false)
const addParkBuildingShow = ref(false)
const ParkBuildingTitle = ref('添加楼宇')
const title = ref('新增园区')
const formLoading = ref(false) // 表单的加载中：1）修改时的数据加载；2）提交的按钮禁用
const areaList = ref<any[]>([]) // 地区列表
const buildingDataList = ref([] as any[])
const formData = ref<any>({})

// 添加一个计算属性来确保 extraConfig 和 iamges 存在
const ensureExtraConfig = () => {
  if (!formData.value.extraConfig) {
    formData.value.extraConfig = {}
  }
  if (!formData.value.extraConfig.iamges) {
    formData.value.extraConfig.iamges = []
  }
}

const anotherName = ref('') //别名

const addParkBuildingFormData = ref<any>({
  name: undefined,
  number: undefined,
  underground: undefined,
  ground: undefined,
  roomNumber: undefined,
  sort: 1
})
const validateUnderground = (_rule: any, value: any, callback: any) => {
  if (value > 10) {
    callback(new Error('地下楼层不能超过10层'))
  } else if (value == 0) {
    callback()
  } else {
    callback()
  }
}
const addParkBuildingFormRules = reactive({
  number: [
    // {
    //   pattern: /^(?:[1-9][0-9]*)$/,
    //   message: '输入整数',
    //   trigger: 'blur'
    // }
    { required: true, message: '楼宇编号不能为空', trigger: 'blur' }
  ],
  name: [{ required: true, message: '楼宇名称不能为空', trigger: 'blur' }],
  sort: [{ required: true, message: '显示顺序不能为空', trigger: 'blur' }],
  ground: [{ required: true, pattern: /^(?:[1-9][0-9]*)$/, message: '输入整数', trigger: 'blur' }],
  underground: [
    { required: true, pattern: /^(?:[0-9][0-9]*)$/, message: '输入整数', trigger: 'blur' },
    {
      validator: validateUnderground,
      message: '地下楼层不能超过10层',
      trigger: 'blur'
    }
  ],
  roomNumber: [{ pattern: /^(?:[1-9][0-9]*)$/, message: '输入整数', trigger: 'blur' }]
})
const formRules = reactive({
  name: [{ required: true, message: '园区名称不能为空', trigger: 'blur' }],
  shortName: [{ required: true, message: '园区简称不能为空', trigger: 'blur' }],
  districtId: [{ required: true, message: '归属地不能为空', trigger: 'blur' }],
  address: [{ required: true, message: '详细地址不能为空', trigger: 'blur' }],
  buildList: [{ required: true, message: '楼宇不能为空', trigger: 'blur' }],
  groupType: [{ required: true, message: '集团子类型不能为空', trigger: 'blur' }],
  sort: [{ required: true, message: '显示顺序不能为空', trigger: 'blur' }],
  describe: [{ required: true, message: '项目简介不能为空', trigger: 'blur' }],
  parkOverview: [{ required: true, message: '园区概况图片不能为空', trigger: 'change' }]
})
//点击地图选择详细地址
const BaiduMapRef = ref()
const mapEnabled = ref(false)
const selectAddress = (_data: any) => {
  console.log(formData.value.lat, formData.value.lng, '============')
  if (!formData.value.districtId) {
    return message.error('请选择地区')
  }
  BaiduMapRef.value.open({
    districtTxt: formData.value.districtTxt,
    lat: formData.value.lat || undefined,
    lng: formData.value.lng || undefined
  })
}
const submitAddress = (data: any) => {
  formData.value.address = data.address
  formData.value.lng = data.lng
  formData.value.lat = data.lat
}
const formRef = ref() // 表单 Ref
const formType = ref('') // 表单的类型：create - 新增；update - 修改
function cancelClick() {
  editGardenShow.value = false
}
const addParkformLoading = ref(false)
const addParkBuildingFormRef = ref() // 表单 Ref
const generate = async () => {
  await addParkBuildingFormRef.value.validate()
  buildingDataList.value = []
  addParkformLoading.value = true
  const buildingData = ref([] as any[])
  for (let i = 1; i <= addParkBuildingFormData.value.ground; i++) {
    buildingData.value.push({
      name: i.toString(),
      number: i,
      roomList: [],
      sort: 0
    })
    for (let a = 1; a <= addParkBuildingFormData.value.roomNumber; a++) {
      const name = a
        .toString()
        .padStart(
          addParkBuildingFormData.value.roomNumber.length > 1
            ? addParkBuildingFormData.value.roomNumber.length
            : '2',
          '0'
        )
      buildingData.value[i - 1].roomList.push({
        name: i.toString() + name,
        number: Number(i + name),
        sort: 0
      })
    }
  }
  const undergroundList = ref([] as any[])
  for (let u = 1; u <= addParkBuildingFormData.value.underground; u++) {
    undergroundList.value.push({
      name: 'B' + u.toString(),
      number: Number('-' + u.toString()),
      sort: 0
    })
  }
  buildingDataList.value = buildingData.value.concat(undergroundList.value)
  addParkformLoading.value = false
}

const mycascader = ref()
const changeCasc = () => {
  // if (mycascader.value.getCheckedNodes()[0].data.level == 3) {
  formData.value.provinceId = mycascader.value.getCheckedNodes()[0].pathValues[0]
  formData.value.cityId = mycascader.value.getCheckedNodes()[0].pathValues[1]
  formData.value.districtId = mycascader.value.getCheckedNodes()[0].pathValues[2]
  formData.value.districtTxt = mycascader.value.getCheckedNodes()[0].text
  // }
  // this.$nextTick(() => {
  //   let thsAreaCode = this.$refs['mycascader'].checkedValue
  //   this.form.organizationId = thsAreaCode[thsAreaCode.length - 1] // 取数组的最后一个
  // })
}

const addParkBuildingDisabled = computed(() => {
  if (
    addParkBuildingFormData.value.name &&
    addParkBuildingFormData.value.underground &&
    addParkBuildingFormData.value.ground
  ) {
    return false
  } else {
    return true
  }
})

const formRef_tagInfo = ref()
const add_tagInfo = () => {
  formRef_tagInfo.value.open('create')
}

/** 打开抽屉 */
const open = async (status: string, id?: number, form?: any) => {
  console.log(status, id, form, '================')
  formType.value = status
  editGardenShow.value = true
  resetForm()
  // 预加载地图 SDK；地图关闭时静默降级，详细地址允许手动填写
  getMapClientConfig()
    .then((config) => {
      mapEnabled.value = !!config?.enabled
      if (config?.enabled) loadMapSdk().catch(() => {})
    })
    .catch(() => {
      mapEnabled.value = false
    })
  if (status == 'create') {
    title.value = '新增园区 '
  } else {
    title.value = '编辑园区 '
    // if (typeof form.roomStatusColor == 'string') {
    //   form.roomStatusColor = JSON.parse(form.roomStatusColor)
    // }
    form.roomStatusColor =
      typeof form.roomStatusColor == 'string'
        ? JSON.parse(form.roomStatusColor)
        : form.roomStatusColor
    form.tagIdArr = typeof form.tagIdArr == 'string' ? JSON.parse(form.tagIdArr) : form.tagIdArr

    // 修复：解析 extraConfig 并确保对象存在且有 iamges 字段
    if (typeof form.extraConfig == 'string') {
      form.extraConfig = JSON.parse(form.extraConfig)
    }
    // 确保 extraConfig 对象存在
    if (!form.extraConfig) {
      form.extraConfig = {}
    }
    // 确保 iamges 字段存在（避免模板中访问 undefined）
    if (!form.extraConfig.iamges) {
      form.extraConfig.iamges = []
    }

    formData.value = form
    // formLoading.value = true
    // try {
    //   // formData.value = await BuildApi.getBuild(id)
    // } finally {
    //   formLoading.value = false
    // }
  }
  // 确保 extraConfig 存在
  ensureExtraConfig()
}

const anotherNameColse = (num: any, itemRoom: any) => {
  if (itemRoom >= 0) {
    buildingDataList.value[num].roomList[itemRoom].anotherNameShow = false
  } else {
    buildingDataList.value[num].anotherNameShow = false
  }
  anotherName.value = ''
}

const showAnotherName = (num: any, itemRoom: any) => {
  if (itemRoom >= 0) {
    buildingDataList.value[num].roomList[itemRoom].anotherNameShow = true
    buildingDataList.value.forEach((item, index) => {
      if (num != index) {
        if (item.roomList) {
          item.roomList.forEach((room: any) => {
            if (room.anotherNameShow) {
              room.anotherNameShow = false
            }
          })
        }
      }
    })
  } else {
    buildingDataList.value[num].anotherNameShow = true
    buildingDataList.value.forEach((item, index) => {
      if (num != index) {
        item.anotherNameShow = false
      }
    })
  }
  anotherName.value = ''
}

const anotherNameSubmit = async (num: any, itemRoom: any) => {
  if (itemRoom >= 0) {
    buildingDataList.value[num].roomList[itemRoom].name =
      buildingDataList.value[num].roomList[itemRoom].number + '(' + anotherName.value + ')'
  } else {
    buildingDataList.value[num].name =
      buildingDataList.value[num].number + '(' + anotherName.value + ')'
  }
  anotherNameColse(num, itemRoom)
}

const deleteBuillding = async (num: any, itemRoom: any) => {
  if (itemRoom >= 0) {
    buildingDataList.value[num].roomList.splice(itemRoom, 1)
  } else {
    buildingDataList.value.splice(num, 1)
  }
}

const resetBuillage = async () => {
  buildingDataList.value = []
  addParkBuildingFormData.value.ground = undefined
  addParkBuildingFormData.value.underground = undefined
  addParkBuildingFormData.value.roomNumber = undefined
}

const initData = async () => {
  // 加载区域数据
  areaList.value = await AreaApi.getAreaTree()
}
/** 获取标签列表 **/
const typeList = ref<any[]>([])
const getTypeList = async () => {
  const data = await TagVillageApi.getTagVillagList()
  typeList.value = data.map((item: any) => {
    return {
      value: item.id,
      label: item.name
    }
  })
}

const handleSuccess = (data: any) => {
  ensureExtraConfig()
  formData.value.extraConfig.department_id = data.id
  formData.value.extraConfig.department_txt = data.name
}

const addParkBuilding = async (id?: number) => {
  if (id) {
    ParkBuildingTitle.value = '编辑楼宇'
  } else {
    if (formData.value.buildList && formData.value.buildList.length >= 3) {
      return message.warning('更多房源导入请在“房源管理“中使用excel表格导入。')
    }
    ParkBuildingTitle.value = '添加楼宇'
  }
  addParkBuildingShow.value = true
  addParkBuildingFormData.value = {
    id: id,
    name: undefined,
    number: undefined,
    sort: 0,
    roomList: []
  }
  buildingDataList.value = []
}
const addParkBuildingIndex = ref()
const editParkFloor = async (item: any, index: any) => {
  ParkBuildingTitle.value = '编辑楼层'
  addParkBuildingFormData.value = {
    name: item.name,
    number: item.number,
    sort: item.sort,
    roomList: item.layerList
  }
  buildingDataList.value = item.layerList
  addParkBuildingIndex.value = index
  console.log(item, 'item', buildingDataList.value)
  addParkBuildingShow.value = true
}

const investmenDialogRef = ref()
const showPerson = async () => {
  ensureExtraConfig()
  if (formData.value.extraConfig.department_id) {
    investmenDialogRef.value.open(
      formData.value.extraConfig.department_id,
      formData.value.extraConfig.department_txt
    )
  } else {
    investmenDialogRef.value.open()
  }
}
const clearPerson = () => {
  ensureExtraConfig()
  formData.value.extraConfig.department_id = undefined
  formData.value.extraConfig.department_txt = ''
}

const emit = defineEmits(['success']) // 定义 success 事件，用于操作成功后的回调
const confirmClick = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    const data = JSON.parse(JSON.stringify(formData.value))
    data.roomStatusColor = JSON.stringify(data.roomStatusColor)
    data.tagIdArr = JSON.stringify(data.tagIdArr)
    data.extraConfig = JSON.stringify(data.extraConfig)

    console.log('====data====', data)
    if (formType.value === 'create') {
      await BuildApi.createvillage(data)
      message.success('添加成功请点击左上角选择项目')
      formLoading.value = false
      editGardenShow.value = false
    } else {
      await BuildApi.updatevillage(data)
      message.success(t('common.updateSuccess'))
      formLoading.value = false
      editGardenShow.value = false
    }
    emit('success', formType.value)
  } finally {
    formLoading.value = false
  }
}

const confirmClickBuild = async () => {
  if (!buildingDataList.value.length) {
    message.error('请先生成楼层信息~')
    return
  }
  if (formData.value.buildList === undefined) {
    formData.value.buildList = []
  }
  let list = {
    number: addParkBuildingFormData.value.number,
    name: addParkBuildingFormData.value.name,
    layerList: buildingDataList.value,
    sort: addParkBuildingFormData.value.sort
  }
  if (typeof addParkBuildingIndex.value == 'number') {
    formData.value.buildList[addParkBuildingIndex.value] = list
    addParkBuildingIndex.value = null
  } else {
    formData.value.buildList.push(list)
  }
  addParkBuildingShow.value = false
}
/** 初始化 **/
onMounted(() => {
  initData()
  getTypeList()
  // defaultProps.emitPath = true
})
defineExpose({ open }) // 提供 open 方法，用于打开弹窗
/** 重置表单 */
const resetForm = () => {
  formData.value = {
    id: undefined, //编号,示例值(3871)
    name: undefined, //项目名称,示例值(张三)
    shortName: undefined, //项目名称缩写,示例值(芋艿)
    describe: undefined, //项目介绍
    districtTxt: undefined, //项目省市区地址
    address: undefined, //详细地址
    lat: undefined, //经度
    lng: undefined, //纬度
    managementArea: undefined, //管理面积
    rentableArea: undefined, //可招商面积
    roomRentableCount: undefined, //可招商房源数量
    roomCount: undefined, //总房源数量,
    tagIdArr: [],
    groupType: undefined, //集团子类型
    sort: undefined, //显示顺序
    wechatNumber: undefined, //项目公众号的微信号
    status: 1, //状态
    threeDimensionalFile: undefined, //3D模型
    threeDimensionalId: undefined, //3D模型id
    dimensionalBgImg: undefined, //楼宇图片
    roomStatusColor: [
      {
        color: '#a9dcfd',
        isCustom: 0,
        limit: 0,
        title: '空置中',
        type: 'vacant'
      },
      {
        color: '#1890ff',
        isCustom: 0,
        limit: 0,
        title: '招商中',
        type: 'investment'
      },
      {
        color: '#ce9ced',
        isCustom: 0,
        limit: 0,
        title: '已锁定',
        type: 'lock'
      },
      {
        color: '#67C23A',
        isCustom: 0,
        limit: 0,
        title: '已出租',
        type: 'leased'
      },
      {
        color: '#fecb85',
        isCustom: 0,
        limit: 90,
        title: '90日内到期',
        type: 'expire'
      },
      {
        color: '#fdac93',
        isCustom: 0,
        limit: 30,
        title: '30日内到期',
        type: 'expire'
      },
      {
        color: '#FFA940',
        isCustom: 0,
        limit: 0,
        title: '拖欠经营',
        type: 'overdue'
      },
      {
        color: '#ff7875',
        isCustom: 0,
        limit: 0,
        title: '已到期',
        type: 'expired'
      },
      {
        color: '#5cdbd3',
        isCustom: 0,
        limit: 0,
        title: '已预定',
        type: 'reserved'
      },
      {
        color: '#bfbfbf',
        isCustom: 0,
        limit: 0,
        title: '已出售',
        type: 'sold'
      }

    ], //房源到期的颜色值数组
    orgId: 1, //当前管理的机构id
    countryId: 0, //国家id
    provinceId: undefined, //省id
    cityId: undefined, //市id
    districtId: undefined, //区id
    streeId: 1, //街道/乡镇id
    communityId: 1, //社区、村id
    roomMinPrice: undefined, //房间最低单价
    roomAveragePrice: undefined, //房间平均单价
    trafficInfo: undefined, //附近公交交通相关信息
    extraConfig: {
      completedTime: undefined,
      floor_height: undefined,
      ownerName: undefined,
      ownerCost: undefined,
      parkingNumber: undefined,
      parkingMonthlyRent: undefined,
      airConditioner: undefined,
      airConditionerCost: undefined,
      airConditionerTime: undefined,
      elevator: undefined,
      network: undefined,
      settledEnterprise: undefined,
      attractInvestmentTime: undefined,
      department_id: undefined,
      department_txt: undefined,
      iamges: [] // 修复：添加 iamges 字段初始值
    }, //额外扩展配置
    vrLink: undefined, //vr链接
    video: undefined, //视频地址
    vrVideoSort: 0, //vr视频排序
    monthHits: 0, //月浏览量
    microServiceConfig: undefined, //围绕项目服务的子项目配置信息
    buildList: []
  }
  ensureExtraConfig()
  formRef.value?.resetFields()
}
</script>
<style scoped lang="scss">
::v-deep .el-drawer.rtl {
  background: #6aabc5;
}

.investmen-personne {
  width: 100%;
  // border: 1px solid #d9d9d9;
  border-radius: var(--el-input-border-radius, var(--el-border-radius-base));
  padding: 5px 18px 4px 5px;
  cursor: pointer;
  line-height: 1.7;
  position: relative;
  box-shadow: 0 0 0 1px var(--el-input-border-color, var(--el-border-color)) inset;
}

.closeCircle {
  position: absolute;
  right: 2px;
  top: 0;
  height: 100%;
  display: flex;
  align-items: center;
  font-size: 16px;
  cursor: pointer;
}
</style>
