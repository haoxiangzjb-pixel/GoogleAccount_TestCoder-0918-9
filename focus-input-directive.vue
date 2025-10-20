<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在页面加载时自动聚焦">
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦">
    <br><br>
    <input v-focus="focusCondition" type="text" placeholder="条件性聚焦输入框">
    <br><br>
    <button @click="toggleFocus">切换条件聚焦</button>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时执行
      mounted(el, binding) {
        // 检查是否需要聚焦（如果未传入参数或参数为true，则聚焦）
        const shouldFocus = binding.value !== undefined ? binding.value : true;
        if (shouldFocus) {
          el.focus();
        }
      },
      // 当指令的绑定值更新时执行
      updated(el, binding) {
        const shouldFocus = binding.value !== undefined ? binding.value : true;
        if (shouldFocus) {
          el.focus();
        }
      }
    }
  },
  data() {
    return {
      focusCondition: false
    }
  },
  methods: {
    toggleFocus() {
      this.focusCondition = !this.focusCondition;
    }
  }
};
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 16px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #0056b3;
}
</style>