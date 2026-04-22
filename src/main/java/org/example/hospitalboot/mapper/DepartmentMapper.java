package org.example.hospitalboot.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.Department;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface DepartmentMapper extends BaseMapper<Department> {}