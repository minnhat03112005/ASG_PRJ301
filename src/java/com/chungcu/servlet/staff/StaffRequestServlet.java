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
            List<Request> requests = requestDAO.findByAssignedStaff(u.getId());
            request.setAttribute("requests", requests);
            request.getRequestDispatcher("/WEB-INF/jsp/staff/requests.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/staff/requests.jsp").forward(request, response);
        }
    }

    //Nhật
  @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    String action = request.getParameter("action");
    
    // Nếu Frontend gửi 'progress', mình tự động chạy hàm 'Safe' của mình luôn
    if ("progress".equals(action)) {
        // Gọi hàm an toàn (có Transaction và khóa logic) thay vì hàm cũ
        doUpdateProgressSafe(request, response); 
    } 
    // Chức năng mới dành cho nút 'Từ chối' (nếu sau này Frontend thêm nút này)
    else if ("staff_reject".equals(action)) { 
        doRejectTask(request, response); 
    } 
    else {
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
    
    
   
    // CÁC HÀM MỚI CHO NHÂN VIÊN (Nhật)
 
    // 1. Cập nhật tiến độ an toàn (Transaction)
    private void doUpdateProgressSafe(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String status = request.getParameter("status"); // Trạng thái mới nhân viên chọn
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
            
            // Khóa bảo vệ: Chỉ nhân viên được gán mới có quyền cập nhật
            if (r == null || r.getAssignedStaff() == null || r.getAssignedStaff().getId() != u.getId()) {
                request.setAttribute("error", "Bạn không có quyền cập nhật yêu cầu này.");
                doGet(request, response);
                return;
            }

            // Chuẩn bị dữ liệu lịch sử
            RequestProgress p = new RequestProgress();
            p.setRequestId(requestId);
            p.setStaff(u);
            p.setStatus(status.trim());
            p.setNote(note != null ? note.trim() : null);
            
            // Gọi hàm Transaction vừa tạo bên DAO
            requestDAO.updateProgressAndStatus(p, status.trim());
            response.sendRedirect(request.getContextPath() + "/staff/requests?msg=progress_updated");
            
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    // 2. Chức năng Nhân viên TỪ CHỐI việc
    private void doRejectTask(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String note = request.getParameter("note"); // Lý do từ chối (VD: Đang sửa máy bơm tầng 2, không rảnh)
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        
        if (idStr == null || u == null) {
            response.sendRedirect(request.getContextPath() + "/staff/requests");
            return;
        }
        try {
            int requestId = Integer.parseInt(idStr);
            if (note == null || note.trim().isEmpty()) {
                note = "Không thể nhận việc lúc này"; // Lý do mặc định
            }
            
            // Gọi hàm trả việc bên DAO
            requestDAO.staffRejectTask(requestId, u.getId(), note.trim());
            response.sendRedirect(request.getContextPath() + "/staff/requests?msg=task_rejected");
            
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }
}
