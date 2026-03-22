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

    /** Dem yeu cau chua xu ly */
    public int countPending() throws SQLException {
        String sql = "SELECT COUNT(*) FROM Requests WHERE status NOT LIKE N'Hoàn thành' AND status NOT LIKE N'Từ chối' AND status NOT LIKE N'Đã gửi'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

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
    public String findStatusById(int id) throws SQLException {
        String sql = "SELECT status FROM Requests WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getString(1);
            }
        }
        return null;
    }

    public List<Request> findAll() throws SQLException {
        String sql = "SELECT r.id, r.apartment_id, r.created_by_user_id, r.request_type_id, r.title, r.description, r.move_slot_id, r.planned_date, r.status, r.assigned_staff_id, r.approved_by_id, r.approved_at, r.created_at, r.updated_at, a.number AS apt_number, a.floor AS apt_floor, a.block_id AS apt_block_id FROM Requests r LEFT JOIN Apartments a ON a.id = r.apartment_id ORDER BY r.created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRowJoin(rs));
        }
        return list;
    }
    public List<Request> search(String keyword) throws SQLException {
        String sql = "SELECT r.id, r.apartment_id, r.created_by_user_id, r.request_type_id, r.title, r.description, " +
                     "r.move_slot_id, r.planned_date, r.status, r.assigned_staff_id, r.approved_by_id, r.approved_at, " +
                     "r.created_at, r.updated_at, a.number AS apt_number, a.floor AS apt_floor, a.block_id AS apt_block_id " +
                     "FROM Requests r " +
                     "LEFT JOIN Apartments a ON a.id = r.apartment_id " +
                     "LEFT JOIN Users u ON u.id = r.created_by_user_id " +
                     "WHERE a.number LIKE ? OR r.title LIKE ? OR u.full_name LIKE ? " +
                     "ORDER BY r.created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String like = "%" + keyword + "%";
            ps.setString(1, like);
            ps.setString(2, like);
            ps.setString(3, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRowJoin(rs));
            }
        }
        return list;
    }

    public List<Request> findByApartmentId(int apartmentId) throws SQLException {
        String sql = "SELECT r.id, r.apartment_id, r.created_by_user_id, r.request_type_id, r.title, r.description, r.move_slot_id, r.planned_date, r.status, r.assigned_staff_id, r.approved_by_id, r.approved_at, r.created_at, r.updated_at, a.number AS apt_number, a.floor AS apt_floor, a.block_id AS apt_block_id FROM Requests r LEFT JOIN Apartments a ON a.id = r.apartment_id WHERE r.apartment_id = ? ORDER BY r.created_at DESC";
        List<Request> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRowJoin(rs));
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
        String sql = "UPDATE Requests SET assigned_staff_id = ?, status = N'Đã gửi', updated_at = GETDATE() WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staffId);
            ps.setInt(2, requestId);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean approve(int requestId, int approvedByUserId) throws SQLException {
        String sql = "UPDATE Requests SET approved_by_id = ?, approved_at = GETDATE(), status = N'Đã duyệt yêu cầu', updated_at = GETDATE() WHERE id = ?";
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

    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM Requests WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    /** Dung khi da JOIN Apartments - lay so phong tu cot apt_number (khong goi apartmentDAO) */
    private Request mapRowJoin(ResultSet rs) throws SQLException {
        Request r = new Request();
        r.setId(rs.getInt("id"));
        // Tao Apartment chi voi thong tin can thiet lay tu JOIN
        com.chungcu.model.Apartment apt = new com.chungcu.model.Apartment();
        apt.setId(rs.getInt("apartment_id"));
        apt.setNumber(rs.getString("apt_number"));
        apt.setFloor(rs.getInt("apt_floor"));
        com.chungcu.model.Block blk = new com.chungcu.model.Block();
        blk.setId(rs.getInt("apt_block_id"));
        apt.setBlock(blk);
        r.setApartment(apt);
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

    /** Giu lai de tuong thich nguoc cho findById() va cac method khac */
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
    
    // Hàm tìm kiếm nâng cao dành riêng cho Staff (Tìm theo Text + Trạng thái)
    public List<Request> searchForStaff(int staffId, String keyword, String status) throws SQLException {
        List<Request> list = new ArrayList<>();
        
        // Bắt đầu bằng câu query gốc (Luôn luôn lấy yêu cầu của nhân viên này)
        StringBuilder sql = new StringBuilder(
                "SELECT r.*, a.number as apt_number, a.block_id, t.name as type_name " +
                "FROM Requests r " +
                "JOIN Apartments a ON r.apartment_id = a.id " +
                "JOIN RequestTypes t ON r.request_type_id = t.id " +
                "WHERE r.assigned_staff_id = ?"
        );

        // Nếu người dùng có gõ từ khóa tìm kiếm (q)
        boolean hasKeyword = (keyword != null && !keyword.trim().isEmpty());
        if (hasKeyword) {
            // Tìm trong Tiêu đề, Mô tả hoặc Số phòng (apt_number)
            sql.append(" AND (r.title LIKE ? OR r.description LIKE ? OR a.number LIKE ?)");
        }

        // Nếu người dùng chọn một Tab trạng thái cụ thể (khác ALL)
        boolean hasStatus = (status != null && !status.equals("ALL"));
        if (hasStatus) {
            sql.append(" AND r.status = ?");
        }
        
        // Sắp xếp ngày tạo mới nhất lên đầu
        sql.append(" ORDER BY r.created_at DESC");

        try (java.sql.Connection conn = com.chungcu.util.DBUtil.getConnection();
             java.sql.PreparedStatement ps = conn.prepareStatement(sql.toString())) {
             
            int paramIndex = 1;
            
            // 1. Set tham số đầu tiên luôn là ID của nhân viên (staffId)
            ps.setInt(paramIndex++, staffId);
            
            // 2. Set tham số cho từ khóa tìm kiếm (nếu có)
            if (hasKeyword) {
                String likeKeyword = "%" + keyword.trim() + "%";
                ps.setString(paramIndex++, likeKeyword); // Cho r.title
                ps.setString(paramIndex++, likeKeyword); // Cho r.description
                ps.setString(paramIndex++, likeKeyword); // Cho a.number
            }
            
            // 3. Set tham số cho Trạng thái (nếu có)
            if (hasStatus) {
                ps.setString(paramIndex++, status);
            }

            try (java.sql.ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs)); // Dùng chung hàm mapRow sẵn có của bạn
                }
            }
        }
        return list;
    }
}


