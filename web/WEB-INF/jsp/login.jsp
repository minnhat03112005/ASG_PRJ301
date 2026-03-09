<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Đăng nhập - Quản lý chung cư</title>

        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
                font-family: 'Segoe UI', Tahoma, sans-serif;
            }

            body {
                height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;

                /* Background cảnh khu chung cư */
                background: url("images/apartment.jpg") no-repeat center center fixed;
                background-size: cover;
            }

            /* Lớp phủ mờ */
            .overlay {
                position: absolute;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.45);
            }

            .login-container {
                position: relative;
                z-index: 2;
                width: 100%;
                max-width: 420px;
                padding: 40px;
                border-radius: 12px;

                background: rgba(255, 255, 255, 0.15);
                backdrop-filter: blur(10px);
                -webkit-backdrop-filter: blur(10px);

                box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
                color: white;
                text-align: center;
            }

            h1 {
                margin-bottom: 25px;
                font-size: 1.8rem;
                font-weight: 500;
            }

            .field {
                margin-bottom: 18px;
                text-align: left;
            }

            label {
                display: block;
                margin-bottom: 6px;
                font-size: 0.9rem;
            }

            input[type="text"],
            input[type="password"] {
                width: 100%;
                padding: 12px;
                border-radius: 8px;
                border: none;
                outline: none;
                font-size: 1rem;
            }

            input:focus {
                box-shadow: 0 0 0 2px #f5cba7;
            }

            .btn {
                width: 100%;
                padding: 12px;
                margin-top: 10px;
                border-radius: 25px;
                border: none;
                background: #f5cba7;
                color: #2c3e50;
                font-size: 1rem;
                font-weight: 600;
                cursor: pointer;
                transition: 0.3s;
            }

            .btn:hover {
                background: #f0b27a;
            }

            .error {
                background: rgba(231, 76, 60, 0.9);
                padding: 10px;
                border-radius: 6px;
                margin-bottom: 15px;
                font-size: 0.9rem;
            }

            .note {
                margin-top: 20px;
                font-size: 0.8rem;
                opacity: 0.9;
            }

            .success {
                background: rgba(39, 174, 96, 0.9);
                padding: 10px;
                border-radius: 6px;
                margin-bottom: 15px;
                font-size: 0.9rem;
            }

            .links {
                margin-top: 18px;
                font-size: 0.85rem;
                display: flex;
                justify-content: space-between;
                opacity: 0.9;
            }

            .links a {
                color: #f5cba7;
                text-decoration: none;
            }

            .links a:hover {
                text-decoration: underline;
            }
        </style>
    </head>

    <body>

        <% String errorMsg=(String) request.getAttribute("error"); String
            redirectParam=request.getParameter("redirect"); String usernameParam=request.getParameter("username");
            String msgParam=request.getParameter("msg"); %>

            <div class="overlay"></div>

            <div class="login-container">
                <h1>Đăng nhập hệ thống</h1>

                <% if ("registered".equals(msgParam)) { %>
                    <div class="success">✅ Đăng ký thành công! Vui lòng đăng nhập.</div>
                    <% } %>

                        <% if (errorMsg !=null && !errorMsg.isEmpty()) { %>
                            <div class="error">
                                <%= errorMsg %>
                            </div>
                            <% } %>

                                <form method="post" action="<%= request.getContextPath() %>/login">
                                    <input type="hidden" name="redirect"
                                        value='<%= redirectParam != null ? redirectParam : "" %>'>

                                    <div class="field">
                                        <label>Tên đăng nhập</label>
                                        <input type="text" name="username"
                                            value='<%= usernameParam != null ? usernameParam : "" %>' required
                                            autofocus>
                                    </div>

                                    <div class="field">
                                        <label>Mật khẩu</label>
                                        <input type="password" name="password" required>
                                    </div>

                                    <button type="submit" class="btn">Đăng nhập</button>
                                </form>

                                <div class="links">
                                    <a href="<%= request.getContextPath() %>/forgot-password">Quên mật khẩu?</a>
                                    <a href="<%= request.getContextPath() %>/register">Đăng ký tài khoản</a>
                                </div>

                                <div class="note">
                                    Tài khoản mẫu: admin/123456, ql1/123456,<br>
                                    nhanvien1/123456, chucanho1/123456, thue1/123456
                                </div>
            </div>

    </body>

    </html>
