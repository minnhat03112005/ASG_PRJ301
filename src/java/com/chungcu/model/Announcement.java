package com.chungcu.model;

import java.util.Date;

public class Announcement {
    private int id;
    private String title;
    private String content;
    private String type;
    private Date createdAt;
    private User admin; // Người đăng bài

    public Announcement() {}

    // Getter và Setter
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public Date getCreatedAt() { return createdAt; }
    public void setCreatedAt(Date createdAt) { this.createdAt = createdAt; }
    public User getAdmin() { return admin; }
    public void setAdmin(User admin) { this.admin = admin; }
}