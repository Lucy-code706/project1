//分类相关的数据ts类型
export interface ResponseData {
    code: number,
    message: string,
    ok: boolean
}

//分类ts类型
export interface CatgoryObj {
    id: number | string,
    name: string,
    category1Id?: number | string,
    category2Id?: number,
}

//相应的分类接口返回的数据类型
export interface CategoryResponseData extends ResponseData {
    data: CatgoryObj[]
}

// 属性与属性值的ts类型
export interface AttrValue{
    attrValueId?: number,
    valueName:string,
    attrId?:number
    flag?: boolean
}

// 存储每一个属性值的数组类型
export type AttrValueList = AttrValue[];

export interface Attr {
    attrId?: number,
    attrName: string,
    category3Id: number | string,
    categoryLevel: number,
    attrValueList:AttrValueList
}

// 存储每一个属性对象的数组ts类型
export type AttrList = Attr[];

// 属性接口返回的ts类型
export interface AttrResponseData extends ResponseData{
    data: Attr[];
}