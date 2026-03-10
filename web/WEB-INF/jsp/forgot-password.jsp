<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Quên mật khẩu - Quản lý chung cư</title>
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
<<<<<<< HEAD
                background: url("../../../images/apartment.jpg") no-repeat center center fixed;
=======
<<<<<<< HEAD
                background: url("../../../images/apartment.jpg") no-repeat center center fixed;
=======
                background: url("images/apartment.jpg") no-repeat center center fixed;
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
                background-size: cover;
            }

            .overlay {
                position: absolute;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.45);
            }

            .container {
                position: relative;
                z-index: 2;
                width: 100%;
                max-width: 440px;
                padding: 40px;
                border-radius: 12px;
                background: rgba(255, 255, 255, 0.15);
                backdrop-filter: blur(10px);
                -webkit-backdrop-filter: blur(10px);
                box-shadow: 0 10px 40px rgba(0,0,0,0.3);
                color: white;
                text-align: center;
            }

            h1 {
                margin-bottom: 8px;
                font-size: 1.7rem;
                font-weight: 500;
            }

            .subtitle {
                font-size: 0.85rem;
                opacity: 0.8;
                margin-bottom: 24px;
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

            .success {
                background: rgba(39, 174, 96, 0.9);
                padding: 14px;
                border-radius: 6px;
                margin-bottom: 15px;
                font-size: 0.95rem;
            }

            .links {
                margin-top: 20px;
                font-size: 0.85rem;
                opacity: 0.9;
            }

            .links a {
                color: #f5cba7;
                text-decoration: none;
            }

            .links a:hover {
                text-decoration: underline;
            }

            .step-indicator {
                display: flex;
                justify-content: center;
                align-items: center;
                gap: 10px;
                margin-bottom: 24px;
            }

            .step {
                width: 28px;
                height: 28px;
                border-radius: 50%;
                background: rgba(255,255,255,0.25);
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 0.8rem;
                font-weight: 600;
            }

            .step.active {
                background: #f5cba7;
                color: #2c3e50;
            }

            .step-line {
                flex: 1;
                max-width: 60px;
                height: 2px;
                background: rgba(255,255,255,0.25);
            }
        </style>
    </head>
    <body>

        <%
            String errorMsg     = (String) request.getAttribute("error");
            String successMsg   = (String) request.getAttribute("successMsg");
            com.chungcu.model.User foundUser = (com.chungcu.model.User) request.getAttribute("foundUser");
            String submittedUsername = (String) request.getAttribute("submittedUsername");
            String submittedPhone    = (String) request.getAttribute("submittedPhone");
            boolean step2 = (foundUser != null);
            boolean done  = (successMsg != null);
        %>

        <div class="overlay"></div>

        <div class="container">
            <h1>Quên mật khẩu</h1>

            <% if (!done) { %>
            <div class="step-indicator">
                <div class="step <%= step2 ? "" : "active" %>">1</div>
                <div class="step-line"></div>
                <div class="step <%= step2 ? "active" : "" %>">2</div>
            </div>
            <% } %>

            <% if (errorMsg != null && !errorMsg.isEmpty()) { %>
            <div class="error"><%= errorMsg %></div>
            <% } %>

            <% if (done) { %>
            <!-- Đặt lại thành công -->
            <div class="success">
                ✅ Mật khẩu đã được đặt lại thành công!
            </div>
            <div class="links">
                <a href="<%= request.getContextPath() %>/login">← Quay lại đăng nhập</a>
            </div>

            <% } else if (!step2) { %>
            <!-- Bước 1: Xác minh tên đăng nhập + SĐT -->
            <p class="subtitle">Nhập tên đăng nhập và số điện thoại đã đăng ký</p>
            <form method="post" action="<%= request.getContextPath() %>/forgot-password">
                <div class="field">
                    <label>Tên đăng nhập</label>
                    <input type="text" name="username"
                           value="<%= submittedUsername != null ? submittedUsername : "" %>"
                           required autofocus>
                </div>
                <div class="field">
                    <label>Số điện thoại</label>
                    <input type="text" name="phone"
                           value="<%= submittedPhone != null ? submittedPhone : "" %>"
                           required>
                </div>
                <button type="submit" class="btn">Xác minh</button>
            </form>

            <% } else { %>
            <!-- Bước 2: Đặt mật khẩu mới -->
            <p class="subtitle">Tài khoản: <strong><%= foundUser.getUsername() %></strong> — Nhập mật khẩu mới</p>
            <form method="post" action="<%= request.getContextPath() %>/forgot-password">
                <input type="hidden" name="action"  value="reset">
                <input type="hidden" name="userId"  value="<%= foundUser.getId() %>">
                <div class="field">
                    <label>Mật khẩu mới (tối thiểu 6 ký tự)</label>
                    <input type="password" name="newPassword" required autofocus>
                </div>
                <div class="field">
                    <label>Xác nhận mật khẩu mới</label>
                    <input type="password" name="confirmPassword" required>
                </div>
                <button type="submit" class="btn">Đặt lại mật khẩu</button>
            </form>
            <% } %>

            <% if (!done) { %>
            <div class="links">
                <a href="<%= request.getContextPath() %>/login">← Quay lại đăng nhập</a>
            </div>
            <% } %>
        </div>

    </body>
</html>
