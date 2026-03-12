package com.chungcu.dao;

import com.chungcu.model.Apartment;
import com.chungcu.model.Block;
import com.chungcu.model.User;
import com.chungcu.util.DBUtil;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ApartmentDAO {

    private final BlockDAO blockDAO = new BlockDAO();
    private final UserDAO userDAO = new UserDAO();

    public int countTotal() throws SQLException {
        String sql = "SELECT COUNT(*) FROM Apartments";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    /** Kiem tra so phong da ton tai chua (khi them moi) */
    public boolean existsByNumber(String number) throws SQLException {
        String sql = "SELECT 1 FROM Apartments WHERE number = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, number);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    /** Kiem tra so phong da ton tai o can ho khac (khi sua) */
    public boolean existsByNumberExcludeId(String number, int excludeId) throws SQLException {
        String sql = "SELECT 1 FROM Apartments WHERE number = ? AND id <> ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, number);
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public Apartment findById(int id) throws SQLException {
        String sql = "SELECT id, block_id, floor, number, area, owner_id, tenant_rep_id, is_rented FROM Apartments WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    public List<Apartment> findAll() throws SQLException {
        String sql = "SELECT id, block_id, floor, number, area, owner_id, tenant_rep_id, is_rented FROM Apartments ORDER BY block_id, floor, number";
        List<Apartment> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }
    public List<Apartment> search(String keyword) throws SQLException {
        String sql = "SELECT a.id, a.block_id, a.floor, a.number, a.area, a.owner_id, a.tenant_rep_id, a.is_rented " +
                     "FROM Apartments a LEFT JOIN Users u ON a.owner_id = u.id " +
                     "WHERE a.number LIKE ? OR u.full_name LIKE ? " +
                     "ORDER BY a.block_id, a.floor, a.number";
        List<Apartment> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String like = "%" + keyword + "%";
            ps.setString(1, like);
            ps.setString(2, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }
    public List<Apartment> searchWithResident(String keyword) throws SQLException {
        String sql = "SELECT DISTINCT a.id, a.block_id, a.floor, a.number, a.area, a.owner_id, a.tenant_rep_id, a.is_rented " +
                     "FROM Apartments a " +
                     "LEFT JOIN Users u ON a.owner_id = u.id " +
                     "LEFT JOIN Residents r ON r.apartment_id = a.id " +
                     "WHERE a.number LIKE ? OR u.full_name LIKE ? OR r.full_name LIKE ? " +
                     "ORDER BY a.block_id, a.floor, a.number";
        List<Apartment> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String like = "%" + keyword + "%";
            ps.setString(1, like);
            ps.setString(2, like);
            ps.setString(3, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }
    /**
     * Lấy danh sách căn hộ nhẹ (chỉ id, number, area) để hiển thị dropdown.
     * Không JOIN Block/User, nhanh hơn nhiều so với findAll().
     */
    public List<Apartment> findAllForDropdown() throws SQLException {
        String sql = "SELECT id, number, area FROM Apartments ORDER BY number";
        List<Apartment> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Apartment a = new Apartment();
                a.setId(rs.getInt("id"));
                a.setNumber(rs.getString("number"));
                a.setArea(rs.getBigDecimal("area"));
                list.add(a);
            }
        }
        return list;
    }
    /** Lấy các căn hộ mà user là chủ hộ (owner_id). Dùng cho form tạo yêu cầu của cư dân. */
    public List<Apartment> findByOwner(int userId) throws SQLException {
        String sql = "SELECT id, block_id, floor, number, area, owner_id, tenant_rep_id, is_rented FROM Apartments WHERE owner_id = ? ORDER BY block_id, floor, number";
        List<Apartment> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public List<Apartment> findByOwnerOrTenantRep(int userId) throws SQLException {
        String sql = "SELECT id, block_id, floor, number, area, owner_id, tenant_rep_id, is_rented FROM Apartments WHERE owner_id = ? OR tenant_rep_id = ? ORDER BY block_id, floor, number";
        List<Apartment> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public boolean insert(Apartment a) throws SQLException {
        String sql = "INSERT INTO Apartments (block_id, floor, number, area, owner_id, tenant_rep_id, is_rented) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, a.getBlock().getId());
            ps.setInt(2, a.getFloor());
            ps.setString(3, a.getNumber());
            ps.setBigDecimal(4, a.getArea());
            ps.setObject(5, a.getOwner() != null ? a.getOwner().getId() : null);
            ps.setObject(6, a.getTenantRep() != null ? a.getTenantRep().getId() : null);
            ps.setBoolean(7, a.isRented());
            return ps.executeUpdate() > 0;
        }
    }

    /**
     * Thêm căn hộ đơn giản: chỉ cần số phòng, diện tích, và id chủ hộ/đại diện thuê.
     * block_id = 1 (mặc định block đầu tiên), floor suy ra từ số phòng nếu có thể.
     */
    public boolean insertDirect(String number, BigDecimal area, Integer ownerId, Integer tenantId, boolean rented) throws SQLException {
        // Lay block_id mac dinh (block dau tien trong DB)
        int blockId = 1;
        try (Connection conn2 = DBUtil.getConnection();
             PreparedStatement ps2 = conn2.prepareStatement("SELECT TOP 1 id FROM Blocks ORDER BY id");
             ResultSet rs2 = ps2.executeQuery()) {
            if (rs2.next()) blockId = rs2.getInt(1);
        }
        // Suy ra tang tu ky tu dau cua so phong neu co the (vd: "102" -> tang 1)
        int floor = 1;
        try { if (number != null && number.length() > 0) floor = Character.getNumericValue(number.charAt(0)); } catch (Exception ignored) { }
        if (floor <= 0) floor = 1;

        String sql = "INSERT INTO Apartments (block_id, floor, number, area, owner_id, tenant_rep_id, is_rented) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, blockId);
            ps.setInt(2, floor);
            ps.setString(3, number);
            ps.setBigDecimal(4, area);
            ps.setObject(5, ownerId != null && ownerId > 0 ? ownerId : null);
            ps.setObject(6, tenantId != null && tenantId > 0 ? tenantId : null);
            ps.setBoolean(7, rented);
            return ps.executeUpdate() > 0;
        }
    }

    /** Cập nhật căn hộ đơn giản từ form (giữ nguyên block_id và floor) */
    public boolean updateDirect(int id, String number, BigDecimal area, Integer ownerId, Integer tenantId, boolean rented) throws SQLException {
        String sql = "UPDATE Apartments SET number=?, area=?, owner_id=?, tenant_rep_id=?, is_rented=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, number);
            ps.setBigDecimal(2, area);
            ps.setObject(3, ownerId != null && ownerId > 0 ? ownerId : null);
            ps.setObject(4, tenantId != null && tenantId > 0 ? tenantId : null);
            ps.setBoolean(5, rented);
            ps.setInt(6, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean update(Apartment a) throws SQLException {
        String sql = "UPDATE Apartments SET block_id=?, floor=?, number=?, area=?, owner_id=?, tenant_rep_id=?, is_rented=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, a.getBlock().getId());
            ps.setInt(2, a.getFloor());
            ps.setString(3, a.getNumber());
            ps.setBigDecimal(4, a.getArea());
            ps.setObject(5, a.getOwner() != null ? a.getOwner().getId() : null);
            ps.setObject(6, a.getTenantRep() != null ? a.getTenantRep().getId() : null);
            ps.setBoolean(7, a.isRented());
            ps.setInt(8, a.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM Apartments WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    private Apartment mapRow(ResultSet rs) throws SQLException {
        Apartment a = new Apartment();
        a.setId(rs.getInt("id"));
        Block block = blockDAO.findById(rs.getInt("block_id"));
        a.setBlock(block);
        a.setFloor(rs.getInt("floor"));
        a.setNumber(rs.getString("number"));
        a.setArea(rs.getBigDecimal("area"));
        int ownerId = rs.getInt("owner_id");
        if (!rs.wasNull()) {
            a.setOwner(userDAO.findById(ownerId));
        }
        int tenantId = rs.getInt("tenant_rep_id");
        if (!rs.wasNull()) {
            a.setTenantRep(userDAO.findById(tenantId));
        }
        a.setRented(rs.getBoolean("is_rented"));
        return a;
    }
}
