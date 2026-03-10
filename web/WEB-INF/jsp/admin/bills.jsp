<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.MonthlyBill" %>
            <%@ page import="com.chungcu.model.Apartment" %>
                <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); List<MonthlyBill> bills
                    = (List<MonthlyBill>) request.getAttribute("bills");
                        List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
                                %>
                                <!DOCTYPE html>
                                <html lang="vi">

                                <head>
                                    <meta charset="UTF-8">
                                    <title>Quản lý Hóa đơn | Apartment Pro</title>
                                    <link rel="stylesheet"
                                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                    <style>
                                        :root {
                                            --primary-color: #f39c12;
                                            --bg-color: #f4f7f6;
                                            --success: #27ae60;
                                            --danger: #e74c3c;
                                        }

                                        body {
                                            font-family: 'Segoe UI', sans-serif;
                                            margin: 0;
                                            display: flex;
                                            background: var(--bg-color);
                                            min-height: 100vh;
                                        }

                                        .main-content {
                                            flex-grow: 1;
                                            display: flex;
                                            flex-direction: column;
                                            min-width: 0;
                                        }

                                        .container {
                                            padding: 25px;
                                        }

                                        /* Card & Table */
                                        .card {
                                            background: white;
                                            padding: 20px;
                                            border-radius: 10px;
                                            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
                                        }

                                        .card-header {
                                            display: flex;
                                            justify-content: space-between;
                                            align-items: center;
                                            margin-bottom: 20px;
                                            gap: 10px;
                                        }

                                        .search-box {
                                            position: relative;
                                        }

                                        .search-box input {
                                            padding: 8px 35px 8px 15px;
                                            border-radius: 20px;
                                            border: 1px solid #ddd;
                                            width: 280px;
                                        }

                                        .search-box i {
                                            position: absolute;
                                            right: 12px;
                                            top: 10px;
                                            color: #999;
                                        }

                                        table {
                                            width: 100%;
                                            border-collapse: collapse;
                                        }

                                        th {
                                            background: #f8f9fa;
                                            padding: 12px;
                                            text-align: left;
                                            border-bottom: 2px solid #eee;
                                            color: #666;
                                            font-size: 13px;
                                        }

                                        td {
                                            padding: 12px;
                                            border-bottom: 1px solid #eee;
                                            font-size: 14px;
                                        }

                                        /* Fee breakdown style */
                                        .fee-detail {
                                            display: block;
                                            font-size: 12px;
                                            color: #7f8c8d;
                                            margin-bottom: 2px;
                                        }

                                        .total-amount {
                                            font-weight: bold;
                                            color: var(--danger);
                                            font-size: 15px;
                                        }

                                        /* Status Badges */
                                        .badge {
                                            padding: 4px 10px;
                                            border-radius: 4px;
                                            font-size: 11px;
                                            font-weight: bold;
                                        }

                                        .status-paid {
                                            background: #e8f5e9;
                                            color: #2e7d32;
                                        }

                                        .status-unpaid {
                                            background: #fff5f5;
                                            color: #c0392b;
                                        }

                                        .btn {
                                            padding: 8px 15px;
                                            border: none;
                                            border-radius: 6px;
                                            cursor: pointer;
                                            font-size: 12px;
                                            display: inline-flex;
                                            align-items: center;
                                            gap: 6px;
                                            transition: 0.2s;
                                        }

                                        .btn-create {
                                            background: var(--primary-color);
                                            color: white;
                                            text-decoration: none;
                                        }

                                        .btn-create:hover {
                                            background: #e67e22;
                                        }

                                        .btn-confirm {
                                            background: #ebfbee;
                                            color: #27ae60;
                                            border: 1px solid #27ae60;
                                        }

                                        .btn-confirm:hover {
                                            background: #27ae60;
                                            color: white;
                                        }

                                        /* Modal */
                                        .modal {
                                            display: none;
                                            position: fixed;
                                            z-index: 1000;
                                            left: 0;
                                            top: 0;
                                            width: 100%;
                                            height: 100%;
                                            background: rgba(0, 0, 0, 0.5);
                                            backdrop-filter: blur(3px);
                                        }

                                        .modal-content {
                                            background: white;
                                            margin: 5% auto;
                                            padding: 25px;
                                            width: 500px;
                                            border-radius: 12px;
                                            box-shadow: 0 5px 30px rgba(0, 0, 0, 0.2);
                                        }

                                        .form-group {
                                            margin-bottom: 15px;
                                        }

                                        .form-group label {
                                            display: block;
                                            margin-bottom: 5px;
                                            font-weight: 600;
                                            font-size: 13px;
                                            color: #444;
                                        }

                                        .form-group input,
                                        .form-group select {
                                            width: 100%;
                                            padding: 10px;
                                            border: 1px solid #ddd;
                                            border-radius: 6px;
                                            box-sizing: border-box;
                                        }

                                        .total-preview {
                                            background: #fdf2e9;
                                            padding: 15px;
                                            border-radius: 8px;
                                            border: 1px dashed #f39c12;
                                            margin-top: 15px;
                                        }
                                    </style>
                                </head>

                                <body>

                                    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

                                    <div class="main-content">
                                        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

                                        <div class="container">
                                            <% if (msg !=null) { %>
                                                <div
                                                    style="background:#d4edda; color:#155724; padding:12px; margin-bottom:15px; border-radius:8px; border-left: 5px solid var(--success);">
                                                    <i class="fas fa-check-circle"></i>
                                                    <%= msg %>
                                                </div>
                                                <% } %>

                                                    <div class="card">
                                                        <div class="card-header">
                                                            <h2 style="margin:0;"><i class="fas fa-file-invoice-dollar"
                                                                    style="color: var(--primary-color);"></i> Quản lý
                                                                Hóa đơn</h2>
                                                            <div style="display: flex; gap: 10px;">
                                                                <div class="search-box">
                                                                    <input type="text" id="userSearch"
                                                                        placeholder="Tìm số phòng, trạng thái..."
                                                                        onkeyup="filterTable()">
                                                                    <i class="fas fa-search"></i>
                                                                </div>
                                                                <button onclick="openBillModal()"
                                                                    class="btn btn-create">
                                                                    <i class="fas fa-plus"></i> Tạo hóa đơn mới
                                                                </button>
                                                            </div>
                                                        </div>

                                                        <div style="overflow-x: auto;">
                                                            <table id="userTable">
                                                                <thead>
                                                                    <tr>
                                                                        <th>Căn hộ</th>
                                                                        <th>Kỳ hạn</th>
                                                                        <th>Chi tiết phí (VNĐ)</th>
                                                                        <th>Tổng cộng</th>
                                                                        <th>Trạng thái</th>
                                                                        <th style="text-align: right;">Thao tác</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% if (bills !=null) { for (MonthlyBill b : bills) {
                                                                        %>
                                                                        <tr class="user-row">
                                                                            <td><strong>Phòng <%= b.getApartment()
                                                                                        !=null ?
                                                                                        b.getApartment().getDisplayName()
                                                                                        : "N/A" %></strong></td>
                                                                            <td>Tháng <%= b.getMonth() %>/<%=
                                                                                        b.getYear() %>
                                                                            </td>
                                                                            <td>
                                                                                <span class="fee-detail">Dịch vụ: <%=
                                                                                        String.format("%,.0f",
                                                                                        b.getServiceFee()) %></span>
                                                                                <span class="fee-detail">Tiền nước: <%=
                                                                                        String.format("%,.0f",
                                                                                        b.getWaterFee()) %></span>
                                                                                <span class="fee-detail">Gửi xe: <%=
                                                                                        String.format("%,.0f",
                                                                                        b.getParkingFee()) %></span>
                                                                            </td>
                                                                            <td><span class="total-amount">
                                                                                    <%= String.format("%,.0f",
                                                                                        b.getTotal()) %> đ
                                                                                </span></td>
                                                                            <td>
                                                                                <span class="badge <%= (" Đã thanh
                                                                                    toán".equals(b.getStatus())
                                                                                    || "Da thanh toan"
                                                                                    .equals(b.getStatus()))
                                                                                    ? "status-paid" : "status-unpaid"
                                                                                    %>">
                                                                                    <%= ("Đã thanh
                                                                                        toán".equals(b.getStatus())
                                                                                        || "Da thanh toan"
                                                                                        .equals(b.getStatus()))
                                                                                        ? "Đã thanh toán"
                                                                                        : "Chưa thanh toán" %>
                                                                                </span>
                                                                            </td>
                                                                            <td style="text-align: right;">
                                                                                <% if ("Chưa thanh
                                                                                    toán".equals(b.getStatus())
                                                                                    || "Chua thanh toan"
                                                                                    .equals(b.getStatus())) { %>
                                                                                    <form
                                                                                        action="<%= ctx %>/management/bills"
                                                                                        method="post"
                                                                                        style="display:inline;">
                                                                                        <input type="hidden"
                                                                                            name="action"
                                                                                            value="updateStatus">
                                                                                        <input type="hidden" name="id"
                                                                                            value="<%= b.getId() %>">
                                                                                        <button type="submit"
                                                                                            class="btn btn-confirm"
                                                                                            title="Xác nhận thanh toán">
                                                                                            <i class="fas fa-check"></i>
                                                                                            Xác nhận thu
                                                                                        </button>
                                                                                    </form>
                                                                                    <% } %>
                                                                                        <button class="btn"
                                                                                            style="color: #3498db; background: none;"><i
                                                                                                class="fas fa-print"></i></button>
                                                                            </td>
                                                                        </tr>
                                                                        <% }} %>
                                                                </tbody>
                                                            </table>
                                                        </div>

                                                        <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                                                    </div>
                                        </div>
                                    </div>

                                    <div id="billModal" class="modal">
                                        <div class="modal-content">
                                            <h3
                                                style="margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 15px;">
                                                Lập hóa đơn hàng tháng</h3>
                                            <form action="<%= ctx %>/management/bills" method="post">
                                                <input type="hidden" name="action" value="add">

                                                <div class="form-group">
                                                    <label>Chọn căn hộ *</label>
                                                    <select name="apartment_id" id="aptSelect"
                                                        onchange="calculateServiceFee()" required>
                                                        <option value="">-- Chọn phòng --</option>
                                                        <% if (apartments !=null) { for (Apartment a : apartments) { %>
                                                            <option value="<%= a.getId() %>"
                                                                data-area="<%= a.getArea() %>">
                                                                <%= a.getDisplayName() %> (<%= a.getArea() %> m²)
                                                            </option>
                                                            <% }} %>
                                                    </select>
                                                </div>

                                                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                                                    <div class="form-group">
                                                        <label>Tháng</label>
                                                        <select name="month">
                                                            <% for(int i=1; i<=12; i++) { %>
                                                                <option value="<%= i %>" <%=(i==3)?"selected":"" %>
                                                                    >Tháng <%= i %>
                                                                </option>
                                                                <% } %>
                                                        </select>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Năm</label>
                                                        <input type="number" name="year" value="2026">
                                                    </div>
                                                </div>

                                                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                                                    <div class="form-group">
                                                        <label>Phí dịch vụ (15k/m²)</label>
                                                        <input type="number" name="service_fee" id="service_fee"
                                                            readonly>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Tiền nước (VNĐ)</label>
                                                        <input type="number" name="water_fee" id="water_fee"
                                                            oninput="sumTotal()" value="0">
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label>Phí gửi xe (VNĐ)</label>
                                                    <input type="number" name="parking_fee" id="parking_fee"
                                                        oninput="sumTotal()" value="0">
                                                </div>

                                                <div class="total-preview">
                                                    <div
                                                        style="display: flex; justify-content: space-between; font-weight: bold; align-items: center;">
                                                        <span style="color: #666;">TỔNG THANH TOÁN:</span>
                                                        <span id="total_display"
                                                            style="color: var(--danger); font-size: 1.2rem;">0 đ</span>
                                                        <input type="hidden" name="total" id="total_val">
                                                    </div>
                                                </div>

                                                <div
                                                    style="margin-top: 20px; display: flex; justify-content: flex-end; gap: 10px;">
                                                    <button type="button" onclick="closeBillModal()" class="btn"
                                                        style="background: #eee; color: #555;">Hủy bỏ</button>
                                                    <button type="submit" class="btn btn-create"
                                                        style="background: var(--success);">
                                                        <i class="fas fa-save"></i> Lưu & Xuất HĐ
                                                    </button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <script>
                                        function filterTable() {
                                            const input = document.getElementById("userSearch").value.trim().toLowerCase();
                                            const rows = document.querySelectorAll("#userTable tbody tr.user-row");

                                            rows.forEach(row => {
                                                const text = row.textContent.toLowerCase();
                                                row.setAttribute("data-filtered", text.includes(input) ? "true" : "false");
                                            });

                                            if (typeof currentPg !== 'undefined') currentPg = 1;
                                            if (typeof initPagination === 'function') initPagination();
                                        }

                                        window.addEventListener('DOMContentLoaded', () => {
                                            if (typeof initPagination === 'function') initPagination();
                                        });

                                        function openBillModal() { document.getElementById('billModal').style.display = 'block'; }
                                        function closeBillModal() { document.getElementById('billModal').style.display = 'none'; }

                                        function calculateServiceFee() {
                                            const select = document.getElementById('aptSelect');
                                            const area = select.options[select.selectedIndex].getAttribute('data-area');
                                            if (area) {
                                                document.getElementById('service_fee').value = area * 15000;
                                                sumTotal();
                                            }
                                        }

                                        function sumTotal() {
                                            const s = parseFloat(document.getElementById('service_fee').value) || 0;
                                            const w = parseFloat(document.getElementById('water_fee').value) || 0;
                                            const p = parseFloat(document.getElementById('parking_fee').value) || 0;
                                            const total = s + w + p;

                                            document.getElementById('total_val').value = total;
                                            document.getElementById('total_display').innerText = new Intl.NumberFormat('vi-VN').format(total) + " đ";
                                        }

                                        window.onclick = function (event) {
                                            let modal = document.getElementById('billModal');
                                            if (event.target == modal) closeBillModal();
                                        }
                                    </script>
                                </body>

                                </html>
<<<<<<< HEAD
=======
=======
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.MonthlyBill" %>
<%@ page import="com.chungcu.model.Apartment" %>
<% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); List<MonthlyBill> bills
    = (List<MonthlyBill>) request.getAttribute("bills");
        List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
%>
<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Quản lý Hóa đơn | Apartment Pro</title>
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --primary-color: #f39c12;
                --bg-color: #f4f7f6;
                --success: #27ae60;
                --danger: #e74c3c;
            }

            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                display: flex;
                background: var(--bg-color);
                min-height: 100vh;
            }

            .main-content {
                flex-grow: 1;
                display: flex;
                flex-direction: column;
                min-width: 0;
            }

            .container {
                padding: 25px;
            }

            /* Card & Table */
            .card {
                background: white;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            }

            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                gap: 10px;
            }

            .search-box {
                position: relative;
            }

            .search-box input {
                padding: 8px 35px 8px 15px;
                border-radius: 20px;
                border: 1px solid #ddd;
                width: 280px;
            }

            .search-box i {
                position: absolute;
                right: 12px;
                top: 10px;
                color: #999;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                background: #f8f9fa;
                padding: 12px;
                text-align: left;
                border-bottom: 2px solid #eee;
                color: #666;
                font-size: 13px;
            }

            td {
                padding: 12px;
                border-bottom: 1px solid #eee;
                font-size: 14px;
            }

            /* Fee breakdown style */
            .fee-detail {
                display: block;
                font-size: 12px;
                color: #7f8c8d;
                margin-bottom: 2px;
            }

            .total-amount {
                font-weight: bold;
                color: var(--danger);
                font-size: 15px;
            }

            /* Status Badges */
            .badge {
                padding: 4px 10px;
                border-radius: 4px;
                font-size: 11px;
                font-weight: bold;
            }

            .status-paid {
                background: #e8f5e9;
                color: #2e7d32;
            }

            .status-unpaid {
                background: #fff5f5;
                color: #c0392b;
            }

            .btn {
                padding: 8px 15px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 12px;
                display: inline-flex;
                align-items: center;
                gap: 6px;
                transition: 0.2s;
            }

            .btn-create {
                background: var(--primary-color);
                color: white;
                text-decoration: none;
            }

            .btn-create:hover {
                background: #e67e22;
            }

            .btn-confirm {
                background: #ebfbee;
                color: #27ae60;
                border: 1px solid #27ae60;
            }

            .btn-confirm:hover {
                background: #27ae60;
                color: white;
            }

            /* Modal */
            .modal {
                display: none;
                position: fixed;
                z-index: 1000;
                left: 0;
                top: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.5);
                backdrop-filter: blur(3px);
            }

            .modal-content {
                background: white;
                margin: 5% auto;
                padding: 25px;
                width: 500px;
                border-radius: 12px;
                box-shadow: 0 5px 30px rgba(0, 0, 0, 0.2);
            }

            .form-group {
                margin-bottom: 15px;
            }

            .form-group label {
                display: block;
                margin-bottom: 5px;
                font-weight: 600;
                font-size: 13px;
                color: #444;
            }

            .form-group input,
            .form-group select {
                width: 100%;
                padding: 10px;
                border: 1px solid #ddd;
                border-radius: 6px;
                box-sizing: border-box;
            }

            .total-preview {
                background: #fdf2e9;
                padding: 15px;
                border-radius: 8px;
                border: 1px dashed #f39c12;
                margin-top: 15px;
            }
        </style>
    </head>

    <body>

        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

            <div class="container">
                <% if (msg !=null) { %>
                <div
                    style="background:#d4edda; color:#155724; padding:12px; margin-bottom:15px; border-radius:8px; border-left: 5px solid var(--success);">
                    <i class="fas fa-check-circle"></i>
                    <%= msg %>
                </div>
                <% } %>

                <div class="card">
                    <div class="card-header">
                        <h2 style="margin:0;">
                            <i class="fas fa-file-invoice-dollar" style="color: var(--primary-color);"></i> Quản lý Hóa đơn</h2>
                        <div style="display: flex; gap: 10px;">
                            <div class="search-box">
                                <input type="text" id="userSearch"
                                       placeholder="Tìm số phòng, trạng thái..."
                                       onkeyup="filterTable()">
                                <i class="fas fa-search"></i>
                            </div>
                            <button onclick="openBillModal()"
                                    class="btn btn-create">
                                <i class="fas fa-plus"></i> Tạo hóa đơn mới
                            </button>
                        </div>
                    </div>

                    <div style="overflow-x: auto;">
                        <table id="userTable">
                            <thead>
                                <tr>
                                    <th>Căn hộ</th>
                                    <th>Kỳ hạn</th>
                                    <th>Chi tiết phí (VNĐ)</th>
                                    <th>Tổng cộng</th>
                                    <th>Trạng thái</th>
                                    <th style="text-align: right;">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (bills !=null) { for (MonthlyBill b : bills) {
                                %>
                                <tr class="user-row">
                                    <td><strong>Phòng <%= b.getApartment()
                                                !=null ?
                                                b.getApartment().getDisplayName()
                                                : "N/A" %></strong></td>
                                    <td>Tháng <%= b.getMonth() %>/<%=
                                                                                        b.getYear() %>
                                    </td>
                                    <td>
                                        <span class="fee-detail">Dịch vụ: <%=
                                                String.format("%,.0f",
                                                b.getServiceFee()) %></span>
                                        <span class="fee-detail">Tiền nước: <%=
                                                String.format("%,.0f",
                                                b.getWaterFee()) %></span>
                                        <span class="fee-detail">Gửi xe: <%=
                                                String.format("%,.0f",
                                                b.getParkingFee()) %></span>
                                    </td>
                                    <td><span class="total-amount">
                                            <%= String.format("%,.0f",
                                                                                        b.getTotal()) %> đ
                                        </span></td>
                                    <td>
                                        <span class="badge <%= (" Đã thanh
                                            toán".equals(b.getStatus())
                                            || "Da thanh toan"
                                            .equals(b.getStatus()))
                                            ? "status-paid" : "status-unpaid"
                                              %>">
                                            <%= ("Đã thanh
                                                toán".equals(b.getStatus())
                                                || "Da thanh toan"
                                                .equals(b.getStatus()))
                                                ? "Đã thanh toán"
                                                : "Chưa thanh toán" %>
                                        </span>
                                    </td>
                                    <td style="text-align: right;">
                                        <% if ("Chưa thanh
                                            toán".equals(b.getStatus())
                                            || "Chua thanh toan"
                                            .equals(b.getStatus())) { %>
                                        <form
                                            action="<%= ctx %>/management/bills"
                                            method="post"
                                            style="display:inline;">
                                            <input type="hidden"
                                                   name="action"
                                                   value="updateStatus">
                                            <input type="hidden" name="id"
                                                   value="<%= b.getId() %>">
                                            <button type="submit"
                                                    class="btn btn-confirm"
                                                    title="Xác nhận thanh toán">
                                                <i class="fas fa-check"></i>
                                                Xác nhận thu
                                            </button>
                                        </form>
                                        <% } %>
                                        <button class="btn"
                                                style="color: #3498db; background: none;"><i
                                                class="fas fa-print"></i></button>
                                    </td>
                                </tr>
                                <% }} %>
                            </tbody>
                        </table>
                    </div>

                    <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                </div>
            </div>
        </div>

        <div id="billModal" class="modal">
            <div class="modal-content">
                <h3
                    style="margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 15px;">
                    Lập hóa đơn hàng tháng</h3>
                <form action="<%= ctx %>/management/bills" method="post">
                    <input type="hidden" name="action" value="add">

                    <div class="form-group">
                        <label>Chọn căn hộ *</label>
                        <select name="apartment_id" id="aptSelect"
                                onchange="calculateServiceFee()" required>
                            <option value="">-- Chọn phòng --</option>
                            <% if (apartments !=null) { for (Apartment a : apartments) { %>
                            <option value="<%= a.getId() %>"
                                    data-area="<%= a.getArea() %>">
                                <%= a.getDisplayName() %> (<%= a.getArea() %> m²)
                            </option>
                            <% }} %>
                        </select>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                        <div class="form-group">
                            <label>Tháng</label>
                            <select name="month">
                                <% for(int i=1; i<=12; i++) { %>
                                <option value="<%= i %>" <%=(i==3)?"selected":"" %>
                                        >Tháng <%= i %>
                                </option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Năm</label>
                            <input type="number" name="year" value="2026">
                        </div>
                    </div>

                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                        <div class="form-group">
                            <label>Phí dịch vụ (15k/m²)</label>
                            <input type="number" name="service_fee" id="service_fee"
                                   readonly>
                        </div>
                        <div class="form-group">
                            <label>Tiền nước (VNĐ)</label>
                            <input type="number" name="water_fee" id="water_fee"
                                   oninput="sumTotal()" value="0">
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Phí gửi xe (VNĐ)</label>
                        <input type="number" name="parking_fee" id="parking_fee"
                               oninput="sumTotal()" value="0">
                    </div>

                    <div class="total-preview">
                        <div
                            style="display: flex; justify-content: space-between; font-weight: bold; align-items: center;">
                            <span style="color: #666;">TỔNG THANH TOÁN:</span>
                            <span id="total_display"
                                  style="color: var(--danger); font-size: 1.2rem;">0 đ</span>
                            <input type="hidden" name="total" id="total_val">
                        </div>
                    </div>

                    <div
                        style="margin-top: 20px; display: flex; justify-content: flex-end; gap: 10px;">
                        <button type="button" onclick="closeBillModal()" class="btn"
                                style="background: #eee; color: #555;">Hủy bỏ</button>
                        <button type="submit" class="btn btn-create"
                                style="background: var(--success);">
                            <i class="fas fa-save"></i> Lưu & Xuất HĐ
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <script>
            function filterTable() {
                const input = document.getElementById("userSearch").value.trim().toLowerCase();
                const rows = document.querySelectorAll("#userTable tbody tr.user-row");

                rows.forEach(row => {
                    const text = row.textContent.toLowerCase();
                    row.setAttribute("data-filtered", text.includes(input) ? "true" : "false");
                });

                if (typeof currentPg !== 'undefined')
                    currentPg = 1;
                if (typeof initPagination === 'function')
                    initPagination();
            }

            window.addEventListener('DOMContentLoaded', () => {
                if (typeof initPagination === 'function')
                    initPagination();
            });

            function openBillModal() {
                document.getElementById('billModal').style.display = 'block';
            }
            function closeBillModal() {
                document.getElementById('billModal').style.display = 'none';
            }

            function calculateServiceFee() {
                const select = document.getElementById('aptSelect');
                const area = select.options[select.selectedIndex].getAttribute('data-area');
                if (area) {
                    document.getElementById('service_fee').value = area * 15000;
                    sumTotal();
                }
            }

            function sumTotal() {
                const s = parseFloat(document.getElementById('service_fee').value) || 0;
                const w = parseFloat(document.getElementById('water_fee').value) || 0;
                const p = parseFloat(document.getElementById('parking_fee').value) || 0;
                const total = s + w + p;

                document.getElementById('total_val').value = total;
                document.getElementById('total_display').innerText = new Intl.NumberFormat('vi-VN').format(total) + " đ";
            }

            window.onclick = function (event) {
                let modal = document.getElementById('billModal');
                if (event.target == modal)
                    closeBillModal();
            }
        </script>
    </body>

</html>
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
