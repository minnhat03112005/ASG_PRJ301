<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% String ctx=request.getContextPath(); String error=(String) request.getAttribute("error"); String
        fUsername=(String) request.getAttribute("fUsername"); String fFullName=(String)
        request.getAttribute("fFullName"); String fPhone=(String) request.getAttribute("fPhone"); String fEmail=(String)
        request.getAttribute("fEmail"); if (fUsername==null) fUsername="" ; if (fFullName==null) fFullName="" ; if
        (fPhone==null) fPhone="" ; if (fEmail==null) fEmail="" ; %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Đăng ký tài khoản - Quản lý chung cư</title>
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
                    padding: 20px 0;
                }

                .box {
                    background: white;
                    padding: 40px;
                    border-radius: 12px;
                    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
                    width: 100%;
                    max-width: 420px;
                }

                h1 {
                    margin: 0 0 8px 0;
                    color: #2c3e50;
                    font-size: 1.5rem;
                    text-align: center;
                }

                .subtitle {
                    text-align: center;
                    color: #7f8c8d;
                    font-size: 0.9rem;
                    margin-bottom: 24px;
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
                input[type="password"],
                input[type="email"] {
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
                    background: #27ae60;
                    color: white;
                    border: none;
                    border-radius: 6px;
                    font-size: 1rem;
                    cursor: pointer;
                    font-weight: 600;
                }

                .btn:hover {
                    background: #1e8449;
                }

                .error {
                    color: #c0392b;
                    background: #fadbd8;
                    padding: 10px;
                    border-radius: 6px;
                    margin-bottom: 16px;
                    font-size: 0.9rem;
                }

                .note {
                    background: #eaf4fb;
                    border-left: 3px solid #2980b9;
                    padding: 8px 12px;
                    border-radius: 4px;
                    font-size: 0.85rem;
                    color: #1a5276;
                    margin-bottom: 16px;
                }

                .required {
                    color: #c0392b;
                }

                .links {
                    margin-top: 20px;
                    text-align: center;
                    font-size: 0.88rem;
                }

                .links a {
                    color: #2980b9;
                    text-decoration: none;
                }

                .links a:hover {
                    text-decoration: underline;
                }

                .icon {
                    text-align: center;
                    font-size: 2.5rem;
                    margin-bottom: 12px;
                }
            </style>
        </head>

        <body>
            <div class="box">
                <div class="icon">📝</div>
                <h1>Đăng ký tài khoản</h1>
                <p class="subtitle">Tạo tài khoản cư dân mới</p>

                <% if (error !=null && !error.isEmpty()) { %>
                    <div class="error">
                        <%= error %>
                    </div>
                    <% } %>

                        <div class="note">
                            Tài khoản đăng ký sẽ có vai trò <strong>Chủ căn hộ</strong>.
                            Liên hệ Ban quản lý để được phân quyền căn hộ.
                        </div>

                        <form method="post" action="<%= ctx %>/register">
                            <div class="field">
                                <label>Tên đăng nhập <span class="required">*</span></label>
                                <input type="text" name="username" required autofocus placeholder="Tối thiểu 4 ký tự"
                                    value="<%= fUsername %>">
                            </div>
                            <div class="field">
                                <label>Mật khẩu <span class="required">*</span></label>
                                <input type="password" name="password" required placeholder="Tối thiểu 6 ký tự">
                            </div>
                            <div class="field">
                                <label>Họ và tên <span class="required">*</span></label>
                                <input type="text" name="fullName" required placeholder="Nguyễn Văn A"
                                    value="<%= fFullName %>">
                            </div>
                            <div class="field">
                                <label>Số điện thoại <span class="required">*</span></label>
                                <input type="text" name="phone" required placeholder="0900000000" value="<%= fPhone %>">
                            </div>
                            <div class="field">
                                <label>Email</label>
                                <input type="email" name="email" placeholder="example@email.com" value="<%= fEmail %>">
                            </div>
                            <button type="submit" class="btn">✅ Đăng ký tài khoản</button>
                        </form>

                        <div class="links">
                            <a href="<%= ctx %>/login">← Đã có tài khoản? Đăng nhập</a>
                            &nbsp;|&nbsp;
                            <a href="<%= ctx %>/forgot-password">Quên mật khẩu?</a>
                        </div>
            </div>
        </body>

        </html>