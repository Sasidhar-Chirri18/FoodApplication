package com.foodapps.dao;

import com.foodapps.model.Orders;

public interface OrdersDao {
	int insert(Orders order);
	Orders fecthById(int order_id);
	int updatePaymentMethod(int order_id, String payment_method);

}
