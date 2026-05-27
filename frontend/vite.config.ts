import {defineConfig, loadEnv} from 'vite'
import vue from '@vitejs/plugin-vue'
import path from 'path'
import {createSvgIconsPlugin} from 'vite-plugin-svg-icons'
import {viteMockServe} from "vite-plugin-mock";

export default defineConfig(({command, mode}) => {
    let env = loadEnv(mode, process.cwd());
    return {
        plugins: [vue(),
            createSvgIconsPlugin({
                iconDirs: [path.resolve(process.cwd(), 'src/assets/icons')],
                symbolId: 'icon-[dir]-[name]',
            }),
            viteMockServe({
                enable: command === 'serve',
            }),
        ],
        resolve: {
            alias: {
                '@': path.resolve(__dirname, './src'),
                '@views': path.resolve(__dirname, './src/views')
            }
        },
        css: {
            preprocessorOptions: {
                scss: {
                    additionalData: '@import "@/styles/variable.scss";',
                },
            },
        },
        server: {
            proxy: {
                // 原有api代理：不动
                [env.VITE_APP_BASE_API]: {
                    target: env.VITE_SERVE,
                    changeOrigin: true,
                    rewrite: (path) => path.replace(/^\/api/, ''),
                },
                // 新增：/admin接口代理（专门给上传logo用，关键！）
                '/admin': {
                    target: env.VITE_SERVE, // 和上面一致，都是后端地址http://localhost:8080
                    changeOrigin: true, // 跨域必开
                    rewrite: (path) => path, // 不重写路径，原样转发
                }
            }
        }
    }
})