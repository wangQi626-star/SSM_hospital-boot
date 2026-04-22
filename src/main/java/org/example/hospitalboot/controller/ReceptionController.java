package org.example.hospitalboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import org.example.hospitalboot.entity.Patient;
import org.example.hospitalboot.entity.Registration;
import org.example.hospitalboot.entity.Schedule;
import org.example.hospitalboot.entity.User;
import org.example.hospitalboot.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/reception")
public class ReceptionController {

    @Autowired private PatientMapper patientMapper;
    @Autowired private RegistrationMapper registrationMapper;
    @Autowired private ScheduleMapper scheduleMapper;
    @Autowired private UserMapper userMapper;
    @Autowired private MedicalRecordMapper medicalRecordMapper;

    // ================= 功能1：患者档案管理 =================
    @GetMapping("/patients")
    public String patientList(Model model) {
        List<Patient> list = patientMapper.selectList(null);
        model.addAttribute("list", list);
        return "reception/patient_list";
    }

    @PostMapping("/patient/update")
    public String updatePatient(Patient patient) {
        patientMapper.updateById(patient);
        return "redirect:/reception/patients";
    }

    // ================= 功能2 & 3：挂号记录查询 + 退号 =================
    @GetMapping("/history")
    public String historyList(Model model) {
        // 查询所有挂号单，按时间倒序
        QueryWrapper<Registration> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("create_time");
        List<Registration> list = registrationMapper.selectList(wrapper);

        // 填充患者名和医生名，方便显示
        for (Registration reg : list) {
            Patient p = patientMapper.selectById(reg.getPatientId());
            if (p != null) reg.setPatientName(p.getName());

            User doc = userMapper.selectById(reg.getDoctorId());
            if (doc != null) reg.setDoctorName(doc.getRealName());
        }

        model.addAttribute("list", list);
        return "reception/history";
    }

    /**
     * 退号功能：将状态改为 -1 (已取消)
     */
    @GetMapping("/withdraw")
    public String withdraw(Long id) {
        Registration reg = registrationMapper.selectById(id);
        if (reg != null && reg.getStatus() == 0) { // 只有“待就诊”状态才能退
            reg.setStatus(-1); // -1 代表已退号
            registrationMapper.updateById(reg);
        }
        return "redirect:/reception/history";
    }

    // ================= 功能4：医生值班表查询 =================
    @GetMapping("/schedules")
    public String scheduleView(Model model) {
        QueryWrapper<Schedule> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("work_date");
        List<Schedule> list = scheduleMapper.selectList(wrapper);

        for (Schedule s : list) {
            User u = userMapper.selectById(s.getDoctorId());
            if (u != null) s.setDoctorName(u.getRealName());
        }
        model.addAttribute("list", list);
        return "reception/schedule_view";
    }


    // 【新增】前台查看患者历史病历
    @GetMapping("/patientHistory")
    public String patientHistory(String idCard, Model model) {
        Patient patient = patientMapper.selectOne(new QueryWrapper<Patient>().eq("id_card", idCard));
        List<org.example.hospitalboot.entity.MedicalRecord> historyList = new java.util.ArrayList<>();

        if (patient != null) {
            List<Registration> regs = registrationMapper.selectList(new QueryWrapper<Registration>().eq("patient_id", patient.getId()));
            for (Registration reg : regs) {
                org.example.hospitalboot.entity.MedicalRecord record = medicalRecordMapper.selectOne(new QueryWrapper<org.example.hospitalboot.entity.MedicalRecord>().eq("reg_id", reg.getId()));
                if (record != null) {
                    historyList.add(record);
                }
            }
        }
        model.addAttribute("patient", patient);
        model.addAttribute("historyList", historyList);
        return "reception/patient_history"; // 指向新的前端页面
    }
}