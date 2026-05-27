//路由鉴权，项目中的权限能不能被访问的设置（某一路由什么条件下可以访问，什么条件下不能被访问）
import router from "./router";
import setting from "./setting";
import nprogress from 'nprogress';

// 引入进度条样式
import 'nprogress/nprogress.css';
nprogress.configure({ showSpinner: false });
//获取用户相关的小仓库内部token数据，去判断用户是否登陆成功
import useUserStore from "./store/modules/user.ts";
import pinia from "./store";
let userStore = useUserStore(pinia);

console.log(router);
//全局守卫：项目当中任意路由切换触发的钩子
//全局前置守卫
router.beforeEach(async (to: any, _from: any, next: any) => {
    document.title = `${setting.title}-${to.meta.title}`
// to:你将要访问的那个路由
// from从哪个路由来
// next：路由的放行函数
    nprogress.start();
//     获取token，判断用户登录、还是未登录
    let token = userStore.token;
    // 获取用户的名字
    let username = userStore.username;
    // 用户登录的判断
    if (token) {
        //     登陆成功，访问login,不能访问，指向首页
        if (to.path == '/login') {
            next({path: '/'})
        } else {
            // 登陆成功访问其余六个路由（登陆排除）
            // 有用户信息
            if (username) {
                //     放行
                next();
            } else {
                // 如果没有用户信息，在守卫发送请求获取用户信息再放行
                try {
                    // 获取用户信息
                    await userStore.userInfo();
                    next();
                } catch (error) {
                    // token过期获取不到用户信息
                    // 用户手动修改本地存储token
                    //     退出登录->用户相关的数据清空
                    await userStore.userlogout();
                    next({path: '/login',query:{redirect:to.path}})
                }
            }
        }
    } else {
        //     用户未登录的判断
        if (to.path === '/login') {
            next();
        } else {
            next({path: '/login'});
        }
    }
})
//全局后置守卫
router.afterEach((_to: any, _from: any) => {
    nprogress.done();
});