<template>
  <h2 class="enter-x mb-3 mt-30px text-center text-2xl font-bold xl:text-center xl:text-3xl">
    <div class="flex items-center justify-center">
      <img alt="" class="mr-10px h-48px w-48px" src="@/assets/imgs/logoColor.png" />
      <span class="text-28px font-bold">{{ underlineToHump(appStore.getTitle) }}</span>
    </div>
  </h2>
</template>
<script lang="ts" setup>
import { underlineToHump } from '@/utils'
import { useAppStore } from '@/store/modules/app'

defineOptions({ name: 'LoginFormTitle' })

const appStore = useAppStore()
</script>
