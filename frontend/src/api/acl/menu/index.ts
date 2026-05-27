import request from "@/utils/request";
import type {PermissionResponseData,MenuParams} from "./type.ts";

//枚举地址
enum API {
//     获取全部菜单与按钮的标志数据
    ALLPERMISSION_URL = "/admin/acl/permission/toAssign",
//     新增一个子菜单
    ADDMENU_URL = "/admin/acl/permission/save",
//     更新已有子菜单
    UPDATE_URL = "/admin/acl/permission/update",
//
    DELETEMENU_URL = "/admin/acl/permission/remove/",
}

//获取菜单数据
export const reqAllPermission = (roleId:number) => request.get<any, PermissionResponseData>(`${API.ALLPERMISSION_URL}/${roleId}`);
// 添加与修改菜单的方法
export const reqAddOrUpdateMenu = (data: MenuParams) => {
    if (data.id) {
        return request.put<any, any>(API.UPDATE_URL, data)
    } else {
        return request.post<any, any>(API.ADDMENU_URL, data)
    }
}
//
export const reqRemoveMenu = (id: number) => request.delete<any, any>(API.DELETEMENU_URL + id);

