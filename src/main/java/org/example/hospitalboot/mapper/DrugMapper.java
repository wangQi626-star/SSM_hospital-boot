package org.example.hospitalboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.Drug;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface DrugMapper extends BaseMapper<Drug> {
    // MyBatis-Plus 会自动帮你写好增删改查 SQL
}