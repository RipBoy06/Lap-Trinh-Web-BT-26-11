package vn.iotstar.controller;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.User;
import vn.iotstar.service.UserService;

import java.util.Optional;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @GetMapping({"/", "/home"})
    public String home(@RequestParam(value = "auth", required = false) String auth, Model model) {
        if ("forbidden".equals(auth)) {
            model.addAttribute("messageError", "Bạn không có quyền truy cập khu vực Quản trị (chỉ dành cho Admin)!");
        }
        return "web/home";
    }

    @GetMapping("/login")
    public String showLoginForm(
            @RequestParam(value = "auth", required = false) String auth,
            HttpServletRequest request,
            HttpSession session,
            Model model) {

        User account = (User) session.getAttribute("account");
        if (account != null) {
            return (account.getRoleid() != null && account.getRoleid() == 1)
                    ? "redirect:/admin"
                    : "redirect:/home";
        }

        if ("required".equals(auth)) {
            model.addAttribute("messageError", "Vui lòng đăng nhập bằng tài khoản Admin để truy cập!");
        }

        // Đọc cookie Remember Me nếu có
        if (request.getCookies() != null) {
            for (Cookie cookie : request.getCookies()) {
                if ("remember_username".equals(cookie.getName())) {
                    model.addAttribute("rememberedUser", cookie.getValue());
                    break;
                }
            }
        }

        return "auth/login";
    }

    @PostMapping("/login")
    public String handleLogin(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam(value = "remember", required = false) String remember,
            HttpSession session,
            HttpServletResponse response,
            Model model) {

        if (username == null || username.trim().isEmpty() || password == null || password.isEmpty()) {
            model.addAttribute("messageError", "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu!");
            model.addAttribute("rememberedUser", username);
            return "auth/login";
        }

        Optional<User> optUser = userService.authenticate(username.trim(), password);
        if (optUser.isEmpty()) {
            model.addAttribute("messageError", "Tên đăng nhập/Email hoặc mật khẩu không chính xác!");
            model.addAttribute("rememberedUser", username);
            return "auth/login";
        }

        User user = optUser.get();
        if (user.getStatus() == null || user.getStatus() != 1) {
            model.addAttribute("messageError", "Tài khoản của bạn đã bị khóa hoặc chưa được kích hoạt!");
            model.addAttribute("rememberedUser", username);
            return "auth/login";
        }

        // Lưu thông tin người dùng vào Session
        session.setAttribute("account", user);

        // Xử lý cookie Remember Me
        Cookie cookie = new Cookie("remember_username", "on".equals(remember) ? user.getUserName() : "");
        cookie.setPath("/");
        cookie.setMaxAge("on".equals(remember) ? 7 * 24 * 60 * 60 : 0);
        response.addCookie(cookie);

        // Điều hướng theo quyền (roleid == 1: Admin)
        if (user.getRoleid() != null && user.getRoleid() == 1) {
            return "redirect:/admin";
        }
        return "redirect:/home";
    }

    @GetMapping("/register")
    public String showRegisterForm(HttpSession session) {
        if (session.getAttribute("account") != null) {
            return "redirect:/home";
        }
        return "auth/register";
    }

    @PostMapping("/register")
    public String handleRegister(
            @RequestParam("userName") String userName,
            @RequestParam("fullName") String fullName,
            @RequestParam("email") String email,
            @RequestParam(value = "phone", required = false) String phone,
            @RequestParam("passWord") String passWord,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model,
            RedirectAttributes redirectAttributes) {

        String uName = userName != null ? userName.trim() : "";
        String fName = fullName != null ? fullName.trim() : "";
        String mail = email != null ? email.trim() : "";
        String phoneVal = phone != null ? phone.trim() : "";

        String error = null;
        if (uName.isEmpty() || fName.isEmpty() || mail.isEmpty() || passWord == null || passWord.isEmpty()) {
            error = "Vui lòng điền đầy đủ các thông tin bắt buộc!";
        } else if (passWord.length() < 6) {
            error = "Mật khẩu phải có ít nhất 6 ký tự!";
        } else if (!passWord.equals(confirmPassword)) {
            error = "Mật khẩu xác nhận không khớp!";
        } else if (userService.existsByUserName(uName)) {
            error = "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!";
        } else if (userService.existsByEmail(mail)) {
            error = "Email đã được sử dụng cho tài khoản khác!";
        }

        if (error != null) {
            model.addAttribute("messageError", error);
            model.addAttribute("userName", uName);
            model.addAttribute("fullName", fName);
            model.addAttribute("email", mail);
            model.addAttribute("phone", phoneVal);
            return "auth/register";
        }

        User newUser = new User();
        newUser.setUserName(uName);
        newUser.setFullName(fName);
        newUser.setEmail(mail);
        newUser.setPhone(phoneVal);
        newUser.setPassWord(passWord);
        newUser.setRoleid(3); // Mặc định User thường
        newUser.setStatus(1); // Kích hoạt ngay

        userService.register(newUser);

        redirectAttributes.addFlashAttribute("messageSuccess", "Đăng ký tài khoản thành công! Vui lòng đăng nhập.");
        return "redirect:/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session, RedirectAttributes redirectAttributes) {
        if (session != null) {
            session.invalidate();
        }
        redirectAttributes.addFlashAttribute("messageSuccess", "Bạn đã đăng xuất khỏi hệ thống.");
        return "redirect:/login";
    }
}
