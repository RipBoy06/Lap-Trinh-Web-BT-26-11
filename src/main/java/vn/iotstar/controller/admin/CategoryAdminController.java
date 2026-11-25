package vn.iotstar.controller.admin;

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
import vn.iotstar.entity.Category;
import vn.iotstar.service.CategoryService;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.Optional;

@Controller
@RequestMapping("/admin/categories")
public class CategoryAdminController {

    @Autowired
    private CategoryService categoryService;

    @Value("${app.upload.dir:D:/upload/}")
    private String uploadDir;

    // 1. Hiển thị danh sách Category có TÌM KIẾM & PHÂN TRANG
    @GetMapping
    public String listCategories(
            @RequestParam(name = "keyword", required = false, defaultValue = "") String keyword,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "5") int size,
            Model model) {

        if (page < 0) page = 0;
        Pageable pageable = PageRequest.of(page, size, Sort.by("categoryId").descending());
        Page<Category> categoryPage = categoryService.search(keyword, pageable);

        model.addAttribute("categoryPage", categoryPage);
        model.addAttribute("categories", categoryPage.getContent());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", categoryPage.getTotalPages());
        model.addAttribute("totalItems", categoryPage.getTotalElements());
        model.addAttribute("keyword", keyword);

        return "admin/category/list";
    }

    // 2. Hiển thị form Thêm mới Category
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("category", new Category());
        model.addAttribute("isEdit", false);
        return "admin/category/form";
    }

    // 3. Hiển thị form Chỉnh sửa Category
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Long id, Model model, RedirectAttributes redirectAttributes) {
        Optional<Category> optCategory = categoryService.findById(id);
        if (optCategory.isPresent()) {
            model.addAttribute("category", optCategory.get());
            model.addAttribute("isEdit", true);
            return "admin/category/form";
        }
        redirectAttributes.addFlashAttribute("messageError", "Không tìm thấy danh mục có ID: " + id);
        return "redirect:/admin/categories";
    }

    // 4. Lưu Category (Insert / Update) kèm Upload file Icon
    @PostMapping("/save")
    public String saveCategory(
            @ModelAttribute("category") Category category,
            @RequestParam(value = "iconFile", required = false) MultipartFile iconFile,
            RedirectAttributes redirectAttributes) {

        // Validation
        if (category.getCategoryName() == null || category.getCategoryName().trim().isEmpty()) {
            redirectAttributes.addFlashAttribute("messageError", "Tên danh mục không được để trống!");
            return category.getCategoryId() != null ? "redirect:/admin/categories/edit/" + category.getCategoryId() : "redirect:/admin/categories/add";
        }

        // Xử lý upload file icon
        if (iconFile != null && !iconFile.isEmpty()) {
            try {
                File dir = new File(uploadDir);
                if (!dir.exists()) dir.mkdirs();

                String originalFilename = iconFile.getOriginalFilename();
                String ext = "";
                if (originalFilename != null && originalFilename.contains(".")) {
                    ext = originalFilename.substring(originalFilename.lastIndexOf("."));
                }
                String filename = System.currentTimeMillis() + "_cate" + ext;
                Path filePath = Paths.get(uploadDir, filename);
                Files.copy(iconFile.getInputStream(), filePath, StandardCopyOption.REPLACE_EXISTING);

                category.setIcon(filename);
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else if (category.getCategoryId() != null) {
            // Giữ lại icon cũ nếu không upload file mới
            categoryService.findById(category.getCategoryId()).ifPresent(old -> {
                if (category.getIcon() == null || category.getIcon().isEmpty()) {
                    category.setIcon(old.getIcon());
                }
            });
        }

        categoryService.save(category);
        redirectAttributes.addFlashAttribute("messageSuccess", "Lưu danh mục thành công!");
        return "redirect:/admin/categories";
    }

    // 5. Xóa Category
    @GetMapping("/delete/{id}")
    public String deleteCategory(@PathVariable("id") Long id, RedirectAttributes redirectAttributes) {
        try {
            categoryService.deleteById(id);
            redirectAttributes.addFlashAttribute("messageSuccess", "Xóa danh mục thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("messageError", "Không thể xóa danh mục này (có thể do ràng buộc dữ liệu)!");
        }
        return "redirect:/admin/categories";
    }
}
