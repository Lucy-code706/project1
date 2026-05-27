// 封装本地存储数据与读取数据方法（优化版）

/**
 * 存储 Token 到本地 localStorage
 * @param token 要存储的 Token 字符串（支持 null/undefined，传空时自动删除）
 */
export const SET_TOKEN = (token: string | null | undefined): void => {
    // 【修改1：增加容错，传空值时直接删除 Token，避免存空字符串】
    if (token && token.trim()) {
        localStorage.setItem("TOKEN", token.trim()); // 去空格，避免无效 Token
    } else {
        localStorage.removeItem("TOKEN");
    }
};

/**
 * 从本地 localStorage 获取 Token
 * @returns Token 字符串（无则返回 null）
 */
// 【修改2：明确返回值类型，避免 TS 类型报错】
export const GET_TOKEN = (): string | null => {
    const token = localStorage.getItem("TOKEN");
    // 补充：如果存的是空字符串，也返回 null，统一处理
    return token?.trim() || null;
};

/**
 * 移除本地 localStorage 中的 Token
 */
export const REMOVE_TOKEN = (): void => {
    localStorage.removeItem("TOKEN");
};