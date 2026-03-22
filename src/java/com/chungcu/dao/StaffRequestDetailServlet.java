package com.chungcu.servlet.staff;

import com.chungcu.dao.RequestDAO;
import com.chungcu.dao.RequestProgressDAO;
import com.chungcu.model.Request;
import com.chungcu.model.RequestProgress;
import com.chungcu.model.User;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "StaffRequestDetailServlet", urlPatterns = {"/staff/request-detail"})
public class StaffRequestDetailServlet extends HttpServlet {

    private final RequestDAO requestDAO = new RequestDAO();
    private final RequestProgressDAO progressDAO = new RequestProgressDAO();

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
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/staff/requests");
            return;
        }

        try {
            int requestId = Integer.parseInt(idStr);
            
            // 1. Lấy thông tin chi tiết của yêu cầu gốc
            Request r = requestDAO.findById(requestId);
            
            // Bảo mật: Đảm bảo yêu cầu này được giao cho đúng nhân viên đang đăng nhập
            if (r == null || r.getAssignedStaff() == null || r.getAssignedStaff().getId() != u.getId()) {
                request.setAttribute("error", "Bạn không có quyền xem yêu cầu này.");
                request.getRequestDispatcher("/WEB-INF/jsp/staff/requests.jsp").forward(request, response);
                return;
            }
            
            // 2. Lấy toàn bộ lịch sử tiến độ (hàm chúng ta vừa viết ở Bước 1)
            List<RequestProgress> history = progressDAO.findByRequestId(requestId);
            
            // 3. Trả dữ liệu về cho file JSP mới
            request.setAttribute("request", r);
            request.setAttribute("history", history);
            request.getRequestDispatcher("/WEB-INF/jsp/staff/request-detail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/staff/requests");
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu chi tiết: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/staff/requests.jsp").forward(request, response);
        }
    }
}