package ltweb03.dao;

import java.util.List;
import ltweb03.entity.User;

public interface IUserDao {
    
    User findById(String username);
    
    List<User> findAll();
    
    void insert(User user);
    
    void update(User user);
    
    void delete(String username) throws Exception;
}