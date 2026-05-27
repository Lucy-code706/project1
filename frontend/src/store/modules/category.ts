// 商品分类全局组件小仓库
import {defineStore} from "pinia";
import {reqC1, reqC2, reqC3} from "@/api/product/attr";
import type {CategoryResponseData} from "@/api/product/attr/type.ts";
import type {CategoryState} from "./types/type.ts";

let useCategoryStore = defineStore('Category', {
    state: (): CategoryState => {
        return {
            // 存储一级分类的数据
            c1Arr: [],
            // 存储一级分类的ID - 统一使用数字类型
            c1Id: '',
            c2Arr: [],
            c2Id: '',
            c3Arr: [],
            c3Id: '', // 初始化为数字类型
        }
    },
    actions: {
        // 一级分类的数据
        async getC1() {
            try {
                let result: CategoryResponseData = await reqC1();
                if (result.code === 200) {
                    this.c1Arr = result.data;
                }
            } catch (err) {
                console.log("获取一级失败", err);
            }
        },

        // 获取二级分类数据
        async getC2() {
            console.log("this.c1Id", this.c1Id);
            if (!this.c1Id) return; // 简化条件判断

            try {
                const c1Id = this.c1Id; // 直接使用，无需转换
                let result: CategoryResponseData = await reqC2(c1Id);

                if (result.code == 200) {
                    const c1Item = this.c1Arr.find(item => item.id === c1Id);
                    if (c1Item) {
                        this.c2Arr = result.data.filter(item => item.name !== c1Item.name);
                    } else {
                        this.c2Arr = result.data;
                    }
                }
            } catch (err) {
                console.error("获取二级分类失败：", err);
            }
        },

        // 获取三级分类数据
        async getC3() {
            if (!this.c2Id) return; // 简化条件判断

            try {
                const c2Id = this.c2Id; // 直接使用，无需转换
                let result: CategoryResponseData = await reqC3(c2Id);

                if (result.code == 200) {
                    const c2Item = this.c2Arr.find(item => item.id === c2Id);
                    if (c2Item) {
                        this.c3Arr = result.data.filter(item => item.name !== c2Item.name);
                        // 设置 c3Id，这是原来缺失的部分
                        if (this.c3Arr.length > 0) {
                            // 假设用户会选择第一个分类，或者根据业务逻辑设置
                            // 实际应用中，这里应该由用户选择决定
                        }
                    } else {
                        this.c3Arr = result.data;
                        console.error("未找到对应二级分类，无法过滤冗余数据");
                    }
                }
            } catch (err) {
                console.error("三级分类请求失败：", err);
            }
        },

        // 新增方法：设置 c3Id
        setC3Id(id: number) {
            this.c3Id = id;
        }
    },
    getters: {}
})

export default useCategoryStore;
