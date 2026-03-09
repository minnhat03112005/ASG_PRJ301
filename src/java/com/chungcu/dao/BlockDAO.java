package com.chungcu.dao;

import com.chungcu.model.Block;
import com.chungcu.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BlockDAO {

    public Block findById(int id) throws SQLException {
        String sql = "SELECT id, code, name FROM Blocks WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public List<Block> findAll() throws SQLException {
        String sql = "SELECT id, code, name FROM Blocks ORDER BY code";
        List<Block> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    private Block mapRow(ResultSet rs) throws SQLException {
        Block b = new Block();
        b.setId(rs.getInt("id"));
        b.setCode(rs.getString("code"));
        b.setName(rs.getString("name"));
        return b;
    }

    public boolean insert(Block b) throws SQLException {
        String sql = "INSERT INTO Blocks (code, name) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getCode());
            ps.setString(2, b.getName());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean update(Block b) throws SQLException {
        String sql = "UPDATE Blocks SET code=?, name=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, b.getCode());
            ps.setString(2, b.getName());
            ps.setInt(3, b.getId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM Blocks WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }
}
