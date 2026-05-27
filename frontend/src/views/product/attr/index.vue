<template>
  <div>
    <!-- 引入Category三级分类全局组件 -->
    <Category :scene="scene"/>
    <el-card style="margin: 10px 0">
      <div v-show="scene===0">
        <el-button @click="addAttr" type="primary" size="default" icon="Plus" :disabled="!categoryStore.c3Id">添加属性
        </el-button>
        <el-table border style="margin: 10px 0" :data="attrArr">
          <el-table-column label="序号" type="index" align="center" width="80px"/>
          <el-table-column label="属性名称" width="180px" prop="attrName"/>
          <el-table-column label="属性值名称">
            <template #default="{ row }">
              <div v-if="false">
                调试: attrValueList={{ row.attrValueList }}, length={{ row.attrValueList?.length }}
              </div>

              <template v-if="hasValidAttrValues(row)">
                <el-tag
                    v-for="(item, index) in getAttrValues(row)"
                    :key="item.attrValueId ?? index"
                    type="info"
                    style="margin-right: 5px; margin-bottom: 5px;"
                >
                  {{ item.valueName || '未知值' }}
                </el-tag>
              </template>
              <span v-else style="color: #999">无属性值</span>
            </template>
          </el-table-column>
          <el-table-column label="操作" width="300px">
            <template #default="scope">
              <el-button type="primary" size="small" icon="Edit" @click="editAttr(scope.row)">编辑</el-button>
              <el-popconfirm
                  :title="`您确定要删除 ${scope.row.attrName}?`" width="200px"
                  @confirm="handleDeleteAttr(scope.row.attrId)"
              >
                <template #reference>
                  <el-button type="danger" size="small" icon="Delete">删除</el-button>
                </template>
              </el-popconfirm>
            </template>
          </el-table-column>
        </el-table>
      </div>
      <div v-show="scene===1">
        <el-form :inline="true">
          <el-form-item label="属性名称">
            <el-input placeholder="请输入属性名称" v-model="attrParams.attrName"></el-input>
          </el-form-item>
        </el-form>
        <el-button @click="addAttrValue" :disabled="!attrParams.attrName" type="primary">添加属性值</el-button>
        <el-button type="primary" @click="cancel">取消</el-button>
        <el-table border style="margin: 10px 0" :data="attrParams.attrValueList">
          <el-table-column label="序号" type="index" align="center" width="80px"/>
          <el-table-column label="属性值名称" prop="valueName">
            <template #default="{ row, index }">
              <el-input v-if="row.flag" @blur="toLook(row, index)" size="small" v-model="row.valueName"
                        placeholder="请输入属性值名称" :ref="(el) => { if (el) inputArr[index] = el; }"></el-input>
              <div v-else @click="toEdit(row, index)">{{ row.valueName }}</div>
            </template>
          </el-table-column>
          <el-table-column label="属性值操作" width="300px">
            <template #default="{ $index }">
              <el-button type="danger" size="small" @click="deleteAttrValue($index)">删除</el-button>
            </template>
          </el-table-column>
        </el-table>
        <el-button type="primary" @click="save"
                   :disabled="!attrParams.attrValueList.some(item => item.valueName?.trim())">保存
        </el-button>
        <el-button type="primary" @click="cancel">取消</el-button>
      </div>
    </el-card>
  </div>
</template>

<script setup lang="ts">
import Category from "@/components/Category/index.vue";
// 修复1：添加onBeforeUnmount导入，移除无用的onBeforeMount
import {watch, ref, reactive, nextTick, onBeforeUnmount} from "vue";
import {ElMessage, ElInput} from "element-plus";
import {reqAttr, reqAddOrUpdateAttr, reqRemoveAttr} from "@/api/product/attr";
import type {AttrResponseData, Attr, AttrValue} from "@/api/product/attr/type.ts";
import useCategoryStore from "@/store/modules/category.ts";

const categoryStore = useCategoryStore();
const attrArr = ref<Attr[]>([]);
const scene = ref<number>(0);

const attrParams = reactive<Attr>({
  attrId: undefined,
  attrName: "",
  attrValueList: [] as AttrValue[],
  category3Id: 0,
  categoryLevel: 3
});

const inputArr = ref<InstanceType<typeof ElInput>[]>([]);

// 修复2：先定义getAttr函数（解决watch初始化访问不到的问题）
const getAttr = async () => {
  const {c1Id, c2Id, c3Id} = categoryStore;
  if (!c1Id || !c2Id || !c3Id) {
    attrArr.value = [];
    ElMessage.warning("请先完整选择一级、二级、三级分类！");
    return;
  }

  try {
    const result: AttrResponseData = await reqAttr(c1Id, c2Id, c3Id);
    if (result.code === 200) {
      console.log('API返回的属性数据:', result.data);
      // 修复：移除冗余的processedData变量，直接赋值
      attrArr.value = result.data.map(attr => {
        let processedAttrValueList;

        if (typeof (attr.attrValueList as unknown as string) === 'string') {
          try {
            processedAttrValueList = JSON.parse(attr.attrValueList as unknown as string);
          } catch (e) {
            console.error('解析单个属性值列表失败:', e);
            processedAttrValueList = [];
          }
        } else {
          processedAttrValueList = attr.attrValueList;
        }

        return {
          ...attr,
          attrValueList: processedAttrValueList,
          category3Id: attr.category3Id
        };
      }) as Attr[];
    }
  } catch (error) {
    attrArr.value = [];
    ElMessage.error("获取属性数据失败，请检查分类选择是否正确！");
    console.error("属性请求失败原因：", error);
  }
};

const hasValidAttrValues = (row: Attr) => {
  const values = getAttrValues(row);
  return values && values.length > 0;
};

const getAttrValues = (row: Attr) => {
  if (!row.attrValueList) return [];

  if (typeof (row.attrValueList as unknown as string) === 'string') {
    try {
      const parsedValue = JSON.parse(row.attrValueList as unknown as string);
      return Array.isArray(parsedValue) ? parsedValue : [];
    } catch (e) {
      console.error('解析属性值列表失败:', e);
      return [];
    }
  }

  if (Array.isArray(row.attrValueList)) {
    return row.attrValueList;
  }

  return [];
};

const editAttr = (row: Attr) => {
  scene.value = 1;
  Object.assign(attrParams, {
    attrId: row.attrId,
    attrName: row.attrName,
    attrValueList: [...row.attrValueList],
    category3Id: row.category3Id,
    categoryLevel: row.categoryLevel
  });
  console.log('编辑属性:', row);
};

// 删除某个已有属性的方法回调
const handleDeleteAttr = async (attrId: number) => {
  try {
    const result: any = await reqRemoveAttr(attrId);
    if (result.code === 200) {
      ElMessage({type: 'success', message: '删除成功'});
      await getAttr(); // 修复：添加await等待异步操作完成
    } else {
      ElMessage({type: 'error', message: '删除失败'});
    }
  } catch (error) {
    console.error('删除失败:', error);
    ElMessage({type: 'error', message: '网络连接异常，请稍后重试'});
  }
};

// 现在watch可以正常访问getAttr了
watch(() => categoryStore.c3Id, async () => {
  if (categoryStore.c1Id && categoryStore.c2Id && categoryStore.c3Id) {
    await getAttr();
  } else {
    attrArr.value = [];
  }
}, {immediate: true});

const addAttr = () => {
  resetAttrParams();
  scene.value = 1;
};

const cancel = () => {
  scene.value = 0;
};

const addAttrValue = () => {
  const newIndex = attrParams.attrValueList.length;
  attrParams.attrValueList.push({
    valueName: "",
    flag: true,
    attrValueId: undefined
  });

  nextTick(() => {
    attrParams.attrValueList = [...attrParams.attrValueList];
    setTimeout(() => {
      const targetInput = inputArr.value[newIndex];
      if (targetInput && targetInput.$el) {
        const inputElement = targetInput.$el.querySelector('input');
        if (inputElement) {
          inputElement.focus();
          console.log('输入框聚焦成功！');
        }
      }
    }, 100);
  });
};

const deleteAttrValue = (index: number) => {
  attrParams.attrValueList.splice(index, 1);
};

const save = async () => {
  if (!attrParams.attrName.trim()) {
    ElMessage.error('请输入属性名称');
    return;
  }

  if (!categoryStore.c3Id) {
    ElMessage.error('请选择三级分类');
    return;
  }

  const validAttrValues = attrParams.attrValueList.filter(item =>
      item.valueName && item.valueName.trim() !== ''
  );

  if (validAttrValues.length === 0) {
    ElMessage.error('请至少添加一个有效的属性值');
    return;
  }

  attrParams.category3Id = categoryStore.c3Id;
  attrParams.attrValueList = validAttrValues;

  try {
    const result: any = await reqAddOrUpdateAttr(attrParams);
    console.log('API响应:', result);

    if (result.code === 200 ||
        (typeof result === 'string' && result.includes('成功')) ||
        (result.code === '200') ||
        (result.success === true)) {
      ElMessage({
        type: 'success',
        message: attrParams.attrId ? '修改成功' : '添加成功'
      });

      setTimeout(async () => { // 修复：添加async
        scene.value = 0;
        await getAttr(); // 修复：添加await等待异步操作完成
      }, 500);
    } else {
      let errorMessage = '';
      if (typeof result === 'string') {
        errorMessage = result;
      } else if (result.message) {
        errorMessage = result.message;
      } else if (result.msg) {
        errorMessage = result.msg;
      } else {
        errorMessage = attrParams.attrId ? '修改失败' : '添加失败';
      }

      ElMessage({
        type: 'error',
        message: errorMessage
      });
    }
  } catch (error) {
    console.error('保存失败:', error);
    if (error instanceof TypeError && error.message.includes('message channel')) {
      ElMessage.error('网络连接异常，请稍后重试');
    } else {
      ElMessage.error('保存失败，请检查网络连接');
    }
  }
};

const toLook = (row: AttrValue, index: number) => {
  if (!row.valueName.trim()) {
    ElMessage.error('属性值不能为空');
    row.flag = true;
    nextTick(() => {
      inputArr.value[index]?.$el.querySelector('input')?.focus();
    });
    return;
  }

  const isDuplicate = attrParams.attrValueList.some(
      (item, i) => i !== index && item.valueName === row.valueName
  );

  if (isDuplicate) {
    ElMessage.error('属性值不能重复');
    row.flag = true;
    return;
  }

  row.flag = false;
};

const toEdit = (row: AttrValue, index: number) => {
  row.flag = true;
  nextTick(() => {
    inputArr.value[index]?.$el.querySelector('input')?.focus();
  });
};

const resetAttrParams = () => {
  attrParams.attrId = undefined;
  attrParams.attrName = "";
  attrParams.attrValueList = [];
  attrParams.category3Id = categoryStore.c3Id;
  attrParams.categoryLevel = 3;
};

// 修复3：把onBeforeMount改为onBeforeUnmount（组件销毁前清空仓库）
// 路由组件销毁的时候，把仓库分类相关的数据清空
onBeforeUnmount(() => {
  // 清空仓库的数据
  categoryStore.$reset();
});
</script>

<style scoped lang="scss">
</style>