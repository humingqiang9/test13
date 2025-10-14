<template>
  <div>
    <h1>Vue 自定义指令示例</h1>
    <input v-focus type="text" placeholder="这个输入框应该自动获得焦点" />
    <br />
    <br />
    <input type="text" placeholder="这个输入框没有指令，不会自动获得焦点" />
  </div>
</template>

<script setup>
// 定义一个局部的自定义指令
const vFocus = {
  mounted: (el) => {
    el.focus();
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
}
</style>