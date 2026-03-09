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
            if (request.getServletContext().getAttribute("deletedUsernamesFixed") == null) {
                userDAO.fixDeletedUsernames();
                request.getServletContext().setAttribute("deletedUsernamesFixed", Boolean.TRUE);
            }
            boolean showInactive = "1".equals(request.getParameter("showInactive"));
            List<User> users = showInactive ? userDAO.findInactive() : userDAO.findAll();
            List<Role> roles = roleDAO.findAll();
            request.setAttribute("users", users);
            request.setAttribute("roles", roles);
            request.setAttribute("showInactive", showInactive);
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
        String phone    = request.getParameter("phone");
        String email    = request.getParameter("email");
        String roleIdStr = request.getParameter("roleId");

        // --- Kiểm tra trường bắt buộc cơ bản ---
        if (username == null || username.trim().isEmpty() || fullName == null || roleIdStr == null) {
            request.setAttribute("error", "Thiếu thông tin bắt buộc.");
            doGet(request, response);
            return;
        }
        if (password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Mật khẩu là bắt buộc khi tạo tài khoản mới.");
            doGet(request, response);
            return;
        }
        if (username.trim().length() < 4) {
            request.setAttribute("error", "Tên đăng nhập phải có ít nhất 4 ký tự.");
            doGet(request, response);
            return;
        }
        if (password.length() < 6) {
            request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự.");
            doGet(request, response);
            return;
        }
        if (phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Số điện thoại là bắt buộc.");
            doGet(request, response);
            return;
        }

        try {
            // --- Kiểm tra trùng username VÀ phone cùng lúc, gom tất cả lỗi ---
            boolean dupUsername = userDAO.existsByUsername(username.trim());
            boolean dupPhone    = userDAO.existsByPhone(phone.trim(), 0);

            if (dupUsername || dupPhone) {
                StringBuilder errMsg = new StringBuilder();
                if (dupUsername) errMsg.append("Tên đăng nhập \"").append(username.trim()).append("\" đã tồn tại.");
                if (dupPhone) {
                    if (errMsg.length() > 0) errMsg.append(" | ");
                    errMsg.append("Số điện thoại đã được sử dụng bởi người dùng khác.");
                }
                request.setAttribute("error", errMsg.toString());
                doGet(request, response);
                return;
            }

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
            u.setPhone(phone.trim());
            u.setEmail(email != null ? email.trim() : null);
            u.setRole(role);
            u.setActive(true);
            if (userDAO.insert(u)) {
                response.sendRedirect(request.getContextPath() + "/admin/users?msg=added");
            } else {
                request.setAttribute("error", "Không thể thêm tài khoản. Vui lòng thử lại.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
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
        if (phone == null || phone.trim().isEmpty()) {
            request.setAttribute("error", "Số điện thoại là bắt buộc.");
            doGet(request, response);
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (userDAO.existsByPhone(phone.trim(), id)) {
                request.setAttribute("error", "Số điện thoại đã được sử dụng bởi người dùng khác.");
                doGet(request, response);
                return;
            }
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
            u.setActive("1".equals(activeStr) || "true".equals(activeStr));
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
            // Không cho xóa tài khoản đang đăng nhập
            User currentUser = (User) request.getSession().getAttribute("currentUser");
            if (currentUser != null && currentUser.getId() == id) {
                request.setAttribute("error", "Không thể xóa tài khoản đang đăng nhập.");
                doGet(request, response);
                return;
            }
            if (userDAO.delete(id)) {
                response.sendRedirect(request.getContextPath() + "/admin/users?msg=deleted");
            } else {
                request.setAttribute("error", "Không thể xóa người dùng (có thể đã bị xóa trước đó).");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi xóa: " + e.getMessage());
            doGet(request, response);
        }
    }
}
