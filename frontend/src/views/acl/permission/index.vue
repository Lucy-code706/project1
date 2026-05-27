<template>
  <el-table
      :data="permissionArr "
      style="width: 100%; margin-bottom: 20px"
      row-key="id"
      border
  >
    <el-table-column label="名称" prop="name"></el-table-column>
    <el-table-column label="权限值" prop="permissionCode"></el-table-column>
    <el-table-column label="修改时间" prop="updateTime"></el-table-column>
    <el-table-column label="操作">
      <template #="{row, $index}">
        <el-button class="btn" type="primary" @click="addPermission(row)" size="small" style="width: 100px"
                   :disabled="row.level==4?true:false">
          {{ row.level == 3 ? '添加功能' : '添加菜单' }}
        </el-button>
        <el-button class="btn" type="primary" @click="updatePermission(row)" size="small" style="width: 80px"
                   :disabled="row.level==1?true:false">
          编辑
        </el-button>
        <el-popconfirm :title="`你确定要删除${row.name}?`" width="300px" @confirm="removeMenu(row.id)">
          <template #reference>
            <el-button class="btn" type="danger" size="small" style="width: 80px" :disabled="row.level==1?true:false">
              删除
            </el-button>
          </template>
        </el-popconfirm>

      </template>
    </el-table-column>
  </el-table>
  <!--  对话框组件：添加或更新已有的菜单的数据结构-->
  <el-dialog v-model="dialogVisible" :title="menuData.id ? '更新菜单' : '添加菜单'">
    <!--  菜单组件：收集新增与已有的菜单数据-->
    <el-form>
      <el-form-item label="名称">
        <el-input placeholder="请你输入菜单名称" v-model="menuData.name"></el-input>
      </el-form-item>
      <el-form-item label="权限值">
        <el-input placeholder="请你输入权限数值" v-model="menuData.permissionCode"></el-input>
      </el-form-item>
    </el-form>
    <template #footer>
      <div class="dialog-footer">
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="save">
          确定
        </el-button>
      </div>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import {ref, onMounted, reactive} from "vue";
// 引入获取菜单请求的API
import {reqAllPermission, reqAddOrUpdateMenu, reqRemoveMenu} from "@/api/acl/menu";
// 引入ts类型
import type {MenuParams, PermissionResponseData, PermissionList, Permission} from "@/api/acl/menu/type";
import {ElMessage} from 'element-plus';


// 存储菜单的数据
let permissionArr = ref<PermissionList>([])
// 控制对话框的显示与隐藏
let dialogVisible = ref<boolean>(false)
// 携带的参数
const menuData = reactive<MenuParams>({
  id: 0,
  name: "",
  permissionCode: "",
  level: 1,
  pid: 0,
});
// 组件挂在完毕
onMounted(() => {
  getHasPermission()
});
const getHasPermission = async () => {
  let result: PermissionResponseData = await reqAllPermission(17)
  if (result.code === 200) {
    permissionArr.value = result.data.permissionTree
    console.log(permissionArr.value)
  }
}
// 添加菜单按钮的回调
const addPermission = (row: Permission) => {
//   对话框显示出来
  dialogVisible.value = true
//   清空数据
  Object.assign(menuData, {
    id: 0,
    name: "",
    permissionCode: "",
    level: 1,
    pid: 0,
  })
//  收集新增菜单的level数据
  menuData.level = row.level! + 1;
  // 给谁新增子菜单
  menuData.pid = (row.id as number)
}
// 编辑已有的菜单
const updatePermission = (row: Permission) => {
  dialogVisible.value = true
  // 点击修改按钮：收集已有数据进行更新
  Object.assign(menuData, row)
}
// 保存按钮的回调
const save = async () => {
  // 发请求：新增子菜单|更新已有菜单的数据
  let result = await reqAddOrUpdateMenu(menuData)
  if (result.code === 200) {
    dialogVisible.value = false;
    getHasPermission();
    ElMessage({
      type: "success",
      message: menuData.id ? "菜单更新成功" : "菜单添加成功"
    })

  }
}
//
const removeMenu = async (id: number) => {
  let result = await reqRemoveMenu(id)
  if (result.code === 200) {
    ElMessage({
      type: "success",
      message: "删除成功"
    })
    getHasPermission();
  }
}
</script>

<style scoped lang="scss">
.btn:not([disabled]) {
  background-color: #409eff !important;
  color: #fff !important;
  border: none !important;
  border-radius: 4px !important;
  padding: 8px 15px !important;
  cursor: pointer !important;
  font-size: 14px !important;
}

.btn[disabled] {
  background-color: #66b1ff !important;
  color: #f9f9f9 !important; // 禁用文字色
  cursor: not-allowed !important; // 禁止光标
  opacity: 0.8 !important;
  border: none !important;
}

.btn:not([disabled]):hover {
  background-color: #66b1ff;
}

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