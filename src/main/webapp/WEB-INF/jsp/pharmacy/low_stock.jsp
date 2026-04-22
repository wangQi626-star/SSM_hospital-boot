<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>库存预警中心</title>
    <style>
        body { background: #fff1f0; font-family: sans-serif; padding: 20px; } /* 红色背景基调 */
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 800px; margin: 0 auto; border: 1px solid #ffccc7; }
        h2 { color: #cf1322; border-bottom: 2px solid #ffccc7; padding-bottom: 10px; }

        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th { background: #fff2f0; padding: 12px; color: #cf1322; border-bottom: 2px solid #ffccc7; text-align: left;}
        td { padding: 12px; border-bottom: 1px solid #eee; }
        .stock-num { font-size: 18px; font-weight: bold; color: red; }
        .btn-fix { background: #ff4d4f; color: white; text-decoration: none; padding: 5px 10px; border-radius: 4px; font-size: 12px; }
        .back-btn { display: block; margin-top: 20px; text-align: center; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="box">
    <h2>⚠️ 紧急库存预警 (低于50)</h2>
    <p style="color: #666;">以下药品库存紧张，请尽快安排补货！</p>

    <table>
        <thead><tr><th>药品名称</th><th>剩余库存</th><th>单位</th><th>操作</th></tr></thead>
        <tbody>
        <c:forEach items="${list}" var="d">
            <tr>
                <td style="font-weight: bold;">${d.drugName}</td>
                <td><span class="stock-num">${d.stock}</span></td>
                <td>${d.unit}</td>
                <td><a href="/pharmacy/replenish" class="btn-fix">去补货</a></td>
            </tr>
        </c:forEach>
        <c:if test="${empty list}">
            <tr><td colspan="4" style="text-align:center; padding:20px; color:green;">🎉 目前库存充足，暂无预警</td></tr>
        </c:if>
        </tbody>
    </table>
    <a href="/main" class="back-btn">返回主页</a>
</div>
</body>
</html>