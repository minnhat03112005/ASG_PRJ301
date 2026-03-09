package com.chungcu.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;

/**
 * Kết nối SQL Server qua JDBC.
 * JNDI chỉ lookup 1 lần (double-checked locking), hạn chế overhead mỗi request.
 */
public final class DBUtil {

    private static final String JNDI_NAME = "jdbc/ChungCuDB";
    private static final String DRIVER    = "com.microsoft.sqlserver.jdbc.SQLServerDriver";

    private static volatile DataSource cachedDataSource = null;
    private static volatile boolean    jndiChecked      = false;

    private static String dbUrl;
    private static String dbUser;
    private static String dbPassword;

    static {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("Khong tim thay JDBC driver SQL Server.", e);
        }
    }

    /** Cau hinh ket noi - goi tu DBContextListener khi app khoi dong. */
    public static synchronized void setConnectionParams(String url, String user, String password) {
        dbUrl      = url;
        dbUser     = user;
        dbPassword = password;
    }

    /**
     * Lay connection: thu JNDI 1 lan, sau dung cache.
     * Neu khong co JNDI, dung DriverManager voi thong tin da cau hinh.
     */
    public static Connection getConnection() throws SQLException {
        if (!jndiChecked) {
            synchronized (DBUtil.class) {
                if (!jndiChecked) {
                    jndiChecked = true;
                    try {
                        Context ctx = new InitialContext();
                        cachedDataSource = (DataSource) ctx.lookup("java:comp/env/" + JNDI_NAME);
                    } catch (NamingException ignored) {
                        // Khong co JNDI -> dung DriverManager
                    }
                }
            }
        }
        if (cachedDataSource != null) {
            return cachedDataSource.getConnection();
        }
        if (dbUrl == null) {
            throw new SQLException("Chua cau hinh ket noi DB. Kiem tra web.xml.");
        }
        return DriverManager.getConnection(dbUrl, dbUser, dbPassword);
    }

    public static void closeQuietly(Connection conn) {
        if (conn != null) {
            try { conn.close(); } catch (SQLException ignored) { }
        }
    }
}
