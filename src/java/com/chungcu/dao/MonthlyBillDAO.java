package com.chungcu.dao;

import com.chungcu.model.Apartment;
import com.chungcu.model.Block;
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

    private static final String SELECT_ALL =
        "SELECT b.id, b.apartment_id, b.month, b.year, " +
        "       b.service_fee, b.water_fee, b.water_usage, b.parking_fee, b.total, b.status, b.created_at, " +
        "       a.number AS apt_number, a.floor, a.area " +
        "FROM MonthlyBills b " +
        "LEFT JOIN Apartments a ON a.id = b.apartment_id ";

    /** Lay tat ca hoa don - dung 1 JOIN query, khong goi DAO long nhau */
    public List<MonthlyBill> findAll() throws SQLException {
        String sql = SELECT_ALL + "ORDER BY b.year DESC, b.month DESC, b.apartment_id";
        List<MonthlyBill> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        }
        return list;
    }
    public List<MonthlyBill> searchByApartmentNumber(String keyword) throws SQLException {
        String sql = SELECT_ALL + "WHERE a.number LIKE ? ORDER BY b.year DESC, b.month DESC, b.apartment_id";
        List<MonthlyBill> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String like = "%" + keyword + "%";
            ps.setString(1, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    public MonthlyBill findById(int id) throws SQLException {
        String sql = SELECT_ALL + "WHERE b.id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    /** Kiem tra hoa don da ton tai cho phong nay trong thang/nam chua */
    public boolean existsBill(int apartmentId, int month, int year) throws SQLException {
        String sql = "SELECT 1 FROM MonthlyBills WHERE apartment_id=? AND month=? AND year=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            ps.setInt(2, month);
            ps.setInt(3, year);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    /** Lay hoa don theo phong - 1 query duy nhat */
    public List<MonthlyBill> findByApartmentId(int apartmentId) throws SQLException {
        String sql = SELECT_ALL + "WHERE b.apartment_id = ? ORDER BY b.year DESC, b.month DESC";
        List<MonthlyBill> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    public List<MonthlyBill> searchByApartmentIdAndKeyword(int apartmentId, String keyword) throws SQLException {
        String sql = SELECT_ALL + "WHERE b.apartment_id = ? AND (b.status LIKE ? OR CAST(b.month AS VARCHAR) LIKE ? OR CAST(b.year AS VARCHAR) LIKE ? OR a.number LIKE ?) ORDER BY b.year DESC, b.month DESC";
        List<MonthlyBill> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            String like = "%" + keyword + "%";
            ps.setString(2, like);
            ps.setString(3, like);
            ps.setString(4, like);
            ps.setString(5, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        }
        return list;
    }

    /**
     * Them hoa don truc tiep bang apartmentId - KHONG can goi ApartmentDAO.
     * Day la cach nhanh nhat, tranh N+1 queries.
     */
    public boolean insertDirect(int apartmentId, int month, int year,
            BigDecimal serviceFee, BigDecimal waterFee, BigDecimal waterUsage,
            BigDecimal parkingFee, BigDecimal total, String status) throws SQLException {
        String sql = "INSERT INTO MonthlyBills " +
                     "(apartment_id, month, year, service_fee, water_fee, water_usage, parking_fee, total, status) " +
                     "VALUES (?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, apartmentId);
            ps.setInt(2, month);
            ps.setInt(3, year);
            ps.setBigDecimal(4, serviceFee);
            ps.setBigDecimal(5, waterFee);
            ps.setBigDecimal(6, waterUsage);
            ps.setBigDecimal(7, parkingFee);
            ps.setBigDecimal(8, total);
            ps.setString(9, status != null ? status : "Chưa thanh toán");
            return ps.executeUpdate() > 0;
        }
    }

    /** Insert cu (giu lai de tuong thich nguoc) */
    public boolean insert(MonthlyBill b) throws SQLException {
        return insertDirect(
            b.getApartment().getId(),
            b.getMonth(), b.getYear(),
            b.getServiceFee(), b.getWaterFee(), b.getWaterUsage(),
            b.getParkingFee(),
            b.getTotal(), b.getStatus()
        );
    }

    /** Dem so hoa don chua thanh toan. */
    public int countUnpaid() throws SQLException {
        String sql = "SELECT COUNT(*) FROM MonthlyBills WHERE status NOT LIKE 'Da%' AND status NOT LIKE N'Đã%'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    /** Chi update status - query ngan nhat co the */
    public boolean updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE MonthlyBills SET status = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM MonthlyBills WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    private MonthlyBill mapRow(ResultSet rs) throws SQLException {
        MonthlyBill b = new MonthlyBill();
        b.setId(rs.getInt("id"));

        Apartment a = new Apartment();
        a.setId(rs.getInt("apartment_id"));
        a.setNumber(rs.getString("apt_number"));
        a.setFloor(rs.getInt("floor"));
        a.setArea(rs.getBigDecimal("area"));
        Block blk = new Block();
        blk.setId(0);
        a.setBlock(blk);
        b.setApartment(a);

        b.setMonth(rs.getInt("month"));
        b.setYear(rs.getInt("year"));
        b.setServiceFee(rs.getBigDecimal("service_fee"));
        b.setWaterFee(rs.getBigDecimal("water_fee"));
        b.setWaterUsage(rs.getBigDecimal("water_usage"));
        b.setParkingFee(rs.getBigDecimal("parking_fee"));
        b.setTotal(rs.getBigDecimal("total"));
        b.setStatus(rs.getString("status"));
        java.sql.Timestamp ts = rs.getTimestamp("created_at");
        b.setCreatedAt(ts != null ? new java.util.Date(ts.getTime()) : null);
        return b;
    }
}