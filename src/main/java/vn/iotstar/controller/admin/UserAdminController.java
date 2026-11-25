package vn.iotstar.controller.admin;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.User;
import vn.iotstar.service.UserService;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Date;
import java.util.Optional;

@Controller
@RequestMapping("/admin/users")
public class UserAdminController {

    @Autowired
    private UserService userService;

    @Value("${app.upload.dir:D:/upload/}")
    private String uploadDir;

    // 1. Danh sách User có TÌM KIẾM & PHÂN TRANG
    @GetMapping
    public String listUsers(
            @RequestParam(name = "keyword", required = false, defaultValue = "") String keyword,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "5") int size,
            Model model) {

        if (page < 0) page = 0;
        Pageable pageable = PageRequest.of(page, size, Sort.by("id").descending());
        Page<User> userPage = userService.search(keyword, pageable);

        model.addAttribute("userPage", userPage);
        model.addAttribute("users", userPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", userPage.getTotalPages());
        model.addAttribute("totalItems", userPage.getTotalElements());
        model.addAttribute("keyword", keyword);

        return "admin/user/list";
    }

    // 2. Form Thêm mới User
    @GetMapping("/add")
    public String showAddForm(Model model) {
        User user = new User();
        user.setRoleid(3); // Mặc định là User
        user.setStatus(1); // Mặc định kích hoạt
        model.addAttribute("user", user);
        model.addAttribute("isEdit", false);
        return "admin/user/form";
    }

    // 3. Form Chỉnh sửa User
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Integer id, Model model, RedirectAttributes redirectAttributes) {
        Optional<User> optUser = userService.findById(id);
        if (optUser.isPresent()) {
            model.addAttribute("user", optUser.get());
            model.addAttribute("isEdit", true);
            return "admin/user/form";
        }
        redirectAttributes.addFlashAttribute("messageError", "Không tìm thấy người dùng có ID: " + id);
        return "redirect:/admin/users";
    }

    // 4. Lưu User (Insert / Update)
    @PostMapping("/save")
    public String saveUser(
            @ModelAttribute("user") User user,
            @RequestParam(value = "newPassword", required = false) String newPassword,
            @RequestParam(value = "avatarFile", required = false) MultipartFile avatarFile,
            RedirectAttributes redirectAttributes) {

        boolean isNew = (user.getId() == null);

        // Validation cơ bản
        if (user.getUserName() == null || user.getUserName().trim().isEmpty()) {
            redirectAttributes.addFlashAttribute("messageError", "Tên tài khoản không được để trống!");
            return isNew ? "redirect:/admin/users/add" : "redirect:/admin/users/edit/" + user.getId();
        }

        if (user.getEmail() == null || !user.getEmail().matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            redirectAttributes.addFlashAttribute("messageError", "Email không đúng định dạng!");
            return isNew ? "redirect:/admin/users/add" : "redirect:/admin/users/edit/" + user.getId();
        }

        // Kiểm tra trùng username và email khi thêm mới
        if (isNew) {
            if (userService.existsByUserName(user.getUserName().trim())) {
                redirectAttributes.addFlashAttribute("messageError", "Tên tài khoản đã tồn tại trên hệ thống!");
                return "redirect:/admin/users/add";
            }
            if (userService.existsByEmail(user.getEmail().trim())) {
                redirectAttributes.addFlashAttribute("messageError", "Email này đã được sử dụng!");
                return "redirect:/admin/users/add";
            }

            // Mật khẩu bắt buộc khi thêm mới
            if (newPassword == null || newPassword.trim().length() < 6) {
                redirectAttributes.addFlashAttribute("messageError", "Mật khẩu cho tài khoản mới phải từ 6 ký tự trở lên!");
                return "redirect:/admin/users/add";
            }
            user.setPassWord(BCrypt.hashpw(newPassword.trim(), BCrypt.gensalt(12)));
            user.setCreatedDate(new Date(System.currentTimeMillis()));
        } else {
            // Khi chỉnh sửa: nếu nhập mật khẩu mới thì hash lại, không thì giữ nguyên mật khẩu cũ
            Optional<User> optOld = userService.findById(user.getId());
            if (optOld.isPresent()) {
                User oldUser = optOld.get();
                if (newPassword != null && !newPassword.trim().isEmpty()) {
                    if (newPassword.trim().length() < 6) {
                        redirectAttributes.addFlashAttribute("messageError", "Mật khẩu mới phải từ 6 ký tự trở lên!");
                        return "redirect:/admin/users/edit/" + user.getId();
                    }
                    user.setPassWord(BCrypt.hashpw(newPassword.trim(), BCrypt.gensalt(12)));
                } else {
                    user.setPassWord(oldUser.getPassWord());
                }
                user.setCreatedDate(oldUser.getCreatedDate());
                if (user.getAvatar() == null || user.getAvatar().isEmpty()) {
                    user.setAvatar(oldUser.getAvatar());
                }
            }
        }

        // Xử lý upload avatar
        if (avatarFile != null && !avatarFile.isEmpty()) {
            try {
                File dir = new File(uploadDir);
                if (!dir.exists()) dir.mkdirs();

                String originalFilename = avatarFile.getOriginalFilename();
                String ext = "";
                if (originalFilename != null && originalFilename.contains(".")) {
                    ext = originalFilename.substring(originalFilename.lastIndexOf("."));
                }
                String filename = System.currentTimeMillis() + "_avatar" + ext;
                Path filePath = Paths.get(uploadDir, filename);
                Files.copy(avatarFile.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);

                user.setAvatar(filename);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        userService.save(user);
        redirectAttributes.addFlashAttribute("messageSuccess", (isNew ? "Thêm mới" : "Cập nhật") + " người dùng thành công!");
        return "redirect:/admin/users";
    }

    // 5. Khóa / Kích hoạt nhanh trạng thái tài khoản
    @GetMapping("/toggle-status/{id}")
    public String toggleStatus(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        userService.toggleStatus(id);
        redirectAttributes.addFlashAttribute("messageSuccess", "Đã cập nhật trạng thái người dùng!");
        return "redirect:/admin/users";
    }

    // 6. Xóa User
    @GetMapping("/delete/{id}")
    public String deleteUser(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteById(id);
            redirectAttributes.addFlashAttribute("messageSuccess", "Xóa người dùng thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("messageError", "Không thể xóa người dùng này (có thể do ràng buộc dữ liệu liên quan)!");
        }
        return "redirect:/admin/users";
    }
}
