package com.chungcu.servlet.resident;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.MonthlyBillDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.MonthlyBill;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
@WebServlet(name = "ResidentBillServlet", urlPatterns = {"/resident/bills"})
public class ResidentBillServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final MonthlyBillDAO billDAO = new MonthlyBillDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        try {
            List<Apartment> apartments = apartmentDAO.findByOwnerOrTenantRep(u.getId());
            String keyword = request.getParameter("q");
            List<MonthlyBill> allBills = new ArrayList<>();
            for (Apartment a : apartments) {
                if (keyword != null && !keyword.trim().isEmpty()) {
                    allBills.addAll(billDAO.searchByApartmentIdAndKeyword(a.getId(), keyword.trim()));
                } else {
                    allBills.addAll(billDAO.findByApartmentId(a.getId()));
                }
            }
            request.setAttribute("apartments", apartments);
            request.setAttribute("bills", allBills);
            request.getRequestDispatcher("/WEB-INF/jsp/resident/bills.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/resident/bills.jsp").forward(request, response);
        }
    }
}
