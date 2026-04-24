package repository;

import entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class UserDaoImpl implements UserDao{
    @Autowired
    private HibernateTemplate hibernateTemplate;

    @Override
    @Transactional
    public int saveUser(User user) {

        return (Integer) hibernateTemplate.save(user);
    }

    @Override
    public User loginUser(String email, String password) {
        String query = "from User where email=:em and password=:pw";
        List<User> list = (List<User>) hibernateTemplate.findByNamedParam(query,
                new String[]{"em", "pw"}, new Object[]{email, password});

        return list.isEmpty() ? null : list.get(0);
    }
}
