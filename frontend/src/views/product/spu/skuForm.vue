<template>
  <el-form label-width="100px">
    <el-form-item label="SKU名称">
      <el-input placeholder="SKU名称" v-model="skuParams.skuName"></el-input>
    </el-form-item>
    <el-form-item label="价格(元)">
      <el-input placeholder="价格(元)" type="number" v-model="skuParams.price"></el-input>
    </el-form-item>
    <el-form-item label="重量(克)">
      <el-input placeholder="重量(克)" type="number" v-model="skuParams.weight"></el-input>
    </el-form-item>
    <el-form-item label="SKU描述">
      <el-input placeholder="SKU描述" type="textarea" v-model="skuParams.skuDesc"></el-input>
    </el-form-item>
    <el-form-item label="平台属性">
      <el-form :inline="true">
        <el-form-item v-for="(item,index) in attrArr" :key="item.attrId" :label="item.attrName">
          <el-select v-model="item.attrIdAndValueId" style="width: 200px">
            <el-option
                :value="`${item.attrId}:${attrvalue.attrValueId}`"
                v-for="(attrvalue,idx) in JSON.parse(item.attrValueList || '[]')"
                :key="attrvalue.attrValueId"
                :label="attrvalue.valueName"
            ></el-option>
          </el-select>
        </el-form-item>
      </el-form>
    </el-form-item>
    <el-form-item label="销售属性">
      <el-form :inline="true">
        <el-form-item :label="item.saleAttrName" v-for="(item,index) in saleArr" :key="index">
          <el-select v-model="item.saleIdAndValueId" style="width: 200px">
            <el-option
                v-for="(value, idx) in item.saleAttrValueList"
                :key="idx"
                :label="value"
                :value="`${item.saleAttrId}:${idx + 1}`"
            ></el-option>
          </el-select>
        </el-form-item>
      </el-form>
    </el-form-item>
    <el-form-item label="图片名称">
      <el-table border :data="imgArr" ref="table">
        <el-table-column type="selection" width="80px" align="center"></el-table-column>
        <el-table-column label="图片">
          <template #="{row, $index}">
            <img :src="row.imgUrl" alt="" style="width: 130px;height:100px ">
          </template>
        </el-table-column>
        <el-table-column label="名称" prop="id"></el-table-column>
        <el-table-column label="操作">
          <template #="{row, $index}">
            <el-button type="primary" size="small" @click="handler(row)">设置默认</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-form-item>
    <el-form-item>
      <el-button type="primary" size="default" @click="save">保存</el-button>
      <el-button type="primary" size="default" @click="cancel">取消</el-button>
    </el-form-item>
  </el-form>
</template>

<script setup lang="ts">
// 引入API
import {reqAttr} from "@/api/product/attr";
import {reqSpuImageList, reqSpuHasSaleAttr, reqAddSku} from "@/api/product/spu";
import {SkuData} from "@/api/product/spu/type.ts";
import {reactive, ref} from "vue";
import {ElMessage} from "element-plus";
// 平台属性
let attrArr = ref<any[]>([]);
// 销售属性
let saleArr = ref<any[]>([]);
// 照片墙数据
let imgArr = ref<any[]>([]);
// 获取laber组件实例
let table = ref<any>();

//   收集SKU数据参数
let skuParams = reactive<SkuData>({
  category3Id: "",//三级分类
  spuId: "",//SPU的ID
  tmId: "",//品牌ID
  skuName: "",//SKU名称
  price: "",// 价格
  weight: "",//重量
  skuDesc: "",//描述
  skuAttrValueList: [],
  skuSaleAttrValueList: [],
  skuDefaultImg: "",//SKU图片地址
})
// 当前子组件的方法对外暴露
const initSkuData = async (c1Id: number | string, c2Id: number | string, spu: any) => {
  // 收集数据
  skuParams.category3Id = spu.category3Id;
  skuParams.spuId = spu.id;
  skuParams.tmId = spu.tmId;
  // 获取平台属性
  let result: any = await reqAttr(c1Id, c2Id, spu.category3Id)
//   获取对应销售属性
  let result1: any = await reqSpuHasSaleAttr(spu.id)
//   获取照片墙数据
  let result2: any = await reqSpuImageList(spu.id)
  // 平台数据
  attrArr.value = result.data;
  // 销售属性
  saleArr.value = result1.data;
  // 图片属性
  imgArr.value = result2.data;

}
// 取消按钮回调
const cancel = () => {
  $emit('changeScene', {flag: 0, params: ''});
}
// 设置默认图片的方法回调
const handler = (row: any) => {
  // 点击的时候图片复选框不勾选
  imgArr.value.forEach((item: any) => {
    table.value.toggleRowSelection(item, false);
  });
  // 选中的图片采购选
  table.value.toggleRowSelection(row, true);
  // 收集图片地址
  skuParams.skuDefaultImg = row.imgUrl;
}
// 对外暴露方法
defineExpose({
  initSkuData
});
// 保存按钮的方法
const save = async () => {
//   整理参数
//   平台属性
  let attrArrs = attrArr.value.reduce((prev: any, next: any) => {
    if (next.attrIdAndValueId) {
      let [attrId, valueId] = next.attrIdAndValueId.split(':');
      prev.push({attrId: Number(attrId), valueId: Number(valueId)});
    }
    return prev;
  }, []);
  skuParams.skuAttrValueList = attrArrs;
//    销售属性
  skuParams.skuSaleAttrValueList = saleArr.value.reduce((prev: any, next: any) => {
    if (next.saleIdAndValueId) {
      let [saleAttrId, saleAttrValueId] = next.saleIdAndValueId.split(':');
      // 修复5：销售属性ID转为数字类型
      prev.push({saleAttrId: Number(saleAttrId), saleAttrValueId: Number(saleAttrValueId)});
    }
    return prev;
  }, []);
//   添加SKU的请求
  let result: any = await reqAddSku(skuParams)
  if(result.code === 200){
    ElMessage({type: 'success', message: '添加SKU成功'});
    $emit('changeScene', {flag: 0, params: ''});
  }else {
    ElMessage({type: 'error', message: '添加SKU失败'})
  }
}
// 自定义事件的方法
let $emit = defineEmits(['changeScene']);
</script>

<style scoped lang="scss">

</style>