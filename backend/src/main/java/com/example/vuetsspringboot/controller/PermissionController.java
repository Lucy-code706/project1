package com.example.vuetsspringboot.controller;

import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.SysPermission;
import com.example.vuetsspringboot.exception.BusinessException;
import com.example.vuetsspringboot.Service.PermissionService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.NotNull;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 权限管理接口
 */
@Slf4j
@RestController
@RequestMapping("/admin/acl/permission")
@Tag(name = "权限管理接口", description = "权限树查询、角色权限分配、增删改查等接口")
public class PermissionController {

    @Autowired
    private PermissionService permissionService;

    /**
     * 新增权限/菜单
     */
    @Operation(summary = "新增权限/菜单",
            description = "前端添加菜单/功能权限时调用，支持不同层级权限创建（带业务校验）")
    @PostMapping("/save")
    public Result<SysPermission> savePermission(
            @Parameter(description = "权限/菜单信息，不能为空", required = true)
            @RequestBody @NotNull(message = "权限信息不能为空") SysPermission permission,
            @RequestHeader(value = "token", required = false) String token
    ) {
        // 1. 日志记录
        log.info("【权限管理】开始新增权限，权限名称：{}，父级ID：{}，层级：{}，token：{}",
                permission.getName(), permission.getPid(), permission.getLevel(), token);

        try {
            // 2. Token校验
            if (token == null || token.trim().isEmpty()) {
                log.warn("【权限管理】新增权限失败：token为空");
                return Result.<SysPermission>fail("401", "未授权，请先登录");
            }

            //处理pid空值（根节点设为0）
            if (permission.getPid() == null) {
                permission.setPid(0L);
            }

            // 强制设置逻辑删除为未删除状态
            permission.setIsDeleted(0);

            // 5. 调用带业务校验的Service方法
            permissionService.savePermissionWithCheck(permission);

            log.info("【权限管理】权限新增成功，权限ID：{}", permission.getId());
            return Result.ok(permission, "权限新增成功");

        } catch (BusinessException e) {
            log.error("【权限管理】权限新增失败（业务异常）：{}", e.getMessage(), e);
            return Result.<SysPermission>fail(e.getErrorCode(), e.getMessage());
        } catch (Exception e) {
            log.error("【权限管理】权限新增失败（系统异常）", e);
            return Result.<SysPermission>fail("500", "服务器内部错误，请联系管理员");
        }
    }

    /**
     * 修改权限/菜单
     */
    @Operation(summary = "修改权限/菜单",
            description = "前端编辑菜单/功能权限时调用，需传入权限ID（带业务校验）")
    @PutMapping("/update")
    public Result<SysPermission> updatePermission(
            @Parameter(description = "权限/菜单信息（含ID），不能为空", required = true)
            @RequestBody @NotNull(message = "权限信息不能为空") SysPermission permission,
            @RequestHeader(value = "token", required = false) String token
    ) {
        // 1. 日志记录（核心修改：parentId改为pid）
        log.info("【权限管理】开始修改权限，权限ID：{}，名称：{}，父级ID：{}，token：{}",
                permission.getId(), permission.getName(), permission.getPid(), token);

        try {
            // 2. Token校验
            if (token == null || token.trim().isEmpty()) {
                log.warn("【权限管理】修改权限失败：token为空");
                return Result.<SysPermission>fail("401", "未授权，请先登录");
            }

            //强制保留未删除状态，防止修改时误改
            permission.setIsDeleted(0);

            //调用带业务校验的Service方法
            permissionService.updatePermissionWithCheck(permission);

            log.info("【权限管理】权限修改成功，权限ID：{}", permission.getId());
            return Result.ok(permission, "权限修改成功");

        } catch (BusinessException e) {
            log.error("【权限管理】权限修改失败（业务异常）：{}", e.getMessage(), e);
            return Result.<SysPermission>fail(e.getErrorCode(), e.getMessage());
        } catch (Exception e) {
            log.error("【权限管理】权限修改失败（系统异常）", e);
            return Result.<SysPermission>fail("500", "服务器内部错误，请联系管理员");
        }
    }

    /**
     * 递归删除权限
     */
    @Operation(summary = "递归删除权限",
            description = "删除指定权限及其所有子权限（菜单/按钮），若权限被角色关联则禁止删除")
    @DeleteMapping("/remove/{id}")
    public Result<Void> removePermission(
            @Parameter(description = "权限ID，不能为空", required = true)
            @PathVariable("id")
            @NotNull(message = "权限ID不能为空")
            Long id,
            @RequestHeader(value = "token", required = false) String token
    ) {
        // 1. 日志记录
        log.info("【权限管理】开始递归删除权限，权限ID：{}，token：{}", id, token);

        try {
            // 2. Token校验
            if (token == null || token.trim().isEmpty()) {
                log.warn("【权限管理】删除权限失败：token为空");
                return Result.<Void>fail("401", "未授权，请先登录");
            }

            // 3. 调用递归删除的Service方法
            permissionService.removePermissionRecursive(id);

            log.info("【权限管理】权限[{}]递归删除成功", id);
            return Result.ok("权限删除成功");

        } catch (BusinessException e) {
            log.error("【权限管理】权限[{}]删除失败（业务异常）：{}", id, e.getMessage(), e);
            return Result.<Void>fail(e.getErrorCode(), e.getMessage());
        } catch (Exception e) {
            log.error("【权限管理】权限[{}]删除失败（系统异常）", id, e);
            return Result.<Void>fail("500", "服务器内部错误，请联系管理员");
        }
    }

    @Operation(summary = "查询角色已分配的权限（用于权限分配页面）",
            description = "前端权限分配页面加载时调用，返回全量权限树+角色已选权限ID")
    @GetMapping("/toAssign/{roleId}")
    public Result<Map<String, Object>> toAssign(
            @PathVariable("roleId") @NotNull(message = "角色ID不能为空") Long roleId,
            @RequestHeader(value = "token", required = false) String token
    ) {
        log.info("【权限管理】查询角色[{}]已分配权限，token：{}", roleId, token);

        try {
            // if (token == null || token.trim().isEmpty()) {
            //     log.warn("【权限管理】查询角色权限失败：token为空");
            //     return Result.<Map<String, Object>>fail("401", "未授权，请先登录");
            // }

            // 获取全量权限树（适配pid字段）
            List<SysPermission> allPermissions = permissionService.getAllPermissionTree();

            //获取该角色已勾选的权限ID
            List<Long> checkedPermissionIds = permissionService.getCheckedPermissionIds(roleId);

            // 4. 组装返回结构：同时添加 permissionTree 兼容前端旧代码
            Map<String, Object> resultData = new HashMap<>();
            resultData.put("allPermissions", allPermissions);
            resultData.put("permissionTree", allPermissions);
            resultData.put("checkedPermissionIds", checkedPermissionIds);

            log.info("【权限管理】角色[{}]权限查询成功，全量权限数：{}，已选权限数：{}",
                    roleId, allPermissions.size(), checkedPermissionIds.size());
            return Result.ok(resultData, "权限数据查询成功");

        } catch (BusinessException e) {
            log.error("【权限管理】角色[{}]权限查询失败（业务异常）：{}", roleId, e.getMessage(), e);
            return Result.<Map<String, Object>>fail(e.getErrorCode(), e.getMessage());
        } catch (Exception e) {
            log.error("【权限管理】角色[{}]权限查询失败（系统异常）", roleId, e);
            return Result.<Map<String, Object>>fail("500", "服务器内部错误，请联系管理员");
        }
    }

    @Operation(summary = "给角色分配权限",
            description = "前端权限分配页面保存时调用，批量设置角色的权限")
    @PostMapping("/doAssign/{roleId}")
    public Result<Void> doAssign(
            @Parameter(description = "角色ID", required = true)
            @PathVariable("roleId") Long roleId,
            @Parameter(description = "权限ID数组", required = true)
            @RequestBody Long[] permissionIds,
            @RequestHeader(value = "token", required = false) String token
    ) {
        log.info("【权限管理】开始给角色[{}]分配权限，权限ID数量：{}，token：{}",
                roleId, permissionIds == null ? 0 : permissionIds.length, token);

        try {
            if (token == null || token.trim().isEmpty()) {
                return Result.<Void>fail("401", "未授权，请先登录");
            }

            permissionService.assignPermission(roleId, permissionIds);
            log.info("【权限管理】角色[{}]权限分配成功", roleId);
            return Result.ok("权限分配成功");

        } catch (BusinessException e) {
            log.error("【权限管理】角色[{}]权限分配失败（业务异常）：{}", roleId, e.getMessage(), e);
            return Result.<Void>fail(e.getErrorCode(), e.getMessage());
        } catch (Exception e) {
            log.error("【权限管理】角色[{}]权限分配失败（系统异常）", roleId, e);
            return Result.<Void>fail("500", "服务器内部错误，请联系管理员");
        }
    }
}