<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>患者档案管理</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 1000px; margin: 0 auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; border-bottom: 1px solid #eee; text-align: left; }
        .btn-edit { color: #1890ff; cursor: pointer; text-decoration: underline; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .btn-back { padding: 6px 15px; border: 1px solid #ccc; background: white; border-radius: 4px; text-decoration: none; color: #333; }

        /* 简单的弹窗样式 */
        #editModal { display: none; position: fixed; top: 20%; left: 50%; transform: translateX(-50%); background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.2); border: 1px solid #ddd; z-index: 100; }
        .modal-mask { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 99; }
    </style>
    <script>
        function openEdit(id, name, phone) {
            document.getElementById('modal-mask').style.display = 'block';
            document.getElementById('editModal').style.display = 'block';
            document.getElementById('p_id').value = id;
            document.getElementById('p_name').value = name;
            document.getElementById('p_phone').value = phone;
        }
        function closeEdit() {
            document.getElementById('modal-mask').style.display = 'none';
            document.getElementById('editModal').style.display = 'none';
        }
    </script>
</head>
<body>
<div class="box">
    <div class="header">
        <h2>📂 患者档案库</h2>
        <a href="/main" class="btn-back">返回主页</a>
    </div>
    <table>
        <thead>
        <tr><th>ID</th><th>姓名</th><th>性别</th><th>年龄</th><th>身份证</th><th>电话</th><th>操作</th></tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="p">
            <tr>
                <td>${p.id}</td>
                <td style="font-weight: bold;">${p.name}</td>
                <td>${p.gender}</td>
                <td>${p.age}</td>
                <td>${p.idCard}</td>
                <td>${p.phone}</td>
                <td>
                    <span class="btn-edit" onclick="openEdit('${p.id}', '${p.name}', '${p.phone}')">编辑联系方式</span>
                    &nbsp;|&nbsp;
                    <a href="/reception/patientHistory?idCard=${p.idCard}" target="_blank" style="color:#1890ff;text-decoration:underline;">历史病历</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<div class="modal-mask" id="modal-mask"></div>
<div id="editModal">
    <h3>编辑患者信息</h3>
    <form action="/reception/patient/update" method="post">
        <input type="hidden" name="id" id="p_id">
        <p>姓名：<input type="text" id="p_name" disabled style="background:#eee; border:1px solid #ccc;"></p>
        <p>电话：<input type="text" name="phone" id="p_phone" required></p>
        <div style="text-align: right; margin-top: 15px;">
            <button type="button" onclick="closeEdit()">取消</button>
            <button type="submit" style="background:#1890ff; color:white; border:none; padding:5px 15px;">保存</button>
        </div>
    </form>
</div>

</body>
</html>