package com.example.vuetsspringboot.controller;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.SysRole;
import com.example.vuetsspringboot.Service.SysRoleService; // 包名已改为小写，匹配！
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.validation.Valid;

import java.util.List;

/**
 * 角色管理接口
 * 调用Service层封装的方法，符合分层设计规范
 */
@RestController
@RequestMapping("/admin/acl/role")
@Slf4j
public class SysRoleController {

    @Autowired
    private SysRoleService sysRoleService; // 现在能正常注入，无报错！

    // 1. 分页查询角色
    @GetMapping("/{page}/{limit}")
    public Result<IPage<SysRole>> pageRole(
            @PathVariable Integer page,
            @PathVariable Integer limit,
            @RequestParam(required = false) String roleName) {
        if (page == null || page <= 0) page = 1;
        if (limit == null || limit <= 0) limit = 10;

        Page<SysRole> pageParam = new Page<>(page, limit);
        LambdaQueryWrapper<SysRole> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(roleName)) {
            wrapper.like(SysRole::getRoleName, roleName);
        }
        wrapper.orderByDesc(SysRole::getUpdateTime);

        try {
            IPage<SysRole> rolePage = sysRoleService.page(pageParam, wrapper);
            log.info("分页查询角色成功：页码{}，条数{}", page, limit);
            return Result.ok(rolePage);
        } catch (Exception e) {
            log.error("分页查询角色失败：", e);
            return Result.error("获取角色列表失败，请重试");
        }
    }

    // 2. 新增角色（调用Service的isRoleNameExists方法查重）
    @PostMapping("/save")
    public Result<?> saveRole(@Valid @RequestBody SysRole role, BindingResult bindingResult) {
        if (bindingResult.hasErrors()) {
            String errorMsg = bindingResult.getFieldError().getDefaultMessage();
            log.error("新增角色参数错误：{}", errorMsg);
            return Result.error(errorMsg);
        }

        // 调用Service封装的查重方法，代码更简洁
        if (sysRoleService.isRoleNameExists(role.getRoleName(), null)) {
            log.error("新增角色失败：{}已存在", role.getRoleName());
            return Result.error("角色名称已存在，请更换");
        }

        try {
            boolean success = sysRoleService.save(role);
            return success ? Result.ok(role) : Result.error("新增角色失败，请重试");
        } catch (Exception e) {
            log.error("新增角色异常：", e);
            return Result.error("系统异常，请联系管理员");
        }
    }

    // 3. 修改角色（调用Service的isRoleNameExists方法查重）
    @PutMapping("/update")
    public Result<?> updateRole(@Valid @RequestBody SysRole role, BindingResult bindingResult) {
        if (bindingResult.hasErrors()) {
            String errorMsg = bindingResult.getFieldError().getDefaultMessage();
            log.error("修改角色参数错误：{}", errorMsg);
            return Result.error(errorMsg);
        }
        if (role.getId() == null) {
            return Result.error("角色ID不能为空");
        }

        // 调用Service封装的查重方法（排除当前角色ID）
        if (sysRoleService.isRoleNameExists(role.getRoleName(), role.getId())) {
            log.error("修改角色失败：{}已存在", role.getRoleName());
            return Result.error("角色名称已存在，请更换");
        }

        try {
            boolean success = sysRoleService.updateById(role);
            return success ? Result.ok(role) : Result.error("角色不存在或未修改");
        } catch (Exception e) {
            log.error("修改角色异常：ID={}", role.getId(), e);
            return Result.error("系统异常，请联系管理员");
        }
    }

    // 可选：新增批量删除接口（调用Service的batchRemoveRole方法）
    @DeleteMapping("/batchRemove")
    public Result<?> batchRemoveRole(@RequestBody List<Long> roleIds) {
        try {
            boolean success = sysRoleService.batchRemoveRole(roleIds);
            return success ? Result.ok() : Result.error("批量删除角色失败，请重试");
        } catch (Exception e) {
            log.error("批量删除角色异常：", e);
            return Result.error("系统异常，请联系管理员");
        }
    }
//    删除按钮接口
// 单个删除角色
@DeleteMapping("/remove/{id}")
public Result<Void> removeRole(
        @PathVariable("id") Long id,
        @RequestHeader(value = "token", required = false) String token) {
    //校验角色ID
    if (id == null || id <= 0) {
        log.error("删除角色失败：角色ID为空或无效，ID={}", id);
        return Result.error("角色ID不能为空且必须为正数");
    }

    //校验Token
    if (token == null || token.trim().isEmpty()) {
        log.warn("删除角色失败：Token为空，尝试删除角色ID={}", id);
        return Result.fail("401", "未授权，请先登录");
    }

    try {
        // 调用MyBatis-Plus原生方法删除
        boolean success = sysRoleService.removeById(id);
        if (success) {
            log.info("【角色管理】删除角色成功：ID={}，Token={}", id, token.substring(0, 20) + "...");
            return Result.ok("角色删除成功");
        } else {
            log.error("删除角色失败：角色ID={}不存在", id);
            return Result.error("角色不存在，删除失败");
        }
    } catch (Exception e) {
        log.error("【角色管理】删除角色异常：ID={}", id, e);
        return Result.fail("500", "服务器内部错误，请联系管理员");
    }
}
}