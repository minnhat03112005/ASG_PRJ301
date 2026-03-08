package com.chungcu.servlet.resident;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.ResidentDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;


@WebServlet(name = "ResidentApartmentServlet", urlPatterns = {"/resident/apartments"})
public class ResidentApartmentServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final ResidentDAO residentDAO = new ResidentDAO();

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
            for (Apartment a : apartments) {
                a.setResidents(residentDAO.findByApartmentId(a.getId()));
            }
            request.setAttribute("apartments", apartments);
            request.getRequestDispatcher("/WEB-INF/jsp/resident/apartments.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/resident/apartments.jsp").forward(request, response);
        }
    }
}
