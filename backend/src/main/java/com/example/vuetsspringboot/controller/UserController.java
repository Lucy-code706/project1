package com.example.vuetsspringboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.vuetsspringboot.Service.UserService;
import com.example.vuetsspringboot.Service.SysUserService;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.SysUser;
import com.example.vuetsspringboot.entity.User;
import com.example.vuetsspringboot.vo.AssignRoleVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 用户管理控制器
 * 接口路径：/admin/acl/user
 */
@RestController
@RequestMapping("/admin/acl/user")
public class UserController {

    @Autowired
    private UserService userService;
    @Autowired
    private SysUserService sysUserService;

    /**
     * 新增用户
     */
    @PostMapping("/save")
    public Result<String> saveUser(@RequestBody User user) {
        try {
            if (!StringUtils.hasText(user.getUsername()) || !StringUtils.hasText(user.getPassword())) {
                return Result.fail("用户名和密码不能为空");
            }
            LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
            wrapper.eq(User::getUsername, user.getUsername());
            if (userService.count(wrapper) > 0) {
                return Result.fail("用户名已存在，请勿重复添加");
            }
            boolean saved = userService.save(user);
            if (saved) {
                return Result.ok("新增用户成功");
            } else {
                return Result.fail("新增用户失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("新增用户异常：" + e.getMessage());
        }
    }

    /**
     * 修改用户（含用户名唯一性校验，排除当前用户）
     */
    @PutMapping("/update")
    public Result<String> updateUser(@RequestBody User user) {
        try {
            //ID非空校验
            if (user.getId() == null) {
                return Result.fail("用户ID不能为空");
            }
            //校验用户是否存在
            User oldUser = userService.getById(user.getId());
            if (oldUser == null) {
                return Result.fail("该用户不存在，无法修改");
            }
            //用户名唯一性校验：排除当前用户
            if (StringUtils.hasText(user.getUsername())) {
                LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
                wrapper.eq(User::getUsername, user.getUsername())
                        .ne(User::getId, user.getId());
                if (userService.count(wrapper) > 0) {
                    return Result.fail("用户名已被其他用户占用，无法修改");
                }
            }
            // 4. 执行修改操作
            boolean updated = userService.updateById(user);
            if (updated) {
                return Result.ok("修改用户成功");
            } else {
                return Result.fail("修改用户失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("修改用户异常：" + e.getMessage());
        }
    }

    /**
     * 根据ID查询单个用户（前端修改回显用）
     */
    @GetMapping("/get/{id}")
    public Result<User> getUserById(@PathVariable Long id) {
        try {
            //ID有效性校验
            if (id == null || id <= 0) {
                return Result.fail("用户ID必须为有效正整数");
            }
            User user = userService.getById(id);
            if (user != null) {
                return Result.ok(user, "查询用户成功");
            } else {
                return Result.fail("该用户不存在");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("查询用户异常：" + e.getMessage());
        }
    }

    /**
     * 分页查询用户列表（支持用户名/真实姓名模糊查询）
     */
    @GetMapping("/{pageNum}/{pageSize}")
    public Result<IPage<User>> pageUser(
            @PathVariable Integer pageNum,
            @PathVariable Integer pageSize,
            @RequestParam(required = false) String username,
            @RequestParam(required = false) String name) {
        try {
            //分页参数有效性校验
            if (pageNum == null || pageNum <= 0) {
                pageNum = 1; // 默认第一页
            }
            if (pageSize == null || pageSize <= 0 || pageSize > 100) {
                pageSize = 10; // 默认10条/页，最大100条
            }

            Page<User> page = new Page<>(pageNum, pageSize);
            LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
            // 模糊查询：用户名
            if (StringUtils.hasText(username)) {
                wrapper.like(User::getUsername, username);
            }
            // 模糊查询：真实姓名
            if (StringUtils.hasText(name)) {
                wrapper.like(User::getName, name);
            }
            // 按更新时间倒序
            wrapper.orderByDesc(User::getUpdateTime);
            IPage<User> userPage = userService.page(page, wrapper);
            return Result.ok(userPage, "查询用户列表成功");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("查询用户列表异常：" + e.getMessage());
        }
    }

    /**
     * 删除单个用户
     */
    @DeleteMapping("/remove/{id}")
    public Result<String> removeUser(@PathVariable Long id) {
        try {
            //ID有效性校验
            if (id == null || id <= 0) {
                return Result.fail("用户ID必须为有效正整数");
            }
            userService.removeUserAndRole(id);

            boolean removed = userService.removeById(id);
            if (removed) {
                return Result.ok("删除用户成功");
            } else {
                return Result.fail("删除用户失败（用户不存在或删除异常）");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("删除用户异常：" + e.getMessage());
        }
    }

    /**
     * 批量删除用户
     */
    @DeleteMapping("/batchRemove")
    public Result<String> batchRemove(@RequestBody List<Long> ids) {
        try {
            if (ids == null || ids.isEmpty()) {
                return Result.fail("请选择要删除的用户");
            }
            List<Long> validIds = ids.stream()
                    .filter(id -> id != null && id > 0)
                    .distinct()
                    .collect(Collectors.toList());
            if (validIds.isEmpty()) {
                return Result.fail("无有效用户ID");
            }
            userService.batchRemoveUserAndRole(validIds);
            boolean removed = userService.removeByIds(validIds);
            if (removed) {
                return Result.ok("批量删除" + validIds.size() + "个用户成功");
            } else {
                return Result.fail("批量删除用户失败（部分用户不存在或删除异常）");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("批量删除用户异常：" + e.getMessage());
        }
    }

    @GetMapping("/toAssign/{adminId}")
    public Result<Map<String, List<SysUser>>> getRolesByAdminId(@PathVariable Long adminId) {
        try {
            // 1. 非空校验
            if (adminId == null || adminId <= 0) {
                return Result.fail("用户ID不能为空且必须为正数");
            }
            List<SysUser> userRoles = sysUserService.getRolesByAdminId(adminId);
            List<String> allUniqueRoleNames = sysUserService.getAllUniqueRoles();
            List<SysUser> allRolesList = allUniqueRoleNames.stream()
                    .map(roleName -> {
                        SysUser sysUser = new SysUser();
                        sysUser.setId((long) roleName.trim().hashCode());
                        sysUser.setRoleName(roleName); // 职位名称
                        return sysUser;
                    })
                    .collect(Collectors.toList());
            Map<String, List<SysUser>> resultMap = new HashMap<>();
            resultMap.put("allRolesList", allRolesList); // 系统所有职位
            resultMap.put("assinsRoles", userRoles);     // 当前用户职位

            return Result.ok(resultMap, "查询用户职位数据成功");
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("查询用户职位数据异常：" + e.getMessage());
        }
    }

    @PostMapping("/doAssignRole")
    public Result<Boolean> doAssignRole(@RequestBody AssignRoleVo assignRoleVo) {
        try {
            if (assignRoleVo.getUserId() == null || assignRoleVo.getUserId() <= 0) {
                return Result.fail("用户ID不能为空且必须为正数");
            }
            // 调用Service层的分配角色方法
            boolean success = userService.doAssignRole(assignRoleVo);
            if (success) {
                return Result.ok(true, "角色分配成功");
            } else {
                return Result.fail("角色分配失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Result.fail("角色分配异常：" + e.getMessage());
        }
    }
}