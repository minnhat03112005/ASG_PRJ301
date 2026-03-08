package com.chungcu.dao;

import com.chungcu.model.RequestType;
import com.chungcu.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RequestTypeDAO {

    public RequestType findById(int id) throws SQLException {
        String sql = "SELECT id, code, name FROM RequestTypes WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public List<RequestType> findAll() throws SQLException {
        String sql = "SELECT id, code, name FROM RequestTypes ORDER BY id";
        List<RequestType> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    private RequestType mapRow(ResultSet rs) throws SQLException {
        RequestType rt = new RequestType();
        rt.setId(rs.getInt("id"));
        rt.setCode(rs.getString("code"));
        rt.setName(rs.getString("name"));
        return rt;
    }
}
