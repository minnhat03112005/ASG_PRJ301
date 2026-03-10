package com.chungcu.servlet.admin;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.MonthlyBillDAO;
import com.chungcu.dao.RequestDAO;
import com.chungcu.dao.UserDAO;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "AdminHomeServlet", urlPatterns = {"/admin/homepage"})
public class AdminHomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ApartmentDAO apartmentDAO = new ApartmentDAO();
        UserDAO userDAO = new UserDAO();
        MonthlyBillDAO billDAO = new MonthlyBillDAO();
        RequestDAO requestDAO = new RequestDAO();

        try {
            int totalApartments = apartmentDAO.countTotal();
            // "Cu dan dang ky": chi dem OWNER va TENANT_REP trong bang Users
            int totalResidents = userDAO.countByRoleCodes("OWNER", "TENANT_REP");
            int pendingRequests = requestDAO.countPending();
            int totalBills = billDAO.countUnpaid();

            // Tai tat ca users cho bang "Nguoi dung moi nhat"
            List<User> allUsers = userDAO.findAll();

            request.setAttribute("totalApartments", totalApartments);
            request.setAttribute("totalResidents", totalResidents);
            request.setAttribute("pendingRequests", pendingRequests);
            request.setAttribute("totalBills", totalBills);
            request.setAttribute("recentUsers", allUsers);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("totalApartments", 0);
            request.setAttribute("totalResidents", 0);
            request.setAttribute("pendingRequests", 0);
            request.setAttribute("totalBills", 0);
        }
        request.getRequestDispatcher("/WEB-INF/jsp/admin/homepage.jsp").forward(request, response);
    }
}
