package org.example.hospitalboot.entity; // 修改了包名

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("sys_user")
public class User {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String username;
    private String password;
    private String realName;
    private Integer role; // 1-管理员, 2-医生, 3-前台, 4-药房
    private Long deptId;
    private String jobTitle;
}