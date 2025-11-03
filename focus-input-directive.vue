<template>
  <div class="container">
    <h2>Vue 自定义聚焦指令示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
      class="input-field"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框没有聚焦指令" 
      class="input-field"
    />
    <br><br>
    <input 
      v-focus="focusCondition" 
      type="text" 
      placeholder="条件聚焦输入框" 
      class="input-field"
    />
    <br><br>
    <button @click="toggleFocus">切换条件聚焦</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 定义自定义聚焦指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时……
      mounted(el, binding) {
        // 聚焦元素
        if (binding.value !== false) {
          el.focus();
        }
      },
      // 指令更新时的钩子函数
      updated(el, binding) {
        if (binding.value) {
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
}
</script>

<style scoped>
.container {
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-field {
  padding: 10px;
  font-size: 16px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  width: 300px;
}

.input-field:focus {
  border-color: #409eff;
  outline: none;
}

h2 {
  color: #333;
}
</style>