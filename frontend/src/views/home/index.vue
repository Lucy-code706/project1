<template>
  <el-card>
    <div class="box">
      <img :src="userStore.avatar" class="avatar">
      <div class="bottom">
        <h3 class="title">{{ getTime() }}好{{ userStore.username }}</h3>
        <p class="subtitle">TS以及后端学习效果</p>
      </div>
    </div>
  </el-card>
  <div class="bottoms">
    <svg-icon name="welcome"></svg-icon>
  </div>
</template>
<script setup lang="ts">
//引入用户相关的仓库，获取当前用户的头像以及信息
import useUserStore from '@/store/modules/user.ts'
import {getTime} from "@/utils/time.ts";
// 获取存储用户信息的仓库对象
let userStore = useUserStore();
</script>
<style scoped lang="scss">
.box {
  display: flex;

  .avatar {
    width: 100px;
    height: 100px;
    border-radius: 50 %;
  }

  .bottom {
    margin-left: 20px;
    .title{
      font-size: 30px;
      font-weight: 900;
      margin-bottom: 20px;
    }
  }
  .subtitle{
    font-style: italic;
   color: #99a9bf;
  }
}
.bottoms{
  display: flex;
  justify-content: center;
}
</style>