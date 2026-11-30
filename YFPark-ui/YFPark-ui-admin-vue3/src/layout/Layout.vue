<script lang="tsx">
import { computed, defineComponent, unref } from 'vue'
import { useAppStore } from '@/store/modules/app'
import { Backtop } from '@/components/Backtop'
import { Setting } from '@/layout/components/Setting'
import { useRenderLayout } from './components/useRenderLayout'
import { useDesign } from '@/hooks/web/useDesign'
import { getLayoutRenderMode } from '@/utils/layout'

const { getPrefixCls } = useDesign()

const prefixCls = getPrefixCls('layout')

const appStore = useAppStore()

// 是否是移动端
const mobile = computed(() => appStore.getMobile)

// 菜单折叠
const collapse = computed(() => appStore.getCollapse)

const layout = computed(() => appStore.getLayout)

const handleClickOutside = () => {
  appStore.setCollapse(true)
}

const renderLayout = () => {
  switch (getLayoutRenderMode(unref(layout))) {
    case 'classic':
      const { renderClassic } = useRenderLayout()
      return renderClassic()
    case 'topLeft':
      const { renderTopLeft } = useRenderLayout()
      return renderTopLeft()
    case 'top':
      const { renderTop } = useRenderLayout()
      return renderTop()
    case 'cutMenu':
      const { renderCutMenu } = useRenderLayout()
      return renderCutMenu()
    default:
      break
  }
}

export default defineComponent({
  name: 'Layout',
  setup() {
    return () => (
      <section
        class={[
          prefixCls,
          `${prefixCls}__${layout.value}`,
          `${prefixCls}__${getLayoutRenderMode(layout.value)}`,
          'w-[100%] h-[100%] relative'
        ]}
      >
        {mobile.value && !collapse.value ? (
          <div
            class="absolute left-0 top-0 z-99 h-full w-full bg-[var(--el-color-black)] opacity-30"
            onClick={handleClickOutside}
          ></div>
        ) : undefined}

        {renderLayout()}

        <Backtop></Backtop>

        <Setting></Setting>
      </section>
    )
  }
})
</script>

<style lang="scss" scoped>
$prefix-cls: #{$namespace}-layout;

.#{$prefix-cls} {
  background-color: var(--app-content-bg-color);
}

// 上左混合：顶栏主题色，左侧浅色菜单
.#{$prefix-cls}__mixed-nav {
  --top-header-bg-color: #1e4bb4;
  --top-header-bg: linear-gradient(90deg, #1e4bb4 0%, #1f8efa 100%);
  --top-header-popup-bg: linear-gradient(90deg, #1e4bb4 0%, #1f8efa 100%);
  --top-header-text-color: #fff;
  --top-header-hover-color: rgb(255 255 255 / 16%);
  --top-header-text-active-color: #fff;
  --top-tool-border-color: transparent;
  --logo-title-text-color: #fff;
  --left-menu-border-color: #eee;
  --left-menu-bg-color: #fff;
  --left-menu-bg-light-color: #f5f7fa;
  --left-menu-bg-active-color: var(--el-color-primary-light-9);
  --left-menu-collapse-bg-active-color: var(--el-color-primary-light-9);
  --left-menu-hover-color: var(--left-menu-bg-color);
  --left-menu-text-color: #333;
  --left-menu-text-active-color: var(--el-color-primary);
  --left-menu-max-width: 220px;
  --left-menu-min-width: 54px;

  .layout-header-bar {
    background-color: transparent;
    background-image: var(--top-header-bg);
  }
}

// 左侧栏：顶栏与菜单均为白色系
.#{$prefix-cls}__sidebar-nav,
.#{$prefix-cls}__classic {
  --top-header-bg-color: #fff;
  --top-header-bg: #fff;
  --top-header-popup-bg: #fff;
  --top-header-text-color: inherit;
  --top-header-hover-color: #f6f6f6;
  --top-header-text-active-color: var(--el-color-primary);
  --top-tool-border-color: #eee;
  --logo-title-text-color: #1f2329;
  --left-menu-border-color: #e5e6eb;
  --left-menu-bg-color: #fff;
  --left-menu-bg: #fff;
  --left-menu-bg-light-color: transparent;
  --left-menu-bg-active-color: var(--el-color-primary-light-9);
  --left-menu-collapse-bg-active-color: var(--el-color-primary-light-9);
  --left-menu-hover-color: #f2f3f5;
  --left-menu-text-color: #303133;
  --left-menu-text-active-color: var(--el-color-primary);
  --left-menu-max-width: 240px;
  --left-menu-min-width: 54px;

  .layout-aside-bar {
    background-color: #fff;
    background-image: none;

    &::after {
      position: absolute;
      top: 0;
      right: 0;
      bottom: 0;
      z-index: 10;
      width: 1px;
      content: '';
      background-color: var(--left-menu-border-color);
      pointer-events: none;
    }

    :deep(.v-logo),
    :deep(.v-menu),
    :deep(.el-menu) {
      background-color: transparent !important;
    }
  }
}
</style>
