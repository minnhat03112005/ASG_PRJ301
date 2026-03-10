package com.chungcu.servlet;

import com.chungcu.dao.RoleDAO;
import com.chungcu.dao.UserDAO;
import com.chungcu.model.Role;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    // role_id = 4 tương ứng OWNER (Chủ căn hộ) theo data.sql
    private static final int DEFAULT_ROLE_ID = 4;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String username  = trim(request.getParameter("username"));
        String password  = trim(request.getParameter("password"));
        String fullName  = trim(request.getParameter("fullName"));
        String phone     = trim(request.getParameter("phone"));
        String email     = trim(request.getParameter("email"));

        // Giữ lại giá trị để fill lại form khi lỗi
        request.setAttribute("fUsername", username);
        request.setAttribute("fFullName", fullName);
        request.setAttribute("fPhone", phone);
        request.setAttribute("fEmail", email);

        // Validate
        if (username.isEmpty() || password.isEmpty() || fullName.isEmpty() || phone.isEmpty()) {
            request.setAttribute("error", "Tên đăng nhập, mật khẩu, họ tên và số điện thoại là bắt buộc.");
            forward(request, response);
            return;
        }
        if (username.length() < 4 || username.length() > 50) {
            request.setAttribute("error", "Tên đăng nhập phải từ 4 đến 50 ký tự.");
            forward(request, response);
            return;
        }
        if (password.length() < 6) {
            request.setAttribute("error", "Mật khẩu phải ít nhất 6 ký tự.");
            forward(request, response);
            return;
        }

        try {
            UserDAO dao = new UserDAO();

            // Kiểm tra trùng username
            if (dao.findByUsername(username) != null) {
                request.setAttribute("error", "Tên đăng nhập \"" + username + "\" đã tồn tại, vui lòng chọn tên khác.");
                forward(request, response);
                return;
            }

            // Tạo user mới
            User newUser = new User();
            newUser.setUsername(username);
            newUser.setPassword(password);
            newUser.setFullName(fullName);
            newUser.setPhone(phone);
            newUser.setEmail(email.isEmpty() ? null : email);
            newUser.setActive(true);

            RoleDAO roleDAO = new RoleDAO();
            Role role = roleDAO.findById(DEFAULT_ROLE_ID);
            newUser.setRole(role);

            dao.insert(newUser);
            response.sendRedirect(request.getContextPath() + "/login?msg=registered");

        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi kết nối cơ sở dữ liệu: " + e.getMessage());
            forward(request, response);
        }
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/register.jsp").forward(req, resp);
    }

    private String trim(String s) {
        return s == null ? "" : s.trim();
    }
}
