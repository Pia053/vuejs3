<template>
  <input v-model="newTask" />
  <button @click="addTask">Thêm</button>
  <button @click="resetForm">clear</button>

  <ul>
    <li v-for="task in tasks" :key="task">{{ task }}</li>
  </ul>
</template>
<script setup>
import { ref, reactive } from "vue";

const newTask = ref("");
const tasks = reactive([]);

const resetForm = () => {
  newTask.value = "";
};

const addTask = () => {
  newTask.value && tasks.push(newTask.value);
};
</script>
