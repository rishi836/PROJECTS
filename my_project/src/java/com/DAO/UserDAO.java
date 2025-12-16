
package com.DAO;

import com.entity.User;

public interface UserDAO {
    public boolean userRegister(User us);
    
    public User login(String email, String pass);
    
    public boolean checkPassword(int uid,String pass );
    
    public boolean updateProfile(User us);
    
    
    
    

}
