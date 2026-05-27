// 引入项目中全部都全局组件
import SvgIcon from './SvgIcon/index.vue';
import Pagination from './pagination/index.vue';
import Category from './Category/index.vue';
// 引入element-plus提供全部图标组建
import * as ElementPlusIconsVue from '@element-plus/icons-vue'
console.log(ElementPlusIconsVue)
// 全局对象
const allGlobalComponent: any = {SvgIcon, Pagination,Category};
// 对外暴露插件对象
export default {
    // 务必叫做install方法
    install(app: any) {
        //注册项目全部的全局组建
        Object.keys(allGlobalComponent).forEach(key => {
            // 注册为全局组建
            app.component(key, allGlobalComponent[key]);
        });
        // 注册所有图标，注册为全局组件
        console.log( Object.entries(ElementPlusIconsVue))
        for (const [key, component] of Object.entries(ElementPlusIconsVue)) {
            app.component(key, component)
        }
    }
};