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
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ManagementBillServlet", urlPatterns = {"/management/bills"})
public class ManagementBillServlet extends HttpServlet {

    private final MonthlyBillDAO billDAO = new MonthlyBillDAO();
    private final ApartmentDAO apartmentDAO = new ApartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<MonthlyBill> bills = billDAO.findAll();
            List<Apartment> apartments = apartmentDAO.findAll();
            request.setAttribute("bills", bills);
            request.setAttribute("apartments", apartments);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
        }
        request.getRequestDispatcher("/WEB-INF/jsp/admin/bills.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String ctx = request.getContextPath();

        try {
            if ("updateStatus".equals(action)) {
                // Xác nhận thu tiền: chuyển trạng thái sang "Đã thanh toán"
                int id = Integer.parseInt(request.getParameter("id"));
                billDAO.updateStatus(id, "Đã thanh toán");
                response.sendRedirect(ctx + "/management/bills?msg=Xác+nhận+thanh+toán+thành+công!");

            } else if ("add".equals(action)) {
                // Tạo hóa đơn mới
                int apartmentId = Integer.parseInt(request.getParameter("apartment_id"));
                int month = Integer.parseInt(request.getParameter("month"));
                int year = Integer.parseInt(request.getParameter("year"));
                BigDecimal serviceFee = new BigDecimal(request.getParameter("service_fee").isEmpty() ? "0" : request.getParameter("service_fee"));
                BigDecimal waterFee = new BigDecimal(request.getParameter("water_fee").isEmpty() ? "0" : request.getParameter("water_fee"));
                BigDecimal parkingFee = new BigDecimal(request.getParameter("parking_fee").isEmpty() ? "0" : request.getParameter("parking_fee"));
                BigDecimal total = new BigDecimal(request.getParameter("total").isEmpty() ? "0" : request.getParameter("total"));

                Apartment apt = apartmentDAO.findById(apartmentId);
                if (apt == null) {
                    response.sendRedirect(ctx + "/management/bills?msg=Không+tìm+thấy+căn+hộ");
                    return;
                }

                MonthlyBill bill = new MonthlyBill();
                bill.setApartment(apt);
                bill.setMonth(month);
                bill.setYear(year);
                bill.setServiceFee(serviceFee);
                bill.setWaterFee(waterFee);
                bill.setParkingFee(parkingFee);
                bill.setTotal(total);
                bill.setStatus("Chưa thanh toán");

                billDAO.insert(bill);
                response.sendRedirect(ctx + "/management/bills?msg=Tạo+hóa+đơn+mới+thành+công!");

            } else {
                response.sendRedirect(ctx + "/management/bills");
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi xử lý: " + e.getMessage());
            doGet(request, response);
        }
    }
}
