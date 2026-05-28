package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface SysUserMapper extends BaseMapper<SysUser> {
    @Select("SELECT " +
            "id, " +
            "username, " +
            "password, " +
            "name, " +
            "phone, " +
            "SUBSTRING_INDEX(role_name, '-', 1) AS roleName, " +
            "create_time AS createTime, " +
            "update_time AS updateTime " +
            "FROM sys_user " +
            "WHERE id = #{adminId}")
    List<SysUser> selectRolesByAdminId(@Param("adminId") Long adminId);

    @Select("SELECT DISTINCT TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(role_name, ',', n.n), ',', -1)) AS roleName " +
            "FROM sys_user " +
            "JOIN (SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3) n " +
            "ON LENGTH(role_name) - LENGTH(REPLACE(role_name, ',', '')) >= n.n - 1 " +
            "WHERE role_name IS NOT NULL AND role_name != '' " +
            "AND TRIM(SUBSTRING_INDEX(role_name, '-', 1)) != ''")
    List<String> selectAllUniqueRoles();
}
