<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Đăng ký xe</title>

        <style>

            body{
                font-family:Segoe UI;
                background:#f4f6f9;
                margin:0;
            }

            .container{
                width:600px;
                margin:40px auto;
                background:white;
                padding:25px;
                border-radius:10px;
                box-shadow:0 2px 10px rgba(0,0,0,0.1);
            }

            input,select{
                width:100%;
                padding:10px;
                margin-bottom:15px;
                border:1px solid #ccc;
                border-radius:6px;
            }

            button{
                background:#27ae60;
                color:white;
                border:none;
                padding:12px;
                border-radius:6px;
                cursor:pointer;
            }

            button:hover{
                background:#219150;
            }

        </style>

    </head>

    <body>

        <div class="container">

            <h2>Đăng ký xe</h2>

            <form action="<%=ctx%>/owner/vehicle-register" method="post">

                <label>Biển số xe</label>
                <input type="text" name="plateNumber">

                <label>Loại xe</label>
                <select name="vehicleType">
                    <option>Xe máy</option>
                    <option>Ô tô</option>
                </select>

                <label>Màu xe</label>
                <input type="text" name="color">

                <label>Chủ xe</label>
                <input type="text" name="ownerName">

                <button type="submit">Đăng ký</button>

            </form>

        </div>

    </body>
</html>