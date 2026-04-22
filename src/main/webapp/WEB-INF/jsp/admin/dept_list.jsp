<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>科室管理</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2 { border-bottom: 2px solid #722ed1; padding-bottom: 10px; color: #333; }

        .add-box { background: #f9f0ff; padding: 20px; border-radius: 6px; margin-bottom: 20px; }
        .form-inline { display: flex; gap: 10px; }
        input { padding: 8px; border: 1px solid #d3adf7; border-radius: 4px; flex: 1; }
        .btn-add { background: #722ed1; color: white; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 12px; border-bottom: 1px solid #eee; color: #555; }

        .btn-del { color: #ff4d4f; text-decoration: none; }
        .btn-back { display: block; margin-top: 20px; text-align: center; color: #666; text-decoration: none; }
    </style>
</head>
<body>

<div class="container">
    <h2>🏥 医院科室设置</h2>

    <div class="add-box">
        <form action="/admin/dept/add" method="post" class="form-inline">
            <input type="text" name="deptName" placeholder="科室名称 (如: 放射科)" required>
            <input type="text" name="deptDesc" placeholder="科室描述/职能" required style="flex: 2;">
            <button type="submit" class="btn-add">+ 新建科室</button>
        </form>
    </div>

    <table>
        <thead>
        <tr>
            <th style="width: 50px;">ID</th>
            <th style="width: 150px;">科室名称</th>
            <th>职能描述</th>
            <th style="width: 80px;">操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="d">
            <tr>
                <td>${d.id}</td>
                <td style="font-weight: bold; color: #333;">${d.deptName}</td>
                <td>${d.deptDesc}</td>
                <td>
                    <a href="/admin/dept/delete?id=${d.id}" class="btn-del" onclick="return confirm('删除科室可能导致历史数据异常，确定吗？')">删除</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <a href="/main" class="btn-back">返回主页</a>
</div>

</body>
</html>