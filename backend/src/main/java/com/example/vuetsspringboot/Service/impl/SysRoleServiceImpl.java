package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.entity.SysRole;
import com.example.vuetsspringboot.mapper.SysRoleMapper;
import com.example.vuetsspringboot.Service.SysRoleService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SysRoleServiceImpl extends ServiceImpl<SysRoleMapper, SysRole> implements SysRoleService {

    @Override
    public List<String> getRoleNamesByIds(String roleIdsStr) {
        return baseMapper.getRoleNamesByIds(roleIdsStr);
    }
    public boolean isRoleNameExists(String roleName, Long excludeId) {
        LambdaQueryWrapper<SysRole> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SysRole::getRoleName, roleName);
        if (excludeId != null) {
            wrapper.ne(SysRole::getId, excludeId);
        }
        return this.count(wrapper) > 0;
    }
    public boolean batchRemoveRole(List<Long> roleIds) {
        if (roleIds == null || roleIds.isEmpty()) {
            return false;
        }
        return this.removeByIds(roleIds);
    }
}