<script setup lang="ts">
import { provide, computed, watch, onMounted } from 'vue'
import { propTypes } from '@/utils/propTypes'
import { ComponentSize, ElConfigProvider } from 'element-plus'
import { useLocaleStore } from '@/store/modules/locale'
import { useWindowSize } from '@vueuse/core'
import { useAppStore } from '@/store/modules/app'
import { setCssVar } from '@/utils'
import { useDesign } from '@/hooks/web/useDesign'
import { normalizeLayout } from '@/utils/layout'

const { variables } = useDesign()

const appStore = useAppStore()

const props = defineProps({
  size: propTypes.oneOf<ComponentSize>(['default', 'small', 'large']).def('default')
})

provide('configGlobal', props)

// 初始化所有主题色
onMounted(() => {
  appStore.setCssVarTheme()
})

const { width } = useWindowSize()

// 切到手机端前记住 PC 版式，避免临时改成侧边栏后回不去
const desktopLayout = ref(normalizeLayout(appStore.getLayout))

// 监听窗口变化
watch(
  () => width.value,
  (width: number) => {
    if (width < 768) {
      if (!appStore.getMobile) {
        desktopLayout.value = normalizeLayout(appStore.getLayout)
        appStore.setMobile(true)
      }
      setCssVar('--left-menu-min-width', '0')
      appStore.setCollapse(true)
      if (normalizeLayout(appStore.getLayout) !== 'sidebar-nav') {
        // 移动端只用侧边栏，不写入缓存，避免覆盖用户选择的 PC 版式
        appStore.setLayout('sidebar-nav', false)
      }
    } else {
      if (appStore.getMobile) {
        appStore.setMobile(false)
        appStore.setCollapse(false)
        appStore.setLayout(desktopLayout.value)
      }
      setCssVar('--left-menu-min-width', '64px')
    }
  },
  {
    immediate: true
  }
)

// 多语言相关
const localeStore = useLocaleStore()

const currentLocale = computed(() => localeStore.currentLocale)
</script>

<template>
  <ElConfigProvider
    :namespace="variables.elNamespace"
    :locale="currentLocale.elLocale"
    :message="{ max: 5 }"
    :size="size"
  >
    <slot></slot>
  </ElConfigProvider>
</template>
