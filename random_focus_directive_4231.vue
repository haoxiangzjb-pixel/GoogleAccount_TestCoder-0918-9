// Vue 自定义指令：用于自动聚焦输入框
// 使用方式：在 input 元素上使用 v-focus 指令

export default {
  // 当绑定元素插入到 DOM 时执行
  mounted(el) {
    // 确保元素是可聚焦的 input 或 textarea
    if (el instanceof HTMLInputElement || el instanceof HTMLTextAreaElement) {
      el.focus()
    } else {
      // 如果元素本身不可聚焦，尝试查找内部的 input 元素
      const input = el.querySelector('input, textarea')
      if (input) {
        input.focus()
      }
    }
  },
  
  // 当组件更新时，可选地重新聚焦
  updated(el) {
    if (el instanceof HTMLInputElement || el instanceof HTMLTextAreaElement) {
      el.focus()
    } else {
      const input = el.querySelector('input, textarea')
      if (input) {
        input.focus()
      }
    }
  }
}

// 使用示例：
// 在 main.js 中注册全局指令：
// import focus from './random_focus_directive_4231.vue'
// app.directive('focus', focus)
//
// 或在组件中使用：
// <template>
//   <input v-focus type="text" />
// </template>
