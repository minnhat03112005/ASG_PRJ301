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

@WebServlet(name = "StaffRequestServlet", urlPatterns = {"/staff/requests"})
public class StaffRequestServlet extends HttpServlet {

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
        
        try {
            // 1. Lấy tham số từ web gửi xuống
            String q = request.getParameter("q");
            String status = request.getParameter("status");

            if (status == null || status.isEmpty()) {
                status = "ALL";
            }

            List<Request> requests;

            // 2. Kiểm tra xem có đang tìm kiếm không
            if ((q != null && !q.trim().isEmpty()) || !status.equals("ALL")) {
                // Nếu có gõ tìm kiếm HOẶC bấm nút Tab trạng thái -> Gọi hàm tìm kiếm
                requests = requestDAO.searchForStaff(u.getId(), q, status);
            } else {
                // Nếu mới vào trang (không tìm kiếm gì) -> Gọi hàm load tất cả như cũ
                requests = requestDAO.findByAssignedStaff(u.getId());
            }

            // 3. Trả dữ liệu về cho file JSP
            request.setAttribute("requests", requests);
            request.getRequestDispatcher("/WEB-INF/jsp/staff/requests.jsp").forward(request, response);

        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/staff/requests.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("progress".equals(action)) {
            doUpdateProgress(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/staff/requests");
        }
    }

    private void doUpdateProgress(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String status = request.getParameter("status");
        String note = request.getParameter("note");
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (idStr == null || status == null || u == null) {
            response.sendRedirect(request.getContextPath() + "/staff/requests");
            return;
        }
        try {
            int requestId = Integer.parseInt(idStr);
            Request r = requestDAO.findById(requestId);
            if (r == null || r.getAssignedStaff() == null || r.getAssignedStaff().getId() != u.getId()) {
                request.setAttribute("error", "Bạn không có quyền cập nhật yêu cầu này.");
                doGet(request, response);
                return;
            }
            RequestProgress p = new RequestProgress();
            p.setRequestId(requestId);
            p.setStaff(u);
            p.setStatus(status.trim());
            p.setNote(note != null ? note.trim() : null);
            progressDAO.insert(p);
            requestDAO.updateStatus(requestId, status.trim());
            response.sendRedirect(request.getContextPath() + "/staff/requests?msg=updated");
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }
}
