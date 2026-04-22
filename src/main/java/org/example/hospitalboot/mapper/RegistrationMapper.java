package org.example.hospitalboot.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.Registration;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RegistrationMapper extends BaseMapper<Registration> {}