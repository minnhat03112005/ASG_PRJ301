<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.text.SimpleDateFormat" %>
<%@ page import="com.chungcu.model.User" %>
<%@ page
    import="com.chungcu.model.Apartment,com.chungcu.model.Request,com.chungcu.model.RequestType,com.chungcu.model.MoveTimeSlot"
    %>
    <% String ctx=request.getContextPath(); String msg=request.getParameter("msg"); String
        error=(String)request.getAttribute("error"); List<Apartment> apartments=(List<Apartment>
            )request.getAttribute("apartments"); List<RequestType> requestTypes=(List<RequestType>
                    )request.getAttribute("requestTypes"); List<MoveTimeSlot> moveSlots=(List<MoveTimeSlot>
                            )request.getAttribute("moveSlots"); List<Request> requests=(List<Request>
                                    )request.getAttribute("requests"); SimpleDateFormat df=new
                                    SimpleDateFormat("dd/MM/yyyy HH:mm"); %>
    <%
     String contextPath = request.getContextPath();
     User currentUser = (User) session.getAttribute("currentUser");
    %>
    <!DOCTYPE html>
    <html>

        <head>
            <meta charset="UTF-8">
            <title>Yêu cầu - căn hộ</title>
            <style>

                *{
                    box-sizing:border-box;
                }

                body{
                    font-family:'Segoe UI',Tahoma,sans-serif;
                    margin:0;
                    background:linear-gradient(120deg,#74ebd5,#ACB6E5);
                    min-height:100vh;
                }

                /* NAVBAR */

                .nav{
                    display:flex;
                    align-items:center;
                }

                .user-info{
                    margin-left:auto;
                    color:white;
                }

                .nav a{
                    color:white;
                    text-decoration:none;
                    font-weight:500;
                    padding:6px 12px;
                    border-radius:6px;
                    transition:0.3s;
                }

                .nav a:hover{
                    background:rgba(255,255,255,0.2);
                }

                /* CONTAINER */

                .container{
                    max-width:1100px;
                    margin:40px auto;
                    padding:0 20px;
                }

                /* CARD */

                .card{
                    background:white;
                    padding:30px;
                    border-radius:14px;
                    margin-bottom:30px;
                    box-shadow:0 10px 30px rgba(0,0,0,0.15);
                    animation:fadeIn 0.4s ease;
                }

                .card h2{
                    margin-top:0;
                    margin-bottom:20px;
                    color:#2c3e50;
                    border-left:5px solid #3498db;
                    padding-left:10px;
                }

                /* FORM */

                .form-group{
                    margin-bottom:18px;
                }

                .form-group label{
                    font-weight:600;
                    margin-bottom:6px;
                    display:block;
                    color:#34495e;
                }

                .form-group input,
                .form-group select,
                .form-group textarea{
                    width:100%;
                    max-width:420px;
                    padding:10px 12px;
                    border-radius:8px;
                    border:1px solid #dcdde1;
                    font-size:14px;
                    transition:0.25s;
                }

                .form-group input:focus,
                .form-group select:focus,
                .form-group textarea:focus{
                    outline:none;
                    border-color:#3498db;
                    box-shadow:0 0 6px rgba(52,152,219,0.3);
                }

                .form-group textarea{
                    min-height:100px;
                }

                /* BUTTON */

                .btn{
                    padding:10px 18px;
                    border-radius:8px;
                    border:none;
                    cursor:pointer;
                    text-decoration:none;
                    display:inline-block;
                    font-size:14px;
                    transition:0.25s;
                }

                .btn-primary{
                    background:linear-gradient(45deg,#36D1DC,#5B86E5);
                    color:white;
                    font-weight:600;
                }

                .btn-primary:hover{
                    transform:translateY(-2px);
                    box-shadow:0 6px 12px rgba(0,0,0,0.2);
                }

                /* TABLE */

                table{
                    width:100%;
                    border-collapse:collapse;
                    border-radius:10px;
                    overflow:hidden;
                }

                thead{
                    background:linear-gradient(45deg,#36D1DC,#5B86E5);
                    color:white;
                }

                th,td{
                    padding:12px 14px;
                    text-align:left;
                }

                tbody tr{
                    border-bottom:1px solid #eee;
                    transition:0.2s;
                }

                tbody tr:nth-child(even){
                    background:#f8f9fb;
                }

                tbody tr:hover{
                    background:#eef5ff;
                }

                /* MESSAGE */

                .msg{
                    background:#d4edda;
                    color:#155724;
                    padding:12px;
                    border-radius:8px;
                    margin-bottom:20px;
                    border-left:5px solid #28a745;
                }

                .error{
                    background:#f8d7da;
                    color:#721c24;
                    padding:12px;
                    border-radius:8px;
                    margin-bottom:20px;
                    border-left:5px solid #dc3545;
                }

                /* EMPTY */

                p{
                    color:#7f8c8d;
                    font-style:italic;
                }

                /* ANIMATION */

                @keyframes fadeIn{
                    from{
                        opacity:0;
                        transform:translateY(10px);
                    }
                    to{
                        opacity:1;
                        transform:translateY(0);
                    }
                }

                .topbar{
                    width:100%;
                    background:#2980b9;     /* màu thanh */
                    padding:12px 30px;
                    box-shadow:0 2px 6px rgba(0,0,0,0.2);
                }

                .layout{
                    display:flex;
                }

                /* sidebar */
                .sidebar{
                    width:260px;
                    height:100vh;          /* cao bằng màn hình */
                    position:fixed;        /* cố định */
                    top:0;
                    left:0;
                    background: linear-gradient(180deg,#2c3e50,#1f2d3a);
                    color:white;
                    display:flex;
                    flex-direction:column;
                }

                /* content */
                .main-content{
                    flex:1;
                    padding:30px;
                }
            </style>
        </head>

        <body>
            <div class="layout">
                <jsp:include page="/WEB-INF/jsp/resident/slidebar_resident.jsp" />

                <div class="main-content">
                    <div class="container">
                        <% if ("added".equals(msg)) { %>
                        <div class="msg">Đã gửi yêu cầu thành công.</div>
                        <% } %>
                        <% if (error !=null && !error.isEmpty()) { %>
                        <div class="error">
                            <%= error %>
                        </div>
                        <% } %>
                        <div class="card">
                            <h2>Đăng ký yêu cầu</h2>
                            <form method="post"
                                  action="<%= ctx %>/resident/requests">
                                <input type="hidden" name="action"
                                       value="add">
                                <div class="form-group">
                                    <label>Căn hộ *</label>
                                    <% boolean
                                        singleApt=(apartments!=null&&apartments.size()==1);
                                        if(singleApt){Apartment
                                        a0=apartments.get(0); %>
                                    <input type="text"
                                           value="Phong <%= a0.getNumber() %>"
                                           readonly
                                           style="background:#f5f5f5;color:#555;cursor:not-allowed;">
                                    <input type="hidden"
                                           name="apartmentId"
                                           value="<%= a0.getId() %>">
                                    <% } else { %>
                                    <select name="apartmentId"
                                            required>
                                        <option value="">-- Chọn căn
                                            hộ --</option>
                                            <% if(apartments!=null){boolean
                                                first=true;for(Apartment
                                                a:apartments){ %>
                                        <option
                                            value="<%= a.getId() %>"
                                            <%=first?"selected":""
                                            %>>Phòng <%=
                                                                                                        a.getNumber() %>
                                        </option>
                                        <% first=false;}} %>
                                    </select>
                                    <% } %>
                                </div>
                                <div class="form-group">
                                    <label>Loại yêu cầu *</label>
                                    <select name="requestTypeId" required>
                                        <option value="">-- Chọn loại --
                                        </option>
                                        <% if(requestTypes!=null){for(RequestType
                                                                                        t:requestTypes){ %>
                                        <option
                                            value="<%= t.getId() %>">
                                            <%= t.getName() %>
                                        </option>
                                        <% }} %>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label>Tiêu đề *</label>
                                    <input type="text" name="title" required
                                           placeholder="VD: Sua chua dieu hoa">
                                </div>
                                <div class="form-group">
                                    <label>Mô tả</label>
                                    <textarea name="description"
                                              placeholder="Chi tiet (tuy chon)"></textarea>
                                </div>
                                <div class="form-group">
                                    <label>Khung giờ yêu cầu (nếu là
                                        chuyển đồ vào/ra)</label>
                                    <select name="moveSlotId">
                                        <option value="">-- Không áp dụng --
                                        </option>
                                        <% if(moveSlots!=null){for(MoveTimeSlot
                                                                                        s:moveSlots){ %>
                                        <option
                                            value="<%= s.getId() %>">
                                            <%= s.getSlotName() %>
                                        </option>
                                        <% }} %>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label>Ngày dự kiến</label>
                                    <input type="date" name="plannedDate">
                                </div>
                                <button type="submit"
                                        class="btn btn-primary">Gửi yêu
                                    cầu</button>
                            </form>
                        </div>
                        <div class="card">
                            <h2>Danh sách yêu cầu của tôi</h2>
                            <table>
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Căn hộ</th>
                                        <th>Loại</th>
                                        <th>Tiêu đề</th>
                                        <th>Trạng thái</th>
                                        <th>Ngày tạo</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if(requests!=null){for(Request
                                                                                    r:requests){ %>
                                    <tr>
                                        <td>
                                            <%= r.getId() %>
                                        </td>
                                        <td>
                                            <%= r.getApartment()!=null?("Phong "+r.getApartment().getNumber()):"" %></td>
                                        <td><%= r.getRequestType()!=null?r.getRequestType().getName():"" %></td>
                                        <td><%= r.getTitle() %></td>
                                        <td><%= r.getStatus() %></td>
                                        <td><%= r.getCreatedAt()!=null?df.format(r.getCreatedAt()):"" %></td>
                                        <td><a href=" <%=ctx %>/resident/request-detail?id=<%= r.getId() %>" class="btn btn-primary">Chi
                                                tiết</a>
                                        </td>
                                    </tr>
                                    <% }} %>
                                </tbody>
                            </table>
                            <% if(requests==null||requests.isEmpty()){ %>
                            <p style="color:#7f8c8d;">Chưa có yêu cầu
                                nào.</p>
                                <% } %>
                        </div>
                    </div>
                </div>  
            </div>
        </body>

    </html>