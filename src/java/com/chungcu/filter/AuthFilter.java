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
 * Filter kiểm tra đăng nhập: nếu chưa đăng nhập thì chuyển về trang login. Các
 * URL login, logout, static resources được bỏ qua. (Khai báo url-pattern trong
 * web.xml)
 */
public class AuthFilter implements Filter {

    private static final String LOGIN_URI = "/assignment/login";
    private static final String LOGOUT_URI = "/assignment/logout";
    private static final String SESSION_USER = "currentUser";

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        String path = req.getRequestURI();
        String contextPath = req.getContextPath();
        String pathInfo = path.substring(contextPath.length());

        if (pathInfo.equals("/login") || pathInfo.equals("/login.do")
                || pathInfo.equals("/logout") || pathInfo.equals("/logout.do")
                || pathInfo.equals("/forgot-password") || pathInfo.equals("/register")
                || pathInfo.startsWith("/static/") || pathInfo.startsWith("/images/")
                || pathInfo.endsWith(".css") || pathInfo.endsWith(".js")
                || pathInfo.endsWith(".jpg")
                || pathInfo.endsWith(".png")
                || pathInfo.equals("/") || pathInfo.equals("")) {
            if (pathInfo.equals("/") || pathInfo.equals("")) {
                HttpSession session = req.getSession(false);
                if (session != null && session.getAttribute(SESSION_USER) != null) {
                    User u = (User) session.getAttribute(SESSION_USER);
                    resp.sendRedirect(contextPath + getHomeForRole(u));
                    return;
                }
                resp.sendRedirect(contextPath + "/login");
                return;
            }
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute(SESSION_USER) == null) {
            resp.sendRedirect(contextPath + "/login?redirect=" + java.net.URLEncoder.encode(pathInfo, "UTF-8"));
            return;
        }

        chain.doFilter(request, response);
    }

    public static String getHomeForRole(User u) {
        if (u == null || u.getRole() == null) {
            return "/login";
        }
        String code = u.getRole().getCode();
        switch (code) {
            case "ADMIN":
                return "/admin/homepage";
            case "MANAGEMENT":
                return "/management/requests";
            case "STAFF":
                return "/staff/requests";
            case "OWNER":
            case "TENANT_REP":
                return "/resident/homepage";
            default:
                return "/login";
        }
    }
}
