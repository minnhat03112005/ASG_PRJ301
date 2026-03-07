<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Đăng nhập - Quản lý chung cư</title>
        <style>
            * {
                box-sizing: border-box;
            }

            body {
                font-family: 'Segoe UI', Tahoma, sans-serif;
                margin: 0;
                background: linear-gradient(135deg, #1a5276 0%, #2980b9 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .box {
                background: white;
                padding: 40px;
                border-radius: 12px;
                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
                width: 100%;
                max-width: 380px;
            }

            .logo {
                text-align: center;
                font-size: 2.2rem;
                margin-bottom: 8px;
            }

            h1 {
                margin: 0 0 24px 0;
                color: #2c3e50;
                font-size: 1.5rem;
                text-align: center;
            }

            .field {
                margin-bottom: 16px;
            }

            label {
                display: block;
                margin-bottom: 6px;
                color: #34495e;
                font-weight: 500;
            }

            input[type="text"],
            input[type="password"] {
                width: 100%;
                padding: 10px 12px;
                border: 1px solid #bdc3c7;
                border-radius: 6px;
                font-size: 1rem;
            }

            input:focus {
                outline: none;
                border-color: #3498db;
            }

            .btn {
                width: 100%;
                padding: 12px;
                background: #2980b9;
                color: white;
                border: none;
                border-radius: 6px;
                font-size: 1rem;
                cursor: pointer;
                font-weight: 600;
            }

            .btn:hover {
                background: #1a5276;
            }

            .error {
                color: #c0392b;
                background: #fadbd8;
                padding: 10px;
                border-radius: 6px;
                margin-bottom: 16px;
                font-size: 0.9rem;
            }

            .success {
                color: #1e8449;
                background: #d5f5e3;
                padding: 10px;
                border-radius: 6px;
                margin-bottom: 16px;
                font-size: 0.9rem;
                text-align: center;
            }

            .bottom-links {
                margin-top: 20px;
                display: flex;
                justify-content: space-between;
                font-size: 0.87rem;
            }

            .bottom-links a {
                color: #2980b9;
                text-decoration: none;
            }

            .bottom-links a:hover {
                text-decoration: underline;
            }

            .divider {
                border: none;
                border-top: 1px solid #ecf0f1;
                margin: 20px 0 16px 0;
            }

            .hint {
                margin-top: 6px;
                font-size: 0.82rem;
                color: #7f8c8d;
                text-align: center;
            }
        </style>
    </head>

    <body>
        <% String errorMsg=(String) request.getAttribute("error"); String
            redirectParam=request.getParameter("redirect"); String usernameParam=request.getParameter("username");
            String msgParam=request.getParameter("msg"); %>
            <div class="box">
                <div class="logo">🏢</div>
                <h1>Đăng nhập</h1>

                <% if (errorMsg !=null && !errorMsg.isEmpty()) { %>
                    <div class="error">
                        <%= errorMsg %>
                    </div>
                    <% } %>

                        <% if ("registered".equals(msgParam)) { %>
                            <div class="success">✅ Đăng ký thành công! Bạn có thể đăng nhập ngay.</div>
                            <% } %>

                                <form method="post" action="<%= request.getContextPath() %>/login">
                                    <input type="hidden" name="redirect"
                                        value='<%= redirectParam != null ? redirectParam : "" %>'>
                                    <div class="field">
                                        <label>Tên đăng nhập</label>
                                        <input type="text" name="username" required autofocus
                                            value='<%= usernameParam != null ? usernameParam : "" %>'>
                                    </div>
                                    <div class="field">
                                        <label>Mật khẩu</label>
                                        <input type="password" name="password" required>
                                    </div>
                                    <button type="submit" class="btn">Đăng nhập</button>
                                </form>

                                <div class="bottom-links">
                                    <a href="<%= request.getContextPath() %>/forgot-password">🔑 Quên mật khẩu?</a>
                                    <a href="<%= request.getContextPath() %>/register">📝 Đăng ký tài khoản</a>
                                </div>

                                <hr class="divider">
                                <p class="hint">Tài khoản mẫu: admin/123456 &nbsp;|&nbsp; chucanho1/123456</p>
            </div>
    </body>

    </html>