package com.example.vuetsspringboot.Service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.User;
import com.example.vuetsspringboot.vo.AssignRoleVo;

import java.util.List;

public interface UserService extends IService<User> {
    User getByUsername(String username);
    boolean doAssignRole(AssignRoleVo assignRoleVo);
    // 单个删除用户+关联角色
    void removeUserAndRole(Long userId);
    // 批量删除用户+关联角色
    void batchRemoveUserAndRole(List<Long> userIds);
}
