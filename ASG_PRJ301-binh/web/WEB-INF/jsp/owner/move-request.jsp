<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Đăng ký chuyển đồ</title>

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

            h2{
                margin-bottom:20px;
            }

            input,select,textarea{
                width:100%;
                padding:10px;
                margin-top:6px;
                margin-bottom:15px;
                border:1px solid #ccc;
                border-radius:6px;
            }

            button{
                background:#3498db;
                color:white;
                border:none;
                padding:12px;
                border-radius:6px;
                cursor:pointer;
            }

            button:hover{
                background:#2980b9;
            }

        </style>

    </head>

    <body>

        <div class="container">

            <h2>Đăng ký chuyển đồ</h2>

            <form action="<%=ctx%>/owner/move-request" method="post">

                <label>Căn hộ</label>
                <input type="text" name="apartmentId">

                <label>Ngày chuyển</label>
                <input type="date" name="moveDate">

                <label>Thời gian</label>
                <input type="time" name="moveTime">

                <label>Mô tả</label>
                <textarea name="description"></textarea>

                <button type="submit">Gửi đăng ký</button>

            </form>

        </div>

    </body>
</html>