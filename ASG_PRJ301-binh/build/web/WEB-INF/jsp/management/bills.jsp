<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.chungcu.model.MonthlyBill" %>
<%@ page import="com.chungcu.model.Apartment" %>
<%
    String ctx = request.getContextPath();
    String msg = request.getParameter("msg");
    List<MonthlyBill> bills = (List<MonthlyBill>) request.getAttribute("bills");
    List<Apartment> apartments = (List<Apartment>) request.getAttribute("apartments");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý Hóa đơn - Ban Quản Lý</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #f39c12; /* Màu vàng cam cho tài chính */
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
        .main-content { flex-grow: 1; display: flex; flex-direction: column; min-width: 0; }
        .container { padding: 25px; }

        /* Card & Table */
        .card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .card-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; gap: 10px; }

        .search-box { position: relative; }
        .search-box input { padding: 8px 35px 8px 15px; border-radius: 20px; border: 1px solid #ddd; width: 250px; }
        .search-box i { position: absolute; right: 12px; top: 10px; color: #999; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #f8f9fa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; color: #666; font-size: 13px; }
        td { padding: 12px; border-bottom: 1px solid #eee; font-size: 14px; }

        /* Fee breakdown style */
        .fee-item { display: block; font-size: 12px; color: #7f8c8d; line-height: 1.4; }
        .total-amount { font-weight: bold; color: var(--danger); }

        .badge { padding: 4px 8px; border-radius: 4px; font-size: 11px; font-weight: bold; }
        .status-paid { background: #e8f5e9; color: #2e7d32; }
        .status-unpaid { background: #fff5f5; color: #c0392b; }

        .btn { padding: 6px 12px; border: none; border-radius: 4px; cursor: pointer; font-size: 12px; text-decoration: none; display: inline-flex; align-items: center; gap: 5px; }
        .btn-add { background: var(--primary-color); color: white; margin-left: 10px; }
        .btn-action { background: #f8f9fa; border: 1px solid #ddd; color: #555; }
        .btn-action:hover { background: #eee; }

        /* Modal Simple */
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); }
        .modal-content { background: white; margin: 5% auto; padding: 25px; width: 500px; border-radius: 10px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; font-size: 13px; }
        .form-group input, .form-group select { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
    </style>
</head>
<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if (msg != null) { %>
                <div style="background:#d4edda; color:#155724; padding:10px; margin-bottom:15px; border-radius:5px;">
                    <i class="fas fa-check"></i> <%= msg %>
                </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <h2 style="margin:0;">Quản lý Phí dịch vụ</h2>
                    <div style="display: flex; gap: 10px;">
                        <div class="search-box">
                            <input type="text" id="userSearch" placeholder="Tìm số phòng, tên chủ hộ..." onkeyup="filterTable()">
                            <i class="fas fa-search"></i>
                        </div>
                        <button onclick="openModal()" class="btn btn-add">
                            <i class="fas fa-file-invoice-dollar"></i> Tạo hóa đơn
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
                            <% if (bills != null) { for (MonthlyBill b : bills) { %>
                            <tr class="user-row">
                                <td><strong>Phòng <%= b.getApartmentId() %></strong></td>
                                <td>Tháng <%= b.getMonth() %>/<%= b.getYear() %></td>
                                <td>
                                    <span class="fee-item">Dịch vụ: <%= String.format("%,.0f", b.getServiceFee()) %></span>
                                    <span class="fee-item">Tiền nước: <%= String.format("%,.0f", b.getWaterFee()) %></span>
                                    <span class="fee-item">Gửi xe: <%= String.format("%,.0f", b.getParkingFee()) %></span>
                                </td>
                                <td><span class="total-amount"><%= String.format("%,.0f", b.getTotal()) %> đ</span></td>
                                <td>
                                    <span class="badge <%= "Đã thanh toán".equals(b.getStatus()) ? "status-paid" : "status-unpaid" %>">
                                        <%= b.getStatus() %>
                                    </span>
                                </td>
                                <td style="text-align: right;">
                                    <% if ("Chưa thanh toán".equals(b.getStatus())) { %>
                                    <form action="<%= ctx %>/management/bills" method="post" style="display:inline;">
                                        <input type="hidden" name="action" value="markPaid">
                                        <input type="hidden" name="id" value="<%= b.getId() %>">
                                        <button type="submit" class="btn btn-action" title="Xác nhận đã thu tiền" style="color: var(--success);">
                                            <i class="fas fa-check-circle"></i> Thu tiền
                                        </button>
                                    </form>
                                    <% } %>
                                    <button class="btn btn-action" title="In hóa đơn"><i class="fas fa-print"></i></button>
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
            <h3 style="margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 10px;">Lập hóa đơn mới</h3>
            <form action="<%= ctx %>/management/bills" method="post">
                <input type="hidden" name="action" value="create">
                
                <div class="form-group">
                    <label>Chọn căn hộ</label>
                    <select name="apartment_id" id="aptSelect" onchange="calculateServiceFee()" required>
                        <option value="">-- Chọn phòng --</option>
                        <% if (apartments != null) { for (Apartment a : apartments) { %>
                            <option value="<%= a.getId() %>" data-area="<%= a.getArea() %>">
                                Phòng <%= a.getRoomNumber() %> (<%= a.getArea() %> m²)
                            </option>
                        <% }} %>
                    </select>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                    <div class="form-group">
                        <label>Phí dịch vụ (15k/m²)</label>
                        <input type="number" name="service_fee" id="service_fee" readonly>
                    </div>
                    <div class="form-group">
                        <label>Tiền nước (VNĐ)</label>
                        <input type="number" name="water_fee" id="water_fee" oninput="sumTotal()" value="0">
                    </div>
                </div>

                <div class="form-group">
                    <label>Phí gửi xe (VNĐ)</label>
                    <input type="number" name="parking_fee" id="parking_fee" oninput="sumTotal()" value="0">
                </div>

                <div style="background: #fdf2e9; padding: 15px; border-radius: 8px; margin-bottom: 15px;">
                    <div style="display: flex; justify-content: space-between; font-weight: bold;">
                        <span>TỔNG CỘNG:</span>
                        <span id="total_display" style="color: var(--danger);">0 đ</span>
                    </div>
                </div>

                <div style="text-align: right; gap: 10px; display: flex; justify-content: flex-end;">
                    <button type="button" onclick="closeModal()" class="btn btn-action">Hủy</button>
                    <button type="submit" class="btn btn-add" style="background: var(--success);">Xuất hóa đơn</button>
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

        function openModal() { document.getElementById('billModal').style.display = 'block'; }
        function closeModal() { document.getElementById('billModal').style.display = 'none'; }

        function calculateServiceFee() {
            const select = document.getElementById('aptSelect');
            const area = select.options[select.selectedIndex].getAttribute('data-area');
            if(area) {
                document.getElementById('service_fee').value = area * 15000;
                sumTotal();
            }
        }

        function sumTotal() {
            const s = parseFloat(document.getElementById('service_fee').value) || 0;
            const w = parseFloat(document.getElementById('water_fee').value) || 0;
            const p = parseFloat(document.getElementById('parking_fee').value) || 0;
            const total = s + w + p;
            document.getElementById('total_display').innerText = new Intl.NumberFormat('vi-VN').format(total) + " đ";
        }
    </script>
</body>
</html>