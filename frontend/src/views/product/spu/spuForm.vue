<template>
  <el-form label-width="100px" :model="SpuParams">
    <el-form-item label="SPU名称">
      <el-input placeholder="请输入SPU名称" v-model="SpuParams.spuName"></el-input>
    </el-form-item>
    <el-form-item label="SPU品牌">
      <el-select v-model="SpuParams.tmId" placeholder="请选择品牌">
        <el-option v-for="(item,index) in AllTradeMark" :key="item.id" :label="item.tmName"
                   :value="item.id"></el-option>
      </el-select>
    </el-form-item>
    <el-form-item label="SPU描述">
      <el-input type="textarea" placeholder="请你输入SPU描述" v-model="SpuParams.description"></el-input>
    </el-form-item>
    <el-form-item label="SPU图片">
      <el-upload
          v-model:file-list="imgList"
          action="/api/admin/product/fileUpload "
          list-type="picture-card"
          :on-preview="handlePictureCardPreview"
          :on-remove="handleRemove"
          :before-upload="handlerUpload"
      >
        <el-icon>
          <Plus></Plus>
        </el-icon>
      </el-upload>

      <el-dialog v-model="dialogVisible">
        <img w-full :src="dialogImageUrl" alt="Preview Image" style="width: 100%;height: 150%;"/>
      </el-dialog>

    </el-form-item>
    <el-form-item label="SPU销售属性">
      <el-input placeholder="请输入SPU属性名称" v-model="newSaleAttrName" style="width: 300px;"></el-input>
      <el-button @click="addSaleAttr" :disabled="!newSaleAttrName" style="margin-left:10px" type="primary"
                 size="default" :icon="Plus">添加属性
      </el-button>

      <div style="margin: 10px 0;" v-if="showSaleAttrValueInput">
        <el-input
            placeholder="请输入属性值"
            v-model="newSaleAttrValue"
            style="width: 300px;margin-right: 10px;"
        ></el-input>
        <el-button @click="confirmAddSaleAttrValue" type="primary" size="default">确认添加</el-button>
        <el-button @click="cancelAddSaleAttrValue" size="default">取消</el-button>
      </div>

      <el-table border style="margin: 10px 0 " :data="saleAttr">
        <el-table-column label="序号" type="index" align="center" width="80px"></el-table-column>
        <el-table-column label="销售属性名称" width="120px" prop="saleAttrName"></el-table-column>
        <el-table-column label="销售属性值">
          <template #="{row, $index}">
            <div v-if="row.saleAttrValueList && row.saleAttrValueList.length > 0">
              <el-tag
                  style="margin:0 5px"
                  v-for="(item, index) in row.saleAttrValueList"
                  :key="index"
                  class="mx-1"
                  closable
                  @close="removeSaleAttrValue(row, index)"
              >
                {{ item }}
              </el-tag>
            </div>
            <el-button type="primary" size="small" icon="Plus" @click="showAddSaleAttrValueInput($index)">添加属性值
            </el-button>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="120px">
          <template #="{row, $index}">
            <el-button type="primary" size="small" icon="Delete" @click="saleAttr.splice($index,1)"></el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-form-item>
        <el-button type="primary" size="default" @click="save">保存</el-button>
        <el-button type="primary" size="default" @click="cancel">取消</el-button>
      </el-form-item>
    </el-form-item>
  </el-form>
</template>

<script setup lang="ts">
import type {SpuData} from "@/api/product/spu/type.ts";
import {ref, computed} from 'vue';
import {reqAllTrademark, reqSpuImageList, reqSpuHasSaleAttr, reqAllSaleAttr, reqAddOrUpdateSpu} from '@/api/product/spu'
import type {
  HasSaleAttr,
  SaleAttr,
  SpuImg,
  Trademark,
  AllTradeMark,
  SpuHasImg,
  SaleAttrResponseData,
  HasSaleAttrResponseData
} from '@/api/product/spu/type.ts';
import {Plus, Delete} from '@element-plus/icons-vue';
import {ElMessage} from "element-plus";

const showSaleAttrValueInput = ref<boolean>(false);
const currentSaleAttrIndex = ref<number>(-1);
const newSaleAttrName = ref<string>('');
const newSaleAttrValue = ref<string>('');

// 照片墙预览/删除/上传校验逻辑不变
const handlePictureCardPreview = (file: any) => {
  dialogImageUrl.value = file.url || file.imgUrl; // 🔥 兼容两种字段名
  dialogVisible.value = true;
};
const handleRemove = (file: any, fileList: any[]) => {
  console.log('移除图片', file, fileList);
  imgList.value = fileList; // 🔥 同步删除后的列表
};
const handlerUpload = (file: any) => {
  if (file.type == 'image/png' || file.type == 'image/jpeg' || file.type == 'image/gif') {
    if (file.size / 1024 / 1024 < 3) {
      return true;
    } else {
      ElMessage.error('上传的文件需小于3M')
      return false;
    }
  } else {
    ElMessage.error('仅支持jpg/png/jpeg/gif图片格式')
    return false;
  }
}

const $emit = defineEmits(['changeScene']);
const cancel = () => {
  $emit('changeScene', {
    flag: 0, // 固定为 0，表示返回列表页
    params: SpuParams.value.id ? 'update' : 'add'
  });
};
let AllTradeMark = ref<Trademark[]>([]);
let imgList = ref<SpuImg[]>([]); // 🔥 存储图片列表（兼容新增/编辑）
let saleAttr = ref<SaleAttr[]>([]);
let allSaleAttr = ref<HasSaleAttr[]>([]);
let dialogVisible = ref<boolean>(false);
let dialogImageUrl = ref<string>('')
let SpuParams = ref<SpuData>({
  category3Id: 0,
  spuName: "",
  description: "",
  tmId: 0,
  spuImageList: [],
  spuSaleAttrList: []
});
let saleAttrIdAndValueName = ref<string[]>([]);

// 初始化SPU数据：修复图片回显逻辑
const initHasSpuData = async (spu: SpuData) => {
  SpuParams.value = spu;
  try {
    let result = await reqAllTrademark();
    let result1: SpuHasImg = await reqSpuImageList((spu.id as number))
    let result2: SaleAttrResponseData = await reqSpuHasSaleAttr((spu.id as number))
    let result3: HasSaleAttrResponseData = await reqAllSaleAttr();

    AllTradeMark.value = result.data || [];
    imgList.value = result1.data.map(item => ({
      name: item.imgName || String(item.id),
      url: item.imgUrl || item.url,
      id: item.id
    }))
    saleAttr.value = result2.data || [];
    allSaleAttr.value = result3.data || [];
  } catch (error) {
    console.error('初始化SPU数据失败:', error);
    ElMessage.error('初始化数据失败，请重试');
  }
};

let unSalectSaleAttr = computed(() => {
  return allSaleAttr.value.filter(item =>
      saleAttr.value.every(item1 => item.name != item1.saleAttrName)
  ).filter(item => item.name);
});

// 销售属性相关逻辑不变
const addSaleAttr = () => {
  if (!newSaleAttrName.value.trim()) {
    ElMessage.error('请输入SPU属性名称');
    return;
  }
  if (saleAttr.value.some(item => item.saleAttrName === newSaleAttrName.value.trim())) {
    ElMessage.warning('该销售属性已存在');
    return;
  }
  saleAttr.value.push({
    baseSaleAttrId: 0,
    saleAttrName: newSaleAttrName.value.trim(),
    saleAttrValueList: []
  });
  newSaleAttrName.value = '';
  ElMessage.success('销售属性添加成功');
};

const showAddSaleAttrValueInput = (index: number) => {
  currentSaleAttrIndex.value = index;
  showSaleAttrValueInput.value = true;
  newSaleAttrValue.value = '';
};

const cancelAddSaleAttrValue = () => {
  showSaleAttrValueInput.value = false;
  newSaleAttrValue.value = '';
  currentSaleAttrIndex.value = -1;
};

const confirmAddSaleAttrValue = () => {
  if (currentSaleAttrIndex.value === -1) {
    ElMessage.error('未选择要添加属性值的行');
    return;
  }
  if (!newSaleAttrValue.value.trim()) {
    ElMessage.error('请输入属性值');
    return;
  }
  const currentRow = saleAttr.value[currentSaleAttrIndex.value];
  if (!currentRow.saleAttrValueList) {
    currentRow.saleAttrValueList = [];
  }
  if (currentRow.saleAttrValueList.includes(newSaleAttrValue.value.trim())) {
    ElMessage.warning('该属性值已存在');
    return;
  }
  currentRow.saleAttrValueList.push(newSaleAttrValue.value.trim());
  newSaleAttrValue.value = '';
  showSaleAttrValueInput.value = false;
  currentSaleAttrIndex.value = -1;
  ElMessage.success('属性值添加成功');
};

const removeSaleAttrValue = (row: SaleAttr, index: number) => {
  if (row.saleAttrValueList) {
    row.saleAttrValueList.splice(index, 1);
    ElMessage.success('属性值已移除');
  }
};

// 保存按钮的回调
const save = async () => {
  if (!SpuParams.value.spuName.trim()) {
    ElMessage.error('请输入SPU名称');
    return;
  }
  if (Number(SpuParams.value.tmId) === 0) {
    ElMessage.error('请选择品牌');
    return;
  }
  if (!SpuParams.value.description.trim()) {
    ElMessage.error('请输入SPU描述');
    return;
  }
  if (Number(SpuParams.value.category3Id) === 0) {
    ElMessage.error('请选择三级分类');
    return;
  }
  SpuParams.value.spuImageList = imgList.value.map(item => item.url || '') as any
  SpuParams.value.spuSaleAttrList = saleAttr.value;

  console.log('最终提交数据:', JSON.stringify(SpuParams.value, null, 2));

  try {
    let result = await reqAddOrUpdateSpu(SpuParams.value)
    if (result.code == 200) {
      ElMessage.success(SpuParams.value.id ? '更新成功' : '添加成功')
      if (SpuParams.value.id) {
        const imgResult: SpuHasImg = await reqSpuImageList(SpuParams.value.id);
        imgList.value = imgResult.data.map(item => ({
          name: item.imgName || String(item.id),
          url: item.imgUrl || item.url,
          id: item.id
        }));
      }
      $emit('changeScene', {flag:0,params:SpuParams.value.id?'update':'add'});
    } else {
      ElMessage.error(result.message || (SpuParams.value.id ? '更新失败' : '添加失败'))
    }
  } catch (error: any) {
    console.error('保存失败:', error.response?.data || error);
    ElMessage.error('保存失败：' + (error.response?.data?.message || '服务器错误'));
  }
}
// 添加一个新的SPU初始化请求方法
const initAddSpu = async (category3Id: number|string) => {
  // 清楚数据
  Object.assign(SpuParams.value,{
    category3Id: 0,
    spuName: "",
    description: "",
    tmId: 0,
    spuImageList: [],
    spuSaleAttrList: []
  })
  // 清空照片
  imgList.value = [];
  // 清空销售属性
  saleAttr.value = [];
  // 清空销售属性数据
  saleAttrIdAndValueName.value = [];
  SpuParams.value.category3Id = category3Id;
  let result: AllTradeMark = await reqAllTrademark();
  let result1: HasSaleAttrResponseData = await reqAllSaleAttr();
  // 存储数据
  AllTradeMark.value = result.data;
  allSaleAttr.value = result1.data;
}

defineExpose({initHasSpuData, initAddSpu});
</script>

<style scoped lang="scss">
</style>