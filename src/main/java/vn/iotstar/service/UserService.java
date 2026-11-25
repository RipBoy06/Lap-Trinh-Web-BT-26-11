package vn.iotstar.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import vn.iotstar.entity.User;
import java.util.List;
import java.util.Optional;

public interface UserService {
    List<User> findAll();
    Page<User> findAll(Pageable pageable);
    Page<User> search(String keyword, Pageable pageable);
    Optional<User> findById(Integer id);
    Optional<User> findByUserName(String userName);
    Optional<User> findByEmail(String email);
    Optional<User> authenticate(String usernameOrEmail, String rawPassword);
    User register(User user);
    User save(User user);
    void deleteById(Integer id);
    boolean existsByUserName(String userName);
    boolean existsByEmail(String email);
    void toggleStatus(Integer id);
}
