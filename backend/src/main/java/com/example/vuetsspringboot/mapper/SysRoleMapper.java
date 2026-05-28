package com.example.vuetsspringboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.vuetsspringboot.entity.SysRole;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface SysRoleMapper extends BaseMapper<SysRole> {
    @Select("SELECT role_name FROM sys_role WHERE id IN (${roleIdsStr}) AND role_name IS NOT NULL")
    List<String> getRoleNamesByIds(@Param("roleIdsStr") String roleIdsStr);

}