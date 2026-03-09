package com.chungcu.listener;

import com.chungcu.util.DBUtil;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import java.sql.Connection;

public class DBContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext ctx = sce.getServletContext();
        String url      = ctx.getInitParameter("jdbcUrl");
        String user     = ctx.getInitParameter("jdbcUser");
        String password = ctx.getInitParameter("jdbcPassword");
        if (url != null && user != null && password != null) {
            DBUtil.setConnectionParams(url, user, password);
        }

        // Warm-up: mo ket noi DB ngay khi app khoi dong (chay nen)
        // Muc dich: request dau tien se khong phai cho thiet lap ket noi
        Thread warmup = new Thread(() -> {
            try (Connection conn = DBUtil.getConnection()) {
                ctx.log("[DBContextListener] DB warm-up OK");
            } catch (Exception e) {
                ctx.log("[DBContextListener] DB warm-up failed: " + e.getMessage());
            }
        }, "db-warmup");
        warmup.setDaemon(true);
        warmup.start();
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
