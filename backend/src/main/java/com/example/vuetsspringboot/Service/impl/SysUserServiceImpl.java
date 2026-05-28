package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.Service.SysUserService;
import com.example.vuetsspringboot.entity.SysUser;
import com.example.vuetsspringboot.mapper.SysUserMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SysUserServiceImpl extends ServiceImpl<SysUserMapper, SysUser> implements SysUserService {

//    分页器方法
    @Override
    public IPage<SysUser> selectUserPage(Long page,Long limit){
        Page<SysUser> pageParam = new Page<>(page,limit);
        return this.page(pageParam);
    }
//    根据admin查询角色
    @Override
    public List<SysUser> getRolesByAdminId(Long adminId) {
        return baseMapper.selectRolesByAdminId(adminId);
    }
    @Override
    public List<String> getAllUniqueRoles() {
        return baseMapper.selectAllUniqueRoles();
    }
}
