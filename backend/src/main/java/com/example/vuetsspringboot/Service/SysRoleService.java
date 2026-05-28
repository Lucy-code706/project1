package com.example.vuetsspringboot.Service; // 修正包名：Service → service（小写）

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.vuetsspringboot.entity.SysRole;

import java.util.List;

/**
 * 角色管理业务层接口
 */
public interface SysRoleService extends IService<SysRole> {
    List<String> getRoleNamesByIds(String roleIdsStr);
    boolean isRoleNameExists(String roleName, Long excludeId);
    boolean batchRemoveRole(List<Long> roleIds);
}