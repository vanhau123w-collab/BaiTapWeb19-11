package ltweb03.services;

import ltweb03.dao.IUserDao;
import ltweb03.dao.UserDaoImpl;
import ltweb03.entity.User;
import ltweb03.services.IUserService;

public class UserServiceImpl implements IUserService {

    IUserDao userDao = new UserDaoImpl();

    @Override
    public User findById(String username) {
        return userDao.findById(username);
    }

    @Override
    public void insert(User user) {
        userDao.insert(user);
    }

    @Override
    public void update(User user) {
        userDao.update(user);
    }

    @Override
    public User login(String username, String password) {
        User user = this.findById(username);
        if (user != null && password.equals(user.getPassword())) {
            return user;
        }
        return null;
    }

    @Override
    public boolean checkExist(String username) {
        User user = this.findById(username);
        return user != null;
    }
}