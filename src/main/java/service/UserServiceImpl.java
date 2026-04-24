package service;

import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import repository.UserDao;

import java.io.File;

@Service
public class UserServiceImpl implements UserService{
    @Autowired
    private UserDao userDao;
    @Override
    public int registerUser(User user, MultipartFile file){
        try {
            String uploadDir = "C:\\New folder\\uploadFile\\";

            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            String fileName;

            if (!file.isEmpty()) {
                fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
                file.transferTo(new File(uploadDir + fileName));
            } else {
                fileName = "default.png";
            }

            user.setImageName(fileName);

            return userDao.saveUser(user);
        }catch (Exception e){
            e.printStackTrace();
            throw new RuntimeException("Image upload failed ❌");
        }
    }

    @Override
    public User login(String email, String password) {
        return userDao.loginUser(email, password);
    }
}
