package com.chungcu.dao;

import com.chungcu.model.*;
import com.chungcu.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final UserDAO userDAO = new UserDAO();
    private final RequestTypeDAO requestTypeDAO = new RequestTypeDAO();
    private final MoveTimeSlotDAO moveTimeSlotDAO = new MoveTimeSlotDAO();
    private final RequestProgressDAO progressDAO = new RequestProgressDAO();

    public Request findById(int id) throws SQLException {
        String sql = "SELECT id, apartment_id, created_by_user_id, request_type_id, title, description, move_slot_id, planned_date, status, assigned_staff_id, approved_by_id, approved_at, created_at, updated_at FROM Requests WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Request r = mapRow(rs);
                    r.setProgressList(progressDAO.findByRequestId(r.getId()));
                    return r;
                }
            }
        }
        return null;
    }

    public List<Request> findAll() throws SQLException {
        String sql = "SELECT id, apartment_id, created_by_user_id, request_type_id, title, description, move_slot_id, planned_date, status, assigned_staff_id, approved_by_id, approved_at, created_at, updated_at FROM Requests ORDER BY created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    public List<Request> findByApartmentId(int apartmentId) throws SQLException {
        String sql = "SELECT id, apartment_id, created_by_user_id, request_type_id, title, description, move_slot_id, planned_date, status, assigned_staff_id, approved_by_id, approved_at, created_at, updated_at FROM Requests WHERE apartment_id = ? ORDER BY created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public List<Request> findByAssignedStaff(int staffId) throws SQLException {
        String sql = "SELECT id, apartment_id, created_by_user_id, request_type_id, title, description, move_slot_id, planned_date, status, assigned_staff_id, approved_by_id, approved_at, created_at, updated_at FROM Requests WHERE assigned_staff_id = ? ORDER BY created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staffId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public List<Request> findByStatus(String status) throws SQLException {
        String sql = "SELECT id, apartment_id, created_by_user_id, request_type_id, title, description, move_slot_id, planned_date, status, assigned_staff_id, approved_by_id, approved_at, created_at, updated_at FROM Requests WHERE status = ? ORDER BY created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public boolean insert(Request r) throws SQLException {
        String sql = "INSERT INTO Requests (apartment_id, created_by_user_id, request_type_id, title, description, move_slot_id, planned_date, status) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, r.getApartment().getId());
            ps.setInt(2, r.getCreatedBy().getId());
            ps.setInt(3, r.getRequestType().getId());
            ps.setString(4, r.getTitle());
            ps.setString(5, r.getDescription());
            ps.setObject(6, r.getMoveSlot() != null ? r.getMoveSlot().getId() : null);
            ps.setObject(7, r.getPlannedDate() != null ? new java.sql.Date(r.getPlannedDate().getTime()) : null);
            ps.setString(8, r.getStatus() != null ? r.getStatus() : "Mới tạo");
            if (ps.executeUpdate() > 0) {
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (keys.next()) r.setId(keys.getInt(1));
                }
                return true;
            }
        }
        return false;
    }

    public boolean updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE Requests SET status = ?, updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean assignStaff(int requestId, int staffId) throws SQLException {
        String sql = "UPDATE Requests SET assigned_staff_id = ?, status = N'Đã giao', updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staffId);
            ps.setInt(2, requestId);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean approve(int requestId, int approvedByUserId) throws SQLException {
        String sql = "UPDATE Requests SET approved_by_id = ?, approved_at = GETDATE(), status = N'Đã phê duyệt', updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, approvedByUserId);
            ps.setInt(2, requestId);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean reject(int requestId) throws SQLException {
        String sql = "UPDATE Requests SET status = N'Từ chối', updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, requestId);
            return ps.executeUpdate() > 0;
        }
    }

    private Request mapRow(ResultSet rs) throws SQLException {
        Request r = new Request();
        r.setId(rs.getInt("id"));
        r.setApartment(apartmentDAO.findById(rs.getInt("apartment_id")));
        r.setCreatedBy(userDAO.findById(rs.getInt("created_by_user_id")));
        r.setRequestType(requestTypeDAO.findById(rs.getInt("request_type_id")));
        r.setTitle(rs.getString("title"));
        r.setDescription(rs.getString("description"));
        int moveSlotId = rs.getInt("move_slot_id");
        if (!rs.wasNull()) r.setMoveSlot(moveTimeSlotDAO.findById(moveSlotId));
        java.sql.Date d = rs.getDate("planned_date");
        r.setPlannedDate(d != null ? new java.util.Date(d.getTime()) : null);
        r.setStatus(rs.getString("status"));
        int staffId = rs.getInt("assigned_staff_id");
        if (!rs.wasNull()) r.setAssignedStaff(userDAO.findById(staffId));
        int approvedId = rs.getInt("approved_by_id");
        if (!rs.wasNull()) r.setApprovedBy(userDAO.findById(approvedId));
        Timestamp ts = rs.getTimestamp("approved_at");
        r.setApprovedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        ts = rs.getTimestamp("created_at");
        r.setCreatedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        ts = rs.getTimestamp("updated_at");
        r.setUpdatedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        return r;
    }
    
    
    
    
    // -------------------------------Nhật----------------------------------------
    // 1. Hàm đếm Thống kê cho Ban quản lý (Data Processing)
    public java.util.Map<String, Integer> getRequestStatistics() throws SQLException {
        java.util.Map<String, Integer> stats = new java.util.HashMap<>();
        String sql = "SELECT status, COUNT(*) as total FROM Requests GROUP BY status";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                stats.put(rs.getString("status"), rs.getInt("total"));
            }
        }
        return stats;
    }

    // 2. Hàm Giao dịch (Transaction) an toàn cho Nhân viên cập nhật tiến độ
    public boolean updateProgressAndStatus(RequestProgress progress, String newStatus) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false); // Khóa DB, bắt đầu Transaction

            // Bước 1: Ghi vào lịch sử (RequestProgress)
            String sql1 = "INSERT INTO RequestProgress (request_id, staff_id, status, note) VALUES (?,?,?,?)";
            try (PreparedStatement ps1 = conn.prepareStatement(sql1)) {
                ps1.setInt(1, progress.getRequestId());
                ps1.setInt(2, progress.getStaff().getId());
                ps1.setString(3, progress.getStatus());
                ps1.setString(4, progress.getNote());
                ps1.executeUpdate();
            }

            // Bước 2: Cập nhật trạng thái tổng (Requests)
            String sql2 = "UPDATE Requests SET status = ?, updated_at = GETDATE() WHERE id = ?";
            try (PreparedStatement ps2 = conn.prepareStatement(sql2)) {
                ps2.setString(1, newStatus);
                ps2.setInt(2, progress.getRequestId());
                ps2.executeUpdate();
            }

            conn.commit(); // Thành công cả 2 mới lưu thật
            return true;
        } catch (SQLException e) {
            if (conn != null) conn.rollback(); // Có lỗi là hủy hết
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }

    // 3. Hàm cho Nhân viên TỪ CHỐI việc (Trả lại cho Quản lý)
    public boolean staffRejectTask(int requestId, int staffId, String note) throws SQLException {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            // Bước 1: Ghi vào lịch sử là nhân viên này từ chối
            String sql1 = "INSERT INTO RequestProgress (request_id, staff_id, status, note) VALUES (?,?,N'Từ chối nhận việc',?)";
            try (PreparedStatement ps1 = conn.prepareStatement(sql1)) {
                ps1.setInt(1, requestId);
                ps1.setInt(2, staffId);
                ps1.setString(3, note);
                ps1.executeUpdate();
            }

            // Bước 2: Tháo nhân viên ra, đổi trạng thái về lại "Đã phê duyệt" để Quản lý thấy
            String sql2 = "UPDATE Requests SET assigned_staff_id = NULL, status = N'Đã phê duyệt', updated_at = GETDATE() WHERE id = ?";
            try (PreparedStatement ps2 = conn.prepareStatement(sql2)) {
                ps2.setInt(1, requestId);
                ps2.executeUpdate();
            }

            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        }
    }
    
}
