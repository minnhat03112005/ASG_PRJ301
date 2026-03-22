<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="com.chungcu.model.MonthlyBill" %>
<%
    String ctx = request.getContextPath();
    String error = (String) request.getAttribute("error");
    List<MonthlyBill> bills = (List<MonthlyBill>) request.getAttribute("bills");
    NumberFormat nf = NumberFormat.getInstance(new Locale("vi", "VN"));
%>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>Chi tiết Phí hàng tháng | Apartment Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

        :root {
            --primary: #f39c12;
            --dark: #1e293b;
            --text-main: #334155;
            --text-muted: #64748b;
            --bg: #f8fafc;
            --border-color: #e2e8f0;
            --card-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --danger: #e11d48;
            --success: #10b981;
        }

        body {
            font-family: 'Inter', sans-serif;
            margin: 0;
            display: flex;
            background: var(--bg);
            min-height: 100vh;
            color: var(--text-main);
        }

        .main-content {
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
            overflow-y: auto;
        }

        .container {
            padding: 32px;
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
            box-sizing: border-box;
        }

        .card {
            background: white;
            padding: 28px;
            border-radius: 16px;
            box-shadow: var(--card-shadow);
            border: 1px solid #f1f5f9;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            gap: 20px;
            flex-wrap: wrap;
        }

        .header-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .header-title i {
            color: var(--primary);
            background: #fff8eb;
            padding: 10px;
            border-radius: 12px;
            font-size: 1.2rem;
        }

        .header-title h2 {
            margin: 0;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--dark);
        }

        .search-box {
            position: relative;
            width: 100%;
            max-width: 350px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border-radius: 10px;
            border: 1px solid var(--border-color);
            outline: none;
            font-size: 0.9rem;
            transition: all 0.2s;
        }

        .search-box input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(243, 156, 18, 0.1);
        }

        .search-box i {
            position: absolute;
            left: 14px;
            top: 12px;
            color: var(--text-muted);
        }

        .card-desc {
            color: var(--text-muted);
            margin-bottom: 25px;
            font-size: 0.95rem;
        }

        /* TABLE STYLING */
        .table-responsive {
            overflow-x: auto;
            border-radius: 12px;
            border: 1px solid var(--border-color);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #f8fafc;
            padding: 14px 18px;
            text-align: left;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-weight: 600;
            color: var(--text-muted);
            border-bottom: 2px solid var(--border-color);
        }

        td {
            padding: 16px 18px;
            border-bottom: 1px solid var(--border-color);
            font-size: 0.9rem;
            color: var(--text-main);
            vertical-align: middle;
        }

        tr:last-child td { border-bottom: none; }
        tr:hover { background-color: #f8fafc; }

        .total-amount {
            font-weight: 700;
            color: var(--danger);
            font-size: 1rem;
        }

        /* BADGES */
        .badge {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .status-paid {
            background: #dcfce7;
            color: #15803d;
            border: 1px solid #bbf7d0;
        }

        .status-unpaid {
            background: #fee2e2;
            color: #b91c1c;
            border: 1px solid #fecaca;
        }

        .error-box {
            background: #fef2f2;
            color: #991b1b;
            padding: 16px;
            margin-bottom: 20px;
            border-radius: 10px;
            border-left: 4px solid var(--danger);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        #billTable tbody tr[data-filtered="false"] {
            display: none !important;
        }
    </style>
</head>

<body>

    <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />

    <div class="main-content">
        <jsp:include page="/WEB-INF/jsp/common/header.jsp" />

        <div class="container">
            <% if (error != null && !error.isEmpty()) { %>
            <div class="error-box">
                <i class="fas fa-exclamation-triangle"></i> <%= error %>
            </div>
            <% } %>

            <div class="card">
                <div class="card-header">
                    <div class="header-title">
                        <i class="fas fa-receipt"></i>
                        <h2>Chi tiết Phí hàng tháng</h2>
                    </div>
                    <form method="get" action="<%= ctx %>/resident/bills" class="search-form" style="display:flex; gap:10px; flex: 1; max-width: 450px; min-width: 250px; align-items: center; justify-content: flex-end;">
                        <div style="position:relative; flex-grow:1; max-width: 350px;">
                            <i class="fas fa-search" style="position: absolute; left: 14px; top: 12px; color: var(--text-muted);"></i>
                            <input type="text" name="q" placeholder="Tìm phòng, tháng, năm..." value="<%= request.getParameter("q") != null ? request.getParameter("q") : "" %>" style="width: 100%; padding: 10px 15px 10px 40px; border-radius: 10px; border: 1px solid var(--border-color); outline: none; font-size: 0.9rem; box-sizing: border-box;">
                        </div>
                        <button type="submit" style="background: var(--primary); color: white; border: none; padding: 10px 20px; border-radius: 10px; cursor: pointer; font-weight: 600; white-space: nowrap;">Tìm kiếm</button>
                    </form>
                </div>

                <p class="card-desc">Theo dõi các khoản phí dịch vụ, tiền nước và gửi xe định kỳ hàng tháng của bạn.</p>

                <div class="table-responsive">
                    <table id="billTable">
                        <thead>
                            <tr>
                                <th>Căn hộ</th>
                                <th>Tháng/Năm</th>
                                <th style="text-align: right;">Phí dịch vụ</th>
                                <th style="text-align: right;">Khối nước (m³)</th>
                                <th style="text-align: right;">Tiền nước</th>
                                <th style="text-align: right;">Gửi xe</th>
                                <th style="text-align: right;">Tổng cộng</th>
                                <th style="text-align: center;">Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (bills != null) {
                                for (MonthlyBill b : bills) {
                                    String aptNum = b.getApartment() != null ? b.getApartment().getNumber() : null;
                                    String aptDisplay = (aptNum != null && !aptNum.isEmpty()) ? "Phòng " + aptNum : "(không rõ)";
                                    String st = b.getStatus();
                                    boolean isPaid = st != null && (st.startsWith("Da") || st.startsWith("Đã") || st.equalsIgnoreCase("Paid"));
                            %>
                            <tr class="bill-row">
                                <td><strong><%= aptDisplay %></strong></td>
                                <td>Tháng <%= b.getMonth() %>/<%= b.getYear() %></td>
                                <td style="text-align: right; color: var(--text-muted);"><%= nf.format(b.getServiceFee()) %> đ</td>
                                <td style="text-align: right; font-weight: 500;">
                                    <%= b.getWaterUsage() != null ? nf.format(b.getWaterUsage()) : "0" %>
                                </td>
                                <td style="text-align: right; color: var(--text-muted);"><%= nf.format(b.getWaterFee()) %> đ</td>
                                <td style="text-align: right; color: var(--text-muted);"><%= nf.format(b.getParkingFee()) %> đ</td>
                                <td style="text-align: right;">
                                    <span class="total-amount"><%= nf.format(b.getTotal()) %> đ</span>
                                </td>
                                <td style="text-align: center;">
                                    <span class="badge <%= isPaid ? "status-paid" : "status-unpaid" %>">
                                        <%= isPaid ? "Đã thanh toán" : "Chưa thanh toán" %>
                                    </span>
                                </td>
                            </tr>
                            <% } } %>
                        </tbody>
                    </table>
                </div>

                <% if (bills == null || bills.isEmpty()) { %>
                <div style="text-align:center; padding: 40px; color: var(--text-muted);">
                    <i class="fas fa-file-invoice" style="font-size: 2rem; margin-bottom: 10px; opacity: 0.3;"></i>
                    <p>Hiện chưa có dữ liệu hóa đơn nào được phát hành.</p>
                </div>
                <% } %>

                <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
            </div>
        </div>
    </div>

    <script>
        function filterTable() {
            const input = document.getElementById("billSearch").value.trim().toLowerCase();
            const rows = document.querySelectorAll("#billTable tbody tr.bill-row");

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
    </script>
</body>

</html>