/// <reference types="vite/client" />
declare module 'virtual:svg-icons-register'

// 声明.vue文件类型，解决TS识别问题
declare module '*.vue' {
    import type { DefineComponent } from 'vue'
    const component: DefineComponent<{}, {}, any>
    export default component
}