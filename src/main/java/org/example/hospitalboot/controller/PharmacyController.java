package org.example.hospitalboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import org.example.hospitalboot.entity.*;
import org.example.hospitalboot.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import java.math.BigDecimal;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/pharmacy")
public class PharmacyController {

    @Autowired private RegistrationMapper registrationMapper;
    @Autowired private PatientMapper patientMapper;
    @Autowired private MedicalRecordMapper medicalRecordMapper;
    @Autowired private DrugMapper drugMapper;

    // ================= 原有功能 1：待取药列表 =================
    @GetMapping("/list")
    public String pharmacyList(HttpSession session, Model model) {
        User user = (User) session.getAttribute("LOGIN_USER");
        if (user == null || user.getRole() != 4) return "redirect:/";

        QueryWrapper<Registration> wrapper = new QueryWrapper<>();
        wrapper.eq("status", 1); // 待取药
        wrapper.orderByAsc("create_time");

        List<Registration> list = registrationMapper.selectList(wrapper);
        for (Registration reg : list) {
            Patient p = patientMapper.selectById(reg.getPatientId());
            if (p != null) reg.setPatientName(p.getName());
        }
        model.addAttribute("list", list);
        return "pharmacy/list";
    }

    // ================= 原有功能 2：发药详情 =================
    @GetMapping("/check/{regId}")
    public String toCheck(@PathVariable Long regId, Model model) {
        Registration reg = registrationMapper.selectById(regId);
        Patient patient = patientMapper.selectById(reg.getPatientId());
        QueryWrapper<MedicalRecord> wrapper = new QueryWrapper<>();
        wrapper.eq("reg_id", regId);
        MedicalRecord record = medicalRecordMapper.selectOne(wrapper);
        
        // Fetch all drugs for selection
        List<Drug> allDrugs = drugMapper.selectList(null);

        model.addAttribute("reg", reg);
        model.addAttribute("patient", patient);
        model.addAttribute("record", record);
        model.addAttribute("allDrugs", allDrugs);
        return "pharmacy/dispense";
    }

    @PostMapping("/finish")
    public String finishDispense(Long regId, Long[] drugIds, Integer[] quantities) {
        Registration reg = registrationMapper.selectById(regId);
        BigDecimal totalMedicineFee = BigDecimal.ZERO; // 【新增】用于累加总药品费

        // 扣减库存并计算总价
        if (drugIds != null && quantities != null) {
            for (int i = 0; i < drugIds.length; i++) {
                Long drugId = drugIds[i];
                Integer qty = quantities[i];
                if (drugId != null && qty != null && qty > 0) {
                    Drug drug = drugMapper.selectById(drugId);
                    if (drug != null && drug.getStock() >= qty) {
                        drug.setStock(drug.getStock() - qty);
                        drugMapper.updateById(drug);

                        // 【新增】计算该药品的总价并累加
                        BigDecimal itemTotal = drug.getPrice().multiply(new BigDecimal(qty));
                        totalMedicineFee = totalMedicineFee.add(itemTotal);
                    }
                }
            }
        }

        if (reg != null) {
            reg.setMedicineFee(totalMedicineFee); // 【新增】保存药品费到数据库
            reg.setStatus(2); // 变更为已完成
            registrationMapper.updateById(reg);
        }
        return "redirect:/pharmacy/list";
    }

    // ================= 原有功能 3：药品管理 =================
    @GetMapping("/drugs")
    public String drugList(Model model) {
        List<Drug> drugs = drugMapper.selectList(null);
        model.addAttribute("drugs", drugs);
        return "pharmacy/drug_manage";
    }

    @PostMapping("/drug/add")
    public String addDrug(Drug drug) {
        drugMapper.insert(drug);
        return "redirect:/pharmacy/drugs";
    }

    // ================= 【新功能 1】智能库存预警 =================
    @GetMapping("/lowStock")
    public String lowStock(Model model) {
        // 查询库存小于 50 的药品
        QueryWrapper<Drug> wrapper = new QueryWrapper<>();
        wrapper.le("stock", 50); // le means less or equal
        wrapper.orderByAsc("stock"); // 库存越少越靠前

        List<Drug> list = drugMapper.selectList(wrapper);
        model.addAttribute("list", list);
        return "pharmacy/low_stock";
    }

    // ================= 【新功能 2】发药历史记录 =================
    @GetMapping("/history")
    public String history(Model model) {
        // 查询 status = 2 (已发药/已完成)
        QueryWrapper<Registration> wrapper = new QueryWrapper<>();
        wrapper.eq("status", 2);
        wrapper.orderByDesc("create_time"); // 最新的在前面

        List<Registration> list = registrationMapper.selectList(wrapper);
        for (Registration reg : list) {
            Patient p = patientMapper.selectById(reg.getPatientId());
            if (p != null) reg.setPatientName(p.getName());
        }
        model.addAttribute("list", list);
        return "pharmacy/history";
    }

    // ================= 【新功能 3】快速补货 =================
    // 跳转到补货页面
    @GetMapping("/replenish")
    public String toReplenish(Model model) {
        // 展示所有药品供选择
        model.addAttribute("drugs", drugMapper.selectList(null));
        return "pharmacy/replenish";
    }

    // 执行补货动作
    @PostMapping("/drug/replenish")
    public String doReplenish(Long id, Integer count) {
        Drug drug = drugMapper.selectById(id);
        if (drug != null && count != null && count > 0) {
            drug.setStock(drug.getStock() + count); // 原库存 + 补货量
            drugMapper.updateById(drug);
        }
        return "redirect:/pharmacy/drugs"; // 回到库存管理页看结果
    }
}