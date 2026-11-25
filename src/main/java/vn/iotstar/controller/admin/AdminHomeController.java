package vn.iotstar.controller.admin;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import vn.iotstar.service.CategoryService;
import vn.iotstar.service.UserService;

@Controller
public class AdminHomeController {

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private UserService userService;

    @GetMapping({"/", "/admin", "/admin/home"})
    public String adminHome(Model model) {
        long totalCategories = categoryService.findAll().size();
        long totalUsers = userService.findAll().size();

        model.addAttribute("totalCategories", totalCategories);
        model.addAttribute("totalUsers", totalUsers);
        return "admin/home";
    }
}
