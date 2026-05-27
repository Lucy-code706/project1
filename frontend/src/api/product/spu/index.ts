//SPU管理模块接口
import request from "@/utils/request";
import type {
    SkuData,
    SpuData,
    AllTradeMark,
    HasSpuResponseData,
    SpuHasImg,
    SaleAttrResponseData,
    HasSaleAttrResponseData,
    SkuInfoData,
} from "./type.ts";
enum API{
    // 获取已有的spu的数据
    HASSPU_URL="/admin/product/spu",
//     获取全部品牌的数据
    ALLTRADEMARK_URL ="/admin/product/baseTrademark/getTrademarkList",
//     获取SPU下的全部的售卖商品的图片类型
    IMAGE_URL="/admin/product/spuImageList/",
//     获取SPU下全部的已有的销售属性接口地址
    SPUHASSALEATTR_URL="/admin/product/spuSaleAttrList/",
//     获取整个项目全部的销售属性【颜色、版本、尺码】
    ALLSALEATTR_URL="/admin/product/baseSaleAttrList",
//     追加新的SPU
    ADDSPU_URL="/admin/product/saveSpuInfo",
// 更新已有SPU
    UPDATESPU_URL="/admin/product/updateSpuInfo",
//追加一个新增SKU数据
    ADDSKU_URL="/admin/product/saveSkuInfo",
//     查看某一个已有的spu下全部售卖的商品
    SKUINFO="/admin/product/findBySpuId/",
//     删除已有的SPU
    DELETE_URL="/admin/product/deleteSpu/",
}
//获取某一个三级分类下已有的spu数据
export const reqHasSpu = (page:number, limit:number, category3Id:number| string) =>{
    return request.get<HasSpuResponseData>(API.HASSPU_URL, {
        params: {pageNo: page, pageSize: limit, category3Id: category3Id
        }
    });
}
// 获取全部的SPU品牌的数据
export const reqAllTrademark = () =>{return request.get<AllTradeMark>(API.ALLTRADEMARK_URL);}
//获取摸一个已有的SPU下全部商品的图片地址
export const reqSpuImageList = (spuId: number) =>request.get<SpuHasImg>(API.IMAGE_URL + spuId)
//获取已有SPU拥有多少个销售属性
export const reqSpuHasSaleAttr = (spuId: number)=>request.get<SaleAttrResponseData>(API.SPUHASSALEATTR_URL + spuId)
// 获取全部的销售属性
export const reqAllSaleAttr = () => request.get<HasSaleAttrResponseData>(API.ALLSALEATTR_URL)

//修改
//新增
// data:为新增的SPU或已有的SPU的对象
export const reqAddOrUpdateSpu = (data: SpuData) =>{
    // 如果SPU对象拥有ID，更新已有的SPU
    if (data.id){
        return request.post<any,any>(API.UPDATESPU_URL, data);
    }else {
        return request.post<any,any>(API.ADDSPU_URL, data);
    }
}

//添加SKU的请求方法
export const reqAddSku = (data: SkuData) => request.post<any, any>(API.ADDSKU_URL, data);
// 新增SKU数据
export const reqSkuList = (spuId: number| string)=>request.get<any,SkuInfoData>(API.SKUINFO + spuId)
//删除已有的SPU
export const reqRemoveSpu = (spuId: number| string) => request.delete<any, any>(API.DELETE_URL + spuId);

