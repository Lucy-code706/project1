package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.SysPermission;
import com.example.vuetsspringboot.exception.BusinessException;

import java.util.List;
//权限服务接口
public interface PermissionService extends IService<SysPermission> {
//    根据角色ID获取权限树
    List<SysPermission> getPermissionTreeByRoleId(Long roleId);
//    给角色分配权限
    void assignPermission(Long roleId, Long[] permissionIds) throws BusinessException;
//    获取角色已勾选的权限ID
    List<Long> getCheckedPermissionIds(Long roleId);
//    获取所有权限树
    List<SysPermission> getAllPermissionTree();
//    根据用户ID获取权限列表
    List<SysPermission> getPermissionByUserId(Long userId);
//    根据用户ID获取权限编码
    List<String> getPermissionCodeByUserId(Long userId);
//    校验用户是否有指定权限
    boolean hasPermission(Long userId, String permissionCode);
//    从角色中移除权限
    void removePermissionFromRole(Long roleId, List<Long> permissionIds) throws BusinessException;
//    批量删除权限
    void batchDeletePermission(List<Long> permissionIds) throws BusinessException;
//    校验：名称唯一、层级合法
    void savePermissionWithCheck(SysPermission permission) throws BusinessException;
//    校验：ID非空、名称唯一
    void updatePermissionWithCheck(SysPermission permission) throws BusinessException;
//    校验权限名称是否重复
    void removePermissionRecursive(Long id) throws BusinessException;

    boolean checkPermissionNameUnique(SysPermission permission);
//    校验权限是否被角色关联
    boolean checkPermissionRelateRole(Long id);
}