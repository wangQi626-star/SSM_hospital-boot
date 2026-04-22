package org.example.hospitalboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@Data
@TableName("medical_record")
public class MedicalRecord {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long regId; // 关联挂号单
    private String symptoms; // 症状
    private String diagnosis; // 诊断
    private String doctorAdvice; // 医嘱
}