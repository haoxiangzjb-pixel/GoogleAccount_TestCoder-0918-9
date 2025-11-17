<template>
  <div class="focus-input-demo">
    <h2>Vue Focus Input Directive Demo</h2>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input won't be focused automatically" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDemo',
  directives: {
    // 自定义focus指令定义
    focus: {
      // 当被绑定的元素插入到DOM中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
.focus-input-demo {
  padding: 20px;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>