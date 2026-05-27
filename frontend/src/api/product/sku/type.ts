export interface ResponseData {
    code: number;
    message: string;
    ok: boolean;
}

//定义SKU对象的ts类型
export interface Attr {
    id?: number;
    skuId?: number;
    attrId: number | string;//平台属性ID
    valueId: number | string;//平台属性值ID
    valueName: string;
}

export interface saleAttr {
    skuId?: number;
    saleAttrId: number | string;//销售属性ID
    saleAttrValueId: number | string;
}

export interface SkuData {
    category3Id?: number | string;//三级分类
    spuId?: number | string;//SPU的ID
    tmId?: number | string;//品牌ID
    skuName?: string;//SKU名称
    price?: number | string;// 价格
    weight?: number | string;//重量
    skuDesc?: string;//描述
    skuAttrValueList?: Attr[],
    skuSaleAttrValueList?: saleAttr[],
    skuDefaultImg?: string;//SKU图片地址
    isSale?: number;//控制商品上架还是下架
    id?: number;
}

// 获取SKU接口返回的数据类型
export interface SkuResponseData extends ResponseData {
    data: {
        skus: SkuData[],
        total: number
        size: number
        current: number
        orders: []
        optimizeCountSql: boolean,
        hitCount: boolean,
        countId: null,
        maxLimit: null,
        searchCount: boolean,
        pages: number
    }
}

// 获取SKU商品详情接口的ts类型
export interface SkuInfoData extends ResponseData {
    data: SkuData;
}





