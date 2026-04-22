package org.example.hospitalboot.mapper; // 修改了包名

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.User; // 导入正确的类
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper extends BaseMapper<User> {
    // MyBatis-Plus 自动实现增删改查
}