<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>药房工作台 - 待取药</title>
    <style>
        body { background: #f6ffed; font-family: 'Segoe UI', sans-serif; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; }

        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .header h2 { color: #389e0d; margin: 0; border-left: 5px solid #52c41a; padding-left: 15px; }
        .btn-home { text-decoration: none; color: #555; background: white; padding: 8px 15px; border-radius: 4px; border: 1px solid #ddd; }

        .card { background: white; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); overflow: hidden; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #f9f9f9; padding: 15px; text-align: left; color: #555; border-bottom: 1px solid #eee; }
        td { padding: 15px; border-bottom: 1px solid #eee; color: #333; }
        tr:hover { background-color: #f6ffed; }

        .tag { background: #fff1b8; color: #d46b08; padding: 4px 8px; border-radius: 4px; font-size: 12px; border: 1px solid #ffe58f; }

        .btn-action {
            background: #52c41a; color: white; padding: 6px 12px;
            text-decoration: none; border-radius: 4px; font-size: 14px;
        }
        .btn-action:hover { background: #73d13d; }

        .empty-tips { padding: 40px; text-align: center; color: #999; }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2>💊 药房发药中心</h2>
        <a href="/main" class="btn-home">返回主页</a>
    </div>

    <div class="card">
        <table>
            <thead>
            <tr>
                <th>单号</th>
                <th>患者姓名</th>
                <th>就诊时间</th>
                <th>当前状态</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${list}" var="reg">
                <tr>
                    <td>#${reg.id}</td>
                    <td style="font-weight: bold;">${reg.patientName}</td>
                    <td><fmt:formatDate value="${reg.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td><span class="tag">待取药</span></td>
                    <td>
                        <a href="/pharmacy/check/${reg.id}" class="btn-action">查看 & 发药</a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty list}">
                <tr>
                    <td colspan="5" class="empty-tips">目前没有等待取药的患者 ✅</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>