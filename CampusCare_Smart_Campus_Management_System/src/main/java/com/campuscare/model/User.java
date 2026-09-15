package com.campuscare.model;

public class User {
    private int userId;
    private String name;
    private String email;
    private String password;
    private String role;
    private String status;

    public User() {}
    public User(int userId, String name, String email, String password, String role, String status) {
        this.userId=userId; this.name=name; this.email=email; this.password=password;
        this.role=role; this.status=status;
    }
    public int getUserId(){return userId;} public void setUserId(int v){userId=v;}
    public String getName(){return name;} public void setName(String v){name=v;}
    public String getEmail(){return email;} public void setEmail(String v){email=v;}
    public String getPassword(){return password;} public void setPassword(String v){password=v;}
    public String getRole(){return role;} public void setRole(String v){role=v;}
    public String getStatus(){return status;} public void setStatus(String v){status=v;}
}
