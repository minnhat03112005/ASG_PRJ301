package com.chungcu.servlet.management;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.ResidentDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.Resident;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ResidentInfoServlet", urlPatterns = {"/management/resident-info"})
public class ResidentInfoServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final ResidentDAO residentDAO = new ResidentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        try {
            // Lấy toàn bộ danh sách căn hộ (kèm chủ hộ & đại diện thuê)
            String q = request.getParameter("q");
            List<Apartment> apartments;
            if (q != null && !q.trim().isEmpty()) {
                apartments = apartmentDAO.searchWithResident(q.trim());
                request.setAttribute("q", q.trim());
            } else {
                apartments = apartmentDAO.findAll();
            }

            // Gắn danh sách thành viên cho từng căn hộ
            for (Apartment a : apartments) {
                List<Resident> members = residentDAO.findByApartmentId(a.getId());
                a.setResidents(members);
            }

            request.setAttribute("apartments", apartments);
            request.getRequestDispatcher("/WEB-INF/jsp/management/resident-info.jsp")
                    .forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/management/resident-info.jsp")
                    .forward(request, response);
        }
    }
}
