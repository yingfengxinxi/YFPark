// 园区静态展示数据：项目无后端接口，直接修改此文件即可替换大屏内容

// 园区基础信息
export const parkBase = {
  name: '萤丰智慧园区',
  enName: 'YINGFENG SMART PARK',
  slogan: '数字经济 · 智能制造 · 生物医药',
  address: '济南市高新区萤丰大道 1 号',
  phone: '0531-8888 6666',
  email: 'service@yfpark.com',
  intro:
    '园区位于济南高新区核心区，占地 320 亩、建筑面积 46 万㎡，聚焦数字经济、智能制造、生物医药三大产业，布局研发办公、科技孵化、中试转化、产业加速四大功能区，提供人才、金融、政务、生活全周期服务。'
}

// 顶部核心指标
export const kpiList = [
  { label: '年度园区产值', value: '68.5', unit: '亿元' },
  { label: '企业入驻率', value: '92', unit: '%' },
  { label: '在园员工', value: '5600', unit: '人' },
  { label: '知识产权', value: '860', unit: '件' }
]

// 园区概况信息
export const overviewItems = [
  { label: '区位交通', value: '高新区核心区，紧邻地铁 3 号线' },
  { label: '园区规模', value: '占地 320 亩 / 建面 46 万㎡' },
  { label: '产业定位', value: '数字经济 · 智能制造 · 生物医药' },
  { label: '功能布局', value: '研发办公 / 科技孵化 / 中试转化 / 产业加速' }
]

// 园区功能
export const functions = [
  { icon: '研', name: '研发办公', desc: '12 层研发大楼，空间弹性分割' },
  { icon: '孵', name: '科技孵化', desc: '苗圃—孵化—加速全周期培育' },
  { icon: '试', name: '中试转化', desc: '共享实验室与中试车间' },
  { icon: '加', name: '产业加速', desc: '高成长企业专项空间与政策' },
  { icon: '才', name: '人才服务', desc: '公寓、招聘、培训、落户' },
  { icon: '金', name: '金融赋能', desc: '产业基金、银企对接、融资辅导' },
  { icon: '政', name: '政务代办', desc: '工商注册、税务、政策申报' },
  { icon: '配', name: '生活配套', desc: '餐饮、健身、商业、班车' }
]

// 园区荣誉
export const honors = ['国家级科技企业孵化器', '省级数字经济示范园区', '省级绿色低碳园区', '市级优秀双创载体']

// 产业分布（单位：%）
export const industryData = [
  { name: '数字经济', value: 35 },
  { name: '智能制造', value: 24 },
  { name: '生物医药', value: 18 },
  { name: '现代服务', value: 13 },
  { name: '新能源', value: 10 }
]

// 楼宇载体
export const buildings = [
  { name: '1# 研发大楼', desc: '研发办公 / 12 层', area: '6.8 万㎡', occupancy: 95, left: '48%', top: '34%' },
  { name: '2# 科技孵化器', desc: '孵化加速 / 8 层', area: '4.2 万㎡', occupancy: 88, left: '63%', top: '46%' },
  { name: '3# 人才公寓', desc: '精装公寓 / 800 套', area: '5.6 万㎡', occupancy: 91, left: '38%', top: '58%' },
  { name: '4# 配套商业', desc: '餐饮零售 / 3 层', area: '2.4 万㎡', occupancy: 86, left: '73%', top: '63%' }
]

// 入驻企业统计
export const enterpriseStats = [
  { label: '高新技术企业', value: 42, unit: '家' },
  { label: '专精特新企业', value: 18, unit: '家' },
  { label: '规模以上企业', value: 36, unit: '家' },
  { label: '上市 / 挂牌', value: 6, unit: '家' }
]

// 代表企业
export const companies = ['云启科技', '智联数据', '华康生物', '瑞能新能源', '创想智能', '安泰服务', '星辰电子', '绿源环保']

// 运营趋势
export const trendData = {
  months: ['6月', '7月', '8月', '9月', '10月', '11月'],
  output: [52.1, 55.6, 58.3, 61.2, 64.8, 68.5], // 月度产值（亿元）
  occupancy: [86, 88, 89, 90, 91, 92] // 企业入驻率（%）
}

// 配套服务
export const services = [
  { icon: '会', name: '会议中心', desc: '12 间智能会议室' },
  { icon: '寓', name: '人才公寓', desc: '800 套精装公寓' },
  { icon: '餐', name: '园区餐厅', desc: '2000 人同时就餐' },
  { icon: '健', name: '运动中心', desc: '健身房 / 篮球馆' },
  { icon: '车', name: '通勤班车', desc: '6 条线路直达市区' },
  { icon: '商', name: '商业街区', desc: '便利店 / 咖啡 / 银行' }
]

// 园区动态
export const newsList = [
  { date: '11-18', tag: '园区动态', title: '园区中试共享平台正式投用，首批 6 家企业入驻' },
  { date: '11-15', tag: '招商资讯', title: '数字经济产业园二期招商启动，诚邀优质企业入驻' },
  { date: '11-12', tag: '政策解读', title: '高新区人才补贴落地，最高 50 万元安家补贴' },
  { date: '11-08', tag: '企业服务', title: '园区“金融下午茶”举办，8 家服务机构现场对接' },
  { date: '11-05', tag: '园区荣誉', title: '园区获评“省级数字经济示范园区”' },
  { date: '11-03', tag: '招商资讯', title: '3 家国家高新技术企业签约入驻研发大楼' },
  { date: '10-30', tag: '企业服务', title: '园区知识产权服务站揭牌，提供一站式申报辅导' },
  { date: '10-26', tag: '园区动态', title: '人才公寓二期交付，新增 400 套精装房源' },
  { date: '10-22', tag: '政策解读', title: '研发费用加计扣除新政宣讲会开启报名' },
  { date: '10-18', tag: '配套升级', title: '商业街新增咖啡、健身等 12 家品牌门店' },
  { date: '10-12', tag: '园区荣誉', title: '园区入选市级数字经济产业集聚区' }
]
