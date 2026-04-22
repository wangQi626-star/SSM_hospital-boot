package org.example.hospitalboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import org.example.hospitalboot.entity.Department;
import org.example.hospitalboot.entity.Patient;
import org.example.hospitalboot.entity.Registration;
import org.example.hospitalboot.entity.User;
import org.example.hospitalboot.mapper.DepartmentMapper;
import org.example.hospitalboot.mapper.PatientMapper;
import org.example.hospitalboot.mapper.RegistrationMapper;
import org.example.hospitalboot.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

@Controller
@RequestMapping("/registration")
public class RegistrationController {

    @Autowired
    private DepartmentMapper departmentMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private PatientMapper patientMapper;
    @Autowired
    private RegistrationMapper registrationMapper;

    /**
     * 1. 跳转到挂号填写页面
     * 需要准备：科室列表、医生列表
     */
    @GetMapping("/toRegister")
    public String toRegister(Model model) {
        // 查询所有科室
        List<Department> depts = departmentMapper.selectList(null);

        // 查询所有医生 (role = 2)
        QueryWrapper<User> wrapper = new QueryWrapper<>();
        wrapper.eq("role", 2);
        List<User> doctors = userMapper.selectList(wrapper);

        model.addAttribute("depts", depts);
        model.addAttribute("doctors", doctors);

        return "reception/register"; // 对应 jsp 路径
    }

    /**
     * 2. 处理挂号提交
     */
    @PostMapping("/add")
    public String addRegistration(Patient patient, Long doctorId, Long deptId, Model model) {
        // A. 先保存患者信息
        // 实际业务中应该先根据身份证查是否存在，这里为了毕设简单，直接新增
        patientMapper.insert(patient);

        // B. 再保存挂号单
        Registration reg = new Registration();
        reg.setPatientId(patient.getId()); // 刚才插入患者后自动生成的主键
        reg.setDoctorId(doctorId);
        reg.setDeptId(deptId);
        reg.setRegFee(new BigDecimal("10.00")); // 固定挂号费 10元
        reg.setStatus(0); // 0-待就诊
        reg.setCreateTime(new Date());

        registrationMapper.insert(reg);

        // 挂号成功，跳转回主页并提示
        model.addAttribute("msg", "挂号成功！请提示患者前往诊室就诊。");
        return "redirect:/main";
    }
}