<template>
  <el-card>
    <el-form :inline="true">
      <el-form-item label="一级分类">
        <el-select :disabled="scene==0?false:true" style="width: 180px;" v-model="categoryStore.c1Id" @change="handler">
          <el-option v-for="(c1,_index) in categoryStore.c1Arr" :key="c1.id" :label="c1.name"
                     :value="c1.id"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="二级分类">
        <el-select :disabled="scene==0?false:true" style="width: 180px;" v-model="categoryStore.c2Id" @change="handler1">
          <el-option v-for="(c2,_index) in categoryStore.c2Arr" :key="c2.id" :label="c2.name"
                     :value="c2.id"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="三级分类">
        <el-select :disabled="scene==0?false:true" style="width: 180px;" v-model="categoryStore.c3Id">
          <el-option v-for="(c3,_index) in categoryStore.c3Arr" :key="c3.id" :label="c3.name"
                     :value="c3.id"></el-option>
        </el-select>
      </el-form-item>
    </el-form>
  </el-card>
</template>

<script setup lang="ts">
//引入组件挂载完毕的方法
import {onMounted} from "vue";
// 引入数据分类小仓库
import useCategoryStore from "@/store/modules/category";

const categoryStore = useCategoryStore();
// 向仓库发请求获取一级分类的数据
onMounted(() => {
  getC1();
});
const getC1 = () => {
  // 调用仓库里一级分类的数据
  categoryStore.getC1();
}
//一级下拉列表框change事件
const handler = () => {
  // 一级数据变动时清空二三级数据
  categoryStore.c2Id = '';
  categoryStore.c3Arr = [];
  categoryStore.c3Id = '';
// 通知仓库获取二级分类数据
  categoryStore.getC2();
}
// 二级下拉列表框change事件
const handler1 = () => {
  // 二级数据变动时清空三级数据
  categoryStore.c3Id = '';
  categoryStore.getC3();
}

// 接受父组件传递过来scene
defineProps(['scene']);
</script>

<style scoped lang="scss">

</style>