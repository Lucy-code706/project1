//数据类型
export interface ResponseData {
    code: number;
    message: string;
    ok: boolean;
}
// 菜单数据与按钮数据的ts类型
export interface Permission {
    id?: number;
    createTime?: string;
    updateTime?: string;
    pid?: number;
    name?: string;
    code?: string;
    toCode?: string;
    type?: number;
    status?: null;
    level?: number;
    children?: PermissionList;
    select?: boolean;
}
export type PermissionList = Permission[];

interface PermissionData {
    permissionTree: PermissionList;
    checkedPermissionIds: number[];
}
// 菜单接口返回的数据类型
export interface PermissionResponseData extends ResponseData {
    data: PermissionData
}

//添加与修改菜单携带的参数的ts类型
export interface MenuParams {
    id?: number;
    permissionCode?: string;
    level?: number;
    name?: string;
    pid?: number;
}