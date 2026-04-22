package org.example.hospitalboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.math.BigDecimal;

@Data
@TableName("drug")
public class Drug {
    @TableId(type = IdType.AUTO)
    private Long id;

    // 对应数据库字段 drug_name
    private String drugName;

    // 对应数据库字段 price
    private BigDecimal price;

    // 对应数据库字段 stock
    private Integer stock;

    // 对应数据库字段 unit
    private String unit;
}