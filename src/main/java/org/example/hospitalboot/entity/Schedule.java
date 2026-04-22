package org.example.hospitalboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.util.Date; // 注意引用 java.util.Date 这里的日期类型

@Data
@TableName("doctor_schedule")
public class Schedule {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long doctorId;
    private Date workDate; // 对应数据库 date 类型
    private String shiftType; // 全天、上午、下午

    @TableField(exist = false)
    private String doctorName; //用于页面显示医生名字
}