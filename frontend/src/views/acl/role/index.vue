<template>
  <el-card>
    <el-form :inline="true" class="form">
      <el-form-item label="职位搜索">
        <el-input placeholder="请输入搜索职位关键字" v-model="keyword"></el-input>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" size="default" style="width: 80px" class="btn" :disabled=" keyword?false:true "
                   @click="search">搜索
        </el-button>
        <el-button type="primary" size="default" style="width: 80px" class="btn" @click="reset">重置</el-button>
      </el-form-item>
    </el-form>
  </el-card>
  <el-card style="margin: 10px 0">
    <el-button type="primary" size="default" icon="Plus" class="btn" @click="addRole">添加职位</el-button>
    <el-table border style="margin: 10px 0" :data="allRole">
      <el-table-column type="index" align="center" label="#"></el-table-column>
      <el-table-column label="ID" align="center" prop="id"></el-table-column>
      <el-table-column label="职位名称" align="center" show-overflow-tooltip prop="roleName"></el-table-column>
      <el-table-column label="创建时间" align="center" show-overflow-tooltip prop="createTime"></el-table-column>
      <el-table-column label="更新时间" align="center" show-overflow-tooltip prop="updateTime"></el-table-column>
      <el-table-column label="操作" align="center" width="450px">
        <template #default="{row,$index}">
          <el-button type="primary" class="btn" size="small" icon="User" @click="setPermisstion(row)">分配权限
          </el-button>
          <el-button type="primary" class="btn" size="small" icon="Edit" @click="updateRole(row)">编辑</el-button>
          <el-popconfirm :title="`你确定要删除${row.roleName}?`" width="300px" @confirm="removeRole(row.id)">
            <template #reference>
              <el-button type="primary" class="btn" size="small" icon="Delete">删除</el-button>
            </template>
          </el-popconfirm>
        </template>
      </el-table-column>
    </el-table>
    <!--    分页器-->
    <el-pagination
        v-model:current-page="pageNo"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 30, 40]"
        :background="true"
        layout="sizes, prev, pager, next,jumper,->,sizes,total"
        :total="total"
        @current-change="getHasRole"
        @size-change="sizeChange"
    />
  </el-card>
  <!--  添加职位与更新已有职位的结构：对话框-->
  <el-dialog v-model="dialogVisible" :title="RoleParams.id?'更新职位':'添加职位'">
    <el-form :model="RoleParams" :rules="rules" ref="form">
      <el-form-item label="职位名称" prop="roleName">
        <el-input placeholder="请输入职位名称" v-model="RoleParams.roleName"></el-input>
      </el-form-item>
    </el-form>
    <template #footer>
      <el-button type="primary" size="default" class="btn" @click="dialogVisible = false">取消</el-button>
      <el-button type="primary" size="default" class="btn" @click="save">确定</el-button>
    </template>
  </el-dialog>
  <!--  抽屉组件：分配职位用户菜单权限与按钮的权限-->
  <el-drawer v-model="drawer">
    <template #header>
      <h4>分配菜单与按钮的权限</h4>
    </template>
    <template #default>
      <el-tree ref="tree"
               style="max-width: 600px"
               :data="permissionTree"
               show-checkbox
               node-key="id"
               default-expand-all
               :default-checked-keys="checkedPermissionIds"
               :props="defaultProps"
      />
    </template>
    <template #footer>
      <div style="flex: auto">
        <el-button @click="drawer=false">取消</el-button>
        <el-button type="primary" @click="handler">确定</el-button>
      </div>
    </template>
  </el-drawer>
</template>

<script setup lang="ts">
import {ref, onMounted, reactive, nextTick} from "vue";
// 请求方法
import {
  reqRemoveRole,
  reqAllRoleList,
  reqAddOrUpdateRole,
  reqAllMenuList,
  reqSetPermisstion,
} from '@/api/acl/role/index.ts';
import type {RoleResponseData, Records, RoleData, MenuResponseData, MenuList} from '@/api/acl/role/type.ts'
// 引入骨架仓库
import useLayOutSettingStore from "@/store/modules/setting.ts";
import {ElMessage} from "element-plus";

let settingStore = useLayOutSettingStore();
// 当前页码
const pageNo = ref(1);
// 每页显示的条数
let pageSize = ref(10);
// 搜索职位关键字
const keyword = ref('');
// 存储全部已有的职位
let allRole = ref<Records>([]);
// 职位总个数
let total = ref<number>(0);
// 控制抽屉显示与隐藏
const drawer = ref<boolean>(false);
// 控制对话框的显示与隐藏
const dialogVisible = ref<boolean>(false);
// 获取form组件实例
const form = ref<any>();
// 收集新增岗位的数据
let RoleParams = reactive<RoleData>({
  roleName: '',
});
// 定义数组存储用户权限的数据
let permissionTree = ref<MenuList>([]);
// 存储已选权限ID（对应后端的 checkedPermissionIds）
let checkedPermissionIds = ref<number[]>([]);
let tree = ref<any>();
// 组件挂在完毕
onMounted(() => {
  // 获取职位请求
  getHasRole();
});
// 获取全部用户信息的方法|分页器页码发生变化的回调
const getHasRole = async (pager = 1) => {
  // 保存当前页码用于API请求
  const requestPage = pager;
  // 只有当pager不等于当前页码时才更新状态
  if (requestPage !== pageNo.value) {
    pageNo.value = requestPage;
  }

  let result: RoleResponseData = await reqAllRoleList(requestPage, pageSize.value, keyword.value);
  if (result.code === 200) {
    allRole.value = result.data.records;
    total.value = result.data.total;
  }
}
// 下拉菜单的回调
const sizeChange = () => {
  getHasRole();
}
// 点击按钮的回调
const search = () => {
  getHasRole();
  keyword.value = '';
}
// 点击重置按钮的回调
const reset = () => {
  settingStore.refsh = !settingStore.refsh;
  getHasRole();
}
// 添加职位按钮的回调
const addRole = () => {
  dialogVisible.value = true;
//   清空数据
  Object.assign(RoleParams, {
    roleName: '',
    id: 0,
  })
//   清空上一次表单校验错误信息
  nextTick(() => {
    form.value.clearValidate('roleName');
  })
}
// 编辑啊按钮的回调
const updateRole = (row: RoleData) => {
  dialogVisible.value = true;
  // 回显选中行的数据到表单
  Object.assign(RoleParams, {
    id: row.id,
    roleName: row.roleName
  });
//   清空上一次表单校验错误信息
  nextTick(() => {
    form.value.clearValidate('roleName');
  })
}
// 自定义检验回调
const validatorRoleName = (rule: any, value: any, callBack: any) => {
  if (!value || value.trim() === '') {
    callBack(new Error('职位名称不能为空'));
    return;
  }
  if (value.trim().length >= 2) {
    callBack();
  } else {
    callBack(new Error('职位名称至少两位'));
  }
}
// 职位检验规则
const rules = {
  roleName: [
    {required: true, trigger: 'blur', validator: validatorRoleName},
  ]
}
// 保存职位按钮的回调
const save = async () => {
// 表单校验
  await form.value.validate();
//   添加职位|更新职位的请求
  let result: any = await reqAddOrUpdateRole(RoleParams)
  if (result.code === 200) {
    //   提示文字
    ElMessage({
      type: 'success',
      message: RoleParams.id ? '更新成功' : '添加成功'
    })
    //   对话框消失
    dialogVisible.value = false;
    getHasRole(RoleParams.id ? pageNo.value : 1);

  }
}
// 分配权限按钮的回调
const setPermisstion = async (row: RoleData) => {
  // 抽屉显示
  drawer.value = true;
  // 收集当前要分类权限的职位数据
  Object.assign(RoleParams, row)
  // 根据职位获取权限数据
  let result: MenuResponseData = await reqAllMenuList((RoleParams.id as number))
  if (result.code === 200) {
    permissionTree.value = result.data.permissionTree; // 树形数据源
    checkedPermissionIds.value = result.data.checkedPermissionIds; // 已选权限ID
    filterSelectArr(permissionTree.value, []);
    filterSelectArr(checkedPermissionIds.value, [])
  }
}
const filterSelectArr = (allData: any, initArr: any) => {
  allData.forEach((item: any) => {
    if (item.select && item.level == 4) {
      initArr.push(item.id);
    }
    if (item.children && item.children.length > 0) {
      filterSelectArr(item.children, initArr)
    }
  })
}
// 树形控件的测试数据
const defaultProps = {
  children: 'children',
  label: 'name',
}
const data = [
  {
    id: 1,
    label: 'Level one 1',
    children: [
      {
        id: 4,
        label: 'Level two 1-1',
        children: [
          {
            id: 9,
            label: 'Level three 1-1-1',
          },
          {
            id: 10,
            label: 'Level three 1-1-2',
          },
        ],
      },
    ],
  },
  {
    id: 2,
    label: 'Level one 2',
    children: [
      {
        id: 5,
        label: 'Level two 2-1',
      },
      {
        id: 6,
        label: 'Level two 2-2',
      },
    ],
  },
  {
    id: 3,
    label: 'Level one 3',
    children: [
      {
        id: 7,
        label: 'Level two 3-1',
      },
      {
        id: 8,
        label: 'Level two 3-2',
      },
    ],
  },
]

// 抽屉确定按钮的回调
const handler = async () => {
  const roleId = (RoleParams.id as number);
  let arr = tree.value.getCheckedKeys();
  let arr1 = tree.value.getHalfCheckedKeys();
  let permissionId = arr.concat(arr1);
  let result: any = await reqSetPermisstion(roleId, permissionId)
  if (result.code === 200) {
    drawer.value = false;
    ElMessage({
      type: 'success',
      message: '分配权限成功'
    });
    window.location.reload();
  }
}

//删除已有职位
const removeRole = async (id: number) => {
  let result: any = await reqRemoveRole(id)
  if (result.code === 200) {
    ElMessage({
      type: 'success',
      message: '删除成功'
    });
    getHasRole(allRole.value.length > 1 ? pageNo.value : pageNo.value - 1);
  }
}
</script>

<style scoped lang="scss">
.btn {
  background-color: #409eff;
  color: #fff;
  border: none;
  border-radius: 4px;
  padding: 8px 15px;
  cursor: pointer;
  font-size: 14px;
}

//鼠标划过效果
.btn:hover {
  background-color: #66b1ff;
}

.form {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 80px;
}
</style>