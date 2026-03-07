<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.chungcu.model.User" %>
        <% String ctx=request.getContextPath(); User currentUser=(User) session.getAttribute("currentUser"); %>
            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <title>Trang quản trị</title>
                <style>
                    body {
                        font-family: 'Segoe UI', Tahoma, sans-serif;
                        margin: 0;
                        background: #ecf0f1;
                    }

                    .nav {
                        background: #34495e;
                        padding: 10px 20px;
                    }

                    .nav a {
                        color: white;
                        text-decoration: none;
                        margin-right: 20px;
                    }

                    .nav a:hover {
                        text-decoration: underline;
                    }

                    .container {
                        max-width: 900px;
                        margin: 30px auto;
                        padding: 0 20px;
                    }

                    .card {
                        background: white;
                        padding: 24px;
                        border-radius: 8px;
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
                        margin-bottom: 20px;
                    }

                    h1 {
                        color: #2c3e50;
                        margin-top: 0;
                    }

                    .menu-grid {
                        display: grid;
                        grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
                        gap: 16px;
                        margin-top: 16px;
                    }

                    .menu-item {
                        display: block;
                        background: #f4f6f7;
                        border: 1px solid #ddd;
                        border-radius: 8px;
                        padding: 18px 20px;
                        text-decoration: none;
                        color: #2c3e50;
                        transition: box-shadow 0.2s, background 0.2s;
                    }

                    .menu-item:hover {
                        background: #34495e;
                        color: white;
                        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
                    }

                    .menu-item .icon {
                        font-size: 1.8rem;
                        margin-bottom: 8px;
                    }

                    .menu-item .title {
                        font-weight: 600;
                        font-size: 1rem;
                    }

                    .menu-item .desc {
                        font-size: 0.85rem;
                        opacity: 0.75;
                        margin-top: 4px;
                    }
                </style>
            </head>

            <body>
                <jsp:include page="../common/header.jsp" />
                <div class="nav">
                    <a href="<%= ctx %>/admin/home">Trang chủ</a>
                    <a href="<%= ctx %>/admin/users">Người dùng</a>
                    <a href="<%= ctx %>/admin/apartments">Căn hộ</a>
                    <a href="<%= ctx %>/admin/blocks">Tòa nhà</a>
                </div>
                <div class="container">
                    <div class="card">
                        <h1>Quản trị hệ thống</h1>
                        <p>Chào mừng <strong>
                                <%= currentUser !=null ? currentUser.getFullName() : "" %>
                            </strong>. Chọn chức năng:</p>
                        <div class="menu-grid">
                            <a href="<%= ctx %>/admin/apartments" class="menu-item">
                                <div class="icon">🏠</div>
                                <div class="title">Quản lý Căn hộ</div>
                                <div class="desc">Xem thông tin chủ hộ, người thuê, thành viên sinh sống từng căn hộ.
                                </div>
                            </a>
                            <a href="<%= ctx %>/admin/users" class="menu-item">
                                <div class="icon">👤</div>
                                <div class="title">Quản lý Người dùng</div>
                                <div class="desc">Thêm, sửa, xóa tài khoản và phân quyền hệ thống.</div>
                            </a>
                            <a href="<%= ctx %>/admin/blocks" class="menu-item">
                                <div class="icon">🏢</div>
                                <div class="title">Quản lý Tòa nhà</div>
                                <div class="desc">Thêm, sửa, xóa thông tin các tòa nhà trong khu chung cư.</div>
                            </a>
                        </div>
                    </div>
                </div>
            </body>

            </html>