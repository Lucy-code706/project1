package com.example.vuetsspringboot.utils;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * MD5加密工具类：将明文密码转为MD5加密串
 */
public class MD5Util {
    public static String encrypt(String password) {
        if (password == null || password.isEmpty()) {
            return "";
        }
        try {
            // 初始化MD5加密算法
            MessageDigest md = MessageDigest.getInstance("MD5");
            // 对密码字节数组进行加密
            byte[] digest = md.digest(password.getBytes());
            // 将加密后的字节数组转为16进制字符串
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) {
                    sb.append('0');
                }
                sb.append(hex);
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("MD5加密失败", e);
        }
    }
}