<template>
  <div class="login_container">
    <el-row>
      <el-col :span="12" :xs="0"></el-col>
      <el-col :span="12" :xs="24">
        <el-form class="login_form" :model="loginForm" :rules="rules" ref="loginForms">
          <h1>HELLO</h1>
          <h2>欢迎进入下一阶段</h2>
          <!-- 第一个白框框架 -->
          <el-form-item prop="username">
            <el-input :prefix-icon="User" v-model="loginForm.username"></el-input>
          </el-form-item>
          <!-- 第二个白框框架 -->
          <el-form-item prop="password">
            <el-input type="password" :prefix-icon="Lock" v-model="loginForm.password" show-password></el-input>
          </el-form-item>

          <el-form-item>
            <el-button :loading="loading" class="login_btn el-button--primary" type="primary" size="default"
                       @click="login">登录
            </el-button>
          </el-form-item>
        </el-form>
      </el-col>
    </el-row>
  </div>
</template>
<script setup lang="ts">
import {User, Lock} from "@element-plus/icons-vue";
import {reactive, ref} from "vue";
import {useRouter,useRoute} from "vue-router";
import {ElNotification} from "element-plus";
//
import {getTime} from '@/utils/time'
// 引入用户相关的小仓库
import useUserStore from "@/store/modules/user";

// 获取el-from组件
let loginForms = ref();

const userStore = useUserStore();//仓库会被激活
// 获取路由器
let $router = useRouter();
let $route = useRoute();
// 定义变量控制按钮加载效果
let loading = ref(false);
//收集账号与密码的数据
let loginForm = reactive({username: 'admin', password: '123456'});
// 登录按钮的回调
const login = async () => {
  // 保证全部表单相校验通过再发请求
  await loginForms.value.validate();
  // 1. 打开loading
  loading.value = true
  try {
    await userStore.login(loginForm);
    // 编程式导航跳转到展示数据首页
    // 判断退出登录之前是否停留在query参数上
    let redirect:any = $route.query.redirect;
    await $router.push({path:redirect||'/'});
    //   登录成功的提示信息
    ElNotification({
      type: "success",
      message: '欢迎回来',
      title: `Hi,${getTime()}好！`
    })
  } catch (error) {
    ElNotification({
      type: "error",
      message: (error as Error).message || '登录失败'
    })
  } finally {
    // 成功不成功都消失
    loading.value = false
  }
}
const validatorUserName = (_rule: any, value: any, callback: any) => {

  //   rule:即为校验规则对象
//   value：即为表单元素文本内容
//   函数：如果符合条件callback放行通过即可
//   如果不符合条件callback方法，注入错误提示信息
  if (value.length >= 5) {
    callback();
  } else {
    callback(new Error('账号长度至少五位'));
  }
}

const validatorPassword = (_rule: any, value: any, callback: any) => {
  if (value.length >= 6) {
    callback();
  } else {
    callback(new Error('密码长度至少6位'));
  }
}
// 定义表单校验需要配置对象
const rules = {
  //规则对象属性：
  // required，代表这个字段务必要验证的
  // min：文本长度至少多少位
  // max：文本长度至少多少位
  // message：错误的提示信息
  // trigger：有两个触发时机change：文本发生变化。blur：失去焦点的时机触发校验规则
  username: [
    // {required: true, min: 6, max: 10, message: '账号长度至少六位', trigger: 'change'}
    {trigger: 'change', validator: validatorUserName}
  ],
  password: [
    // {required: true, min: 6, max: 15, message: '密码长度至少6位', trigger: 'change'}
    {trigger: 'change', validator: validatorPassword}
  ],
}
</script>
<style scoped>
.login_container {
  width: 100%;
  height: 100vh;
  margin: 0;
  padding: 0;
  background: url('@/assets/images/backage.jpg') no-repeat;
  background-size: cover;

  .login_form {
    position: relative;
    width: 80%;
    top: 30vh;
    background: linear-gradient(rgb(0, 0, 0, 0.2), rgba(0, 0, 0, 0.2)),
    url("@/assets/images/login-from.png") no-repeat;

    background-size: cover;
    padding: 40px;

    h1 {
      color: white;
      font-size: 50px;
    }

    h2 {
      color: white;
      font-size: 30px;
      margin: 20px 0;
    }

    .login_btn {
      width: 100%;
      z-index: 100;
    }

    :deep(.el-button--primary) {
      border: 2px solid #338eff !important;
      background-color: #409eff !important;
    }
  }
}
</style>