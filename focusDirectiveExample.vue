<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在挂载时自动聚焦" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动聚焦" />
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只在第一次渲染时聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 只执行一次聚焦的指令
    'focus-once': {
      mounted(el, binding) {
        // 检查是否已经聚焦过
        if (!el._focused) {
          el.focus();
          el._focused = true;
        }
      }
    }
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
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>