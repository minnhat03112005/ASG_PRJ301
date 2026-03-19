package com.chungcu.servlet.management;

import com.chungcu.dao.RequestDAO;
import com.chungcu.dao.UserDAO;
import com.chungcu.model.Request;
import com.chungcu.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.sql.SQLException;
import java.util.List;


@WebServlet(name = "ManagementRequestServlet", urlPatterns = {"/management/requests"})
public class ManagementRequestServlet extends HttpServlet {

    private final RequestDAO requestDAO = new RequestDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        try {
            String q = request.getParameter("q");
            List<Request> requests;
            if (q != null && !q.trim().isEmpty()) {
                requests = requestDAO.search(q.trim());
                request.setAttribute("q", q.trim());
            } else {
                requests = requestDAO.findAll();
            }
            List<User> staffList = userDAO.findByRoleCode("STAFF");
            request.setAttribute("requests", requests);
            request.setAttribute("staffList", staffList);
            request.getRequestDispatcher("/WEB-INF/jsp/management/requests.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "Lỗi tải dữ liệu: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/management/requests.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if ("approve".equals(action)) {
            doApprove(request, response);
        } else if ("reject".equals(action)) {
            doReject(request, response);
        } else if ("assign".equals(action)) {
            doAssign(request, response);
        } else if ("delete".equals(action)) {
            doDelete(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/management/requests");
        }
    }

    private void doApprove(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        HttpSession session = request.getSession(false);
        User u = session != null ? (User) session.getAttribute("currentUser") : null;
        if (idStr == null || u == null) {
            response.sendRedirect(request.getContextPath() + "/management/requests");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (requestDAO.approve(id, u.getId())) {
                response.sendRedirect(request.getContextPath() + "/management/requests?msg=approved");
            } else {
                request.setAttribute("error", "Không thể phê duyệt.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doReject(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/management/requests");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (requestDAO.reject(id)) {
                response.sendRedirect(request.getContextPath() + "/management/requests?msg=rejected");
            } else {
                request.setAttribute("error", "Không thể từ chối.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private void doAssign(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        String staffIdStr = request.getParameter("staffId");
        if (idStr == null || staffIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/management/requests");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            int staffId = Integer.parseInt(staffIdStr);
            if (requestDAO.assignStaff(id, staffId)) {
                response.sendRedirect(request.getContextPath() + "/management/requests?msg=assigned");
            } else {
                request.setAttribute("error", "Không thể gán nhân viên.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/management/requests");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            String st = requestDAO.findStatusById(id);
            if (st == null) {
                request.setAttribute("error", "Yêu cầu không tồn tại.");
                doGet(request, response);
                return;
            }
            String stLower = st != null ? st.toLowerCase() : "";
            boolean isDone = stLower.contains("hoàn thành") || stLower.contains("hoan thanh");
            if (!isDone) {
                request.setAttribute("error", "Chỉ được xóa yêu cầu đã hoàn thành.");
                doGet(request, response);
                return;
            }
            if (requestDAO.delete(id)) {
                response.sendRedirect(request.getContextPath() + "/management/requests?msg=" + enc("Xóa yêu cầu thành công!"));
            } else {
                request.setAttribute("error", "Không thể xóa yêu cầu.");
                doGet(request, response);
            }
        } catch (SQLException | NumberFormatException e) {
            request.setAttribute("error", "Lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }

    private static String enc(String s) {
        try { return URLEncoder.encode(s, "UTF-8"); } catch (UnsupportedEncodingException e) { return s; }
    }
}





