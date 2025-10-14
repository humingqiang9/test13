<template>
  <div>
    <input v-focus type="text" placeholder="This input will be focused on render" />
    <br><br>
    <input type="text" placeholder="This input will NOT be focused" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    focus: {
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 4px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>