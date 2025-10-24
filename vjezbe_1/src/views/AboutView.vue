<template>
  <div class="about">
    <AboutItem title="About Us" />
  </div>
</template>

<script>
import AboutItem from '@/components/AboutItem.vue'

export default {
  components: {
    AboutItem
  }
}
</script>

<style>
@media (min-width: 1024px) {
  .about {
    min-height: 100vh;
    display: flex;
    align-items: center;
  }
}
</style>
