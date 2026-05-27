<template>
  <!--    顶部左侧图标-->
  <el-icon style="margin-right: 10px" @click="changeIcon">
    <component :is="LayOutSettingStore.fold?'Fold':'Expand'"></component>
  </el-icon>
  <!--    左侧面包屑-->
  <el-breadcrumb separator-icon="ArrowRight">
    <!--    动态路由展示-->
    <el-breadcrumb-item v-for="(item,index) in $route.matched" :key="index" v-show="item.meta.title" :to="item.path">
      <!--      图标-->
      <!-- 【新增修改】加v-if判断，避免icon为空时渲染报错 -->
      <el-icon v-if="item.meta.icon">
        <component :is="item.meta.icon || 'span'"></component>
      </el-icon>
      <!--      面包屑展示匹配的标题-->
      <span>{{ item.meta.title }}</span>
    </el-breadcrumb-item>
  </el-breadcrumb>
</template>

<script setup lang="ts">
import useLayOutSettingStore from '@/store/modules/setting'
import {useRoute} from "vue-router";
import {HomeFilled, Fold, Expand} from '@element-plus/icons-vue'
// 获取layout相关的仓库
let LayOutSettingStore = useLayOutSettingStore();
// 获取路由对象
let $route = useRoute();
//点击图标的方法
const changeIcon = () => {
  LayOutSettingStore.fold = !LayOutSettingStore.fold
}
</script>

<script lang="ts">
export default {
  name: 'Breadcrumb',
  components: {HomeFilled, Fold, Expand}
}
</script>
<style scoped lang="scss">

</style>