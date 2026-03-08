package com.chungcu.dao;

import com.chungcu.model.MoveTimeSlot;
import com.chungcu.util.DBUtil;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

public class MoveTimeSlotDAO {

    public MoveTimeSlot findById(int id) throws SQLException {
        String sql = "SELECT id, slot_name, start_time, end_time FROM MoveTimeSlots WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public List<MoveTimeSlot> findAll() throws SQLException {
        String sql = "SELECT id, slot_name, start_time, end_time FROM MoveTimeSlots ORDER BY start_time";
        List<MoveTimeSlot> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    private MoveTimeSlot mapRow(ResultSet rs) throws SQLException {
        MoveTimeSlot m = new MoveTimeSlot();
        m.setId(rs.getInt("id"));
        m.setSlotName(rs.getString("slot_name"));
        m.setStartTime(rs.getTime("start_time"));
        m.setEndTime(rs.getTime("end_time"));
        return m;
    }
}
