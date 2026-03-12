package com.chungcu.servlet.management;

import com.chungcu.dao.ApartmentDAO;
import com.chungcu.dao.UserDAO;
import com.chungcu.model.Apartment;
import com.chungcu.model.User;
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

@WebServlet(name = "ManagementApartmentServlet", urlPatterns = {"/management/apartments"})
public class ManagementApartmentServlet extends HttpServlet {

    private final ApartmentDAO apartmentDAO = new ApartmentDAO();
    private final UserDAO      userDAO      = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        try {
            String q = request.getParameter("q");
            List<Apartment> apartments;
            if (q != null && !q.trim().isEmpty()) {
                apartments = apartmentDAO.search(q.trim());
                request.setAttribute("q", q.trim());
            } else {
                apartments = apartmentDAO.findAll();
            }
            // Chi lay chu can ho (OWNER) va dai dien thue (TENANT_REP)
            List<User> owners  = userDAO.findByRoleCode("OWNER");
            List<User> tenants = userDAO.findByRoleCode("TENANT_REP");
            request.setAttribute("apartments", apartments);
            request.setAttribute("owners",     owners);
            request.setAttribute("tenants",    tenants);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
        }
        request.getRequestDispatcher("/WEB-INF/jsp/management/apartments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String ctx    = request.getContextPath();

        try {
            if ("add".equals(action)) {
                String     number   = request.getParameter("roomNumber");
                BigDecimal area     = parseDec(request.getParameter("area"));
                Integer    ownerId  = parseId(request.getParameter("ownerId"));
                Integer    tenantId = parseId(request.getParameter("tenantId"));
                boolean    rented   = "true".equalsIgnoreCase(request.getParameter("rented"));

                if (number == null || number.trim().isEmpty()) {
                    request.setAttribute("error", "Số phòng không được để trống.");
                    doGet(request, response);
                    return;
                }
                // Kiem tra trung so phong
                if (apartmentDAO.existsByNumber(number.trim())) {
                    request.setAttribute("error", "Số phòng \"" + number.trim() + "\" đã tồn tại trong hệ thống!");
                    doGet(request, response);
                    return;
                }
                apartmentDAO.insertDirect(number.trim(), area, ownerId, tenantId, rented);
                response.sendRedirect(ctx + "/management/apartments?msg=" + enc("Thêm căn hộ thành công!"));

            } else if ("edit".equals(action)) {
                int        id       = Integer.parseInt(request.getParameter("id").trim());
                String     number   = request.getParameter("roomNumber");
                BigDecimal area     = parseDec(request.getParameter("area"));
                Integer    ownerId  = parseId(request.getParameter("ownerId"));
                Integer    tenantId = parseId(request.getParameter("tenantId"));
                boolean    rented   = "true".equalsIgnoreCase(request.getParameter("rented"));

                // Kiem tra trung so phong (loai tru chinh can ho dang sua)
                if (number != null && !number.trim().isEmpty() && apartmentDAO.existsByNumberExcludeId(number.trim(), id)) {
                    request.setAttribute("error", "Số phòng \"" + number.trim() + "\" đã được sử dụng bởi căn hộ khác!");
                    doGet(request, response);
                    return;
                }
                apartmentDAO.updateDirect(id, number != null ? number.trim() : "", area, ownerId, tenantId, rented);
                response.sendRedirect(ctx + "/management/apartments?msg=" + enc("Chỉnh sửa căn hộ thành công!"));

            } else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id").trim());
                apartmentDAO.delete(id);
                response.sendRedirect(ctx + "/management/apartments?msg=" + enc("Xóa căn hộ thành công!"));

            } else {
                response.sendRedirect(ctx + "/management/apartments");
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Dữ liệu không hợp lệ.");
            doGet(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi cơ sở dữ liệu: " + e.getMessage());
            doGet(request, response);
        }
    }

    private static Integer parseId(String s) {
        if (s == null || s.trim().isEmpty()) return null;
        try { int v = Integer.parseInt(s.trim()); return v > 0 ? v : null; } catch (NumberFormatException e) { return null; }
    }

    private static BigDecimal parseDec(String s) {
        if (s == null || s.trim().isEmpty()) return BigDecimal.ZERO;
        try { return new BigDecimal(s.trim()); } catch (NumberFormatException e) { return BigDecimal.ZERO; }
    }

    private static String enc(String s) {
        try { return URLEncoder.encode(s, "UTF-8"); } catch (UnsupportedEncodingException e) { return s; }
    }
}