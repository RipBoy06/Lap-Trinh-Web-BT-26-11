package vn.iotstar.config;

import org.sitemesh.builder.SiteMeshFilterBuilder;
import org.sitemesh.config.ConfigurableSiteMeshFilter;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SiteMeshConfig {

    @Bean
    public FilterRegistrationBean<ConfigurableSiteMeshFilter> siteMeshFilter() {
        FilterRegistrationBean<ConfigurableSiteMeshFilter> filterBean = new FilterRegistrationBean<>();
        filterBean.setFilter(new ConfigurableSiteMeshFilter() {
            @Override
            protected void applyCustomConfiguration(SiteMeshFilterBuilder builder) {
                // SiteMesh 3.2.1 mặc định có prefix "/WEB-INF/decorators/", đặt rỗng để dùng đường dẫn tuyệt đối
                builder.setDecoratorPrefix("")
                       // Áp dụng decorator admin cho toàn bộ đường dẫn /admin/**
                       .addDecoratorPath("/admin/*", "/WEB-INF/views/decorators/admin.jsp")
                       .addDecoratorPath("/admin/**", "/WEB-INF/views/decorators/admin.jsp")
                       // Áp dụng decorator web cho trang chủ / người dùng
                       .addDecoratorPath("/*", "/WEB-INF/views/decorators/web.jsp")
                       // Bỏ qua các file tĩnh và tài nguyên ảnh
                       .addExcludedPath("/static/*")
                       .addExcludedPath("/static/**")
                       .addExcludedPath("/image/*")
                       .addExcludedPath("/image/**");
            }
        });
        filterBean.addUrlPatterns("/*");
        filterBean.setName("sitemeshFilter");
        filterBean.setOrder(1);
        return filterBean;
    }
}
