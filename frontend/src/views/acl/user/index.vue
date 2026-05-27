<template>
  <el-card style="height: 80px">
    <el-form :inline="true" class="form">
      <el-form-item label="用户名:">
        <el-input placeholder="请输入搜索用户名" v-model="keyword"></el-input>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" size="default" style="width: 80px" :disabled="keyword?false:true" @click="search">
          搜索
        </el-button>
        <el-button type="primary" size="default" style="width: 80px" @click="reset">重置</el-button>
      </el-form-item>
    </el-form>
  </el-card>
  <el-card style="margin: 10px 0">
    <el-button type="primary" size="default" @click="addUser">添加用户</el-button>
    <el-button type="primary" size="default" @click="deleteSelectUser">批量删除</el-button>
    <el-table @selection-change="selectChange" style="margin: 10px 0;" border :data="userArr">
      <el-table-column type="selection" align="center"></el-table-column>
      <el-table-column label="#" align="center" type="index"></el-table-column>
      <el-table-column label="ID" align="center" prop="id"></el-table-column>
      <el-table-column label="用户名字" align="center" prop="username" show-overflow-tooltip></el-table-column>
      <el-table-column label="用户名称" align="center" prop="name" show-overflow-tooltip></el-table-column>
      <el-table-column label="用户角色" align="center" prop="roleName" show-overflow-tooltip></el-table-column>
      <el-table-column label="创建时间" align="center" prop="createTime" show-overflow-tooltip></el-table-column>
      <el-table-column label="更新时间" align="center" prop="updateTime" show-overflow-tooltip></el-table-column>
      <el-table-column label="操作" width="400px" align="center">
        <template #="{row,$index}">
          <el-button type="primary" size="default" icon="User" @click="setRole(row)">分配角色</el-button>
          <el-button type="primary" size="default" icon="Edit" @click="updateUser(row)">编辑</el-button>
          <el-popconfirm :title="`你确定要删除${row.username}?`" width="250px" @confirm="deleteUser(row.id)">
            <template #reference>
              <el-button type="primary" size="default" icon="Delete">删除</el-button>
            </template>
          </el-popconfirm>
        </template>
      </el-table-column>
    </el-table>
    <el-pagination
        v-model:current-page="pageNo"
        v-model:page-size="pageSize"
        :page-sizes="[5, 7, 9, 11]"
        :background="true"
        layout="sizes, prev, pager, next,jumper,->,sizes,total"
        :total="total"
        @current-change="getHasUrl"
        @size-change="handler"
    />
  </el-card>
  <!--  抽屉结构：完成添加新的用户账号|更新已有的账号信息-->
  <el-drawer v-model="drawer">
    <template #header>
      <!--      头部标题-->
      <h4>{{ userParams.id ? '更新用户' : '添加用户' }}</h4>
    </template>
    <!--    身体部分-->
    <template #default>
      <el-form :model="userParams" :rules="rules" ref="userForm">
        <el-form-item label="用户姓名:" prop="username">
          <el-input placeholder="请输入用户名" v-model="userParams.username"></el-input>
        </el-form-item>
        <el-form-item label="用户昵称:" prop="name">
          <el-input placeholder="请输入用户昵称" v-model="userParams.name"></el-input>
        </el-form-item>
        <el-form-item label="用户密码:" prop="password" v-if="!userParams.id">
          <el-input placeholder="请输入用户密码" v-model="userParams.password"></el-input>
        </el-form-item>
      </el-form>
    </template>
    <template #footer>
      <div style="flex: auto">
        <el-button @click="cancel">取消</el-button>
        <el-button type="primary" @click="save">确定</el-button>
      </div>
    </template>
  </el-drawer>
  <!--  抽屉组件：用户某一个已有的账号进行职位分配-->
  <el-drawer v-model="drawer1">
    <template #header>
      <h4>分配角色(职位)</h4>
    </template>
    <template #default>
      <el-form>
        <el-form-item label="用户姓名">
          <el-input v-model="userParams.username" :disabled="true"></el-input>
        </el-form-item>
        <el-form-item label="职位列表">
          <el-checkbox @change="handleCheckAllChange" v-model="checkAll" :indeterminate="isIndeterminate">全选
          </el-checkbox>
          <!--          显示职位的复选框-->
          <el-checkbox-group v-model="userRole" @change="handleCheckedChange">
            <el-checkbox v-for="(role,index) in allRole" :key="index" :label="role.roleName">
              {{ role.roleName }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
      </el-form>
    </template>
    <template #footer>
      <div style="flex: auto">
        <el-button @click="drawer1=false">取消</el-button>
        <el-button type="primary" @click="confirmClick">确定</el-button>
      </div>
    </template>
  </el-drawer>
</template>

<script setup lang="ts">
import {ref, onMounted, reactive, nextTick} from "vue";
import {reqSelectUser, reqRemoveUser, reqUserInfo, reqAddOrUpdateUser, reqAllRole,} from '@/api/acl/user'
import type {UserResponseData, Records, User, AllRoleResponseData, AllRole, SetRoleData} from "@/api/acl/user/type.ts";
import {ElMessage} from "element-plus";
import {reqSetUserRole} from '@/api/acl/user';
import useLayOutSettingStore from '@/store/modules/setting.ts'

declare const window: Window;
// 默认页面
let pageNo = ref<number>(1);
// 一页展示几条数据
let pageSize = ref<number>(5);
// 用户总个数
let total = ref<number>(0);
// 存储全部用户数据
let userArr = ref<Records>([]);
// 定义响应式数据控制抽屉的显示与隐藏
let drawer = ref<boolean>(false);
// 控制分配角色抽屉的显示与隐藏
let drawer1 = ref<boolean>(false);
// 存储全部职位的数据
let allRole = ref<AllRole[]>([]);
// 当前用户已有职位
let userRole = ref<string[]>([]);
//数组存储批量删除的用户ID
let selectIdArr = ref<User[]>([])
// 绑定表单ref
const userForm = ref();
// 收集用户信息的响应式数据
let userParams = reactive<User>({
  username: "",
  password: "",
  name: "",
});
// 定义响应式数据：收集用户输入进来的关键字
let keyword = ref<string>('');
// 获取模板seting仓库
let settingStore = useLayOutSettingStore();
// 组件挂载完毕
onMounted(() => {
  getHasUrl();
})
// 获取全部已有的用户信息
const getHasUrl = async (pager = 1) => {
  // 收集当前页码
  pageNo.value = pager;
  let result: UserResponseData = await reqUserInfo(pageNo.value, pageSize.value, keyword.value)
  if (result.code === 200) {
    userArr.value = result.data.records;
    total.value = result.data.total;
  }
}
// 分页器下拉菜单自定义事件回调
const handler = () => {
  getHasUrl();
}
// 添加用户按钮回调
const addUser = () => {
  // 抽屉显示
  drawer.value = true;
//   情况数据
  Object.assign(userParams, {
    id: undefined,
    username: "",
    name: "",
    password: "",
  });
//   清除上一次的错误提示
  nextTick(() => {
    userForm.value.clearValidate('username')
    userForm.value.clearValidate('name')
    userForm.value.clearValidate('password')
  })
}
// 更新已有的用户按钮的回调
// row已有的账号用户信息
const updateUser = (row: User) => {
  // 抽屉显示
  drawer.value = true;
  // 收集已有的账号信息
  Object.assign(userParams, row);
  //   清除上一次的错误提示
  nextTick(() => {
    userForm.value.clearValidate('username')
    userForm.value.clearValidate('password')
  })
}
// 保存按钮的回调
// 保存按钮的回调
const save = async () => {
  if (!userForm.value) return;
  try {
    await userForm.value.validate();
  } catch (err) {
    ElMessage.warning("表单填写有误，请检查！");
    return; // 校验失败，不提交接口
  }
  try {
    let result: any = await reqAddOrUpdateUser(userParams);
    if (result.code === 200) {
      drawer.value = false;
      ElMessage({
        type: "success",
        message: userParams.id ? "更新成功，请重新登录" : "添加成功",
      });
      getHasUrl(userParams.id ? pageNo.value : 1);
      if (userParams.id) {
        localStorage.clear();
        sessionStorage.clear();
        setTimeout(() => {
          window.open("http://localhost:5173/login#/login?redirect=/home", "_self");
          window.location.reload(true);
        }, 200);
      }
    } else {
      ElMessage({
        type: "error",
        message: result.msg || (userParams.id ? "更新失败" : "添加失败"),
      });
    }
  } catch (error) {
    console.error("Save Error:", error);
    ElMessage({
      type: "error",
      message: "请求失败，请稍后再试",
    });
  }
};
// 取消按钮的回调
const cancel = () => {
  // 关闭抽屉
  drawer.value = false;
}
// 校验用户名字的回调
const validatorUsername = (rules: any, value: any, callback: any) => {
  if (typeof value !== 'string' || value.trim().length === 0) {
    callback(new Error('用户名不能为空'))
  } else if (value.trim().length >= 5) {
    callback();
  } else {
    callback(new Error('用户的名字至少为五位'))
  }
}
// 校验用户名字的回调
const validatorname = (rules: any, value: any, callback: any) => {
  if (typeof value !== 'string' || value.trim().length === 0) {
    callback(new Error('用户昵称不能为空'))
  } else if (value.trim().length >= 5) {
    callback();
  } else {
    callback(new Error('用户昵称至少为五位'))
  }
}
// 校验用户名字的回调
const validatorPassword = (rules: any, value: any, callback: any) => {
  if (typeof value !== 'string' || value.trim().length === 0) {
    callback(new Error('用户名不能为空'))
  } else if (value.trim().length >= 6) {
    callback();
  } else {
    callback(new Error('用户的密码至少为六位'))
  }
}
// 表单校验的规则对象
const rules = {
// 用户名字
  username: [{required: true, trigger: 'blur', validator: validatorUsername}],
//   用户昵称
  name: [{required: true, trigger: 'blur', validator: validatorname}],
//  密码
  password: [{required: true, trigger: 'blur', validator: validatorPassword}]
}
// 分配角色按钮的回调
const setRole = async (row: User) => {
  Object.assign(userParams, row);
  let result: AllRoleResponseData = await reqAllRole(userParams.id as number)
  if (result.code === 200) {
    // 存储全部职位
    allRole.value = result.data.allRolesList;
    // 存储当前用户已有职位（加防护：防止assinsRoles为空数组）
    userRole.value = result.data.assinsRoles?.[0]?.roleName?.split(',').map(r => r.trim()) || [];
    // 抽屉显示出来
    drawer1.value = true;
  }
}
//
const checkAll = ref<boolean>(false)
// 控制顶部全选复选框不确定样式
const isIndeterminate = ref<boolean>(false)
// 顶部的全部复选框的change事件
const handleCheckAllChange = (val: boolean) => {
//   val:true(全选)false(没有全选)
  userRole.value = val ? allRole.value.map(role => role.roleName) : [];
  isIndeterminate.value = false;
}
// 顶部全部复选框的change事件
const handleCheckedChange = (value: string[]) => {
  checkAll.value = value.length === allRole.value.length;
  isIndeterminate.value = value.length !== allRole.value.length;
}
// 确定按钮的回调（分配职位）
const confirmClick = async () => {
  // 1. 用数据库真实ID做映射（直接复制下面的对象）
  const roleIdMap = {
    "超级管理员": 1,
    "前端开发": 2,
    "测试": 3,
    "后端开发": 4,
    "架构师": 5,
    "行政": 6,
    "前台": 7,
    "财务": 8,
    "出纳": 9,
    "运营": 10,
    "客服": 11,
    "管理员": 12
  };

  // 2. 收集参数（用真实ID映射）
  let data: SetRoleData = {
    userId: (userParams.id as number),
    roleIdList: userRole.value.map(roleName => {
      return roleIdMap[roleName] || null;
    }).filter(id => id !== null) // 过滤无效ID
  }

  // 3. 校验非空
  if (data.roleIdList.length === 0) {
    ElMessage.error("请选择有效角色！");
    return;
  }

  // 4. 调用接口（保留原有逻辑）
  try {
    let result: any = await reqSetUserRole(data);
    if (result.code === 200) {
      ElMessage({
        type: "success",
        message: "分配职位成功",
      });
      drawer1.value = false;
      getHasUrl(pageNo.value);
    } else {
      ElMessage({
        type: "error",
        message: "分配职位失败：" + (result.msg || "后端返回异常"),
      });
    }
  } catch (error) {
    ElMessage({
      type: "error",
      message: "分配职位失败：" + (error as Error).message,
    });
  }
}
// 删除某一个用户
const deleteUser = async (userId: number) => {
  let result: any = await reqRemoveUser(userId)
  if (result.code === 200) {
    ElMessage({
      type: "success",
      message: "删除成功",
    });
    getHasUrl(userArr.value.length > 1 ? pageNo.value : pageNo.value - 1);
  } else {
    ElMessage({
      type: "error",
      message: "删除失败：" + (result.msg || "后端返回异常"),
    });
  }
}
//
const selectChange = (value: any) => {
  selectIdArr.value = value
}
// 批量删除按钮回调
const deleteSelectUser = async () => {
// 批量删除的参数
  let idsList: any = selectIdArr.value.map(item => {
    return item.id;
  })
  // 批量删除的请求
  let result: any = await reqSelectUser(idsList)
  if (result.code === 200) {
    ElMessage({
      type: "success",
      message: "批量删除成功",
    });
    getHasUrl(userArr.value.length > 1 ? pageNo.value : pageNo.value - 1);
  }
}
// 搜素按钮的回调
const search = async () => {
  // 根据关键字获取相关的用户数据
  getHasUrl();
  keyword.value = ''
}
// 重置按钮
const reset = () => {
  settingStore.refsh = !settingStore.refsh;
}

</script>

<style scoped lang="scss">
.form {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>