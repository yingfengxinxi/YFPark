<template>
  <div
    :class="prefixCls"
    class="relative h-[100%] lt-md:px-10px lt-sm:px-10px lt-xl:px-10px"
    :style="{
      background: `url(${bgImage}) left top no-repeat`,
      backgroundSize: '100% 100%'
    }"
  >
    <div class="mx-auto h-full flex flex-justify-center">
      <div
        class="relative flex-1 p-30px dark:bg-[var(--login-bg-color)] lt-sm:p-10px flex items-center justify-center"
      >
        <Transition appear enter-active-class="animate__animated animate__bounceInRight">
          <div class="flex justify-center overflow-hidden bg-[#fff] border-rd-2">
            <div class="w-500px lt-md:hidden">
              <el-carousel height="470px" class="w-[100%]">
                <el-carousel-item v-for="(item, index) in swiperList" :key="index">
                  <img :src="item" class="h-100% w-100%" />
                </el-carousel-item>
              </el-carousel>
            </div>
            <div class="h-470px w-450px w-[100%] overflow-y-auto">
              <LoginFormTitle class="w-full" />
              <div class="px-40px pb-20px pt-40px">
                <LoginForm class="m-auto h-auto" />
                <QrCodeForm class="m-auto h-auto" />
                <RegisterForm class="m-auto h-auto" />
                <SSOLoginVue class="m-auto h-auto" />
                <ForgetPasswordForm class="m-auto h-auto" />
              </div>
            </div>
          </div>
        </Transition>
      </div>
    </div>
  </div>
</template>
<script lang="ts" setup>
import { useDesign } from '@/hooks/web/useDesign'
import bgImage from '@/assets/imgs/login-bg.png'
import loginSwiper from '@/assets/imgs/login-swiper.png'
import {
  LoginForm,
  QrCodeForm,
  RegisterForm,
  SSOLoginVue,
  ForgetPasswordForm,
  LoginFormTitle
} from './components'

defineOptions({ name: 'Login' })

const { getPrefixCls } = useDesign()
const prefixCls = getPrefixCls('login')
const swiperList = [loginSwiper]
</script>

<style lang="scss" scoped>
$prefix-cls: #{$namespace}-login;

.#{$prefix-cls} {
  overflow: auto;
}
</style>

<style lang="scss">
.dark .login-form {
  .el-divider__text {
    background-color: var(--login-bg-color);
  }

  .el-card {
    background-color: var(--login-bg-color);
  }
}
</style>
