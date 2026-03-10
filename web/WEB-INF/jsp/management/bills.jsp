<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
﻿<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.chungcu.model.MonthlyBill" %>
            <%@ page import="com.chungcu.model.Apartment" %>
                <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); String
                    err=request.getParameter("err"); List<MonthlyBill> bills = (List<MonthlyBill>)
                        request.getAttribute("bills");
                        List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
                                %>
                                <!DOCTYPE html>
                                <html lang="vi">

                                <head>
                                    <meta charset="UTF-8">
                                    <title>Quản lý Hóa đơn</title>
                                    <link rel="stylesheet"
                                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                    <style>
                                        :root {
                                            --primary: #f39c12;
                                            --bg: #f4f7f6;
                                            --success: #27ae60;
                                            --danger: #e74c3c;
                                        }

                                        body {
                                            font-family: 'Segoe UI', sans-serif;
                                            margin: 0;
                                            display: flex;
                                            background: var(--bg);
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

                                        .card {
                                            background: white;
                                            padding: 20px;
                                            border-radius: 10px;
                                            box-shadow: 0 2px 10px rgba(0, 0, 0, .05);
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
                                            width: 250px;
                                            font-size: 13px;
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
                                            vertical-align: middle;
                                        }

                                        .fee-item {
                                            display: block;
                                            font-size: 12px;
                                            color: #7f8c8d;
                                            line-height: 1.7;
                                        }

                                        .total-amount {
                                            font-weight: bold;
                                            color: var(--danger);
                                        }

                                        .badge {
                                            padding: 4px 10px;
                                            border-radius: 4px;
                                            font-size: 11px;
                                            font-weight: bold;
                                            white-space: nowrap;
                                        }

                                        .paid {
                                            background: #e8f5e9;
                                            color: #2e7d32;
                                        }

                                        .unpaid {
                                            background: #fff5f5;
                                            color: #c0392b;
                                        }

                                        .btn {
                                            padding: 7px 13px;
                                            border: none;
                                            border-radius: 5px;
                                            cursor: pointer;
                                            font-size: 12px;
                                            text-decoration: none;
                                            display: inline-flex;
                                            align-items: center;
                                            gap: 5px;
                                            transition: .15s;
                                        }

                                        .btn-add {
                                            background: var(--primary);
                                            color: white;
                                        }

                                        .btn-action {
                                            background: #f8f9fa;
                                            border: 1px solid #ddd;
                                            color: #555;
                                        }

                                        .btn-action:hover {
                                            background: #eee;
                                        }

                                        .modal-overlay {
                                            display: none;
                                            position: fixed;
                                            z-index: 999;
                                            inset: 0;
                                            background: rgba(0, 0, 0, .5);
                                            justify-content: center;
                                            align-items: center;
                                        }

                                        .modal-overlay.open {
                                            display: flex;
                                        }

                                        .modal-box {
                                            background: white;
                                            padding: 28px;
                                            width: 500px;
                                            max-width: 95vw;
                                            border-radius: 12px;
                                            box-shadow: 0 10px 40px rgba(0, 0, 0, .25);
                                        }

                                        .modal-box h3 {
                                            margin: 0 0 18px;
                                            padding-bottom: 12px;
                                            border-bottom: 1px solid #eee;
                                            font-size: 16px;
                                        }

                                        .form-group {
                                            margin-bottom: 14px;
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
                                            padding: 9px 10px;
                                            border: 1px solid #ddd;
                                            border-radius: 6px;
                                            box-sizing: border-box;
                                            font-size: 14px;
                                        }

                                        .form-group input[readonly] {
                                            background: #f5f5f5;
                                            cursor: not-allowed;
                                            color: #888;
                                        }

                                        .total-box {
                                            background: #fdf2e9;
                                            padding: 14px;
                                            border-radius: 8px;
                                            margin-bottom: 16px;
                                            display: flex;
                                            justify-content: space-between;
                                            align-items: center;
                                        }

                                        .alert {
                                            padding: 10px 14px;
                                            border-radius: 6px;
                                            margin-bottom: 15px;
                                            font-size: 14px;
                                        }

                                        .alert-success {
                                            background: #d4edda;
                                            color: #155724;
                                        }

                                        .alert-danger {
                                            background: #f8d7da;
                                            color: #721c24;
                                        }
                                    </style>
                                </head>

                                <body>
                                    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
                                    <div class="main-content">
                                        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />
                                        <div class="container">

                                            <% if (msg !=null && !msg.isEmpty()) { %>
                                                <div class="alert alert-success"><i class="fas fa-check-circle"></i>
                                                    <%= msg %>
                                                </div>
                                                <% } %>
                                                    <% if (err !=null && !err.isEmpty()) { %>
                                                        <div class="alert alert-danger"><i
                                                                class="fas fa-exclamation-circle"></i>
                                                            <%= err %>
                                                        </div>
                                                        <% } %>

                                                            <div class="card">
                                                                <div class="card-header">
                                                                    <h2 style="margin:0">Quản lý Hóa đơn Phí dịch vụ
                                                                    </h2>
                                                                    <div
                                                                        style="display:flex;gap:10px;align-items:center">
                                                                        <div class="search-box">
                                                                            <input type="text" id="searchInput"
                                                                                placeholder="Tìm số phòng..."
                                                                                onkeyup="filterTable()">
                                                                            <i class="fas fa-search"></i>
                                                                        </div>
                                                                        <button type="button" onclick="openModal()"
                                                                            class="btn btn-add">
                                                                            <i class="fas fa-plus"></i> Tạo hóa đơn
                                                                        </button>
                                                                    </div>
                                                                </div>

                                                                <div style="overflow-x:auto">
                                                                    <table id="userTable">
                                                                        <thead>
                                                                            <tr>
                                                                                <th>Căn hộ</th>
                                                                                <th>Kỳ hạn</th>
                                                                                <th>Chi tiết phí (VNĐ)</th>
                                                                                <th style="text-align:right">Tổng cộng
                                                                                </th>
                                                                                <th>Trạng thái</th>
                                                                                <th style="text-align:right">Thao tác
                                                                                </th>
                                                                            </tr>
                                                                        </thead>
                                                                        <tbody>
                                                                            <% if (bills !=null) { for (MonthlyBill b :
                                                                                bills) { String aptNum=b.getApartment()
                                                                                !=null ? b.getApartment().getNumber()
                                                                                : "-" ; String st=b.getStatus(); boolean
                                                                                isPaid=(st !=null &&
                                                                                (st.startsWith("Da") ||
                                                                                st.startsWith("Đã"))); String
                                                                                badgeCls=isPaid ? "paid" : "unpaid" ;
                                                                                String badgeTxt=isPaid ? "Đã thanh toán"
                                                                                : "Chưa thanh toán" ; String
                                                                                svc=String.format("%,.0f",
                                                                                b.getServiceFee()); String
                                                                                water=String.format("%,.0f",
                                                                                b.getWaterFee()); String
                                                                                park=String.format("%,.0f",
                                                                                b.getParkingFee()); String
                                                                                tot=String.format("%,.0f",
                                                                                b.getTotal()); %>
                                                                                <tr class="user-row">
                                                                                    <td><strong>Phòng <%= aptNum %>
                                                                                        </strong></td>
                                                                                    <td>Tháng <%= b.getMonth() %>/<%=
                                                                                                b.getYear() %>
                                                                                    </td>
                                                                                    <td>
                                                                                        <span class="fee-item">Giá
                                                                                            phòng: <%= svc %> đ</span>
                                                                                        <span class="fee-item">Tiền
                                                                                            nước: <%= water %> đ</span>
                                                                                        <span class="fee-item">Gửi xe:
                                                                                            <%= park %> đ
                                                                                        </span>
                                                                                    </td>
                                                                                    <td style="text-align:right"><span
                                                                                            class="total-amount">
                                                                                            <%= tot %> đ
                                                                                        </span></td>
                                                                                    <td><span
                                                                                            class="badge <%= badgeCls %>">
                                                                                            <%= badgeTxt %>
                                                                                        </span></td>
                                                                                    <td style="text-align:right">
                                                                                        <% if (!isPaid) { %>
                                                                                            <form
                                                                                                action="<%= ctx %>/management/bills"
                                                                                                method="post"
                                                                                                style="display:inline"
                                                                                                onsubmit="return confirm('Xác nhận thu tiền hóa đơn này?')">
                                                                                                <input type="hidden"
                                                                                                    name="action"
                                                                                                    value="markPaid">
                                                                                                <input type="hidden"
                                                                                                    name="id"
                                                                                                    value="<%= b.getId() %>">
                                                                                                <button type="submit"
                                                                                                    class="btn btn-action"
                                                                                                    style="color:var(--success)">
                                                                                                    <i
                                                                                                        class="fas fa-check-circle"></i>
                                                                                                    Thu tiền
                                                                                                </button>
                                                                                            </form>
                                                                                            <% } %>
                                                                                    </td>
                                                                                </tr>
                                                                                <% }} %>
                                                                        </tbody>
                                                                    </table>
                                                                    <% if (bills==null || bills.isEmpty()) { %>
                                                                        <p
                                                                            style="text-align:center;color:#aaa;padding:30px 0">
                                                                            Chưa có hóa đơn nào.</p>
                                                                        <% } %>
                                                                </div>
                                                                <jsp:include
                                                                    page="/WEB-INF/jsp/common/pagination.jsp" />
                                                            </div>
                                        </div>
                                    </div>

                                    <!-- MODAL TẠO HÓA ĐƠN -->
                                    <div id="billModal" class="modal-overlay"
                                        onclick="if(event.target===this)closeModal()">
                                        <div class="modal-box">
                                            <h3><i class="fas fa-file-invoice-dollar"
                                                    style="color:var(--primary)"></i>&nbsp; Lập hóa đơn mới</h3>
                                            <form action="<%= ctx %>/management/bills" method="post">
                                                <input type="hidden" name="action" value="create">

                                                <div class="form-group">
                                                    <label>Chọn căn hộ <span style="color:red">*</span></label>
                                                    <select name="apartment_id" id="aptSelect" onchange="onAptChange()"
                                                        required>
                                                        <option value="">-- Chọn phòng --</option>
                                                        <% if (apartments !=null) { for (Apartment a : apartments) { %>
                                                            <option value="<%= a.getId() %>"
                                                                data-area="<%= a.getArea() %>">
                                                                Phòng <%= a.getNumber() %> (<%= a.getArea() %> m²)
                                                            </option>
                                                            <% }} %>
                                                    </select>
                                                </div>

                                                <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px">
                                                    <div class="form-group">
                                                        <label>Tháng <span style="color:red">*</span></label>
                                                        <input type="number" name="month" id="month" min="1" max="12"
                                                            placeholder="1 - 12" required>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Năm <span style="color:red">*</span></label>
                                                        <input type="number" name="year" id="year" min="2020" max="2100"
                                                            placeholder="VD: 2025" required>
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label>Giá phòng (VNĐ)</label>
                                                    <input type="number" name="service_fee" id="service_fee" readonly
                                                        placeholder="Tự động tính: diện tích × 15.000đ">
                                                    <small style="color:#aaa;font-size:11px">Không thể chỉnh sửa — tự
                                                        động theo diện tích phòng</small>
                                                </div>

                                                <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px">
                                                    <div class="form-group">
                                                        <label>Số nước đã dùng (m³) <span
                                                                style="color:red">*</span></label>
                                                        <input type="number" id="water_units" name="water_units"
                                                            oninput="calcWater()" value="0" min="0"
                                                            placeholder="Nhập số m³ nước">
                                                        <small style="color:#888;font-size:11px">Đơn giá:
                                                            15.000đ/m³</small>
                                                    </div>
                                                    <div class="form-group">
                                                        <label>Tiền nước (VNĐ)</label>
                                                        <input type="number" id="water_fee_display" readonly
                                                            placeholder="Tự động tính"
                                                            style="background:#f5f5f5;color:#888;cursor:not-allowed">
                                                        <input type="hidden" name="water_fee" id="water_fee" value="0">
                                                        <input type="hidden" name="water_usage" id="water_usage_hidden"
                                                            value="0">
                                                    </div>
                                                </div>

                                                <div class="form-group">
                                                    <label>Phí gửi xe (VNĐ)</label>
                                                    <input type="number" name="parking_fee" id="parking_fee"
                                                        oninput="calcTotal()" value="0" min="0">
                                                </div>

                                                <div class="total-box">
                                                    <span style="font-weight:bold">TỔNG CỘNG:</span>
                                                    <span id="totalDisplay"
                                                        style="color:var(--danger);font-size:16px;font-weight:bold">0
                                                        đ</span>
                                                </div>

                                                <div style="display:flex;justify-content:flex-end;gap:10px">
                                                    <button type="button" onclick="closeModal()"
                                                        class="btn btn-action">Hủy</button>
                                                    <button type="submit" class="btn btn-add"
                                                        style="background:var(--success)">
                                                        <i class="fas fa-save"></i> Lưu hóa đơn
                                                    </button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>

                                    <script>
                                        function filterTable() {
                                            var q = document.getElementById("searchInput").value.trim().toLowerCase();
                                            document.querySelectorAll("#userTable tbody tr.user-row").forEach(function (r) {
                                                r.setAttribute("data-filtered", r.textContent.toLowerCase().indexOf(q) >= 0 ? "true" : "false");
                                            });
                                            if (typeof currentPg !== "undefined") currentPg = 1;
                                            if (typeof initPagination === "function") initPagination();
                                        }

                                        window.addEventListener("DOMContentLoaded", function () {
                                            var now = new Date();
                                            document.getElementById("year").value = now.getFullYear();
                                            document.getElementById("month").value = now.getMonth() + 1;
                                            if (typeof initPagination === "function") initPagination();
                                        });

                                        function openModal() { document.getElementById("billModal").classList.add("open"); }
                                        function closeModal() { document.getElementById("billModal").classList.remove("open"); }

                                        function onAptChange() {
                                            var sel = document.getElementById("aptSelect");
                                            var area = parseFloat(sel.options[sel.selectedIndex].getAttribute("data-area")) || 0;
                                            document.getElementById("service_fee").value = area > 0 ? Math.round(area * 15000) : 0;
                                            calcWater(); // tinh lai tien nuoc va tong
                                        }

                                        function calcWater() {
                                            var units = parseFloat(document.getElementById("water_units").value) || 0;
                                            var waterFee = Math.round(units * 15000);
                                            document.getElementById("water_fee").value = waterFee;
                                            document.getElementById("water_fee_display").value = waterFee;
                                            document.getElementById("water_usage_hidden").value = units;
                                            calcTotal();
                                        }

                                        function calcTotal() {
                                            var s = parseFloat(document.getElementById("service_fee").value) || 0;
                                            var w = parseFloat(document.getElementById("water_fee").value) || 0;
                                            var p = parseFloat(document.getElementById("parking_fee").value) || 0;
                                            document.getElementById("totalDisplay").textContent =
                                                new Intl.NumberFormat("vi-VN").format(s + w + p) + " đ";
                                        }
                                    </script>
                                </body>

<<<<<<< HEAD
                                </html>
=======
                                </html>
=======
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.MonthlyBill" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    String err = request.getParameter("err");
    List<MonthlyBill> bills = (List<MonthlyBill>) request.getAttribute("bills");
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý Hóa đơn | Apartment Pro</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

        <style>
            :root {
                --primary: #3498db;
                --dark: #2c3e50;
                --success: #27ae60;
                --danger: #e74c3c;
                --warning: #f39c12;
                --bg: #f8f9fa;
                --card-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            }

            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                display: flex;
                background: var(--bg);
                min-height: 100vh;
                color: #333;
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

            .card {
                background: white;
                padding: 30px;
                border-radius: 16px;
                box-shadow: var(--card-shadow);
            }

            .card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 30px;
                gap: 20px;
                flex-wrap: wrap;
            }

            .page-title {
                margin: 0;
                font-size: 1.6rem;
                font-weight: 700;
                color: var(--dark);
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .page-title i {
                color: var(--warning);
            }

            .header-actions {
                display: flex;
                gap: 12px;
                align-items: center;
                flex-wrap: wrap;
            }

            .search-box {
                position: relative;
            }

            .search-box input {
                width: 250px;
                padding: 12px 15px 12px 42px;
                border-radius: 10px;
                border: 1px solid #dee2e6;
                box-sizing: border-box;
                font-size: 0.95rem;
                outline: none;
            }

            .search-box input:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .search-box i {
                position: absolute;
                left: 15px;
                top: 14px;
                color: #999;
            }

            .table-responsive {
                overflow-x: auto;
            }

            table {
                width: 100%;
                border-collapse: collapse;
            }

            th {
                padding: 15px;
                background: #fafafa;
                font-size: 0.75rem;
                text-transform: uppercase;
                border-bottom: 2px solid #eee;
                text-align: left;
                color: #666;
            }

            td {
                padding: 18px 15px;
                border-bottom: 1px solid #f1f1f1;
                font-size: 14px;
                vertical-align: middle;
            }

            .fee-item {
                display: block;
                font-size: 12px;
                color: #7f8c8d;
                line-height: 1.8;
            }

            .total-amount {
                font-weight: 700;
                color: var(--danger);
                white-space: nowrap;
            }

            .badge {
                padding: 6px 12px;
                border-radius: 6px;
                font-size: 0.72rem;
                font-weight: 700;
                text-transform: uppercase;
                white-space: nowrap;
                display: inline-flex;
                align-items: center;
                justify-content: center;
            }

            .paid {
                background: #dcfce7;
                color: #166534;
            }

            .unpaid {
                background: #fee2e2;
                color: #991b1b;
            }

            .btn {
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                justify-content: center;
                text-decoration: none;
                transition: 0.2s;
            }

            .btn-add {
                background: var(--warning);
                color: white;
                padding: 10px 20px;
            }

            .btn-action {
                background: #f8f9fa;
                border: 1px solid #ddd;
                color: #555;
                padding: 10px 14px;
            }

            .btn-action:hover {
                background: #eee;
            }

            .btn-success {
                background: var(--success);
                color: white;
                padding: 10px 14px;
            }

            .alert {
                padding: 15px;
                border-radius: 8px;
                margin-bottom: 20px;
                font-size: 14px;
                border-left: 4px solid transparent;
            }

            .alert-success {
                background: #ecfdf5;
                color: #065f46;
                border-left-color: var(--success);
            }

            .alert-danger {
                background: #fef2f2;
                color: #991b1b;
                border-left-color: var(--danger);
            }

            .empty-text {
                text-align: center;
                color: #999;
                padding: 40px 0;
            }

            .modal-overlay {
                display: none;
                position: fixed;
                z-index: 999;
                inset: 0;
                background: rgba(0, 0, 0, .5);
                backdrop-filter: blur(4px);
                justify-content: center;
                align-items: center;
            }

            .modal-overlay.open {
                display: flex;
            }

            .modal-box {
                background: white;
                padding: 30px;
                width: 580px;
                max-width: 95vw;
                border-radius: 20px;
                box-shadow: 0 20px 50px rgba(0, 0, 0, .2);
            }

            .modal-box h3 {
                margin: 0 0 20px;
                font-size: 1.4rem;
                color: var(--dark);
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .modal-box h3 i {
                color: var(--warning);
            }

            .form-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 15px;
            }

            .form-group {
                margin-bottom: 15px;
            }

            .form-group label {
                display: flex;
                align-items: center;
                gap: 8px;
                margin-bottom: 6px;
                font-weight: 600;
                font-size: 0.85rem;
                color: var(--dark);
            }

            .form-group label i {
                color: var(--primary);
                width: 14px;
            }

            .form-group input,
            .form-group select {
                width: 100%;
                padding: 11px 15px;
                border: 1px solid #ddd;
                border-radius: 10px;
                box-sizing: border-box;
                font-size: 0.95rem;
                outline: none;
                transition: 0.2s;
            }

            .form-group input:focus,
            .form-group select:focus {
                border-color: var(--primary);
                box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
            }

            .form-group input[readonly] {
                background: #f5f5f5;
                cursor: not-allowed;
                color: #888;
            }

            .helper-text {
                color: #888;
                font-size: 11px;
                margin-top: 4px;
                display: block;
            }

            .total-box {
                background: #fff7e6;
                padding: 14px 16px;
                border-radius: 10px;
                margin: 16px 0 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .total-box strong:last-child {
                color: var(--danger);
                font-size: 16px;
            }

            .modal-actions {
                display: flex;
                justify-content: flex-end;
                gap: 10px;
                margin-top: 10px;
            }
        </style>
    </head>

    <body>
        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

        <div class="main-content">
            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

            <div class="container">
                <% if (msg != null && !msg.isEmpty()) { %>
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i> <%= msg %>
                </div>
                <% } %>

                <% if (err != null && !err.isEmpty()) { %>
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i> <%= err %>
                </div>
                <% } %>

                <div class="card">
                    <div class="card-header">
                        <h2 class="page-title">
                            Quản lý Hóa đơn Phí dịch vụ
                        </h2>

                        <div class="header-actions">
                            <div class="search-box">
                                <i class="fas fa-search"></i>
                                <input type="text" id="searchInput" placeholder="Tìm số phòng..." onkeyup="filterTable()">
                            </div>

                            <button type="button" onclick="openModal()" class="btn btn-add">
                                <i class="fas fa-plus" style="margin-right: 8px;"></i>
                                Tạo hóa đơn
                            </button>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table id="userTable">
                            <thead>
                                <tr>
                                    <th>Căn hộ</th>
                                    <th>Kỳ hạn</th>
                                    <th>Chi tiết phí (VNĐ)</th>
                                    <th style="text-align:right">Tổng cộng</th>
                                    <th>Trạng thái</th>
                                    <th style="text-align:right">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% if (bills != null && !bills.isEmpty()) { %>
                                <% for (MonthlyBill b : bills) { %>
                                <%
                                    String aptNum = b.getApartment() != null ? b.getApartment().getNumber() : "-";
                                    String st = b.getStatus();
                                    boolean isPaid = (st != null && (st.startsWith("Da") || st.startsWith("Đã")));
                                    String badgeCls = isPaid ? "paid" : "unpaid";
                                    String badgeTxt = isPaid ? "Đã thanh toán" : "Chưa thanh toán";
                                    String svc = String.format("%,.0f", b.getServiceFee());
                                    String water = String.format("%,.0f", b.getWaterFee());
                                    String park = String.format("%,.0f", b.getParkingFee());
                                    String tot = String.format("%,.0f", b.getTotal());
                                %>
                                <tr class="user-row" data-filtered="true">
                                    <td><strong>Phòng <%= aptNum %></strong></td>
                                    <td>Tháng <%= b.getMonth() %>/<%= b.getYear() %></td>
                                    <td>
                                        <span class="fee-item">Giá phòng: <%= svc %> đ</span>
                                        <span class="fee-item">Tiền nước: <%= water %> đ</span>
                                        <span class="fee-item">Gửi xe: <%= park %> đ</span>
                                    </td>
                                    <td style="text-align:right">
                                        <span class="total-amount"><%= tot %> đ</span>
                                    </td>
                                    <td>
                                        <span class="badge <%= badgeCls %>"><%= badgeTxt %></span>
                                    </td>
                                    <td style="text-align:right">
                                        <% if (!isPaid) { %>
                                        <form action="<%= ctx %>/management/bills" method="post" style="display:inline" onsubmit="return confirm('Xác nhận thu tiền hóa đơn này?')">
                                            <input type="hidden" name="action" value="markPaid">
                                            <input type="hidden" name="id" value="<%= b.getId() %>">
                                            <button type="submit" class="btn btn-action" style="color:var(--success)">
                                                <i class="fas fa-check-circle" style="margin-right: 6px;"></i>
                                                Thu tiền
                                            </button>
                                        </form>
                                        <% } %>
                                    </td>
                                </tr>
                                <% } %>
                                <% } else { %>
                                <tr>
                                    <td colspan="6" class="empty-text">Chưa có hóa đơn nào.</td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>

                    <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                </div>
            </div>
        </div>

        <div id="billModal" class="modal-overlay" onclick="if (event.target === this)
                closeModal()">
            <div class="modal-box">
                <h3>
                    <i class="fas fa-file-invoice-dollar"></i>
                    Lập hóa đơn mới
                </h3>

                <form action="<%= ctx %>/management/bills" method="post">
                    <input type="hidden" name="action" value="create">

                    <div class="form-group">
                        <label><i class="fas fa-building"></i> Chọn căn hộ <span style="color:red">*</span></label>
                        <select name="apartment_id" id="aptSelect" onchange="onAptChange()" required>
                            <option value="">-- Chọn phòng --</option>
                            <% if (apartments != null) { %>
                            <% for (Apartment a : apartments) { %>
                            <option value="<%= a.getId() %>" data-area="<%= a.getArea() %>">
                                Phòng <%= a.getNumber() %> (<%= a.getArea() %> m²)
                            </option>
                            <% } %>
                            <% } %>
                        </select>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label><i class="fas fa-calendar-alt"></i> Tháng <span style="color:red">*</span></label>
                            <input type="number" name="month" id="month" min="1" max="12" placeholder="1 - 12" required>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-calendar"></i> Năm <span style="color:red">*</span></label>
                            <input type="number" name="year" id="year" min="2020" max="2100" placeholder="VD: 2025" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-house"></i> Giá phòng (VNĐ)</label>
                        <input type="number" name="service_fee" id="service_fee" readonly placeholder="Tự động tính: diện tích × 15.000đ">
                        <small class="helper-text">Không thể chỉnh sửa — tự động theo diện tích phòng</small>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label><i class="fas fa-tint"></i> Số nước đã dùng (m³) <span style="color:red">*</span></label>
                            <input type="number" id="water_units" name="water_units" oninput="calcWater()" value="0" min="0" placeholder="Nhập số m³ nước">
                            <small class="helper-text">Đơn giá: 15.000đ/m³</small>
                        </div>

                        <div class="form-group">
                            <label><i class="fas fa-droplet"></i> Tiền nước (VNĐ)</label>
                            <input type="number" id="water_fee_display" readonly placeholder="Tự động tính">
                            <input type="hidden" name="water_fee" id="water_fee" value="0">
                            <input type="hidden" name="water_usage" id="water_usage_hidden" value="0">
                        </div>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-motorcycle"></i> Phí gửi xe (VNĐ)</label>
                        <input type="number" name="parking_fee" id="parking_fee" oninput="calcTotal()" value="0" min="0">
                    </div>

                    <div class="total-box">
                        <strong>TỔNG CỘNG:</strong>
                        <strong id="totalDisplay">0 đ</strong>
                    </div>

                    <div class="modal-actions">
                        <button type="button" onclick="closeModal()" class="btn btn-action">Hủy</button>
                        <button type="submit" class="btn btn-success">
                            <i class="fas fa-save" style="margin-right: 8px;"></i>
                            Lưu hóa đơn
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <script>
            function filterTable() {
                var q = document.getElementById("searchInput").value.trim().toLowerCase();
                document.querySelectorAll("#userTable tbody tr.user-row").forEach(function (r) {
                    r.setAttribute("data-filtered", r.textContent.toLowerCase().indexOf(q) >= 0 ? "true" : "false");
                });
                if (typeof currentPg !== "undefined")
                    currentPg = 1;
                if (typeof initPagination === "function")
                    initPagination();
            }

            window.addEventListener("DOMContentLoaded", function () {
                var now = new Date();
                document.getElementById("year").value = now.getFullYear();
                document.getElementById("month").value = now.getMonth() + 1;
                if (typeof initPagination === "function")
                    initPagination();
            });

            function openModal() {
                document.getElementById("billModal").classList.add("open");
            }

            function closeModal() {
                document.getElementById("billModal").classList.remove("open");
            }

            function onAptChange() {
                var sel = document.getElementById("aptSelect");
                var area = parseFloat(sel.options[sel.selectedIndex].getAttribute("data-area")) || 0;
                document.getElementById("service_fee").value = area > 0 ? Math.round(area * 15000) : 0;
                calcWater();
            }

            function calcWater() {
                var units = parseFloat(document.getElementById("water_units").value) || 0;
                var waterFee = Math.round(units * 15000);
                document.getElementById("water_fee").value = waterFee;
                document.getElementById("water_fee_display").value = waterFee;
                document.getElementById("water_usage_hidden").value = units;
                calcTotal();
            }

            function calcTotal() {
                var s = parseFloat(document.getElementById("service_fee").value) || 0;
                var w = parseFloat(document.getElementById("water_fee").value) || 0;
                var p = parseFloat(document.getElementById("parking_fee").value) || 0;
                document.getElementById("totalDisplay").textContent =
                        new Intl.NumberFormat("vi-VN").format(s + w + p) + " đ";
            }
        </script>
    </body>
</html>
>>>>>>> 9757fcf2646d430f82dbb360ca503eb92ca569c8
>>>>>>> 3e36dc487d9aab5a7baddf1ecb80dae6b4c6ec68
