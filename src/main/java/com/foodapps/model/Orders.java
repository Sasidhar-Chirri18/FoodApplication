package com.foodapps.model;

public class Orders {
    
    private int order_id;           
    private int rest_id;            
    private String user_name;       
    private String payment_method;  
    private double total_amount;    
    private String order_date;     
    
    // Default Constructor
    public Orders() {}

   
    public Orders(int order_id, int rest_id, String user_name, String payment_method, double total_amount, String order_date) {
        this.order_id = order_id;
        this.rest_id = rest_id;
        this.user_name = user_name;
        this.payment_method = payment_method;
        this.total_amount = total_amount;
        this.order_date = order_date;
    }

    // ✅ Getters and Setters
    public int getOrder_id() {
        return order_id;
    }

    public void setOrder_id(int order_id) {
        this.order_id = order_id;
    }

    public int getRest_id() {
        return rest_id;
    }

    public void setRest_id(int rest_id) {
        this.rest_id = rest_id;
    }

    public String getUser_name() {
        return user_name;
    }

    public void setUser_name(String user_name) {
        this.user_name = user_name;
    }

    public String getPayment_method() {
        return payment_method;
    }

    public void setPayment_method(String payment_method) {
        this.payment_method = payment_method;
    }

    public double getTotal_amount() {
        return total_amount;
    }

    public void setTotal_amount(double total_amount) {
        this.total_amount = total_amount;
    }

    public String getOrder_date() {
        return order_date;
    }

    public void setOrder_date(String order_date) {
        this.order_date = order_date;
    }

    @Override
    public String toString() {
        return "Orders [order_id=" + order_id + 
               ", rest_id=" + rest_id + 
               ", user_name=" + user_name + 
               ", payment_method=" + payment_method + 
               ", total_amount=" + total_amount + 
               ", order_date=" + order_date + "]";
    }
}
