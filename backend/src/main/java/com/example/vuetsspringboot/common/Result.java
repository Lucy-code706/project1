package com.example.vuetsspringboot.common;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class   Result<T> {
    private int code;
    private String msg;
    private T data;

    public static <T> Result<T> ok() {
        return new Result<>(200, "操作成功", null);
    }
    public static <T> Result<T> ok(String msg) {
        return new Result<>(200, msg, null);
    }
    public static <T> Result<T> ok(T data) {
        return new Result<>(200, "操作成功", data);
    }
    public static <T> Result<T> ok(T data, String msg) {
        return new Result<>(200, msg, data);
    }
    public static <T> Result<T> fail(String msg) {
        return new Result<>(500, msg, null);
    }
    public static    <T> Result<T> error(String msg) {
        return fail(msg);
    }
    public static <T> Result<T> success(T data) {
        return new Result<>(200, "操作成功", data);
    }
    public static <T> Result<T> success(T data, String msg) {
        return new Result<>(200, msg, data);
    }
    public static <T> Result<T> fail(String codeStr, String msg) {
        int code;
        try {
            code = Integer.parseInt(codeStr);
        } catch (NumberFormatException e) {
            code = 500;
        }
        return new Result<>(code, msg, null);
    }
}