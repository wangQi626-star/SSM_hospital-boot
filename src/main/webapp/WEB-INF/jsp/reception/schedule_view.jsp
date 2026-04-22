<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>医生值班查询</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 800px; margin: 0 auto; border-top: 4px solid #722ed1; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; border-bottom: 1px solid #eee; text-align: center; }
        th { background: #fafafa; }
        .today-tag { background: #f6ffed; color: #52c41a; padding: 2px 6px; border-radius: 4px; font-size: 12px; border: 1px solid #b7eb8f; }
    </style>
</head>
<body>
<div class="box">
    <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2>🗓️ 医生值班表查询</h2>
        <a href="/main" style="text-decoration:none; color:#333; border:1px solid #ddd; padding:5px 10px; border-radius:4px;">返回主页</a>
    </div>
    <table>
        <thead>
        <tr><th>日期</th><th>值班医生</th><th>班次</th></tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="s">
            <tr>
                <td>
                    <fmt:formatDate value="${s.workDate}" pattern="yyyy-MM-dd"/>
                </td>
                <td style="font-weight: bold; color: #333;">${s.doctorName}</td>
                <td>${s.shiftType}</td>
            </tr>
        </c:forEach>
        <c:if test="${empty list}">
            <tr><td colspan="3" style="padding: 20px; color: #999;">暂无排班记录</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
</body>
</html>