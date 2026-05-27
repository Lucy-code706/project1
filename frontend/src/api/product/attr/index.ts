//写属性相关的API文件
import request from "@/utils/request";
import type {CategoryResponseData, AttrResponseData, Attr} from "./type";

//管理模块接口地址
enum API {
    // 一级接口
    C1_URL = '/admin/product/getCategory1',
    // 二级接口
    C2_URL = '/admin/product/getCategory2/',
    // 三级接口
    C3_URL = '/admin/product/getCategory3/',
    // 获取分类已有的属性值
    ATTR_URL = '/admin/product/attrInfoList/',
    // 添加或者修改已有属性的接口（核心修正：把中文破折号改成下划线）
    ADDORUPDATEATTR_URL = '/admin/product/saveAttrInfo',
    //删除某一个已有属性
    DELETE_URL = '/admin/product/deleteAttr/'

}

//获取一级接口的方法
export const reqC1 = () => request.get<any, CategoryResponseData>(API.C1_URL);
//获取二级接口的方法
export const reqC2 = (category1Id: number | string) => request.get<any, CategoryResponseData>(API.C2_URL + category1Id);
//获取三级接口的方法
export const reqC3 = (category2Id: number | string) => request.get<any, CategoryResponseData>(API.C3_URL + category2Id);
// 获取相应分类下已有的属性值接口
export const reqAttr = (category1Id: number | string, category2Id: number | string, category3Id: number | string) => request.get<any, AttrResponseData>(API.ATTR_URL + `${category1Id}/${category2Id}/${category3Id}`);
// 新增或者修改已有的属性接口
export const reqAddOrUpdateAttr = (data: Attr) => request.post<any, any>(API.ADDORUPDATEATTR_URL, data);
//删除某一个已有属性业务
export const reqRemoveAttr = (attrId: number) => request.delete<any, any>(API.DELETE_URL + attrId);
