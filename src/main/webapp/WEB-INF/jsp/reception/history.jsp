<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>挂号记录查询</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 1000px; margin: 0 auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; border-bottom: 1px solid #eee; text-align: left; }
        .btn-withdraw { color: #ff4d4f; text-decoration: none; border: 1px solid #ff4d4f; padding: 2px 8px; border-radius: 4px; font-size: 12px; }
        .btn-withdraw:hover { background: #fff1f0; }
        .status-0 { color: #1890ff; } /* 待就诊 */
        .status-1 { color: #fa8c16; } /* 待取药 */
        .status-2 { color: #52c41a; } /* 已完成 */
        .status--1 { color: #999; text-decoration: line-through; } /* 已退号 */
    </style>
</head>
<body>
<div class="box">
    <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2>📋 挂号流水记录</h2>
        <a href="/main" style="text-decoration:none; color:#333; border:1px solid #ddd; padding:5px 10px; border-radius:4px;">返回主页</a>
    </div>
    <table>
        <thead>
        <tr>
            <th>单号</th><th>时间</th><th>患者</th><th>挂号医生</th><th>费用</th><th>状态</th><th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="r">
            <tr>
                <td>#${r.id}</td>
                <td><fmt:formatDate value="${r.createTime}" pattern="MM-dd HH:mm"/></td>
                <td style="font-weight: bold;">${r.patientName}</td>
                <td>${r.doctorName}</td>
                <td>¥${r.regFee}</td>
                <td>
                    <c:choose>
                        <c:when test="${r.status == 0}"><span class="status-0">待就诊</span></c:when>
                        <c:when test="${r.status == 1}"><span class="status-1">待取药</span></c:when>
                        <c:when test="${r.status == 2}"><span class="status-2">已完成</span></c:when>
                        <c:when test="${r.status == -1}"><span class="status--1">已退号</span></c:when>
                    </c:choose>
                </td>
                <td>
                    <c:if test="${r.status == 0}">
                        <a href="/reception/withdraw?id=${r.id}" class="btn-withdraw" onclick="return confirm('确认要为患者【${r.patientName}】办理退号吗？')">退号</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>