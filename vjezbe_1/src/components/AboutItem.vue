<template>
  <div class="item">
    <h1>{{ title }}</h1>
    <h1>Broj: {{ broj }}</h1>
    <button @click="povecajBroj">+</button>
    <button @click="smanjiBroj">-</button>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const props = defineProps({title: String})

const broj = ref(0)

function povecajBroj() {
  broj.value++
  console.log("Inkrementirano")
}

function smanjiBroj() {
  broj.value--
  console.log("Dekrementirano")
}
</script>

<style scoped>
.item {
  text-align: center;
  margin-top: 30px;
}

button {
  margin: 10px;
  padding: 10px 20px;
  font-size: 18px;
  cursor:pointer;
}
</style>
