
package com.DAO;

import com.entity.Order;
import java.util.List;

public interface OrderDAO {
  
 public boolean saveOrder(List<Order> list);
 
public List<Order> getProduct(String email) ;

public List<Order> getAllOrder() ;

public boolean deleteOrder(int id);

  public List<Order> bill(String email) ;
 
}
