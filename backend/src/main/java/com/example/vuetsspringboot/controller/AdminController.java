package com.example.vuetsspringboot.controller;

import com.example.vuetsspringboot.Service.AttrService;
import com.example.vuetsspringboot.Service.UserService;
import com.example.vuetsspringboot.common.Result;
import com.example.vuetsspringboot.entity.User;
import com.example.vuetsspringboot.utils.JwtUtil;
import com.example.vuetsspringboot.utils.MD5Util; // 新增：导入MD5加密工具类
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/admin/acl/index")
public class AdminController {

    @Autowired
    private AttrService attrService;

    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public Result<String> login(@RequestBody User user) {
        String username = user.getUsername();
        String password = user.getPassword();

        User dbUser = userService.getByUsername(username);
        if (dbUser == null) {
            return Result.fail("用户名不存在");
        }
        String encryptPwd = MD5Util.encrypt(password);
        if (!encryptPwd.equals(dbUser.getPassword())) {
            return Result.fail("密码错误");
        }

        String token = JwtUtil.generateToken(dbUser.getUsername());
        return Result.success(token);
    }

    @GetMapping("/info")
    public Result<User> getUserInfo(@RequestHeader("token") String token) {
        if (!JwtUtil.validateToken(token)) {
            return Result.fail("Token已过期或无效");
        }
        String username = JwtUtil.getUsernameFromToken(token);
        User user = new User();
        user.setUsername(username);
        return Result.success(user);
    }

    @PostMapping("/logout")
    public Result<Void> logout() {
        return Result.success(null, "退出成功");
    }
}