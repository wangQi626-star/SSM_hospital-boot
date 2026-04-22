<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>药品库存管理</title>
    <style>
        body { background: #f6ffed; padding: 20px; font-family: sans-serif; }
        .box { background: white; padding: 30px; border-radius: 8px; max-width: 900px; margin: 0 auto; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        h2 { color: #389e0d; border-bottom: 1px solid #eee; padding-bottom: 15px; margin-top: 0; }

        /* 表单样式 */
        .form-inline { display: flex; gap: 10px; background: #f9f9f9; padding: 20px; border-radius: 6px; margin-bottom: 20px; align-items: center; }
        .form-inline input { padding: 10px; border: 1px solid #ddd; border-radius: 4px; flex: 1; }
        .btn-add { background: #52c41a; color: white; border: none; padding: 10px 20px; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-add:hover { background: #73d13d; }

        /* 表格样式 */
        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 12px; text-align: left; color: #666; font-weight: 600; border-bottom: 2px solid #eee; }
        td { padding: 12px; border-bottom: 1px solid #eee; color: #333; }
        tr:hover { background: #f6ffed; }

        .stock-ok { color: #52c41a; font-weight: bold; }
        .stock-low { color: #ff4d4f; font-weight: bold; }

        .back-link { display: block; text-align: center; margin-top: 20px; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="box">
    <h2>💊 药品库存管理中心</h2>

    <form action="/pharmacy/drug/add" method="post" class="form-inline">
        <input type="text" name="drugName" placeholder="药品名称 (如: 阿莫西林)" required>
        <input type="text" name="price" placeholder="单价 (元)" required>
        <input type="number" name="stock" placeholder="入库数量" required>
        <input type="text" name="unit" placeholder="单位 (如: 盒)" required style="flex: 0.5;">
        <button type="submit" class="btn-add">+ 新药入库</button>
    </form>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>药品名称</th>
            <th>单价</th>
            <th>当前库存</th>
            <th>单位</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${drugs}" var="d">
            <tr>
                <td>${d.id}</td>
                <td style="font-weight: 500;">${d.drugName}</td>
                <td>¥ ${d.price}</td>
                <td>
                    <c:choose>
                        <c:when test="${d.stock < 50}"><span class="stock-low">${d.stock} (库存紧张)</span></c:when>
                        <c:otherwise><span class="stock-ok">${d.stock}</span></c:otherwise>
                    </c:choose>
                </td>
                <td>${d.unit}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <a href="/pharmacy/list" class="back-link">← 返回发药中心</a>
</div>
</body>
</html>