package org.example.hospitalboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import org.example.hospitalboot.entity.*;
import org.example.hospitalboot.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.format.annotation.DateTimeFormat; // 导入日期格式化

import javax.servlet.http.HttpSession;
import java.util.Date;
import java.util.List;
import java.math.BigDecimal;
@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired private UserMapper userMapper;
    @Autowired private PatientMapper patientMapper;
    @Autowired private RegistrationMapper registrationMapper;
    @Autowired private DepartmentMapper departmentMapper;
    // 新注入的 Mapper
    @Autowired private NoticeMapper noticeMapper;
    @Autowired private ScheduleMapper scheduleMapper;

    // ================== 1. 数据大屏 ==================
// 记得在顶部导入：import java.math.BigDecimal;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("LOGIN_USER");
        if (user == null || user.getRole() != 1) return "redirect:/";

        model.addAttribute("doctorCount", userMapper.selectCount(new QueryWrapper<User>().eq("role", 2)));
        model.addAttribute("patientCount", patientMapper.selectCount(null));
        model.addAttribute("regCount", registrationMapper.selectCount(null));

        // 【修改】计算总营收 = 挂号费总和 + 药品费总和 (仅计算已完成 status=2 的)
        QueryWrapper<Registration> incomeWrapper = new QueryWrapper<>();
        incomeWrapper.eq("status", 2);
        List<Registration> completedRegs = registrationMapper.selectList(incomeWrapper);
        BigDecimal totalIncome = BigDecimal.ZERO;

        for (Registration r : completedRegs) {
            if (r.getRegFee() != null) {
                totalIncome = totalIncome.add(r.getRegFee()); // 累加挂号费
            }
            if (r.getMedicineFee() != null) {
                totalIncome = totalIncome.add(r.getMedicineFee()); // 累加药品费
            }
        }
        model.addAttribute("income", totalIncome);

        model.addAttribute("cntInternal", getRegCountByDept(1L));
        model.addAttribute("cntSurgery", getRegCountByDept(2L));
        model.addAttribute("cntPediatrics", getRegCountByDept(3L));
        model.addAttribute("cntEye", getRegCountByDept(4L));
        model.addAttribute("cntTooth", getRegCountByDept(5L));

        return "admin/dashboard";
    }

    private Long getRegCountByDept(Long deptId) {
        QueryWrapper<Registration> wrapper = new QueryWrapper<>();
        wrapper.eq("dept_id", deptId);
        return registrationMapper.selectCount(wrapper);
    }

    // ================== 2. 用户管理 ==================
    @GetMapping("/users")
    public String userList(Model model) {
        List<User> users = userMapper.selectList(null);
        List<Department> depts = departmentMapper.selectList(null);
        model.addAttribute("users", users);
        model.addAttribute("depts", depts);
        return "admin/user_list";
    }

    @PostMapping("/user/add")
    public String addUser(User user) {
        if (user.getPassword() == null || user.getPassword().isEmpty()) user.setPassword("123456");
        userMapper.insert(user);
        return "redirect:/admin/users";
    }

    @GetMapping("/user/delete")
    public String deleteUser(Long id) {
        if (id != 1) userMapper.deleteById(id);
        return "redirect:/admin/users";
    }

    // ================== 3. 科室管理 ==================
    @GetMapping("/depts")
    public String deptList(Model model) {
        model.addAttribute("list", departmentMapper.selectList(null));
        return "admin/dept_list";
    }

    @PostMapping("/dept/add")
    public String addDept(Department dept) {
        departmentMapper.insert(dept);
        return "redirect:/admin/depts";
    }

    @GetMapping("/dept/delete")
    public String deleteDept(Long id) {
        departmentMapper.deleteById(id);
        return "redirect:/admin/depts";
    }

    // ================== 【新功能】4. 公告管理 ==================
    @GetMapping("/notices")
    public String noticeList(Model model) {
        QueryWrapper<Notice> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("create_time"); // 最新发布的在前面
        model.addAttribute("list", noticeMapper.selectList(wrapper));
        return "admin/notice_list";
    }

    @PostMapping("/notice/add")
    public String addNotice(Notice notice) {
        notice.setCreateTime(new Date());
        noticeMapper.insert(notice);
        return "redirect:/admin/notices";
    }

    @GetMapping("/notice/delete")
    public String deleteNotice(Long id) {
        noticeMapper.deleteById(id);
        return "redirect:/admin/notices";
    }

    // ================== 【新功能】5. 排班管理 ==================
    @GetMapping("/schedules")
    public String scheduleList(Model model) {
        QueryWrapper<Schedule> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("work_date");
        List<Schedule> list = scheduleMapper.selectList(wrapper);

        // 填充医生名字
        for (Schedule s : list) {
            User u = userMapper.selectById(s.getDoctorId());
            if (u != null) s.setDoctorName(u.getRealName());
        }

        // 查所有医生供下拉框选择
        model.addAttribute("doctors", userMapper.selectList(new QueryWrapper<User>().eq("role", 2)));
        model.addAttribute("list", list);
        return "admin/schedule_list";
    }

    @PostMapping("/schedule/add")
    // 注意：这里用 @DateTimeFormat 解决前端传日期的格式问题
    public String addSchedule(Schedule schedule, @DateTimeFormat(pattern = "yyyy-MM-dd") Date workDateParam) {
        if (workDateParam != null) schedule.setWorkDate(workDateParam);
        scheduleMapper.insert(schedule);
        return "redirect:/admin/schedules";
    }

    @GetMapping("/schedule/delete")
    public String deleteSchedule(Long id) {
        scheduleMapper.deleteById(id);
        return "redirect:/admin/schedules";
    }
}