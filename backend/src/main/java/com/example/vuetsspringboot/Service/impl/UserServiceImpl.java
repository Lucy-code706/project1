package com.example.vuetsspringboot.Service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.vuetsspringboot.Service.UserService;
import com.example.vuetsspringboot.entity.SysRole;
import com.example.vuetsspringboot.entity.SysUserRole;
import com.example.vuetsspringboot.entity.User;
import com.example.vuetsspringboot.mapper.SysRoleMapper;
import com.example.vuetsspringboot.mapper.SysUserRoleMapper;
import com.example.vuetsspringboot.mapper.UserMapper;
import com.example.vuetsspringboot.vo.AssignRoleVo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.util.Collections;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private SysUserRoleMapper sysUserRoleMapper;
    @Autowired
    private SysRoleMapper sysRoleMapper;

    @Override
    public User getByUsername(String username) {
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("username", username);
        return this.baseMapper.selectOne(queryWrapper);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean doAssignRole(AssignRoleVo assignRoleVo) {
        if (assignRoleVo == null || assignRoleVo.getUserId() == null || assignRoleVo.getUserId() <= 0) {
            throw new IllegalArgumentException("用户ID必须是有效正整数");
        }
        Long userId = assignRoleVo.getUserId();
        List<Long> roleIds = assignRoleVo.getRoleIdList();
        if (CollectionUtils.isEmpty(roleIds)) {
            roleIds = Collections.emptyList();
        } else {
            roleIds = roleIds.stream()
                    .filter(id -> id != null && id > 0)
                    .distinct()
                    .collect(Collectors.toList());
        }

        try {
            // 3. 删除该用户旧的角色绑定
            QueryWrapper<SysUserRole> wrapper = new QueryWrapper<>();
            wrapper.eq("user_id", userId);
            sysUserRoleMapper.delete(wrapper);
            String roleNameStr = "";
            if (!CollectionUtils.isEmpty(roleIds)) {
                QueryWrapper<SysRole> existRoleWrapper = new QueryWrapper<>();
                existRoleWrapper.in("id", roleIds);
                List<Long> validRoleIds = sysRoleMapper.selectList(existRoleWrapper)
                        .stream()
                        .map(SysRole::getId)
                        .collect(Collectors.toList());
                if (CollectionUtils.isEmpty(validRoleIds)) {
                    throw new IllegalArgumentException("所选角色ID不存在，请检查角色列表");
                }
                List<SysUserRole> userRoleList = validRoleIds.stream()
                        .map(roleId -> {
                            SysUserRole userRole = new SysUserRole();
                            userRole.setUserId(userId);
                            userRole.setRoleId(roleId);
                            return userRole;
                        })
                        .collect(Collectors.toList());
                for (SysUserRole userRole : userRoleList) {
                    sysUserRoleMapper.insert(userRole);
                }
                QueryWrapper<SysRole> roleWrapper = new QueryWrapper<>();
                roleWrapper.in("id", validRoleIds);
                List<SysRole> roleList = sysRoleMapper.selectList(roleWrapper);

                roleNameStr = roleList.stream()
                        .map(SysRole::getRoleName)
                        .filter(Objects::nonNull)
                        .filter(name -> !name.trim().isEmpty())
                        .collect(Collectors.joining(","));
            }
            User user = new User();
            user.setId(userId);
            user.setRoleName(roleNameStr);
            userMapper.updateById(user);

            return true;
        } catch (IllegalArgumentException e) {
            throw new RuntimeException("参数错误：" + e.getMessage(), e);
        } catch (Exception e) {
            throw new RuntimeException("分配角色失败：数据库操作异常", e);
        }
    }
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void removeUserAndRole(Long userId) {
        QueryWrapper<SysUserRole> wrapper = new QueryWrapper<>();
        wrapper.eq("user_id", userId);
        sysUserRoleMapper.delete(wrapper);
    }
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void batchRemoveUserAndRole(List<Long> userIds) {
        if (CollectionUtils.isEmpty(userIds)) {
            return;
        }
        QueryWrapper<SysUserRole> wrapper = new QueryWrapper<>();
        wrapper.in("user_id", userIds);
        sysUserRoleMapper.delete(wrapper);
    }
}