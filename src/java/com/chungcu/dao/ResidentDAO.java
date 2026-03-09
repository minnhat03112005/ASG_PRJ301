package com.chungcu.dao;

import com.chungcu.model.Resident;
import com.chungcu.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ResidentDAO {

    public int countTotal() throws SQLException {
        String sql = "SELECT COUNT(*) FROM Residents";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public List<Resident> findByApartmentId(int apartmentId) throws SQLException {
        String sql = "SELECT id, apartment_id, full_name, relationship, id_card, phone FROM Residents WHERE apartment_id = ? ORDER BY id";
        List<Resident> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    public boolean insert(Resident r) throws SQLException {
        String sql = "INSERT INTO Residents (apartment_id, full_name, relationship, id_card, phone) VALUES (?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, r.getApartmentId());
            ps.setString(2, r.getFullName());
            ps.setString(3, r.getRelationship());
            ps.setString(4, r.getIdCard());
            ps.setString(5, r.getPhone());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean update(Resident r) throws SQLException {
        String sql = "UPDATE Residents SET full_name=?, relationship=?, id_card=?, phone=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, r.getFullName());
            ps.setString(2, r.getRelationship());
            ps.setString(3, r.getIdCard());
            ps.setString(4, r.getPhone());
            ps.setInt(5, r.getId());
            return ps.executeUpdate() > 0;
        }
    }

    /**
     * Kiem tra SĐT da ton tai chua trong bang Residents.
     * excludeId: truyen 0 khi them moi, truyen id cu dan hien tai khi sua.
     */
    public boolean existsByPhone(String phone, int excludeId) throws SQLException {
        if (phone == null || phone.trim().isEmpty()) return false;
        String sql = excludeId > 0
            ? "SELECT 1 FROM Residents WHERE phone = ? AND id <> ?"
            : "SELECT 1 FROM Residents WHERE phone = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, phone.trim());
            if (excludeId > 0) ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM Residents WHERE id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    private Resident mapRow(ResultSet rs) throws SQLException {
        Resident r = new Resident();
        r.setId(rs.getInt("id"));
        r.setApartmentId(rs.getInt("apartment_id"));
        r.setFullName(rs.getString("full_name"));
        r.setRelationship(rs.getString("relationship"));
        r.setIdCard(rs.getString("id_card"));
        r.setPhone(rs.getString("phone"));
        return r;
    }
}
