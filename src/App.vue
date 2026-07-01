<script setup lang="ts">
import { defineProps, onMounted, useTemplateRef, withDefaults , ref, computed} from 'vue'

type Coord = {
  x: number| null,
  y: number | null,
}

const props = withDefaults(defineProps<{
  width: number
  height: number
}>(), {
    width: 1000,
    height: 300
})

const containerCoord = ref<Coord>({
  x:null,
  y:null
})
 const elementContainer = useTemplateRef<HTMLDivElement>('container');
onMounted(() => {

  containerCoord.value.x =  elementContainer.value.offsetLeft;
  containerCoord.value.y = elementContainer.value.offsetLeft;
}) 

const isVisibleCrop = ref<boolean>(false)

const coordStartD1 = ref<Coord>({
  x:null,
  y:null
})
const coedEndtD1 = ref<Coord>({
  x:null,
  y:null
})

const handleContainerMosueDown = (e) => {
    coordStartD1.value.x = e.clientX
    coordStartD1.value.y = e.clientY
    isVisibleCrop.value = true
}

const handleMouseUp = (e) => {
    coedEndtD1.value.x = e.clientX
    coedEndtD1.value.y = e.clientY
}


const styleCrop = computed(() => {

    const width = Math.abs(coordStartD1.value.x - coedEndtD1.value.x ?? coordStartD1.value.x) 
    const height = Math.abs(coordStartD1.value.y - coedEndtD1.value.y ?? coordStartD1.value.y ) 
    console.log(width, height)
    return {
      top: `${coordStartD1.value.y}px`,
      left: `${coordStartD1.value.x - containerCoord.value.x}px`,
      width: `${width}px`,
      height: `${height}px`
    }
})

</script>

<template>
    <div ref="container" class="container" :style="{
      width: `${props.width}px`,
      height: `${props.height}px`,
    }" @mousedown="handleContainerMosueDown"
       @mouseup="handleMouseUp"

    >
        <div class="crop"
        v-if="isVisibleCrop"
        :style="styleCrop"
        >

        </div>
    </div>
    
</template>

<style scoped>
.container {
  border: 1px solid #000;
  background-color: rgba(255, 255, 255, 0.5);
  position: relative;
}
.img_bg {
      background: url(https://admin29.solinepro.ru/mikaspb2/upload/images/0abd05e….jpg);
    width: 100%;
    height: 100%;
    background-repeat: no-repeat;
    background-size: contain;
}
.crop{
  border: 2px red solid;
  position: absolute;
}
</style>