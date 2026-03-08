package com.chungcu.dao;

import com.chungcu.model.Apartment;
import com.chungcu.model.MonthlyBill;
import com.chungcu.util.DBUtil;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MonthlyBillDAO {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();

    public MonthlyBill findById(int id) throws SQLException {
        String sql = "SELECT id, apartment_id, month, year, service_fee, water_fee, parking_fee, total, status, created_at FROM MonthlyBills WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public List<MonthlyBill> findByApartmentId(int apartmentId) throws SQLException {
        String sql = "SELECT id, apartment_id, month, year, service_fee, water_fee, parking_fee, total, status, created_at FROM MonthlyBills WHERE apartment_id = ? ORDER BY year DESC, month DESC";
        List<MonthlyBill> list = new ArrayList<>();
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

    public List<MonthlyBill> findAll() throws SQLException {
        String sql = "SELECT id, apartment_id, month, year, service_fee, water_fee, parking_fee, total, status, created_at FROM MonthlyBills ORDER BY year DESC, month DESC, apartment_id";
        List<MonthlyBill> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    public boolean insert(MonthlyBill b) throws SQLException {
        String sql = "INSERT INTO MonthlyBills (apartment_id, month, year, service_fee, water_fee, parking_fee, total, status) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, b.getApartment().getId());
            ps.setInt(2, b.getMonth());
            ps.setInt(3, b.getYear());
            ps.setBigDecimal(4, b.getServiceFee());
            ps.setBigDecimal(5, b.getWaterFee());
            ps.setBigDecimal(6, b.getParkingFee());
            ps.setBigDecimal(7, b.getTotal());
            ps.setString(8, b.getStatus() != null ? b.getStatus() : "Chưa thanh toán");
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE MonthlyBills SET status = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    private MonthlyBill mapRow(ResultSet rs) throws SQLException {
        MonthlyBill b = new MonthlyBill();
        b.setId(rs.getInt("id"));
        Apartment a = apartmentDAO.findById(rs.getInt("apartment_id"));
        b.setApartment(a);
        b.setMonth(rs.getInt("month"));
        b.setYear(rs.getInt("year"));
        b.setServiceFee(rs.getBigDecimal("service_fee"));
        b.setWaterFee(rs.getBigDecimal("water_fee"));
        b.setParkingFee(rs.getBigDecimal("parking_fee"));
        b.setTotal(rs.getBigDecimal("total"));
        b.setStatus(rs.getString("status"));
        java.sql.Timestamp ts = rs.getTimestamp("created_at");
        b.setCreatedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        return b;
    }
}
