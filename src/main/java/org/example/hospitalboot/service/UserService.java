package org.example.hospitalboot.service; // 修改了包名

import com.baomidou.mybatisplus.extension.service.IService;
import org.example.hospitalboot.entity.User; // 导入正确的类

public interface UserService extends IService<User> {
    // 定义登录方法
    User login(String username, String password);
}