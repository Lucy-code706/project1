<template>
  <el-card>
    <el-table border style="margin: 10px 0" :data="skuArr">
      <el-table-column label="序号" type="index" align="center" width="80px"></el-table-column>
      <el-table-column label="名称" show-overflow-tooltip width="200px" prop="skuName"></el-table-column>
      <el-table-column label="描述" show-overflow-tooltip width="200px" prop="skuDesc"></el-table-column>
      <el-table-column label="图片" width="200px">
        <template #="{row, $index}">
          <img :src="row.skuDefaultImg" style="width: 150px;height: 100px;">
        </template>
      </el-table-column>
      <el-table-column label="重量" width="200px" prop="weight"></el-table-column>
      <el-table-column label="价格" width="200px" prop="price"></el-table-column>
      <el-table-column label="操作" width="350px" fixed="right">
        <template #="{row, $index}">
          <el-button type="primary" size="small" :icon="row.isSale==1?'Bottom':'Top'"
                     @click="updateSale(row)"></el-button>
          <el-button type="primary" size="small" icon="Edit" @click="updateSku"></el-button>
          <el-button type="primary" size="small" icon="InfoFilled" @click="findSku(row)"></el-button>

          <el-popconfirm :title="`您确定要删除${row.skuName}?`" width="200px" @confirm="removeSku(row.id)">
            <template #reference>
              <el-button type="primary" size="small" icon="Delete"></el-button>
            </template>
          </el-popconfirm>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination
        v-model:current-page="pageNo"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 30, 40]"
        :background="true"
        layout="sizes, prev, pager, next,jumper,->,sizes,total"
        :total="total"
        @current-change="getHasSku"
        @size-change="handler"
    />
    <!--    抽屉组件-->
    <span>Hi, there!</span>
    <el-drawer v-model="drawer">
      <template #header>
        <h4>查看商品详情</h4>
      </template>
      <template #default>
        <el-row style="margin: 10px 0">
          <el-col :span="6">名称</el-col>
          <el-col :span="18">{{skuInfo.skuName}}</el-col>
        </el-row>
        <el-row style="margin: 10px 0">
          <el-col :span="6">描述</el-col>
          <el-col :span="18">{{skuInfo.skuDesc}}</el-col>
        </el-row>
        <el-row style="margin: 10px 0">
          <el-col :span="6">价格</el-col>
          <el-col :span="18">{{skuInfo.price}}</el-col>
        </el-row>
        <el-row style="margin: 10px 0">
          <el-col :span="6">平台属性</el-col>
          <el-col :span="18">
            <el-tag style="margin: 5px"
                    v-for="(item, index) in skuInfo.skuAttrValueList || []"
                    :key="item.id || index">
              {{ item.attrName ||'属性值'}}:{{ item.valueName || '暂无'}}
            </el-tag>
            <span v-if="!skuInfo.skuAttrValueList || skuInfo.skuAttrValueList.length === 0">暂无平台属性</span>
          </el-col>
        </el-row>
        <el-row style="margin: 10px 0">
          <el-col :span="6">销售属性</el-col>
          <el-col :span="18">
            <el-tag style="margin: 5px"
                    v-for="(item, index) in skuInfo.skuSaleAttrValueList || []"
                    :key="item.id || index">
              {{ item.saleAttrValueName }}
            </el-tag>
            <span v-if="!skuInfo.skuSaleAttrValueList || skuInfo.skuSaleAttrValueList.length === 0">暂无销售属性</span>
          </el-col>
        </el-row>
        <el-row style="margin: 10px 0">
          <el-col :span="6">商品图片</el-col>
          <el-col :span="18">
            <el-carousel :interval="4000" type="card" height="200px">
              <el-carousel-item v-for="(item, index) in skuInfo.skuImageList || []" :key="item.id || index">
                <img :src="item.imgUrl" alt="商品图片" style="width: 100%; height: 100%; object-fit: cover;">
              </el-carousel-item>
              <el-carousel-item v-if="!skuInfo.skuImageList || skuInfo.skuImageList.length === 0">
                <div style="text-align: center; line-height: 200px;">暂无商品图片</div>
              </el-carousel-item>
            </el-carousel>
          </el-col>
        </el-row>
      </template>
      <template #footer></template>
    </el-drawer>
  </el-card>
</template>

<script setup lang="ts">
import {ref, onMounted} from 'vue';
//引入请求
import {reqSkuList, reqSaleSku, reqCancelSale,reqSkuInfo,reqRemoveSku} from '@/api/product/sku'
import type {SkuResponseData, SkuData} from "@/api/product/sku/type.ts";
import {ElMessage} from "element-plus";
// 分页器当前页码
let pageNo = ref<number>(1);
// 每页展示几条数据
let pageSize = ref<number>(10);
let total = ref<number>(0);
let skuArr = ref<SkuData[]>([]);
let drawer = ref<boolean>(false);
let skuInfo = ref<any>({});
onMounted(() => {
  getHasSku();
});
const getHasSku = async (pager = 1) => {
  // 当前分页器的页码
  pageNo.value = pager;
  let result: SkuResponseData = await reqSkuList(pageNo.value, pageSize.value);
  if (result.code === 200) {
    total.value = result.data.total;
    skuArr.value = result.data.records;
  }
}
// 分页器下拉菜单发生变化触发
const handler = (pageSizes: number) => {
  getHasSku();
}
// 商品上架与下架的操作
const updateSale = async (row: SkuData) => {
  // isSale=1,说明是下架处理，否则else与之相反
  if (row.isSale === 1) {
    // 下架操作
    await reqCancelSale((row.id as number));
    //   提示信息
    ElMessage({type: 'success', message: '下架成功'})
    //   发请求获取更新后的信息
    getHasSku(pageNo.value);
  } else {
    await reqSaleSku((row.id as number));
    ElMessage({type: 'success', message: '上架成功'})
    getHasSku(pageNo.value);
  }
}
// 更新已有的SKU
const updateSku = () => {
  ElMessage({type: 'success', message: '正在努力更新中......'})
}
// 查看商品详情按钮的回调
const findSku = async (row: SkuData) => {
  drawer.value = true;
  let result = await reqSkuInfo((row.id as number));
  skuInfo.value = result.data;
  console.log('查看商品详情：', skuInfo.value); // 这里可以确认 skuImageList 是否存在
}
// 删除某一个已有商品
const removeSku = async (id:number)=>{
// 删除某一个已有商品的情况
  let result:any = await reqRemoveSku(id)
  if (result.code === 200){
    ElMessage({type: 'success', message: '删除成功'})
  //   获取已有商品
    getHasSku(pageNo.value);
  }else {
    ElMessage({type: 'error', message: '系统数据不能删除'})
  }
}


</script>

<style scoped>
.el-carousel__item h3 {
  color: #475669;
  opacity: 0.75;
  line-height: 200px;
  margin: 0;
  text-align: center;
}

.el-carousel__item:nth-child(2n) {
  background-color: #99a9bf;
}

.el-carousel__item:nth-child(2n + 1) {
  background-color: #d3dce6;
}
</style>