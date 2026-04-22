package org.example.hospitalboot.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import org.example.hospitalboot.entity.Notice;
import org.example.hospitalboot.entity.User;
import org.example.hospitalboot.mapper.NoticeMapper; // 新增
import org.example.hospitalboot.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    // 【新加】注入 NoticeMapper 用来查公告
    @Autowired
    private NoticeMapper noticeMapper;

    /**
     * 访问 http://localhost:8080/ 时，自动跳转到登录页
     */
    @GetMapping("/")
    public String index() {
        return "login";
    }

    /**
     * 处理登录提交请求
     */
    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpSession session,
                          Model model) {
        User user = userService.login(username, password);

        if (user != null) {
            session.setAttribute("LOGIN_USER", user);
            return "redirect:/main";
        } else {
            model.addAttribute("msg", "账号或密码错误！");
            return "login";
        }
    }

    /**
     * 登录成功后的主页
     */
    @GetMapping("/main")
    public String mainPage(HttpSession session, Model model) {
        Object user = session.getAttribute("LOGIN_USER");
        if (user == null) {
            return "redirect:/";
        }

        // ============ 【新加功能】查询最新的一条公告 ============
        QueryWrapper<Notice> wrapper = new QueryWrapper<>();
        wrapper.orderByDesc("create_time"); // 按时间倒序
        wrapper.last("limit 1"); // 只取最新的一条
        Notice notice = noticeMapper.selectOne(wrapper);

        if (notice != null) {
            model.addAttribute("sysNotice", notice);
        }
        // ====================================================

        return "index";
    }

    /**
     * 退出登录
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}