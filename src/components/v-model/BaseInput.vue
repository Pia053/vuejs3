<template>
  <div>
    <label> {{ label }}</label>
    <div>
      <input
        :value="modelValue"
        @input="emit('update:modelValue', $event.target.value)"
      />

      <span v-if="modelValue" @click="emit('update:modelValue', '')">X</span>
    </div>
  </div>
</template>

<script setup>
defineProps({
  label: String,
  modelValue: String,
});

const emit = defineEmits(["update:modelValue"]);
</script>
