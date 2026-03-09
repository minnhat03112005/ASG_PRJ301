package com.chungcu.servlet.admin;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.ResidentDAO;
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
        ResidentDAO residentDAO = new ResidentDAO();
        UserDAO userDAO = new UserDAO();

        try {
            int totalApartments = apartmentDAO.countTotal();
            int totalResidents = residentDAO.countTotal();
            int pendingRequests = 0;

            request.setAttribute("totalApartments", totalApartments);
            request.setAttribute("totalResidents", totalResidents);
            request.setAttribute("pendingRequests", pendingRequests);

            List<User> recentUsers = userDAO.findAll();
            request.setAttribute("recentUsers", recentUsers);

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("totalApartments", 0);
            request.setAttribute("totalResidents", 0);
        }
        request.getRequestDispatcher("/WEB-INF/jsp/admin/homepage.jsp").forward(request, response);
    }
}
