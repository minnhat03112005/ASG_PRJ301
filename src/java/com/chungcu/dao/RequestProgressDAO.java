package com.chungcu.dao;

import com.chungcu.model.RequestProgress;
import com.chungcu.model.User;
import com.chungcu.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RequestProgressDAO {

    private final UserDAO userDAO = new UserDAO();

    // Hàm lấy lịch sử, mình đã đổi ORDER BY ... ASC thành DESC để mới nhất lên đầu
    public List<RequestProgress> findByRequestId(int requestId) throws SQLException {
        String sql = "SELECT id, request_id, staff_id, status, note, created_at FROM RequestProgress WHERE request_id = ? ORDER BY created_at DESC";
        List<RequestProgress> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, requestId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public boolean insert(RequestProgress p) throws SQLException {
        String sql = "INSERT INTO RequestProgress (request_id, staff_id, status, note) VALUES (?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getRequestId());
            ps.setInt(2, p.getStaff().getId());
            ps.setString(3, p.getStatus());
            ps.setString(4, p.getNote());
            return ps.executeUpdate() > 0;
        }
    }

    private RequestProgress mapRow(ResultSet rs) throws SQLException {
        RequestProgress p = new RequestProgress();
        p.setId(rs.getInt("id"));
        p.setRequestId(rs.getInt("request_id"));
        User staff = userDAO.findById(rs.getInt("staff_id"));
        p.setStaff(staff);
        p.setStatus(rs.getString("status"));
        p.setNote(rs.getString("note"));
        java.sql.Timestamp ts = rs.getTimestamp("created_at");
        p.setCreatedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        return p;
    }
}