package org.example.hospitalboot.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.Patient;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface PatientMapper extends BaseMapper<Patient> {}