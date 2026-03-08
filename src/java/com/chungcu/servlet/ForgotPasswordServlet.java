package com.chungcu.servlet;

import com.chungcu.dao.UserDAO;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "ForgotPasswordServlet", urlPatterns = {"/forgot-password"})
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        if ("reset".equals(action)) {
            // Bước 2: Đặt lại mật khẩu mới
            handleResetPassword(request, response);
        } else {
            // Bước 1: Xác minh tên đăng nhập và SĐT
            handleVerify(request, response);
        }
    }

    /** Bước 1: Xác minh tài khoản bằng username + phone */
    private void handleVerify(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String phone    = request.getParameter("phone");

        if (username == null || username.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ tên đăng nhập và số điện thoại.");
            request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
            return;
        }

        try {
            UserDAO dao = new UserDAO();
            User user = dao.findByUsernameAndPhone(username.trim(), phone.trim());
            if (user == null) {
                request.setAttribute("error",
                    "Không tìm thấy tài khoản với tên đăng nhập và số điện thoại này.");
            } else {
                // Xác minh thành công → chuyển sang form đặt mật khẩu mới
                request.setAttribute("foundUser", user);
            }
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi kết nối cơ sở dữ liệu: " + e.getMessage());
        }

        request.setAttribute("submittedUsername", username);
        request.setAttribute("submittedPhone", phone);
        request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
    }

    /** Bước 2: Đặt lại mật khẩu mới (không được trùng mật khẩu cũ) */
    private void handleResetPassword(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userIdStr      = request.getParameter("userId");
        String newPassword    = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (userIdStr == null || newPassword == null || newPassword.trim().isEmpty()) {
            request.setAttribute("error", "Thông tin không hợp lệ.");
            request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
            return;
        }

        if (newPassword.length() < 6) {
            request.setAttribute("error", "Mật khẩu mới phải có ít nhất 6 ký tự.");
            reloadFoundUser(request, response, Integer.parseInt(userIdStr));
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp.");
            reloadFoundUser(request, response, Integer.parseInt(userIdStr));
            return;
        }

        try {
            int userId = Integer.parseInt(userIdStr);
            UserDAO dao = new UserDAO();
            User user = dao.findById(userId);

            if (user == null) {
                request.setAttribute("error", "Tài khoản không tồn tại.");
                request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
                return;
            }

            // Kiểm tra mật khẩu mới không được trùng mật khẩu cũ
            if (newPassword.equals(user.getPassword())) {
                request.setAttribute("error", "Mật khẩu mới không được trùng với mật khẩu cũ. Vui lòng chọn mật khẩu khác.");
                request.setAttribute("foundUser", user);
                request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
                return;
            }

            // Cập nhật mật khẩu mới
            dao.updatePassword(userId, newPassword);
            request.setAttribute("successMsg", "OK");
            request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);

        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
        }
    }

    private void reloadFoundUser(HttpServletRequest request, HttpServletResponse response, int userId)
            throws ServletException, IOException {
        try {
            UserDAO dao = new UserDAO();
            User user = dao.findById(userId);
            if (user != null) {
                request.setAttribute("foundUser", user);
            }
        } catch (SQLException e) {
            // ignore, error đã được set rồi
        }
        request.getRequestDispatcher("/WEB-INF/jsp/forgot-password.jsp").forward(request, response);
    }
}
