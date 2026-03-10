<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Đăng ký tài khoản - Quản lý chung cư</title>
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
                font-family: 'Segoe UI', Tahoma, sans-serif;
            }

            body {
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
<<<<<<< HEAD
                background: url("../../../images/apartment.jpg") no-repeat center center fixed;
                background-size: cover;
                padding: 30px 0;
=======
<<<<<<< HEAD
                background: url("../../../images/apartment.jpg") no-repeat center center fixed;
                background-size: cover;
                padding: 30px 0;
=======
                background: url("images/apartment.jpg") no-repeat center center fixed;
                background-size: cover;
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
            }

            .overlay {
                position: fixed;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.45);
            }

            .container {
                position: relative;
                z-index: 2;
                width: 100%;
                max-width: 460px;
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
                margin-bottom: 16px;
                text-align: left;
            }

            .field label {
                display: block;
                margin-bottom: 6px;
                font-size: 0.9rem;
            }

            .optional-tag {
                font-size: 0.75rem;
                opacity: 0.7;
                margin-left: 4px;
            }

            input[type="text"],
            input[type="password"],
            input[type="email"] {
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

            .hint {
                font-size: 0.78rem;
                opacity: 0.7;
                margin-top: 4px;
            }
        </style>
    </head>

    <body>

        <% String errorMsg=(String) request.getAttribute("error"); String fUsername=(String)
            request.getAttribute("fUsername"); String fFullName=(String) request.getAttribute("fFullName"); String
            fPhone=(String) request.getAttribute("fPhone"); String fEmail=(String) request.getAttribute("fEmail"); %>

            <div class="overlay"></div>

            <div class="container">
                <h1>Đăng ký tài khoản</h1>
                <p class="subtitle">Tạo tài khoản chủ căn hộ mới</p>

                <% if (errorMsg !=null && !errorMsg.isEmpty()) { %>
                    <div class="error">
                        <%= errorMsg %>
                    </div>
                    <% } %>

                        <form method="post" action="<%= request.getContextPath() %>/register">

                            <div class="field">
                                <label>Tên đăng nhập <span style="color:#f0b27a">*</span></label>
                                <input type="text" name="username" value="<%= fUsername != null ? fUsername : "" %>"
                                    required autofocus maxlength="50">
                                <p class="hint">Tối thiểu 4 ký tự</p>
                            </div>

                            <div class="field">
                                <label>Mật khẩu <span style="color:#f0b27a">*</span></label>
                                <input type="password" name="password" required maxlength="100">
                                <p class="hint">Tối thiểu 6 ký tự</p>
                            </div>

                            <div class="field">
                                <label>Họ và tên <span style="color:#f0b27a">*</span></label>
                                <input type="text" name="fullName" value="<%= fFullName != null ? fFullName : "" %>"
                                    required maxlength="100">
                            </div>

                            <div class="field">
                                <label>Số điện thoại <span style="color:#f0b27a">*</span></label>
                                <input type="text" name="phone" value="<%= fPhone != null ? fPhone : "" %>" required
                                    maxlength="20">
                            </div>

                            <div class="field">
                                <label>Email <span class="optional-tag">(không bắt buộc)</span></label>
                                <input type="email" name="email" value="<%= fEmail != null ? fEmail : "" %>"
                                    maxlength="100">
                            </div>

                            <button type="submit" class="btn">Đăng ký</button>
                        </form>

                        <div class="links">
                            Đã có tài khoản? <a href="<%= request.getContextPath() %>/login">Đăng nhập</a>
                        </div>
            </div>

    </body>

    </html>