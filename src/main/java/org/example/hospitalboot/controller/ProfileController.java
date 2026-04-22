package org.example.hospitalboot.controller;

import org.example.hospitalboot.entity.User;
import org.example.hospitalboot.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class ProfileController {

    @Autowired
    private UserMapper userMapper;

    /**
     * 跳转到个人中心页面
     */
    @GetMapping("/profile")
    public String toProfile(HttpSession session) {
        if (session.getAttribute("LOGIN_USER") == null) {
            return "redirect:/";
        }
        return "profile"; // 对应 profile.jsp
    }

    /**
     * 修改基本信息 (比如真实姓名)
     */
    @PostMapping("/profile/updateInfo")
    public String updateInfo(User user, HttpSession session) {
        // 更新数据库
        userMapper.updateById(user);

        // 重要：更新 Session 里的用户信息，否则页面右上角显示的还是旧名字
        User freshUser = userMapper.selectById(user.getId());
        session.setAttribute("LOGIN_USER", freshUser);

        return "redirect:/profile";
    }

    /**
     * 修改密码
     */
    @PostMapping("/profile/updatePwd")
    public String updatePwd(@RequestParam String oldPwd,
                            @RequestParam String newPwd,
                            HttpSession session,
                            Model model) {
        User currentUser = (User) session.getAttribute("LOGIN_USER");

        // 1. 去数据库查出当前用户（获取最新密码）
        User dbUser = userMapper.selectById(currentUser.getId());

        // 2. 校验旧密码
        if (!dbUser.getPassword().equals(oldPwd)) {
            model.addAttribute("msg", "❌ 修改失败：旧密码输入错误！");
            return "profile";
        }

        // 3. 更新新密码
        dbUser.setPassword(newPwd);
        userMapper.updateById(dbUser);

        // 4. 修改成功后，强制注销，让用户重新登录
        session.invalidate();
        return "redirect:/?msg=pwd_changed"; // 回到登录页
    }
}