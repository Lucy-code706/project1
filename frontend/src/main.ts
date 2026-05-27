import { createApp } from 'vue'
import App from '@/App.vue'
import ElementPlus, { ElMessage } from 'element-plus'
import 'element-plus/dist/index.css'
// 汉化插件
import zhCn from 'element-plus/es/locale/lang/zh-cn'
//暗黑模式需要的样式
import 'element-plus/theme-chalk/dark/css-vars.css'

//引入模板的全局样式
import '@/styles/index.scss';

console.log(import.meta.env)
// svg插件需要配置代码
import 'virtual:svg-icons-register'

// 引入自定义插件对象：注册整个项目全局组件
import globalComponent from '@/components'

// 引入路由
import router from "./router";

// 引入仓库
import pinia from "./store";

console.log(globalComponent);

window.addEventListener('unhandledrejection', (event) => {
    // 阻止错误默认提示（避免控制台红屏）
    event.preventDefault();
    // 打印详细错误信息，帮你定位根源
    console.error('【全局异步错误详情】：', event.reason);
    console.error('【错误堆栈】：', event.reason?.stack);
    // 可选：给用户友好提示
    ElMessage.error('数据请求失败，请稍后重试！');
});

const app = createApp(App)

app.config.errorHandler = (err: unknown) => {
    const errMsg = (err as Error)?.message || '';
    // 精准拦截这个错误
    if (errMsg.includes('Cannot read properties of null') && errMsg.includes('showTips')) {
        return;
    }
    console.error('【错误】：', err);
    ElMessage.error('操作失败，请检查接口或参数！');
};
app.use(ElementPlus, {
    locale: zhCn,
})
// 安装仓库
app.use(pinia);

// 安装自定义插件
app.use(globalComponent);

// 注册模板路由
app.use(router);

// 引入路由鉴权文件
import './permisstion';

// 将应用挂载到该在挂载点上
app.mount('#app');