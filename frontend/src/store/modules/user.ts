// 创建用户相关的小仓库
import {defineStore} from "pinia";
// 引入接口
import {reqLogin, reqUserInfo, reqLogout} from "@/api/user";
import type {loginFormData, loginResponseData, userInfoResponseData} from "@/api/user/type";
import type {UserState} from "./types/type";
// 引入操作本地存储的工具方法
import {SET_TOKEN, GET_TOKEN, REMOVE_TOKEN} from "@/utils/token";
// 引入路由（常量路由）
import {constantRoute} from '@/router/routes';

// 创建用户小仓库
let useUserStore = defineStore("user", {
    state: (): UserState => {
        return {
            token: GET_TOKEN(),// 用户唯一标识符
            menuRoutes: constantRoute,// 仓库存储生成菜单需要的数组（路由）
            username: 'admin',
            avatar: './public/img.jpg',
        }
    },
    actions: {
        async login(data: loginFormData) {
            // 用户登录的请求
            let result: loginResponseData = await reqLogin(data);
            // console.log(result);
            if (result.code == 200) {
                this.token = (result.data as string);
                SET_TOKEN(result.data as string);
                return 'ok';
            } else {
                return Promise.reject(new Error(result.message));
            }
        },

        // 获取用户信息方法
        async userInfo() {
            let result: userInfoResponseData = await reqUserInfo();
            if (result.code == 200) {
                this.username = result.data.name;
                this.avatar = result.data.avatar;
                return 'ok';
            } else {
                return Promise.reject(new Error(result.message));
            }
        },

        // 退出登录方法
        async userlogout() {
            // 调用后端退出接口
            let result: any = await reqLogout();
            if (result.code == 200) {
                this.token = '';
                this.username = '';
                this.avatar = '';
                REMOVE_TOKEN();
                return 'ok';
            } else {
                return Promise.reject(new Error(result.message));
            }
        },
        clearToken() {
            this.token = ''; // 清空pinia里的token
            REMOVE_TOKEN(); // 清空本地存储的token
            // 可选：清空用户名/头像，和退出登录逻辑保持一致
            this.username = '';
            this.avatar = '';
        }
    },
    getters: {}
});

// 对外暴露获取小仓库的方法
export default useUserStore;