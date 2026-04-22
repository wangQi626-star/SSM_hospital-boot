package org.example.hospitalboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import org.example.hospitalboot.entity.*;
import org.example.hospitalboot.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/doctor")
public class DoctorController {

    @Autowired private RegistrationMapper registrationMapper;
    @Autowired private PatientMapper patientMapper;
    @Autowired private MedicalRecordMapper medicalRecordMapper;
    // 新增注入
    @Autowired private DrugMapper drugMapper;
    @Autowired private ScheduleMapper scheduleMapper;

    // ================= 原有功能：待诊列表 =================
    @GetMapping("/patients")
    public String myPatients(HttpSession session, Model model) {
        User doctor = (User) session.getAttribute("LOGIN_USER");
        if (doctor == null || doctor.getRole() != 2) return "redirect:/";

        QueryWrapper<Registration> wrapper = new QueryWrapper<>();
        wrapper.eq("doctor_id", doctor.getId());
        wrapper.eq("status", 0); // 待就诊
        wrapper.orderByDesc("create_time");

        List<Registration> list = registrationMapper.selectList(wrapper);
        for (Registration reg : list) {
            Patient p = patientMapper.selectById(reg.getPatientId());
            if (p != null) reg.setPatientName(p.getName());
        }
        model.addAttribute("list", list);
        return "doctor/patient_list";
    }

    // ================= 原有功能：接诊页面 =================
    @GetMapping("/consult/{regId}")
    public String toConsult(@PathVariable Long regId, Model model) {
        Registration reg = registrationMapper.selectById(regId);
        Patient patient = patientMapper.selectById(reg.getPatientId());
        model.addAttribute("reg", reg);
        model.addAttribute("patient", patient);
        return "doctor/consult";
    }

    @PostMapping("/finish")
    public String finishConsult(MedicalRecord record) {
        medicalRecordMapper.insert(record);
        Registration reg = registrationMapper.selectById(record.getRegId());
        reg.setStatus(1); // 变更为待取药
        registrationMapper.updateById(reg);
        return "redirect:/doctor/patients";
    }

    // ================= 【新功能 1】药品库存查询 =================
    @GetMapping("/drugs")
    public String searchDrugs(String keyword, Model model) {
        QueryWrapper<Drug> wrapper = new QueryWrapper<>();
        if (keyword != null && !keyword.isEmpty()) {
            wrapper.like("drug_name", keyword);
        }
        List<Drug> list = drugMapper.selectList(wrapper);
        model.addAttribute("list", list);
        model.addAttribute("keyword", keyword);
        return "doctor/drug_search";
    }

    // ================= 【新功能 2】患者历史病历查询 =================
    @GetMapping("/history")
    public String searchHistory(String idCard, Model model) {
        List<MedicalRecord> historyList = new ArrayList<>();
        Patient patient = null;

        if (idCard != null && !idCard.isEmpty()) {
            // 1. 先找患者
            patient = patientMapper.selectOne(new QueryWrapper<Patient>().eq("id_card", idCard));
            if (patient != null) {
                // 2. 找该患者所有的挂号单
                List<Registration> regs = registrationMapper.selectList(new QueryWrapper<Registration>().eq("patient_id", patient.getId()));
                // 3. 找对应的病历
                for (Registration reg : regs) {
                    MedicalRecord record = medicalRecordMapper.selectOne(new QueryWrapper<MedicalRecord>().eq("reg_id", reg.getId()));
                    if (record != null) {
                        historyList.add(record);
                    }
                }
            } else {
                model.addAttribute("msg", "未找到该身份证号的患者信息");
            }
        }
        model.addAttribute("historyList", historyList);
        model.addAttribute("patient", patient);
        return "doctor/history_search";
    }

    // ================= 【新功能 3】我的排班表 =================
    @GetMapping("/schedule")
    public String mySchedule(HttpSession session, Model model) {
        User doctor = (User) session.getAttribute("LOGIN_USER");
        QueryWrapper<Schedule> wrapper = new QueryWrapper<>();
        wrapper.eq("doctor_id", doctor.getId());
        wrapper.orderByDesc("work_date");

        List<Schedule> list = scheduleMapper.selectList(wrapper);
        model.addAttribute("list", list);
        return "doctor/my_schedule";
    }

    // ================= 【新功能 4】个人工作统计 =================
    @GetMapping("/stats")
    public String myStats(HttpSession session, Model model) {
        User doctor = (User) session.getAttribute("LOGIN_USER");

        // 统计 1: 累计接诊人数 (查 registration 表里 doctor_id 是我的)
        Long totalCount = registrationMapper.selectCount(new QueryWrapper<Registration>().eq("doctor_id", doctor.getId()));

        // 统计 2: 已完成的单子 (status=2)
        QueryWrapper<Registration> w2 = new QueryWrapper<>();
        w2.eq("doctor_id", doctor.getId()).eq("status", 2);
        Long finishedCount = registrationMapper.selectCount(w2);

        model.addAttribute("totalCount", totalCount);
        model.addAttribute("finishedCount", finishedCount);
        model.addAttribute("waitingCount", totalCount - finishedCount); // 计算剩余待处理/待取药

        return "doctor/my_stats";
    }
}