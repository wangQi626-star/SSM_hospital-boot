package org.example.hospitalboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.MedicalRecord;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface MedicalRecordMapper extends BaseMapper<MedicalRecord> {}