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
