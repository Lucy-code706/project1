//仓库大仓库
import {createPinia} from 'pinia'
//创建小仓库
let pinia = createPinia();
//对外暴漏：入口文件需要安装仓库
export default pinia;