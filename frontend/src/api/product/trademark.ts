import request from '@/utils/request';
enum API {
// 删除已有品牌
    DELETE_URL = '/admin/product/baseTrademark/remove/'
}

export const reqDeleteTrademark = (id: number) => request.delete<any, any>(API.DELETE_URL + id);

// 新增品牌 - 对应后端POST /admin/product/baseTrademark/save
export const addTrademarkApi = (data: any) => request({
    url: '/admin/product/baseTrademark/save',
    method: 'post',
    data
});
// 修改品牌 - 对应后端PUT /admin/product/baseTrademark/update
export const updateTrademarkApi = (data: any) => request({
    url: '/admin/product/baseTrademark/update',
    method: 'put',
    data
});