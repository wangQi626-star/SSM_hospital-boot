<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>快速补货入库</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 40px; border-radius: 8px; max-width: 500px; margin: 50px auto; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #096dd9; margin-top: 0; }
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        select, input { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        button { width: 100%; background: #1890ff; color: white; padding: 12px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
        button:hover { background: #40a9ff; }
        .back-btn { display: block; text-align: center; margin-top: 15px; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="box">
    <h2>📦 药品快速补货/入库</h2>

    <form action="/pharmacy/drug/replenish" method="post">
        <div class="form-group">
            <label>选择药品：</label>
            <select name="id" required>
                <option value="">-- 请选择要补货的药品 --</option>
                <c:forEach items="${drugs}" var="d">
                    <option value="${d.id}">${d.drugName} (当前: ${d.stock}${d.unit})</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label>入库数量：</label>
            <input type="number" name="count" placeholder="例如: 100" min="1" required>
        </div>

        <button type="submit">确认入库</button>
    </form>

    <a href="/main" class="back-btn">返回主页</a>
</div>
</body>
</html>