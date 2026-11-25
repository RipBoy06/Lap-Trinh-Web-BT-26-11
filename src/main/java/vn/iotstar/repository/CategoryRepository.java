package vn.iotstar.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import vn.iotstar.entity.Category;

@Repository
public interface CategoryRepository extends JpaRepository<Category, Long> {
    // Tìm kiếm Category theo tên danh mục có phân trang
    Page<Category> findByCategoryNameContainingIgnoreCase(String name, Pageable pageable);
}
