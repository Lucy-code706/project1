package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.entity.SysPermission;
import com.example.vuetsspringboot.entity.SysRolePermission;
import com.example.vuetsspringboot.exception.BusinessException;
import com.example.vuetsspringboot.mapper.SysPermissionMapper;
import com.example.vuetsspringboot.mapper.SysRolePermissionMapper;
import com.example.vuetsspringboot.Service.PermissionService;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;
import org.springframework.util.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 权限服务实现类
 */
@Slf4j
@Service
public class PermissionServiceImpl extends ServiceImpl<SysPermissionMapper, SysPermission> implements PermissionService {

    @Resource
    private SysRolePermissionMapper rolePermissionMapper;

    /**
     * 根据角色ID查询权限树
     */
    @Override
    public List<SysPermission> getPermissionTreeByRoleId(Long roleId) {
        if (roleId == null) {
            log.warn("查询角色权限树失败：角色ID为空");
            return new ArrayList<>();
        }

        Set<Long> checkedPermissionIds = getCheckedPermissionIds(roleId).stream()
                .collect(Collectors.toSet());
        List<SysPermission> allPermissions = list(new LambdaQueryWrapper<SysPermission>()
                .eq(SysPermission::getIsDeleted, 0)
                .orderByAsc(SysPermission::getPid)
                .orderByAsc(SysPermission::getSort));

        return buildPermissionTree(allPermissions, 0L, checkedPermissionIds);
    }

    /**
     * 查询角色已选权限ID
     */
    @Override
    public List<Long> getCheckedPermissionIds(Long roleId) {
        if (roleId == null) {
            log.warn("查询角色已选权限ID失败：角色ID为空");
            return new ArrayList<>();
        }

        return rolePermissionMapper.selectList(new LambdaQueryWrapper<SysRolePermission>()
                        .eq(SysRolePermission::getRoleId, roleId)
                        .eq(SysRolePermission::getIsDeleted, 0))
                .stream()
                .map(SysRolePermission::getPermissionId)
                .filter(Objects::nonNull)
                .collect(Collectors.toList());
    }

    /**
     * 给角色分配权限
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void assignPermission(Long roleId, Long[] permissionIds) {
        if (roleId == null) {
            throw new BusinessException("角色ID不能为空", "ROLE_ID_NULL");
        }
        log.info("开始为角色[{}]分配权限，传入权限ID数量：{}", roleId, permissionIds == null ? 0 : permissionIds.length);

        // 逻辑删除原有权限
        int deleteCount = 0;
        try {
            deleteCount = rolePermissionMapper.deleteByRoleId(roleId);
        } catch (Exception e) {
            log.error("删除角色[{}]原有权限失败", roleId, e);
            throw new BusinessException("删除原有权限失败", "DELETE_PERMISSION_FAILED");
        }
        log.info("角色[{}]原有权限逻辑删除数量：{}", roleId, deleteCount);

        // 批量插入新权限
        if (permissionIds != null && permissionIds.length > 0) {
            List<Long> validPermissionIds = filterValidPermissionIds(permissionIds);
            if (CollectionUtils.isEmpty(validPermissionIds)) {
                log.warn("角色[{}]分配的权限ID均无效，无需插入", roleId);
                return;
            }

            int insertCount = rolePermissionMapper.batchInsert(roleId, validPermissionIds);
            log.info("角色[{}]批量插入权限数量：{}，实际插入：{}", roleId, validPermissionIds.size(), insertCount);
        } else {
            log.info("角色[{}]未传入任何权限ID，清空该角色所有权限", roleId);
        }
    }

    /**
     * 查询全量权限树
     */
    @Override
    public List<SysPermission> getAllPermissionTree() {
        List<SysPermission> allPermissions = list(new LambdaQueryWrapper<SysPermission>()
                .eq(SysPermission::getIsDeleted, 0)
                .orderByAsc(SysPermission::getPid)
                .orderByAsc(SysPermission::getSort));
        return buildPermissionTree(allPermissions, 0L, null);
    }

    /**
     * 根据用户ID查询权限
     */
    @Override
    public List<SysPermission> getPermissionByUserId(Long userId) {
        if (userId == null) {
            throw new BusinessException("用户ID不能为空", "USER_ID_NULL");
        }
        return baseMapper.selectPermissionByUserId(userId);
    }

    /**
     * 权限校验
     */
    @Override
    public boolean hasPermission(Long userId, String permissionCode) {
        if (userId == null || !StringUtils.hasText(permissionCode)) {
            return false;
        }
        Set<String> userPermissionCodes = new HashSet<>(getPermissionCodeByUserId(userId));
        return userPermissionCodes.contains(permissionCode);
    }

    /**
     * 获取用户权限编码集合
     */
    @Override
    public List<String> getPermissionCodeByUserId(Long userId) {
        if (userId == null) {
            throw new BusinessException("用户ID不能为空", "USER_ID_NULL");
        }
        Set<String> userPermissionCodes = getPermissionByUserId(userId).stream()
                .map(SysPermission::getPermissionCode)
                .filter(Objects::nonNull)
                .collect(Collectors.toSet());
        return new ArrayList<>(userPermissionCodes);
    }

    /**
     * 增量回收角色权限
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void removePermissionFromRole(Long roleId, List<Long> permissionIds) {
        if (roleId == null || CollectionUtils.isEmpty(permissionIds)) {
            log.warn("回收角色权限失败：角色ID为空或权限ID列表为空");
            return;
        }

        int removeCount = rolePermissionMapper.batchDeleteByRoleIdAndPermissionIds(roleId, permissionIds);
        log.info("角色[{}]回收权限数量：{}，实际删除数量：{}", roleId, permissionIds.size(), removeCount);
    }

    /**
     * 批量删除权限
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void batchDeletePermission(List<Long> permissionIds) {
        if (CollectionUtils.isEmpty(permissionIds)) {
            throw new BusinessException("权限ID列表不能为空", "PERMISSION_ID_EMPTY");
        }

        // 校验权限是否被角色关联
        List<SysRolePermission> relatePermissions = rolePermissionMapper.selectList(new LambdaQueryWrapper<SysRolePermission>()
                .in(SysRolePermission::getPermissionId, permissionIds)
                .eq(SysRolePermission::getIsDeleted, 0));
        if (!CollectionUtils.isEmpty(relatePermissions)) {
            Set<Long> usedPermissionIds = relatePermissions.stream()
                    .map(SysRolePermission::getPermissionId)
                    .collect(Collectors.toSet());
            throw new BusinessException("权限ID[" + usedPermissionIds + "]已被角色关联，禁止删除", "PERMISSION_IN_USE");
        }

        // 逻辑删除权限
        boolean updateResult = update(new LambdaUpdateWrapper<SysPermission>()
                .in(SysPermission::getId, permissionIds)
                .set(SysPermission::getIsDeleted, 1));
        log.info("批量删除权限数量：{}，更新结果：{}", permissionIds.size(), updateResult);
    }

    /**
     * 构建权限树形结构
     */
    private List<SysPermission> buildPermissionTree(List<SysPermission> allPermissions, Long parentId, Set<Long> checkedIds) {
        if (CollectionUtils.isEmpty(allPermissions)) {
            return new ArrayList<>();
        }
        return allPermissions.stream()
                .filter(perm -> Objects.equals(perm.getPid(), parentId))
                .peek(perm -> perm.setChildren(buildPermissionTree(allPermissions, perm.getId(), checkedIds)))
                .sorted((p1, p2) -> Integer.compare(
                        p1.getSort() == null ? 0 : p1.getSort(),
                        p2.getSort() == null ? 0 : p2.getSort()
                ))
                .collect(Collectors.toList());
    }

    /**
     * 过滤并校验有效权限ID
     */
    private List<Long> filterValidPermissionIds(Long[] permissionIds) {
        if (permissionIds == null) {
            return new ArrayList<>();
        }
        return Arrays.stream(permissionIds)
                .filter(Objects::nonNull)
                .distinct()
                .filter(permissionId -> {
                    SysPermission permission = getById(permissionId);
                    boolean isValid = permission != null && permission.getIsDeleted() == 0;
                    if (!isValid) {
                        log.warn("权限ID[{}]不存在或已被删除，跳过插入", permissionId);
                    }
                    return isValid;
                })
                .collect(Collectors.toList());
    }

    /**
     * 新增权限
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void savePermissionWithCheck(SysPermission permission) {
        // 基础校验
        if (permission == null || !StringUtils.hasText(permission.getName())) {
            throw new BusinessException("权限名称不能为空", "PERMISSION_NAME_EMPTY");
        }
        if (permission.getLevel() == null || permission.getLevel() < 1 || permission.getLevel() > 4) {
            throw new BusinessException("权限层级必须为1-4", "PERMISSION_LEVEL_INVALID");
        }
        if (StringUtils.hasText(permission.getPermissionCode())) {
            long count = count(new LambdaQueryWrapper<SysPermission>()
                    .eq(SysPermission::getPermissionCode, permission.getPermissionCode())
                    .eq(SysPermission::getIsDeleted, 0));
            if (count > 0) {
                throw new BusinessException("权限编码[" + permission.getPermissionCode() + "]已存在", "PERMISSION_CODE_DUPLICATE");
            }
        }
        if (permission.getLevel() > 1) {
            if (permission.getPid() == null) {
                throw new BusinessException("非一级权限必须指定父级ID", "PERMISSION_PID_EMPTY");
            }
            SysPermission parentPerm = getById(permission.getPid());
            if (parentPerm == null || parentPerm.getIsDeleted() == 1) {
                throw new BusinessException("父级权限ID[" + permission.getPid() + "]不存在或已删除", "PERMISSION_PID_INVALID");
            }
            if (!Objects.equals(parentPerm.getLevel() + 1, permission.getLevel())) {
                throw new BusinessException("权限层级必须为父级层级+1", "PERMISSION_LEVEL_NOT_MATCH");
            }
        } else {
            permission.setPid(0L);
        }
        permission.setIsDeleted(0);
        permission.setCreateTime(new Date());
        permission.setUpdateTime(new Date());
        if (permission.getSort() == null) {
            permission.setSort(0);
        }
        // 保存
        boolean saveSuccess = save(permission);
        if (!saveSuccess) {
            throw new BusinessException("权限新增失败", "PERMISSION_SAVE_FAILED");
        }
        log.info("权限新增成功，ID：{}，名称：{}", permission.getId(), permission.getName());
    }

    /**
     * 修改权限（带业务校验）
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updatePermissionWithCheck(SysPermission permission) {
        // 基础校验
        if (permission == null || permission.getId() == null) {
            throw new BusinessException("权限ID不能为空", "PERMISSION_ID_EMPTY");
        }
        if (!StringUtils.hasText(permission.getName())) {
            throw new BusinessException("权限名称不能为空", "PERMISSION_NAME_EMPTY");
        }

        // 校验权限是否存在
        SysPermission oldPerm = getById(permission.getId());
        if (oldPerm == null || oldPerm.getIsDeleted() == 1) {
            throw new BusinessException("权限ID[" + permission.getId() + "]不存在或已删除", "PERMISSION_NOT_EXIST");
        }
        if (StringUtils.hasText(permission.getPermissionCode()) && !Objects.equals(permission.getPermissionCode(), oldPerm.getPermissionCode())) {
            long count = count(new LambdaQueryWrapper<SysPermission>()
                    .eq(SysPermission::getPermissionCode, permission.getPermissionCode())
                    .ne(SysPermission::getId, permission.getId())
                    .eq(SysPermission::getIsDeleted, 0));
            if (count > 0) {
                throw new BusinessException("权限编码[" + permission.getPermissionCode() + "]已存在", "PERMISSION_CODE_DUPLICATE");
            }
        }
        if (permission.getLevel() != null && permission.getLevel() > 1) {
            if (permission.getPid() == null) {
                throw new BusinessException("非一级权限必须指定父级ID", "PERMISSION_PID_EMPTY");
            }
            SysPermission parentPerm = getById(permission.getPid());
            if (parentPerm == null || parentPerm.getIsDeleted() == 1) {
                throw new BusinessException("父级权限ID[" + permission.getPid() + "]不存在或已删除", "PERMISSION_PID_INVALID");
            }
        }

        // 补充更新时间
        permission.setUpdateTime(new Date());

        // 更新
        boolean updateSuccess = updateById(permission);
        if (!updateSuccess) {
            throw new BusinessException("权限修改失败", "PERMISSION_UPDATE_FAILED");
        }
        log.info("权限修改成功，ID：{}，名称：{}", permission.getId(), permission.getName());
    }

    /**
     * 递归删除权限（包含所有子权限）
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void removePermissionRecursive(Long id) {
        // 基础校验
        if (id == null) {
            throw new BusinessException("权限ID不能为空", "PERMISSION_ID_EMPTY");
        }
        SysPermission permission = getById(id);
        if (permission == null || permission.getIsDeleted() == 1) {
            throw new BusinessException("权限不存在或已被删除", "PERMISSION_NOT_EXIST");
        }
        List<Long> allPermissionIds = new ArrayList<>();
        getAllChildPermissionIds(id, allPermissionIds);
        if (CollectionUtils.isEmpty(allPermissionIds)) {
            log.warn("权限ID[{}]无任何可删除的权限", id);
            return;
        }
        log.info("准备递归删除权限，包含自身及子权限ID列表：{}", allPermissionIds);
        List<SysRolePermission> relatePermissions = rolePermissionMapper.selectList(new LambdaQueryWrapper<SysRolePermission>()
                .in(SysRolePermission::getPermissionId, allPermissionIds)
                .eq(SysRolePermission::getIsDeleted, 0));
        if (!CollectionUtils.isEmpty(relatePermissions)) {
            Set<Long> usedIds = relatePermissions.stream()
                    .map(SysRolePermission::getPermissionId)
                    .collect(Collectors.toSet());
            throw new BusinessException("权限ID[" + usedIds + "]已被角色关联，禁止删除", "PERMISSION_IN_USE");
        }
        boolean deletePermResult = update(new LambdaUpdateWrapper<SysPermission>()
                .in(SysPermission::getId, allPermissionIds)
                .set(SysPermission::getIsDeleted, 1)
                .set(SysPermission::getUpdateTime, new Date()));
        log.info("递归删除权限表记录数：{}，成功：{}", allPermissionIds.size(), deletePermResult);
        int deleteRelResult = rolePermissionMapper.batchDeleteByPermissionIds(allPermissionIds);
        log.info("清理角色权限关联记录数：{}", deleteRelResult);
    }

    /**
     * 递归获取所有子权限ID（内部辅助方法）
     */
    private void getAllChildPermissionIds(Long parentId, List<Long> result) {
        result.add(parentId);
        List<SysPermission> children = list(new LambdaQueryWrapper<SysPermission>()
                .eq(SysPermission::getPid, parentId)
                .eq(SysPermission::getIsDeleted, 0)
                .orderByAsc(SysPermission::getSort));
        for (SysPermission child : children) {
            getAllChildPermissionIds(child.getId(), result);
        }
    }
    @Override
    public boolean checkPermissionNameUnique(SysPermission permission) {
        if (permission == null || !StringUtils.hasText(permission.getName())) {
            return false;
        }
        SysPermission exist = lambdaQuery()
                .eq(SysPermission::getName, permission.getName())
                .eq(SysPermission::getIsDeleted, 0)
                .one();
        return exist == null || (permission.getId() != null && exist.getId().equals(permission.getId()));
    }

    @Override
    public boolean checkPermissionRelateRole(Long id) {
        if (id == null) {
            return false;
        }
        List<SysRolePermission> relatePermissions = rolePermissionMapper.selectList(
                new LambdaQueryWrapper<SysRolePermission>()
                        .eq(SysRolePermission::getPermissionId, id)
                        .eq(SysRolePermission::getIsDeleted, 0)
        );
        return !CollectionUtils.isEmpty(relatePermissions);
    }
    public List<Long> getChildPermissionIds(Long parentId) {
        List<Long> childIds = new ArrayList<>();
        if (parentId == null) {
            return childIds;
        }
        getAllChildPermissionIds(parentId, childIds);
        childIds.remove(parentId);
        return childIds;
    }
}