package com.chungcu.dao;

import com.chungcu.model.Announcement;
import com.chungcu.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AnnouncementDAO {

    public List<Announcement> getAll() throws SQLException {
        List<Announcement> list = new ArrayList<>();
        // Lấy thông báo mới nhất lên đầu
        String sql = "SELECT * FROM Announcements ORDER BY created_at DESC";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Announcement a = new Announcement();
                a.setId(rs.getInt("id"));
                a.setTitle(rs.getString("title"));
                a.setContent(rs.getString("content"));
                a.setType(rs.getString("type"));
                a.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(a);
            }
        }
        return list;
    }
    
    public boolean insert(Announcement a) throws SQLException {
    String sql = "INSERT INTO Announcements (title, content, type, admin_id) VALUES (?, ?, ?, ?)";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, a.getTitle());
        ps.setString(2, a.getContent());
        ps.setString(3, a.getType());
        ps.setInt(4, a.getAdmin().getId()); // ID của người đang đăng bài
        return ps.executeUpdate() > 0;
    }
}

// Thêm hàm xóa để Admin dễ quản lý
public boolean delete(int id) throws SQLException {
    String sql = "DELETE FROM Announcements WHERE id = ?";
    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setInt(1, id);
        return ps.executeUpdate() > 0;
    }
}
}