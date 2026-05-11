<template>
  <!-- 此文件仅用于导出自定义指令，实际使用时请在 main.js 中注册 -->
  <div></div>
</template>

<script>
/**
 * v-focus 自定义指令
 * 用途：自动聚焦输入框 (input 或 textarea)
 * 
 * 用法示例:
 * <input v-focus />
 * <textarea v-focus></textarea>
 */
export default {
  name: 'FocusDirective',
  directive: {
    mounted(el) {
      if (el instanceof HTMLInputElement || el instanceof HTMLTextAreaElement) {
        el.focus();
      } else {
        const input = el.querySelector('input, textarea');
        if (input) {
          input.focus();
        }
      }
    },
    updated(el) {
      if (el instanceof HTMLInputElement || el instanceof HTMLTextAreaElement) {
        el.focus();
      } else {
        const input = el.querySelector('input, textarea');
        if (input) {
          input.focus();
        }
      }
    }
  }
};
</script>

<style scoped>
/* 本文件无样式 */
</style>
