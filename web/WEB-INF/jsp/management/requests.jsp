<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List,java.text.SimpleDateFormat" %>
        <%@ page import="com.chungcu.model.Request,com.chungcu.model.User" %>
            <%final String ST_NEW="M\u1EDBi t\u1EA1o" ;%>
                <%final String ST_APP="\u0110\u00E3 duy\u1EC7t y\u00EAu c\u1EA7u" ;%>
                    <%final String ST_SENT="\u0110\u00E3 g\u1EEDi" ;%>
                        <%String ctx=request.getContextPath();%>
                            <%String msg=request.getParameter("msg");%>
                                <%List<Request> reqs=(List<Request>)request.getAttribute("requests");%>
                                        <%List<User> staffList=(List<User>)request.getAttribute("staffList");%>
                                                <%SimpleDateFormat df=new SimpleDateFormat("dd/MM/yyyy HH:mm");%>
                                                    <!DOCTYPE html>
                                                    <html lang="vi">

                                                    <head>
                                                        <meta charset="UTF-8">
                                                        <title>Qu&#7843;n l&#253; Y&#234;u c&#7847;u</title>
                                                        <link rel="stylesheet"
                                                            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                                        <style>
                                                            body {
                                                                font-family: 'Segoe UI', sans-serif;
                                                                margin: 0;
                                                                display: flex;
                                                                background: #f4f7f6;
                                                                min-height: 100vh
                                                            }

                                                            .main-content {
                                                                flex-grow: 1;
                                                                display: flex;
                                                                flex-direction: column;
                                                                min-width: 0;
                                                                overflow-y: auto
                                                            }

                                                            .container {
                                                                padding: 25px
                                                            }

                                                            .card {
                                                                background: white;
                                                                padding: 20px;
                                                                border-radius: 10px;
                                                                box-shadow: 0 2px 10px rgba(0, 0, 0, .05)
                                                            }

                                                            .card-header {
                                                                display: flex;
                                                                justify-content: space-between;
                                                                align-items: center;
                                                                margin-bottom: 20px;
                                                                flex-wrap: wrap;
                                                                gap: 10px
                                                            }

                                                            .search-box {
                                                                position: relative
                                                            }

                                                            .search-box input {
                                                                padding: 8px 35px 8px 15px;
                                                                border-radius: 20px;
                                                                border: 1px solid #ddd;
                                                                width: 250px
                                                            }

                                                            .search-box i {
                                                                position: absolute;
                                                                right: 12px;
                                                                top: 10px;
                                                                color: #999
                                                            }

                                                            table {
                                                                width: 100%;
                                                                border-collapse: collapse
                                                            }

                                                            th {
                                                                background: #f8f9fa;
                                                                padding: 12px;
                                                                text-align: left;
                                                                border-bottom: 2px solid #eee;
                                                                color: #666
                                                            }

                                                            td {
                                                                padding: 12px;
                                                                border-bottom: 1px solid #eee;
                                                                font-size: 14px
                                                            }

                                                            .badge {
                                                                padding: 4px 10px;
                                                                border-radius: 12px;
                                                                font-size: 11px;
                                                                font-weight: bold;
                                                                white-space: nowrap
                                                            }

                                                            .sn {
                                                                background: #e3f2fd;
                                                                color: #1565c0
                                                            }

                                                            .sa {
                                                                background: #e8f5e9;
                                                                color: #2e7d32
                                                            }

                                                            .ss {
                                                                background: #fff3e0;
                                                                color: #e65100
                                                            }

                                                            .so {
                                                                background: #f3e5f5;
                                                                color: #6a1b9a
                                                            }

                                                            .btn {
                                                                padding: 6px 12px;
                                                                border: none;
                                                                border-radius: 4px;
                                                                cursor: pointer;
                                                                font-size: 12px
                                                            }

                                                            .btn-ok {
                                                                background: #16a085;
                                                                color: white
                                                            }

                                                            select {
                                                                padding: 5px;
                                                                border-radius: 4px;
                                                                border: 1px solid #ddd;
                                                                font-size: 12px
                                                            }

                                                            .msg-box {
                                                                background: #d4edda;
                                                                color: #155724;
                                                                padding: 10px;
                                                                margin-bottom: 15px;
                                                                border-radius: 5px
                                                            }
                                                        </style>
                                                    </head>

                                                    <body>
                                                        <jsp:include page="/WEB-INF/jsp/common/sidebar.jsp" />
                                                        <div class="main-content">
                                                            <jsp:include page="/WEB-INF/jsp/common/header.jsp" />
                                                            <div class="container">
                                                                <%if(msg!=null){%>
                                                                    <div class="msg-box"><i class="fas fa-check"></i>
                                                                        <%=msg%>
                                                                    </div>
                                                                    <%}%>
                                                                        <div class="card">
                                                                            <div class="card-header">
                                                                                <h2 style="margin:0;">Ph&#234;
                                                                                    duy&#7879;t Y&#234;u c&#7847;u</h2>
                                                                                <div class="search-box">
                                                                                    <input type="text" id="srch"
                                                                                        placeholder="T&#236;m..."
                                                                                        onkeyup="ft()">
                                                                                    <i class="fas fa-search"></i>
                                                                                </div>
                                                                            </div>
                                                                            <div style="overflow-x:auto;">
                                                                                <table id="tbl">
                                                                                    <thead>
                                                                                        <tr>
                                                                                            <th>C&#259;n h&#7897;</th>
                                                                                            <th>Lo&#7841;i</th>
                                                                                            <th>Ti&#234;u &#273;&#7873;
                                                                                            </th>
                                                                                            <th>Ng&#432;&#7901;i
                                                                                                g&#7917;i</th>
                                                                                            <th>Tr&#7841;ng th&#225;i
                                                                                            </th>
                                                                                            <th>Nh&#226;n vi&#234;n</th>
                                                                                            <th>Ng&#224;y t&#7841;o</th>
                                                                                            <th>Thao t&#225;c</th>
                                                                                        </tr>
                                                                                    </thead>
                                                                                    <tbody>
                                                                                        <%if(reqs!=null){for(Request
                                                                                            r:reqs){%>
                                                                                            <%String st=r.getStatus();%>
                                                                                                <%String
                                                                                                    sc=ST_NEW.equals(st)?"sn":ST_APP.equals(st)?"sa":ST_SENT.equals(st)?"ss":"so";%>
                                                                                                    <tr class="row">
                                                                                                        <td><strong>Ph&#242;ng
                                                                                                                <%=r.getApartment()!=null?r.getApartment().getNumber():"?"%>
                                                                                                                    </strong>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%=r.getRequestType()!=null?r.getRequestType().getName():""%>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%=r.getTitle()%>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%=r.getCreatedBy()!=null?r.getCreatedBy().getFullName():""%>
                                                                                                        </td>
                                                                                                        <td><span
                                                                                                                class="badge <%=sc%>">
                                                                                                                <%=st%>
                                                                                                            </span></td>
                                                                                                        <td><%=r.getAssignedStaff()!=null?r.getAssignedStaff().getFullName():"-"%>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%=r.getCreatedAt()!=null?df.format(r.getCreatedAt()):""%>
                                                                                                        </td>
                                                                                                        <td>
                                                                                                            <%if(ST_NEW.equals(st)){%>
                                                                                                                <form
                                                                                                                    action="<%=ctx%>/management/requests"
                                                                                                                    method="post"
                                                                                                                    style="display:inline;">
                                                                                                                    <input
                                                                                                                        type="hidden"
                                                                                                                        name="action"
                                                                                                                        value="approve">
                                                                                                                    <input
                                                                                                                        type="hidden"
                                                                                                                        name="id"
                                                                                                                        value="<%=r.getId()%>">
                                                                                                                    <button
                                                                                                                        type="submit"
                                                                                                                        class="btn btn-ok">Duy&#7879;t</button>
                                                                                                                </form>
                                                                                                                <%}else
                                                                                                                    if(ST_APP.equals(st)){%>
                                                                                                                    <form
                                                                                                                        action="<%=ctx%>/management/requests"
                                                                                                                        method="post"
                                                                                                                        style="display:inline;">
                                                                                                                        <input
                                                                                                                            type="hidden"
                                                                                                                            name="action"
                                                                                                                            value="assign">
                                                                                                                        <input
                                                                                                                            type="hidden"
                                                                                                                            name="id"
                                                                                                                            value="<%=r.getId()%>">
                                                                                                                        <select
                                                                                                                            name="staffId"
                                                                                                                            required>
                                                                                                                            <option
                                                                                                                                value="">
                                                                                                                                --
                                                                                                                                Ch&#7885;n
                                                                                                                                NV
                                                                                                                                --
                                                                                                                            </option>
                                                                                                                            <%if(staffList!=null){for(User
                                                                                                                                s:staffList){%>
                                                                                                                                <option
                                                                                                                                    value="<%=s.getId()%>">
                                                                                                                                    <%=s.getFullName()%>
                                                                                                                                </option>
                                                                                                                                <%}}%>
                                                                                                                        </select>
                                                                                                                        <button
                                                                                                                            type="submit"
                                                                                                                            class="btn btn-ok">G&#7917;i</button>
                                                                                                                    </form>
                                                                                                                    <%}%>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <%}}%>
                                                                                    </tbody>
                                                                                </table>
                                                                            </div>
                                                                            <jsp:include
                                                                                page="/WEB-INF/jsp/common/pagination.jsp" />
                                                                        </div>
                                                            </div>
                                                        </div>
                                                        <script>
                                                            function ft() { var v = document.getElementById("srch").value.trim().toLowerCase(); document.querySelectorAll("#tbl tbody tr.row").forEach(function (r) { r.setAttribute("data-filtered", r.textContent.toLowerCase().indexOf(v) >= 0 ? "true" : "false"); }); currentPg = 1; if (typeof initPagination === "function") initPagination(); }
                                                            window.addEventListener("DOMContentLoaded", function () { if (typeof initPagination === "function") initPagination(); });
                                                        </script>
                                                    </body>

                                                    </html>