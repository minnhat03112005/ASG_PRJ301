package com.chungcu.servlet.management;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.MonthlyBillDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.MonthlyBill;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.math.BigDecimal;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ManagementBillServlet", urlPatterns = {"/management/bills"})
public class ManagementBillServlet extends HttpServlet {

    private final MonthlyBillDAO billDAO      = new MonthlyBillDAO();
    private final ApartmentDAO   apartmentDAO = new ApartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        try {
            String q = request.getParameter("q");
            List<MonthlyBill> bills;
            if (q != null && !q.trim().isEmpty()) {
                bills = billDAO.searchByApartmentNumber(q.trim());
                request.setAttribute("q", q.trim());
            } else {
                bills = billDAO.findAll();
            }
            List<Apartment>   apartments = apartmentDAO.findAllForDropdown();
            request.setAttribute("bills",      bills);
            request.setAttribute("apartments", apartments);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
        }
        request.getRequestDispatcher("/WEB-INF/jsp/management/bills.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String ctx    = request.getContextPath();

        try {
            if ("markPaid".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id").trim());
                billDAO.updateStatus(id, "Đã thanh toán");
                response.sendRedirect(ctx + "/management/bills?msg=" + enc("Thu tiền hóa đơn thành công!"));

            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id").trim());
                MonthlyBill b = billDAO.findById(id);
                if (b == null) {
                    response.sendRedirect(ctx + "/management/bills?err=" + enc("Hóa đơn không tồn tại!"));
                    return;
                }
                String st = b.getStatus();
                boolean isPaid = st != null && (st.startsWith("Da") || st.startsWith("Đã"));
                if (!isPaid) {
                    response.sendRedirect(ctx + "/management/bills?err=" + enc("Chỉ xóa hóa đơn đã thanh toán!"));
                    return;
                }
                billDAO.delete(id);
                response.sendRedirect(ctx + "/management/bills?msg=" + enc("Xóa hóa đơn thành công!"));

            } else if ("create".equals(action)) {
                int        apartmentId = Integer.parseInt(request.getParameter("apartment_id").trim());
                int        month       = Integer.parseInt(request.getParameter("month").trim());
                int        year        = Integer.parseInt(request.getParameter("year").trim());
                BigDecimal serviceFee  = parseDec(request.getParameter("service_fee"));
                BigDecimal waterFee    = parseDec(request.getParameter("water_fee"));
                BigDecimal waterUsage  = parseDec(request.getParameter("water_usage"));
                BigDecimal parkingFee  = parseDec(request.getParameter("parking_fee"));
                BigDecimal total       = serviceFee.add(waterFee).add(parkingFee);

                if (billDAO.existsBill(apartmentId, month, year)) {
                    response.sendRedirect(ctx + "/management/bills?err=" + enc("Hóa đơn tháng " + month + "/" + year + " cho phòng này đã tồn tại!"));
                    return;
                }

                billDAO.insertDirect(apartmentId, month, year, serviceFee, waterFee, waterUsage, parkingFee, total, "Chưa thanh toán");
                response.sendRedirect(ctx + "/management/bills?msg=" + enc("Tạo hóa đơn thành công!"));

            } else {
                response.sendRedirect(ctx + "/management/bills");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(ctx + "/management/bills?err=" + enc("Dữ liệu không hợp lệ!"));
        } catch (SQLException e) {
            response.sendRedirect(ctx + "/management/bills?err=" + enc("Lỗi cơ sở dữ liệu: " + e.getMessage()));
        }
    }

    private static String enc(String s) {
        try { return URLEncoder.encode(s, "UTF-8"); } catch (UnsupportedEncodingException e) { return s; }
    }

    private static BigDecimal parseDec(String s) {
        if (s == null || s.trim().isEmpty()) return BigDecimal.ZERO;
        try { return new BigDecimal(s.trim()); } catch (NumberFormatException e) { return BigDecimal.ZERO; }
    }
}