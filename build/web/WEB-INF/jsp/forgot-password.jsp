<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% String ctx=request.getContextPath(); String error=(String) request.getAttribute("error"); String
        successMsg=(String) request.getAttribute("successMsg"); com.chungcu.model.User
        foundUser=(com.chungcu.model.User) request.getAttribute("foundUser"); String submittedUsername=(String)
        request.getAttribute("submittedUsername"); String submittedPhone=(String)
        request.getAttribute("submittedPhone"); %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Quên mật khẩu - Quản lý chung cư</title>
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

                .success-box {
                    background: #d5f5e3;
                    border: 1px solid #a9dfbf;
                    border-radius: 8px;
                    padding: 20px;
                    text-align: center;
                    margin-bottom: 16px;
                }

                .success-box .label {
                    color: #1e8449;
                    font-size: 1rem;
                    font-weight: 600;
                    margin-bottom: 4px;
                }

                .hint {
                    font-size: 0.78rem;
                    color: #7f8c8d;
                    margin-top: 3px;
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
                <div class="icon">🔑</div>
                <h1>Quên mật khẩu</h1>

                <% if (error !=null && !error.isEmpty()) { %>
                    <div class="error">
                        <%= error %>
                    </div>
                    <% } %>

                        <% if (successMsg !=null) { %>
                            <!-- Đặt lại mật khẩu thành công -->
                            <div class="success-box">
                                <div class="label">✅ Mật khẩu đã được đặt lại thành công!</div>
                            </div>
                            <div class="links">
                                <a href="<%= ctx %>/login">← Đăng nhập ngay</a>
                            </div>

                            <% } else if (foundUser !=null) { %>
                                <!-- Đã xác minh → form nhập mật khẩu mới -->
                                <p class="subtitle">Tài khoản: <strong>
                                        <%= foundUser.getUsername() %>
                                    </strong> — <%= foundUser.getFullName() %>
                                </p>
                                <form method="post" action="<%= ctx %>/forgot-password"
                                    onsubmit="return validateResetForm(this)">
                                    <input type="hidden" name="action" value="reset">
                                    <input type="hidden" name="userId" value="<%= foundUser.getId() %>">
                                    <div class="field">
                                        <label>Mật khẩu mới *</label>
                                        <input type="password" name="newPassword" id="newPassword" required
                                            minlength="6" placeholder="Ít nhất 6 ký tự" autofocus>
                                        <div class="hint">Tối thiểu 6 ký tự, không được trùng mật khẩu cũ</div>
                                    </div>
                                    <div class="field">
                                        <label>Xác nhận mật khẩu mới *</label>
                                        <input type="password" name="confirmPassword" id="confirmPassword" required
                                            placeholder="Nhập lại mật khẩu mới">
                                    </div>
                                    <button type="submit" class="btn">🔒 Đặt lại mật khẩu</button>
                                </form>
                                <div class="links">
                                    <a href="<%= ctx %>/forgot-password">← Nhập lại thông tin khác</a>
                                </div>

                                <% } else { %>
                                    <!-- Form xác minh tài khoản -->
                                    <p class="subtitle">Nhập tên đăng nhập và số điện thoại đã đăng ký</p>
                                    <form method="post" action="<%= ctx %>/forgot-password">
                                        <div class="field">
                                            <label>Tên đăng nhập</label>
                                            <input type="text" name="username" required autofocus
                                                value="<%= submittedUsername != null ? submittedUsername : "" %>">
                                        </div>
                                        <div class="field">
                                            <label>Số điện thoại đã đăng ký</label>
                                            <input type="text" name="phone" required placeholder="VD: 0900000005"
                                                value="<%= submittedPhone != null ? submittedPhone : "" %>">
                                        </div>
                                        <button type="submit" class="btn">🔍 Xác minh tài khoản</button>
                                    </form>
                                    <div class="links">
                                        <a href="<%= ctx %>/login">← Quay lại đăng nhập</a>
                                        &nbsp;|&nbsp;
                                        <a href="<%= ctx %>/register">Đăng ký tài khoản mới</a>
                                    </div>
                                    <% } %>
            </div>

            <script>
                function validateResetForm(form) {
                    var newPw = document.getElementById('newPassword').value;
                    var conPw = document.getElementById('confirmPassword').value;
                    if (newPw.length < 6) {
                        alert('Mật khẩu mới phải có ít nhất 6 ký tự.');
                        return false;
                    }
                    if (newPw !== conPw) {
                        alert('Mật khẩu xác nhận không khớp.');
                        return false;
                    }
                    return true;
                }
            </script>
        </body>

        </html>