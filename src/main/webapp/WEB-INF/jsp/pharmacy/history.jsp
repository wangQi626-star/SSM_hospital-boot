<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>发药历史记录</title>
    <style>
        body { background: #f6ffed; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 900px; margin: 0 auto; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; border-bottom: 1px solid #eee; text-align: left; }
        .status-done { color: #52c41a; background: #f6ffed; padding: 2px 6px; border-radius: 4px; border: 1px solid #b7eb8f; }
        .back-btn { display: block; margin-top: 20px; text-align: center; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="box">
    <h2>📜 发药/处方处理记录</h2>
    <table>
        <thead><tr><th>单号</th><th>处理时间</th><th>患者姓名</th><th>药品费用</th><th>状态</th></tr></thead>
        <tbody>
        <c:forEach items="${list}" var="r">
            <tr>
                <td>#${r.id}</td>
                <td><fmt:formatDate value="${r.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                <td style="font-weight: bold;">${r.patientName}</td>
                <td style="color: #f5222d; font-weight: bold;">
                    ¥${r.medicineFee != null ? r.medicineFee : '0.00'}
                </td>
                <td><span class="status-done">已发药</span></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <a href="/main" class="back-btn">返回主页</a>
</div>
</body>
</html>