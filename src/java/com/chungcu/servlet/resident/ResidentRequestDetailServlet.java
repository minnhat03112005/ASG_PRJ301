package com.chungcu.servlet.resident;

import com.chungcu.dao.RequestDAO;
import com.chungcu.model.Request;
import com.chungcu.model.User;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.SQLException;
import jakarta.servlet.ServletException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ResidentRequestDetailServlet", urlPatterns = {"/resident/request-detail"})
public class ResidentRequestDetailServlet extends HttpServlet {

    private final RequestDAO requestDAO = new RequestDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/resident/requests");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            Request r = requestDAO.findById(id);
            if (r == null) {
                response.sendRedirect(request.getContextPath() + "/resident/requests");
                return;
            }
            boolean canView = r.getApartment().getOwner() != null && r.getApartment().getOwner().getId() == u.getId()
                    || r.getApartment().getTenantRep() != null && r.getApartment().getTenantRep().getId() == u.getId();
            if (!canView) {
                response.sendRedirect(request.getContextPath() + "/resident/requests");
                return;
            }
            request.setAttribute("req", r);
            request.getRequestDispatcher("/WEB-INF/jsp/resident/request-detail.jsp").forward(request, response);
        } catch (SQLException | NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/resident/requests");
        }
    }
}
