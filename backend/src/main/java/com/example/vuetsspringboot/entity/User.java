package com.example.vuetsspringboot.entity;
//    存放user类型
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.FieldFill;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("sys_user")
public class User {
    @TableId(type =IdType.AUTO)
    private Long id;//主键ID
    private String name;//真实姓名
    private String phone;//手机号
    private String roleName;//角色名称
    private String username; // 登录用户名
    private String password; // 密码
    private LocalDateTime updateTime;//更新时间
    private LocalDateTime createTime;//创建时间

}
