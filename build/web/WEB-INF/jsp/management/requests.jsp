<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="java.text.SimpleDateFormat" %>
            <%@ page import="com.chungcu.model.Request" %>
                <%@ page import="com.chungcu.model.User" %>
                    <% final String ST_NEW="M\u1EDBi t\u1EA1o" ; final String
                        ST_APPROVED="\u0110\u00E3 ph\u00EA duy\u1EC7t" ; String ctx=request.getContextPath(); String
                        msg=request.getParameter("msg"); List<Request> requests = (List<Request>)
                            request.getAttribute("requests");
                            List<User> staffList = (List<User>) request.getAttribute("staffList");
                                    SimpleDateFormat df = new SimpleDateFormat("dd/MM/yyyy HH:mm");
                                    %>
                                    <!DOCTYPE html>
                                    <html lang="vi">

                                    <head>
                                        <meta charset="UTF-8">
                                        <title>Qu&#7843;n l&#253; Y&#234;u c&#7847;u - Ban Qu&#7843;n L&#253;</title>
                                        <link rel="stylesheet"
                                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                        <style>
                                            :root {
                                                --primary-color: #16a085;
                                                --bg-color: #f4f7f6;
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
                                                overflow-y: auto;
                                            }

                                            .container {
                                                padding: 25px;
                                            }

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
                                                flex-wrap: wrap;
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
                                            }

                                            td {
                                                padding: 12px;
                                                border-bottom: 1px solid #eee;
                                                font-size: 14px;
                                            }

                                            .badge {
                                                padding: 4px 8px;
                                                border-radius: 4px;
                                                font-size: 11px;
                                                font-weight: bold;
                                            }

                                            .status-new {
                                                background: #e3f2fd;
                                                color: #1976d2;
                                            }

                                            .status-approved {
                                                background: #e8f5e9;
                                                color: #2e7d32;
                                            }

                                            .btn {
                                                padding: 6px 12px;
                                                border: none;
                                                border-radius: 4px;
                                                cursor: pointer;
                                                font-size: 12px;
                                            }

                                            .btn-ok {
                                                background: var(--primary-color);
                                                color: white;
                                            }

                                            select {
                                                padding: 5px;
                                                border-radius: 4px;
                                                border: 1px solid #ddd;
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
                                                        style="background:#d4edda; color:#155724; padding:10px; margin-bottom:15px; border-radius:5px;">
                                                        <i class="fas fa-check"></i>
                                                        <%= msg %>
                                                    </div>
                                                    <% } %>

                                                        <div class="card">
                                                            <div class="card-header">
                                                                <h2 style="margin:0;">&#128233; Ph&#234; duy&#7879;t
                                                                    Y&#234;u c&#7847;u</h2>
                                                                <div class="search-box">
                                                                    <input type="text" id="userSearch"
                                                                        placeholder="T&#236;m theo c&#259;n h&#7897;, ti&#234;u &#273;&#7873;..."
                                                                        onkeyup="filterTable()">
                                                                    <i class="fas fa-search"></i>
                                                                </div>
                                                            </div>

                                                            <div style="overflow-x: auto;">
                                                                <table id="userTable">
                                                                    <thead>
                                                                        <tr>
                                                                            <th>C&#259;n h&#7897;</th>
                                                                            <th>Lo&#7841;i</th>
                                                                            <th>Ti&#234;u &#273;&#7873;</th>
                                                                            <th>Ng&#432;&#7901;i g&#7917;i</th>
                                                                            <th>Tr&#7841;ng th&#225;i</th>
                                                                            <th>Nh&#226;n vi&#234;n</th>
                                                                            <th>Ng&#224;y t&#7841;o</th>
                                                                            <th>Thao t&#225;c</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <% if (requests !=null) { for (Request r :
                                                                            requests) { String st=r.getStatus(); String
                                                                            stClass=ST_NEW.equals(st) ? "status-new"
                                                                            : "status-approved" ; %>
                                                                            <tr class="user-row">
                                                                                <td><strong>Ph&#242;ng <%=
                                                                                            r.getApartment().getNumber()
                                                                                            %></strong></td>
                                                                                <td>
                                                                                    <%= r.getRequestType().getName() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= r.getTitle() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= r.getCreatedBy().getFullName()
                                                                                        %>
                                                                                </td>
                                                                                <td><span class="badge <%= stClass %>">
                                                                                        <%= st %>
                                                                                    </span></td>
                                                                                <td>
                                                                                    <%= r.getAssignedStaff() !=null ?
                                                                                        r.getAssignedStaff().getFullName()
                                                                                        : "-" %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= df.format(r.getCreatedAt()) %>
                                                                                </td>
                                                                                <td>
                                                                                    <% if (ST_NEW.equals(st)) { %>
                                                                                        <form
                                                                                            action="<%= ctx %>/management/requests"
                                                                                            method="post"
                                                                                            style="display:inline;">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="approve">
                                                                                            <input type="hidden"
                                                                                                name="id"
                                                                                                value="<%= r.getId() %>">
                                                                                            <button type="submit"
                                                                                                class="btn btn-ok">Duy&#7879;t</button>
                                                                                        </form>
                                                                                        <% } else if
                                                                                            (ST_APPROVED.equals(st) &&
                                                                                            r.getAssignedStaff()==null)
                                                                                            { %>
                                                                                            <form
                                                                                                action="<%= ctx %>/management/requests"
                                                                                                method="post"
                                                                                                style="display:inline;">
                                                                                                <input type="hidden"
                                                                                                    name="action"
                                                                                                    value="assign">
                                                                                                <input type="hidden"
                                                                                                    name="id"
                                                                                                    value="<%= r.getId() %>">
                                                                                                <select name="staffId"
                                                                                                    required>
                                                                                                    <option value="">
                                                                                                        G&#225;n NV...
                                                                                                    </option>
                                                                                                    <% for (User s :
                                                                                                        staffList) { %>
                                                                                                        <option
                                                                                                            value="<%= s.getId() %>">
                                                                                                            <%= s.getFullName()
                                                                                                                %>
                                                                                                        </option>
                                                                                                        <% } %>
                                                                                                </select>
                                                                                                <button type="submit"
                                                                                                    class="btn btn-ok">G&#225;n</button>
                                                                                            </form>
                                                                                            <% } %>
                                                                                </td>
                                                                            </tr>
                                                                            <% } } %>
                                                                    </tbody>
                                                                </table>
                                                            </div>

                                                            <jsp:include page="/WEB-INF/jsp/common/pagination.jsp" />
                                                        </div>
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
                                                currentPg = 1;
                                                initPagination();
                                            }
                                            window.addEventListener('DOMContentLoaded', () => {
                                                if (typeof initPagination === 'function') initPagination();
                                            });
                                        </script>
                                    </body>

                                    </html>