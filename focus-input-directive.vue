<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input 
      type="text" 
      v-focus 
      placeholder="This input will be focused when component mounts"
    />
    <br><br>
    <input 
      type="text" 
      v-focus:delay="1000" 
      placeholder="This input will be focused after 1 second delay"
    />
    <br><br>
    <input 
      type="text" 
      v-focus:conditional="shouldFocus" 
      placeholder="This input will be focused based on condition"
    />
    <br><br>
    <button @click="shouldFocus = true">Focus Third Input</button>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  data() {
    return {
      shouldFocus: false
    }
  },
  directives: {
    focus: {
      // Called when the bound element is mounted to the DOM
      mounted(el, binding) {
        // Focus the element
        if (binding.arg === 'delay') {
          // If delay argument is provided, focus after specified time
          setTimeout(() => {
            el.focus();
          }, binding.value);
        } else if (binding.arg === 'conditional') {
          // If conditional argument is provided, focus based on value
          if (binding.value) {
            el.focus();
          }
        } else {
          // Default behavior - focus immediately
          el.focus();
        }
      },
      // Called when the bound element's parent component is updated
      updated(el, binding) {
        if (binding.arg === 'conditional' && binding.value) {
          el.focus();
        }
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
</style>