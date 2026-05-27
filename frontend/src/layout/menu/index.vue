<template>
  <div>
    <template v-for="item in menuList" :key="item.path">
      <template v-if="!item.children">
        <el-menu-item :index="item.path" v-if="!item.meta.hidden" @click="goRoute">
          <el-icon>
            <component :is="item.meta.icon || 'span'"></component>
          </el-icon>
          <template #title>
            <span style="color: white">{{ item.meta.title }}</span>
          </template>
        </el-menu-item>
      </template>

      <template v-if="item.children&&item.children.length==1">
        <el-menu-item :index="item.children[0].path" v-if="!item.children[0].meta.hidden" @click="goRoute">
          <el-icon>
            <component :is="item.children[0].meta.icon || 'span'"></component>
          </el-icon>
          <template #title>
            <span style="color: white">{{ item.children[0].meta.title }}</span>
          </template>
        </el-menu-item>
      </template>

      <template v-if="item.children&&item.children.length>1">
        <el-sub-menu :index="item.path">
          <template #title>
            <el-icon>
              <component :is="item.meta.icon || 'span'"></component>
            </el-icon>
            <span style="color: white">{{ item.meta.title }}</span>
          </template>
          <Menu :menuList="item.children"></Menu>
        </el-sub-menu>
      </template>
    </template>
  </div>
</template>

<script setup lang="ts">
//获取全部组件传递过来的路由数组
const props = defineProps(['menuList'])
// 获取路由器对象
import {useRouter} from 'vue-router';

let $router = useRouter();
// 点击菜单的回调
const goRoute = (vc: any) => {
  // 路由跳转
  $router.push(vc.index)
}
console.log("菜单",props.menuList)
</script>
<script lang="ts">
export default {
  name: 'Menu',
}
</script>

<style scoped lang="scss">

</style>