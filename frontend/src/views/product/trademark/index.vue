<template>
  <div class="trademark">
    <el-card class="box-card">
      <el-button type="primary" size="default" icon="el-icon-plus" @click="addTrademark">添加品牌</el-button>

      <el-table border :data="brandList" row-key="id" style="margin: 10px 0px; width: 100%;">
        <el-table-column label="序号" width="100px" align="center">
          <template #default="scope">{{ (pageNo - 1) * limit + scope.$index + 1 }}</template>
        </el-table-column>
        <el-table-column label="品牌名称" prop="tmName"/>
        <el-table-column label="品牌LOGO" width="400px" align="center">
          <template #default="scope">
            <img
                :src="scope.row.logoUrl || 'http://localhost:8080/upload/logo/hongmi.png'"
                alt="品牌logo"
                style="width: 150px; height: 150px; object-fit: contain; display: block;"

            >
          </template>
        </el-table-column>

        <el-table-column label="品牌操作" width="400px" align="center">
          <template #default="scope">
            <el-button variant="text" size="small" @click="updateTrademark(scope.row)">编辑</el-button>

            <el-popconfirm :title="`您确定要删除${scope.row.tmName}吗?`" width="300px" icon="Delete"
                           @confirm="removeTradeMark(scope.row.id)">
              <template #reference>
                <el-button variant="text" size="small" danger>删除</el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
          v-model:current-page="pageNo"
          v-model:page-size="limit"
          :page-sizes="[3,5,7,9]"
          :background="true"
          layout="prev, pager, next, jumper,->,sizes,total"
          :total="total"
          @size-change="getBrandList"
          @current-change="getBrandList"
      />
    </el-card>

    <el-dialog v-model="dialogFormVisible" :title="formData.id ? '修改品牌' : '添加品牌'" width="500px">
      <el-form :model="formData" label-width="80px" style="width: 100%;">
        <el-form-item label="品牌名称" prop="tmName">
          <el-input v-model="formData.tmName" placeholder="请输入品牌名称" clearable/>
        </el-form-item>
        <el-form-item label="品牌LOGO">
          <el-upload
              class="avatar-uploader"
              action="http://localhost:8080/admin/product/baseTrademark/uploadLogo"
              :show-file-list="false"
              :on-success="handleAvatarSuccess"
              :on-error="handleUploadError"
              :before-upload="beforeAvatarUpload"
              name="file"
              with-credentials
          >
            <img
                v-if="formData.logoUrl"
                :src="`${formData.logoUrl}`"
                style="width: 178px; height: 178px; object-fit: contain; display: block; background: #f5f5f5;"

            />
            <el-icon v-else class="avatar-uploader-icon">
              <Plus/>
            </el-icon>
          </el-upload>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="cancel">取消</el-button>
        <el-button type="primary" @click="confirm">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup lang="ts">
import {ref, onMounted, reactive} from 'vue';
import type {Records} from "@/api/product/type";
import axios from 'axios';
import {addTrademarkApi, updateTrademarkApi, reqDeleteTrademark} from '@/api/product/trademark';
import {ElMessage} from "element-plus";
import {Plus} from "@element-plus/icons-vue";

// 分页
const pageNo = ref<number>(1);
const limit = ref<number>(3);
const brandList = ref<Records[]>([]);
const total = ref<number>(0);

// 弹窗
const dialogFormVisible = ref<boolean>(false);
const formData = reactive({
  tmName: '',
  logoUrl: '',
  id: ''
});

// 获取列表
const getBrandList = async () => {
  try {
    const { data } = await axios.get(`http://localhost:8080/admin/product/baseTrademark/list`, {
      params: {pageNo: pageNo.value, limit: limit.value}
    });
    if (data.code === 200) {
      brandList.value = data.data.records;
      total.value = data.data.total;

      console.log("第一条品牌数据：", brandList.value[0]);
    }
  } catch (error) {
    ElMessage.error('获取列表失败');
  }
};
onMounted(() => getBrandList());

// 弹窗方法
const addTrademark = () => {
  Object.assign(formData, {tmName: '', logoUrl: '', id: ''});
  dialogFormVisible.value = true;
};
const updateTrademark = (row?: any) => {
  if (row) Object.assign(formData, row);
  dialogFormVisible.value = true;
};
const cancel = () => {
  dialogFormVisible.value = false;
};
const confirm = async () => {
  try {
    // 校验品牌名非空
    if (!formData.tmName) {
      ElMessage.warning('请输入品牌名称');
      return;
    }
    console.log("保存品牌参数",formData);
    formData.id ? await updateTrademarkApi(formData) : await addTrademarkApi(formData);
    ElMessage.success(formData.id ? '修改成功' : '添加成功');
    dialogFormVisible.value = false;
    getBrandList();
  } catch (err) {
    ElMessage.error('操作失败');
  }
};
const handleAvatarSuccess = (res: any) => {
  // 加空值判断，防止后端返回null
  if (!res || res.code !== 200) {
    ElMessage.error('上传失败，接口返回异常');
    return;
  }
  // 拼接完整地址
  console.log("图片上传返回", res)
  const logoPath = res.msg ? res.msg.replace(/^\/+/,'/'):'';
  formData.logoUrl = `http://localhost:8080${logoPath}`;
  ElMessage.success('图片上传成功');
};

// 上传失败加错误打印，方便排查
const handleUploadError = (err: any) => {
  console.log('上传错误详情：', err);
  ElMessage.error('上传失败，请检查后端接口是否启动');
};
const beforeAvatarUpload = (file: any) => {
  const isImg = file.type.startsWith('image/');
  const isLt2M = file.size / 1024 / 1024 < 2;
  if (!isImg) ElMessage.error('仅支持jpg/png/jpeg图片格式');
  if (!isLt2M) ElMessage.error('图片大小不能超过2MB');
  return isImg && isLt2M;
};
// 删除按钮的回调
const removeTradeMark = async (id: number) => {
// 点击确定按钮删除已有品牌请求
  let result = await reqDeleteTrademark(id);
  if (result.code === 200) {
    ElMessage({
      type: 'success',
      message: '删除品牌成功'
    });
    if (brandList.value.length > 0) {
      pageNo.value = pageNo.value;
    }else {
      pageNo.value = Math.max(1, pageNo.value - 1);
    }
    await getBrandList();
  } else {
    ElMessage({
      type: 'error',
      message: '删除品牌失败'
    })
  }
}
</script>

<style scoped lang="scss">
.box-card {
  padding: 20px;
  box-sizing: border-box;
}

.avatar-uploader {
  width: 178px;
  height: 178px;
  cursor: pointer;
  display: inline-block;
}

.avatar-uploader .el-upload {
  width: 100%;
  height: 100%;
  border: 1px dashed #ccc;
  border-radius: 6px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.avatar-uploader-icon {
  width: 178px;
  height: 178px;
  font-size: 28px;
  color: #ccc;
  line-height: 178px;
  text-align: center;
}
</style>