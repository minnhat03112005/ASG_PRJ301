package com.chungcu.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

/**
 * Kết nối cơ sở dữ liệu SQL Server qua JDBC.
 * Ưu tiên DataSource (JNDI) nếu cấu hình trong context.xml; nếu không dùng DriverManager.
 */
public final class DBUtil {

    private static final String JNDI_NAME = "jdbc/ChungCuDB";
    private static final String DRIVER = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
    private static String url;
    private static String user;
    private static String password;

    static {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Không tìm thấy JDBC driver SQL Server. Thêm file mssql-jdbc-*.jar vào WEB-INF/lib.", e);
        }
    }

    /**
     * Lấy kết nối: thử JNDI trước, nếu không có thì dùng URL từ context.
     */
    public static Connection getConnection() throws SQLException {
        try {
            Context ctx = new InitialContext();
            DataSource ds = (DataSource) ctx.lookup("java:comp/env/" + JNDI_NAME);
            if (ds != null) {
                return ds.getConnection();
            }
        } catch (NamingException e) {
            // Bỏ qua, dùng fallback
        }
        if (url != null && user != null && password != null) {
            return DriverManager.getConnection(url, user, password);
        }
        throw new SQLException("Chưa cấu hình kết nối DB. Kiểm tra context.xml hoặc tham số context.");
    }

    /**
     * Cấu hình kết nối trực tiếp (khi không dùng JNDI).
     * Gọi từ ServletContextListener hoặc filter với tham số từ web.xml.
     */
    public static void setConnectionParams(String jdbcUrl, String dbUser, String dbPassword) {
        url = jdbcUrl;
        user = dbUser;
        password = dbPassword;
    }

    public static void closeQuietly(Connection conn) {
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException ignored) {
            }
        }
    }
}
