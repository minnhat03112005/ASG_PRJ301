package com.chungcu.dao;

import com.chungcu.model.Role;
import com.chungcu.model.User;
import com.chungcu.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private final RoleDAO roleDAO = new RoleDAO();

    public User findByUsernameAndPassword(String username, String password) throws SQLException {
        String sql = "SELECT u.id, u.username, u.password, u.full_name, u.phone, u.email, u.role_id, u.is_active, u.created_at " +
                     "FROM Users u WHERE u.username = ? AND u.password = ? AND u.is_active = 1";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = mapRow(rs);
                    Role role = roleDAO.findById(rs.getInt("role_id"));
                    u.setRole(role);
                    return u;
                }
            }
        }
        return null;
    }

    public User findById(int id) throws SQLException {
        String sql = "SELECT id, username, password, full_name, phone, email, role_id, is_active, created_at FROM Users WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = mapRow(rs);
                    u.setRole(roleDAO.findById(rs.getInt("role_id")));
                    return u;
                }
            }
        }
        return null;
    }

    public List<User> findAll() throws SQLException {
        String sql = "SELECT id, username, password, full_name, phone, email, role_id, is_active, created_at "
                   + "FROM Users WHERE username NOT LIKE '%_deleted_%' ORDER BY id";
        List<User> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = mapRow(rs);
                u.setRole(roleDAO.findById(rs.getInt("role_id")));
                list.add(u);
            }
        }
        return list;
    }

    public List<User> findInactive() throws SQLException {
        String sql = "SELECT id, username, password, full_name, phone, email, role_id, is_active, created_at "
                   + "FROM Users WHERE is_active = 0 ORDER BY id";
        List<User> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = mapRow(rs);
                u.setRole(roleDAO.findById(rs.getInt("role_id")));
                list.add(u);
            }
        }
        return list;
    }

    public List<User> findByRoleCode(String roleCode) throws SQLException {
        String sql = "SELECT u.id, u.username, u.password, u.full_name, u.phone, u.email, u.role_id, u.is_active, u.created_at " +
                     "FROM Users u INNER JOIN Roles r ON u.role_id = r.id " +
                     "WHERE r.code = ? AND u.is_active = 1 " +
                     "AND u.username NOT LIKE '%_deleted_%' ORDER BY u.full_name";
        List<User> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, roleCode);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    User u = mapRow(rs);
                    u.setRole(roleDAO.findById(rs.getInt("role_id")));
                    list.add(u);
                }
            }
        }
        return list;
    }

    public boolean insert(User u) throws SQLException {
        String sql = "INSERT INTO Users (username, password, full_name, phone, email, role_id, is_active) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, u.getUsername());
            ps.setString(2, u.getPassword());
            ps.setString(3, u.getFullName());
            ps.setString(4, u.getPhone());
            ps.setString(5, u.getEmail());
            ps.setInt(6, u.getRole().getId());
            ps.setBoolean(7, u.isActive());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean update(User u) throws SQLException {
        String sql = "UPDATE Users SET full_name=?, phone=?, email=?, role_id=?, is_active=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, u.getFullName());
            ps.setString(2, u.getPhone());
            ps.setString(3, u.getEmail());
            ps.setInt(4, u.getRole().getId());
            ps.setBoolean(5, u.isActive());
            ps.setInt(6, u.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updatePassword(int userId, String newPassword) throws SQLException {
        String sql = "UPDATE Users SET password=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newPassword);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        }
    }

    /** Sửa username các user đã xóa (is_active=0) để giải phóng UNIQUE, cho phép tạo lại tên đăng nhập cũ */
    public void fixDeletedUsernames() throws SQLException {
        String sql = "UPDATE Users SET username = username + '_deleted_' + CAST(id AS varchar(10)) "
                   + "WHERE is_active = 0 AND username NOT LIKE '%_deleted_%'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.executeUpdate();
        }
    }

    public boolean delete(int id) throws SQLException {
        // Xóa mềm: đặt is_active = 0 và đổi username để giải phóng ràng buộc UNIQUE
        String sql = "UPDATE Users "
                   + "SET is_active = 0, "
                   + "    username = username + '_deleted_' + CAST(id AS varchar(10)) "
                   + "WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public User findByUsernameAndPhone(String username, String phone) throws SQLException {
        String sql = "SELECT id, username, password, full_name, phone, email, role_id, is_active, created_at "
                   + "FROM Users WHERE username = ? AND phone = ? AND is_active = 1";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, phone);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User u = mapRow(rs);
                    u.setRole(roleDAO.findById(rs.getInt("role_id")));
                    return u;
                }
            }
        }
        return null;
    }

    /**
     * Dem so user active co role thuoc danh sach codes.
     * Dung de tinh tong cu dan (OWNER + TENANT_REP) cho dashboard.
     */
    public int countByRoleCodes(String... codes) throws SQLException {
        if (codes == null || codes.length == 0) return 0;
        StringBuilder placeholders = new StringBuilder("?");
        for (int i = 1; i < codes.length; i++) placeholders.append(",?");
        String sql = "SELECT COUNT(*) FROM Users u "
                   + "INNER JOIN Roles r ON u.role_id = r.id "
                   + "WHERE r.code IN (" + placeholders + ") AND u.is_active = 1 "
                   + "AND u.username NOT LIKE '%_deleted_%'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int i = 0; i < codes.length; i++) ps.setString(i + 1, codes[i]);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        }
        return 0;
    }

    /**
     * Kiem tra SĐT da ton tai chua (trong user dang active).
     * excludeId: truyen 0 khi them moi, truyen id user hien tai khi sua.
     */
    public boolean existsByPhone(String phone, int excludeId) throws SQLException {
        String sql = excludeId > 0
            ? "SELECT 1 FROM Users WHERE phone = ? AND id <> ? AND is_active = 1"
            : "SELECT 1 FROM Users WHERE phone = ? AND is_active = 1";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone);
            if (excludeId > 0) ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    /**
     * Kiem tra username da ton tai chua (bao gom ca user da xoa mem).
     */
    public boolean existsByUsername(String username) throws SQLException {
        String sql = "SELECT 1 FROM Users WHERE username = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public User findByUsername(String username) throws SQLException {
        String sql = "SELECT id, username, password, full_name, phone, email, role_id, is_active, created_at "
                   + "FROM Users WHERE username = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    private User mapRow(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setUsername(rs.getString("username"));
        u.setPassword(rs.getString("password"));
        u.setFullName(rs.getString("full_name"));
        u.setPhone(rs.getString("phone"));
        u.setEmail(rs.getString("email"));
        u.setActive(rs.getBoolean("is_active"));
        java.sql.Timestamp ts = rs.getTimestamp("created_at");
        u.setCreatedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        return u;
    }
}
