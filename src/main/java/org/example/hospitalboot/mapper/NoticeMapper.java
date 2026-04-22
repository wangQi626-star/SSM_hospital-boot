package org.example.hospitalboot.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.example.hospitalboot.entity.Notice;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface NoticeMapper extends BaseMapper<Notice> {}