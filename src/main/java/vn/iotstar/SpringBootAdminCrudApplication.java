package vn.iotstar;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

@SpringBootApplication
public class SpringBootAdminCrudApplication extends SpringBootServletInitializer {

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder application) {
        return application.sources(SpringBootAdminCrudApplication.class);
    }

    public static void main(String[] args) {
        SpringApplication.run(SpringBootAdminCrudApplication.class, args);
        System.out.println("==================================================");
        System.out.println("🚀 Ứng dụng Spring Boot CRUD Admin đã khởi động thành công!");
        System.out.println("👉 Truy cập Admin Category: http://localhost:8080/admin/categories");
        System.out.println("👉 Truy cập Admin User: http://localhost:8080/admin/users");
        System.out.println("==================================================");
    }
}
