package service;

import entity.User;
import org.springframework.web.multipart.MultipartFile;

public interface UserService {
    int registerUser(User user, MultipartFile file);
    User login(String email, String password);
}
