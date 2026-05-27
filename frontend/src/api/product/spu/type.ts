// 服务器全部接口返回的数据类型
export interface ResponseData {
    code: number;
    message: string;
    ok: boolean;
}

// 存储已有的SPU对象
let SpuParams = ref<SpuData>({
    category3Id: 0, // TS类型支持 number，没问题
    spuName: "",
    description: "",
    tmId: 0, // TS类型支持 number，没问题
    spuImageList: [], // 适配 SpuImg[]（空数组符合 null | SpuImg[]）
    spuSaleAttrList: [] // 适配 SaleAttr[]（空数组符合 null | SaleAttr[]）
});

// SPU数据的ts类型
export interface SpuData {
    category3Id: string | number;
    id?: number;
    spuName: string;
    tmId: number | string;
    description: string;
    spuImageList: null | SpuImg[];
    spuSaleAttrList: SaleAttr[] | null;

}

// 数组：元素都是已有的spu数据类型
export type Records = SpuData[];

export interface HasSpuResponseData extends ResponseData {
    data: {
        records: Records;
        total: number;
        size: number;
        current: number;
        searchCount: boolean;
        pages: number;
    };
}

// 获取品牌数据的ts类型
export interface Trademark {
    id?: number;
    tmName: string;
    logoUrl: string;
}

// 品牌接口返回的数据TS类型
export interface AllTradeMark extends ResponseData {
    data: Trademark[];
}

// 商品图片的TS类型
export interface SpuImg {
    id?: number;
    imgName?: string;
    imgUrl?: string;
    createTime?: string;
    updateTime?: string;
    spuId?: number;
    name?: string;
    url?: string;

}

// SPU的照片墙数据类型
export interface SpuHasImg extends ResponseData {
    data: SpuImg[];
}

// 销售属性值对象TS类型
export interface SaleAttrValue {
    id?: number;
    createTime?: null | string;
    updateTime?: null | string;
    spuId?: number;
    baseSaleAttrId: number;
    saleAttrValueName: string;
    saleAttrName?: string;
    isChecked?: null | boolean;
}

// 存储已有的销售属性值数组类型
export type SaleAttrValueList = SaleAttrValue[];

// 销售属性对象ts类型
export interface SaleAttr {
    id?: number;
    createTime?: null | string;
    updateTime?: null | string;
    spuId?: number;
    baseSaleAttrId: number;
    saleAttrName: string;
    spuSaleAttrValueList: SaleAttrValueList;
}

export interface SaleAttrResponseData extends ResponseData {
    data: SaleAttr[];
}

// 已有全部SPU返回数据ts类型
export interface HasSaleAttr {
    id?: number;
    name: string;
}

export interface HasSaleAttrResponseData extends ResponseData {
    data: HasSaleAttr[];
}

export interface Attr {
    attrId: number | string;//平台属性ID
    valueId: number | string;//平台属性值ID
}

export interface saleAttr {
    saleAttrId: number | string;//销售属性ID
    saleAttrValueId: number | string;
}

export interface SkuData {
    category3Id: number | string;//三级分类
    spuId: number | string;//SPU的ID
    tmId: number | string;//品牌ID
    skuName: string;//SKU名称
    price: number | string;// 价格
    weight: number | string;//重量
    skuDesc: string;//描述
    skuAttrValueList?: Attr[],
    skuSaleAttrValueList?: saleAttr[],
    skuDefaultImg: string;//SKU图片地址
}

//
export interface SkuInfoData extends ResponseData {
     data: SkuData[]
}