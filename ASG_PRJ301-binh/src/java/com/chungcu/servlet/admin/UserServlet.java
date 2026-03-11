package com.chungcu.servlet.admin;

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
import java.util.List;

@WebServlet(name = "UserServlet", urlPatterns = {"/admin/users"})
public class UserServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final RoleDAO roleDAO = new RoleDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<User> users = userDAO.findAll();
            List<Role> roles = roleDAO.findAll();
            request.setAttribute("users", users);
            request.setAttribute("roles", roles);
            request.setAttribute("paginationUrl", request.getContextPath() + "/admin/users");
            request.getRequestDispatcher("/WEB-INF/jsp/admin/users.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin/users.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            doAdd(request, response);
        } else if ("edit".equals(action)) {
            doEdit(request, response);
        } else if ("delete".equals(action)) {
            doDelete(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/admin/users");
        }
    }

    private void doAdd(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String roleIdStr = request.getParameter("roleId");
        if (username == null || username.trim().isEmpty() || password == null || fullName == null || roleIdStr == null) {
            request.setAttribute("error", "Thiếu thông tin bắt buộc.");
            doGet(request, response);
            return;
        }
        try {
            int roleId = Integer.parseInt(roleIdStr);
            Role role = roleDAO.findById(roleId);
            if (role == null) {
                request.setAttribute("error", "Vai trò không hợp lệ.");
                doGet(request, response);
                return;
            }
            User u = new User();
            u.setUsername(username.trim());
            u.setPassword(password);
            u.setFullName(fullName.trim());
            u.setPhone(phone != null ? phone.trim() : null);
            u.setEmail(email != null ? email.trim() : null);
            u.setRole(role);
            u.setActive(true);
            if (userDAO.insert(u)) {
                response.sendRedirect(request.getContextPath() + "/admin/users?msg=added");
            } else {
                request.setAttribute("error", "Không thể thêm (có thể trùng username).");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doEdit(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String roleIdStr = request.getParameter("roleId");
        String activeStr = request.getParameter("active");
        if (idStr == null || fullName == null || roleIdStr == null) {
            request.setAttribute("error", "Thiếu thông tin.");
            doGet(request, response);
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            int roleId = Integer.parseInt(roleIdStr);
            User u = userDAO.findById(id);
            if (u == null) {
                request.setAttribute("error", "Người dùng không tồn tại.");
                doGet(request, response);
                return;
            }
            u.setFullName(fullName.trim());
            u.setPhone(phone != null ? phone.trim() : null);
            u.setEmail(email != null ? email.trim() : null);
            u.setRole(roleDAO.findById(roleId));
            boolean isActive = activeStr != null && (activeStr.equals("true") || activeStr.equals("on"));
            u.setActive(isActive);
            if (userDAO.update(u)) {
                response.sendRedirect(request.getContextPath() + "/admin/users?msg=updated");
            } else {
                request.setAttribute("error", "Không thể cập nhật.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/admin/users");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            userDAO.delete(id);
            response.sendRedirect(request.getContextPath() + "/admin/users?msg=deleted");
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi xóa: " + e.getMessage());
            doGet(request, response);
        }
    }
}
