package com.chungcu.listener;

import com.chungcu.util.DBUtil;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;


public class DBContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext ctx = sce.getServletContext();
        String url = ctx.getInitParameter("jdbcUrl");
        String user = ctx.getInitParameter("jdbcUser");
        String password = ctx.getInitParameter("jdbcPassword");
        if (url != null && user != null && password != null) {
            DBUtil.setConnectionParams(url, user, password);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
