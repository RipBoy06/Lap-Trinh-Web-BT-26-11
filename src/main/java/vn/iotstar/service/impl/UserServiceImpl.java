package vn.iotstar.service.impl;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import vn.iotstar.entity.User;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.service.UserService;

import java.sql.Date;
import java.util.List;
import java.util.Optional;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserRepository userRepository;

    @Override
    public List<User> findAll() {
        return userRepository.findAll();
    }

    @Override
    public Page<User> findAll(Pageable pageable) {
        return userRepository.findAll(pageable);
    }

    @Override
    public Page<User> search(String keyword, Pageable pageable) {
        if (keyword != null && !keyword.trim().isEmpty()) {
            return userRepository.searchUsers(keyword.trim(), pageable);
        }
        return userRepository.findAll(pageable);
    }

    @Override
    public Optional<User> findById(Integer id) {
        return userRepository.findById(id);
    }

    @Override
    public Optional<User> findByUserName(String userName) {
        return userRepository.findFirstByUserName(userName);
    }

    @Override
    public Optional<User> findByEmail(String email) {
        return userRepository.findFirstByEmail(email);
    }

    @Override
    public Optional<User> authenticate(String usernameOrEmail, String rawPassword) {
        if (usernameOrEmail == null || rawPassword == null) {
            return Optional.empty();
        }
        String key = usernameOrEmail.trim();
        Optional<User> optUser = userRepository.findFirstByUserName(key);
        if (optUser.isEmpty()) {
            optUser = userRepository.findFirstByEmail(key);
        }
        if (optUser.isPresent()) {
            User user = optUser.get();
            String stored = user.getPassWord();
            if (stored != null) {
                boolean matched = stored.startsWith("$2")
                        ? BCrypt.checkpw(rawPassword, stored)
                        : stored.equals(rawPassword);
                if (matched) {
                    return Optional.of(user);
                }
            }
        }
        return Optional.empty();
    }

    @Override
    public User register(User user) {
        user.setPassWord(BCrypt.hashpw(user.getPassWord(), BCrypt.gensalt()));
        if (user.getRoleid() == null) {
            user.setRoleid(3); // Mặc định User thường
        }
        if (user.getStatus() == null) {
            user.setStatus(1); // Mặc định Active
        }
        if (user.getCreatedDate() == null) {
            user.setCreatedDate(new Date(System.currentTimeMillis()));
        }
        return userRepository.save(user);
    }

    @Override
    public User save(User user) {
        return userRepository.save(user);
    }

    @Override
    public void deleteById(Integer id) {
        userRepository.deleteById(id);
    }

    @Override
    public boolean existsByUserName(String userName) {
        return userRepository.existsByUserName(userName);
    }

    @Override
    public boolean existsByEmail(String email) {
        return userRepository.existsByEmail(email);
    }

    @Override
    public void toggleStatus(Integer id) {
        userRepository.findById(id).ifPresent(user -> {
            user.setStatus(user.getStatus() != null && user.getStatus() == 1 ? 0 : 1);
            userRepository.save(user);
        });
    }
}
