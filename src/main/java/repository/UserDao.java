package repository;

import entity.User;

public interface UserDao {
    int saveUser(User user);
    User loginUser(String email, String password);
}
