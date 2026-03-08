package com.chungcu.filter;

import com.chungcu.model.User;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Filter kiểm tra quyền theo role cho từng nhóm URL (admin, management, staff, resident).
 * Gọi sau AuthFilter (user đã đăng nhập). Nếu role không đúng thì chuyển về trang chủ của user.
 * (Khai báo url-pattern trong web.xml)
 */
public class RoleFilter implements Filter {

    private static final String SESSION_USER = "currentUser";

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute(SESSION_USER) == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User u = (User) session.getAttribute(SESSION_USER);
        String path = req.getRequestURI();
        String contextPath = req.getContextPath();
        String pathInfo = path.substring(contextPath.length());

        boolean allowed = false;
        if (pathInfo.startsWith("/admin/")) {
            allowed = u.getRole() != null && "ADMIN".equals(u.getRole().getCode());
        } else if (pathInfo.startsWith("/management/")) {
            allowed = u.getRole() != null && "MANAGEMENT".equals(u.getRole().getCode());
        } else if (pathInfo.startsWith("/staff/")) {
            allowed = u.getRole() != null && "STAFF".equals(u.getRole().getCode());
        } else if (pathInfo.startsWith("/resident/")) {
            allowed = u.getRole() != null && ("OWNER".equals(u.getRole().getCode()) || "TENANT_REP".equals(u.getRole().getCode()));
        }

        if (!allowed) {
            resp.sendRedirect(contextPath + AuthFilter.getHomeForRole(u));
            return;
        }

        chain.doFilter(request, response);
    }
}
