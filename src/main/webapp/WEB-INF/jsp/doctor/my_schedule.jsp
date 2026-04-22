<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>我的排班表</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 600px; margin: 0 auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th { background: #e6f7ff; padding: 12px; border-bottom: 2px solid #1890ff; }
        td { padding: 12px; border-bottom: 1px solid #eee; text-align: center; }
        .today { color: red; font-weight: bold; }
    </style>
</head>
<body>
<div class="box">
    <h2 style="color: #1890ff;">🗓️ 我的值班排班</h2>
    <table>
        <thead><tr><th>日期</th><th>班次</th><th>状态</th></tr></thead>
        <tbody>
        <c:forEach items="${list}" var="s">
            <tr>
                <td><fmt:formatDate value="${s.workDate}" pattern="yyyy-MM-dd"/></td>
                <td>${s.shiftType}</td>
                <td><span style="color: green;">正常</span></td>
            </tr>
        </c:forEach>
        <c:if test="${empty list}"><tr><td colspan="3">暂无排班记录</td></tr></c:if>
        </tbody>
    </table>
    <div style="text-align: center; margin-top: 20px;">
        <a href="/main" style="text-decoration: none; color: #666;">返回主页</a>
    </div>
</div>
</body>
</html>