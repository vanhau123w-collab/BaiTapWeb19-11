package ltweb03.services;

import ltweb03.entity.User;

public interface IUserService {
    
    User findById(String username);
    
    void insert(User user);
    
    void update(User user);
    
    User login(String username, String password);
    
    boolean checkExist(String username);
    
    
}