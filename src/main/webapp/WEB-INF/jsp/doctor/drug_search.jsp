<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>药品库存查询</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 20px; border-radius: 8px; max-width: 800px; margin: 0 auto; }
        .search-box { display: flex; gap: 10px; margin-bottom: 20px; background: #fafafa; padding: 15px; border-radius: 6px; }
        input { flex: 1; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        button { background: #1890ff; color: white; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; border-bottom: 1px solid #eee; text-align: left; }
        .low-stock { color: red; font-weight: bold; }
        .back-btn { display: inline-block; margin-top: 15px; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="box">
    <h2>💊 药品辅助查询</h2>
    <form action="/doctor/drugs" method="get" class="search-box">
        <input type="text" name="keyword" value="${keyword}" placeholder="输入药品名称（如：感冒灵）...">
        <button type="submit">🔍 查询</button>
    </form>

    <table>
        <thead><tr><th>药品名</th><th>当前库存</th><th>单位</th><th>单价</th></tr></thead>
        <tbody>
        <c:forEach items="${list}" var="d">
            <tr>
                <td style="font-weight: bold;">${d.drugName}</td>
                <td>
                    <c:choose>
                        <c:when test="${d.stock <= 10}"><span class="low-stock">${d.stock} (缺货)</span></c:when>
                        <c:otherwise>${d.stock}</c:otherwise>
                    </c:choose>
                </td>
                <td>${d.unit}</td>
                <td>¥${d.price}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <a href="/main" class="back-btn">返回主页</a>
</div>
</body>
</html>