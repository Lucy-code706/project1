package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface UserMapper extends BaseMapper<User> {
    @Select("SELECT DISTINCT SUBSTRING_INDEX(role_name, '-', 1) AS roleName " +
            "FROM sys_user " +
            "WHERE role_name IS NOT NULL AND role_name != ''")
    List<String> selectAllUniqueRoles();
}
