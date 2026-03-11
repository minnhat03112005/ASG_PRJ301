<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Yêu cầu sửa chữa</title>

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

            input,textarea,select{
                width:100%;
                padding:10px;
                margin-bottom:15px;
                border:1px solid #ccc;
                border-radius:6px;
            }

            button{
                background:#e67e22;
                color:white;
                border:none;
                padding:12px;
                border-radius:6px;
                cursor:pointer;
            }

            button:hover{
                background:#d35400;
            }

        </style>

    </head>

    <body>

        <div class="container">

            <h2>Gửi yêu cầu sửa chữa</h2>

            <form action="<%=ctx%>/owner/repair-request" method="post">

                <label>Căn hộ</label>
                <input type="text" name="apartmentId">

                <label>Loại sự cố</label>
                <select name="issueType">
                    <option>Điện</option>
                    <option>Nước</option>
                    <option>Thiết bị</option>
                    <option>Khác</option>
                </select>

                <label>Mô tả chi tiết</label>
                <textarea name="description"></textarea>

                <label>Mức độ ưu tiên</label>
                <select name="priority">
                    <option>Thấp</option>
                    <option>Trung bình</option>
                    <option>Cao</option>
                </select>

                <button type="submit">Gửi yêu cầu</button>

            </form>

        </div>

    </body>
</html>