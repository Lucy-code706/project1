<template>
  <div class="seting-wrap">
    <el-button size="small" :icon="Refresh" circle @click="updateRefresh"></el-button>
    <el-button size="small" :icon="FullScreen" circle @click="fullScreen"></el-button>
    <el-popover
        placement="bottom"
        title="主题设置"
        :width="200"
        trigger="hover"
    >
      <el-form>
        <el-form-item label="主题颜色">
          <el-color-picker @change="setcolor" size="small" v-model="color" show-alpha :predefine="predefineColors"/>
        </el-form-item>
        <el-form-item label="暗黑模式">
          <el-switch @change="changeDark" v-model="dark" size="small"/>
        </el-form-item>
      </el-form>
      <template #reference>
        <el-button size="small" :icon="Setting" circle></el-button>
      </template>
    </el-popover>
    <img :src="userStore.avatar" style="width:24px; height:24px; margin:0 10px; border-radius:50%;" alt="用户头像"/>
    <!--      下拉菜单-->
    <el-dropdown>
    <span class="el-dropdown-link">
      {{ userStore?.username || '未登录' }}
      <el-icon class="el-icon--right">
        <arrow-down/>
      </el-icon>
    </span>
      <template #dropdown>
        <el-dropdown-menu>
          <el-dropdown-item @click="logout">退出登录</el-dropdown-item>
        </el-dropdown-menu>
      </template>
    </el-dropdown>
  </div>
</template>

<script setup lang="ts">
import {ref} from 'vue'
//
import {useRouter, useRoute} from 'vue-router';
import {ArrowDown, Refresh, FullScreen, Setting} from '@element-plus/icons-vue'
// 获取用户相关的小仓库
import useUserStore from "@/store/modules/user";
//获取骨架小仓库
import userLayOutSettingStore from '@/store/modules/setting';

let layoutSettingStore = userLayOutSettingStore();
let userStore = useUserStore();
// 获取路由器对象
let $router = useRouter();
// 获取路由器对象
let $route = useRoute();
// 收集开关类型
let dark = ref<boolean>(false);

// 刷新按钮点击回调
const updateRefresh = () => {
  layoutSettingStore.refsh = !layoutSettingStore.refsh;
}
// 全屏按钮点击回调
const fullScreen = () => {
  // DOM对象的一个属性:可以用来判断当前是不是全屏模式【全屏:true,不全屏:false】
  let full = document.fullscreenElement
  if (!full) {
    // 文档家根节点的方法requestFullscreen,实现全屏模式
    document.documentElement.requestFullscreen();
  } else {
    //退出全屏模式
    document.exitFullscreen();
  }
}
// 退出登录点击回调
const logout = async () => {
  // 一：向服务器发请求【退出登录接口】
  // 二：退出登录后数据清空【token/username/avatar】
  // 三：跳转到登陆页面
  await userStore.userlogout();
//   跳转到登录页面
  $router.push({path: "/login", query: {redirect: $route.path}});
}
// 颜色组件的数据
const color = ref('rgba(255, 69, 0, 0.68)')
const predefineColors = ref([
  '#ff4500',
  '#ff8c00',
  '#ffd700',
  '#90ee90',
  '#00ced1',
  '#1e90ff',
  '#c71585',
  'rgba(255, 69, 0, 0.68)',
  'rgb(255, 120, 0)',
  'hsv(51, 100, 98)',
  'hsva(120, 40, 94, 0.5)',
  'hsl(181, 100%, 37%)',
  'hsla(209, 100%, 56%, 0.73)',
  '#c7158577',
])
//switch开关的chang事件进行暗黑模式的切换
const changeDark = () => {
//
  let html = document.documentElement;
  dark.value ? html.className = 'dark' : html.className = '';
}
// 主题颜色的设置
const setcolor = () => {
  const html = document.documentElement;
  html.style.setProperty('--el-color-primary', color.value)
}
</script>

<script lang="ts">
export default {
  name: 'Setting',
}
</script>
<style scoped lang="scss">
.seting-wrap {
  display: flex;
  align-items: center; /* 保持垂直居中，先确保同行 */
  /* 向下+向左移动：核心是这两行 */
  transform: translate(-10px, 5px); /* 左移10px、下移5px，数值可自己调 */
  /* 可选：如果想微调间距，加gap */
  //gap: 8px;
}
</style>