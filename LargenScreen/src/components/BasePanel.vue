<template>
  <!-- 通用数据面板：标题 + 内容插槽 -->
  <section class="base-panel">
    <div class="panel-header">
      <span class="mark"></span>
      <h3>{{ title }}</h3>
      <span v-if="subtitle" class="sub">{{ subtitle }}</span>
    </div>
    <div class="panel-body">
      <slot />
    </div>
  </section>
</template>

<script setup>
defineProps({
  title: { type: String, required: true },
  subtitle: { type: String, default: '' }
})
</script>
