package org.example.hospitalboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.math.BigDecimal;
import java.util.Date;

@Data
@TableName("registration")
public class Registration {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long patientId;
    private Long doctorId;
    private Long deptId;
    private BigDecimal regFee;
    private Integer status; // 0-待就诊
    private Date createTime;
    private BigDecimal medicineFee;

    // 下面这两个字段数据库里没有，但为了方便页面显示（比如显示医生名字而不是ID），我们加进来
    // @TableField(exist = false) 告诉 MyBatis-Plus 这不是数据库字段
    @com.baomidou.mybatisplus.annotation.TableField(exist = false)
    private String doctorName;

    @com.baomidou.mybatisplus.annotation.TableField(exist = false)
    private String deptName;

    @com.baomidou.mybatisplus.annotation.TableField(exist = false)
    private String patientName;
}