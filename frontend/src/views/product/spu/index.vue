<template>
  <div>
    <!--    三级分类-->
    <Category :scene="scene"></Category>
    <el-card style="margin: 10px 0">
      <div v-show="scene == 0">
        <el-button @click="addSpu" type="primary" size="default" icon="Plus"
                   :disabled="categoryStore.c3Id ? false : true">添加SPU
        </el-button>
        <el-table style="margin: 10px 0" border :data="records">
          <el-table-column label="序号" type="index" align="center" width="80px"></el-table-column>
          <el-table-column label="SPU名称" prop="spuName"></el-table-column>
          <el-table-column label="SPU描述" prop="description"></el-table-column>
          <el-table-column label="SPU操作">
            <template #="{ row, $index }">
              <el-button type="primary" size="small" icon="Plus" title="添加SKU" @click="addSku(row)"></el-button>
              <el-button type="danger" size="small" icon="Edit" title="修改SPU" @click="updateSpu(row)"></el-button>
              <el-button type="danger" size="small" icon="View" title="查看SKU列表" @click="findSKU(row)"></el-button>
              <el-popconfirm :title="`您确定删除${row.spuName}吗?`" width="200px" @confirm="deleteSpu(row)">
                <template #reference>
                  <el-button type="primary" size="small" icon="Delete" title="删除SPU"></el-button>
                </template>
              </el-popconfirm>

            </template>
          </el-table-column>
        </el-table>
        <!--        分页器-->
        <el-pagination
            v-model:current-page="pageNo"
            v-model:page-size="pageSize"
            :page-sizes="[3,5,7,9]"
            :background="true"
            layout="prev, pager, next, jumper,->,sizes,total"
            :total="total"
            @current-change="getHasSpu"
            @size-change="changeSize"
        />
      </div>
    </el-card>
    <!--    添加spu-->
    <SpuForm ref="spu" v-show="scene == 1" @changeScene="changeScene"></SpuForm>
    <!--  添加sku的子组件  -->
    <SkuForm ref="sku" v-show="scene == 2" @changeScene="changeScene"></SkuForm>
    <el-dialog v-model="show" title="SKU列表">
      <el-table border :data="skuArr">
        <el-table-column label="SKU名字" prop="skuName"></el-table-column>
        <el-table-column label="SKU价格" prop="price"></el-table-column>
        <el-table-column label="SKU重量" prop="weight"></el-table-column>
        <el-table-column label="SKU图片">
          <template #="{ row }">
            <img
                v-if="row.skuDefaultImg"
                :src="row.skuDefaultImg"
                alt="SKU图片"
                style="width: 100px; height: 100px; object-fit: cover;"
            >
            <span v-else>无图片</span>
          </template>
        </el-table-column>
      </el-table>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import type {HasSpuResponseDate, Records, SKuInfoData, SkuData} from "@/api/product/spu/type.ts";
import {ref, watch, onMounted,onBeforeMount} from "vue";
import {reqHasSpu, reqSkuList, reqRemoveSpu} from '@/api/product/spu';
// 引入分类的仓库
import useCategoryStore from "@/store/modules/category.ts";
import SpuForm from './spuForm.vue';
import SkuForm from './skuForm.vue';
import type {SpuData} from '@/api/product/spu/type.ts'
import {ElMessage} from 'element-plus';

let categoryStore = useCategoryStore();
let scene = ref<number>(0);//0:显示已有的SPU 1：添加或修改SPU 2：添加SKU结构
let pageNo = ref<number>(1);
let pageSize = ref<number>(3);
// 存储已有的SPU数据
let records = ref<Records>([]);
// 存储SPU总个数
let total = ref<number>(0);
// 获取子组件实例spuform
const spu = ref<any>();
// 获取子组件实例skuform
const sku = ref<any>();
// 存储全部sku数据
let skuArr = ref<SkuData[]>([]);
let show = ref<boolean>(false);

// 监听三级分类ID变化
watch(() => categoryStore.c3Id, () => {
  if (!categoryStore.c3Id) return;
  getHasSpu();
});

onMounted(() => {
  if (categoryStore.c3Id) {
    getHasSpu();
  }
});

const getHasSpu = async (pager = 1) => {
  pageNo.value = pager;
  try {
    const result: HasSpuResponseDate = await reqHasSpu(pageNo.value, pageSize.value, categoryStore.c3Id);
    if (result.code === 200) {
      total.value = result.data.total;
      records.value = result.data?.records || result.data || [];
    } else {
      ElMessage.error(`API 返回错误: ${result.message}`);
    }
  } catch (error) {
    ElMessage.error('请求失败，请稍后重试');
    console.error("请求失败:", error);
  }
};

const changeSize = () => {
  getHasSpu();
};

const addSpu = () => {
  scene.value = 1;
  // 点击添加SPU按钮，调用子组件的方法初始化数据
  spu.value.initAddSpu(categoryStore.c3Id);
};

const updateSpu = (row: SpuData) => {
  scene.value = 1;
  //调用子组件实例方法获取完整的已有的SPU数据
  spu.value.initHasSpuData(row);
};

const changeScene = (obj: { flag: number; params: string }) => {
  scene.value = obj.flag;
  if (obj.params === 'update') {
    // 跳转到列表页
    getHasSpu(pageNo.value);
  } else {
    // 留在当前页
    getHasSpu(); // 重新加载数据
  }
};

// 添加SKU按钮的回调
const addSku = (row: SpuData) => {
  scene.value = 2;
  sku.value.initSkuData(categoryStore.c1Id, categoryStore.c2Id, row);
}
// 查看sku列表数据
const findSKU = async (row: SpuData) => {
  console.log('当前查询的SPU：', row.spuName, '，SPU ID：', row.id); // 新增日志
  let result: SKuInfoData = await reqSkuList((row.id as number));
  console.log('接口返回的SKU数据：', result.data); // 新增日志
  if (result.code === 200) {
    skuArr.value = result.data;
    show.value = true;
  }
}
// 删除已有的spu数据
const deleteSpu = async (row: SpuData) => {
  let result: any = await reqRemoveSpu((row.id as number));
  if (result.code === 200) {
    ElMessage({
      type: 'success',
      message: '删除成功'
    })
    //   获取剩余SPU数据
    getHasSpu(records.value.length > 1 ? pageNo.value : pageNo.value - 1);
  } else {
    ElMessage({
      type: 'error',
      message: '删除失败'
    })
  }
};
// 路由组件销毁前，情况仓库关于分类的数据
onBeforeMount(() => {
  categoryStore.$reset();
})

</script>

<style scoped lang="scss">
</style>
