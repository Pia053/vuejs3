<template>
  <div class="">
    <button @click="increment">Đếm lên {{ modelValue }}</button>
    <input
      type="text"
      :value="name"
      @input="$emit('change-name', $event.target.value)"
    />
    <input
      type="number"
      :value="age"
      @input="$emit('update:age', $event.target.value)"
    />
    <input
      type="text"
      :value="address"
      @input="$emit('update:address', $event.target.value)"
    />
  </div>
</template>

<script setup>
const props = defineProps(["modelValue", "age", "name", "address"]);
const emit = defineEmits([
  "update:modelValue",
  "update:age",
  "update:name",
  "update:address",
]);

const increment = () => {
  emit("update:modelValue", props.modelValue + 1);
};
</script>
