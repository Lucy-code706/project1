package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.SysUser;

import java.util.List;

public interface SysUserService  extends IService<SysUser> {
    IPage<SysUser> selectUserPage(Long page,Long limit);
    List<SysUser> getRolesByAdminId(Long adminId);
    List<String> getAllUniqueRoles();
}
