// 进行axios二次封装：使用请求与响应拦截器
import axios from "axios";
import { ElMessage } from "element-plus";
// 引入用户相关的仓库
import useUserStore from "@/store/modules/user";

let request = axios.create({
    baseURL: import.meta.env.VITE_SERVE,
    timeout: 5000,
    // 【修改1：新增默认请求头，避免格式问题】
    headers: {
        "Content-Type": "application/json;charset=utf-8"
    }
});

request.interceptors.request.use((config) => {
    const userStore = useUserStore();
    // 【修改2：增加 Token 非空判断，避免传空值】
    if (userStore.token && userStore.token.trim()) {
        config.headers.token = userStore.token;
    }
    return config;
});

request.interceptors.response.use(
    (response) => {
        return response.data;
    },
    (error) => {
        let message = '';
        const status = error.response?.status;
        switch (status) {
            case 401:
                message = "token过期，请重新登录";
                // 可选：401时清空Token并跳转登录页
                const userStore = useUserStore();
                userStore.clearToken(); // 需在userStore里定义clearToken方法
                // window.location.href = "/login";
                break;
            case 403: message = "暂无权限访问"; break;
            case 404: message = "接口地址不存在"; break;
            case 500: message = "服务器内部错误"; break;
            default: message = "网络连接异常"; break;
        }
        ElMessage({ type: "error", message });
        return Promise.reject(error);
    }
);

// 对外暴露axios实例，供接口文件调用
export default request;