<template>
  <div class="app-container">
    <h1>Project Vue Foundation</h1>

    <!-- <WelcomeItem />
    <br />
    <LearnRef />
    <br />
    <LearnReactive />

    <br />
    <Todo />

    <br />
    <LearnComputed />

    <br />
    <LearnWatch />

    <br />
    <BatchingDemo />
    <br />
    <FlowTest />
    <br />
    <DeepWatch />

    <br />
    <WatchMaster /> -->

    <!-- <Parent /> -->

    <CustomeVModelParent />
  </div>
</template>

<script setup>
import BatchingDemo from "./components/BatchingDemo.vue";
import DeepWatch from "./components/DeepWatch.vue";
import FlowTest from "./components/FlowTest.vue";
import LearnComputed from "./components/LearnComputed.vue";
import LearnReactive from "./components/LearnReactive.vue";
import LearnRef from "./components/LearnRef.vue";
import LearnWatch from "./components/LearnWatch.vue";
import Parent from "./components/Parent.vue";
import Todo from "./components/Todo.vue";
import CustomeVModelParent from "./components/v-model/CustomeVModelParent.vue";
import WatchMaster from "./components/WatchMaster.vue";
import WelcomeItem from "./components/WelcomeItem.vue";
</script>

<style scoped>
.app-container {
  padding: 20px;
  font-family: Arial, sans-serif;
}
</style>
