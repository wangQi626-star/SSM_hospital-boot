<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>医生排班管理</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2 { border-bottom: 2px solid #13c2c2; padding-bottom: 10px; color: #333; } /* 青色主题 */

        .add-box { background: #e6fffb; padding: 20px; border-radius: 6px; margin-bottom: 20px; border: 1px dashed #13c2c2; }
        .form-inline { display: flex; gap: 10px; }
        select, input { padding: 8px; border: 1px solid #87e8de; border-radius: 4px; }
        .btn-add { background: #13c2c2; color: white; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 12px; border-bottom: 1px solid #eee; color: #555; }
        .btn-del { color: #ff4d4f; text-decoration: none; }
        .btn-back { display: block; margin-top: 20px; text-align: center; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="container">
    <h2>🗓️ 医生值班排班表</h2>

    <div class="add-box">
        <form action="/admin/schedule/add" method="post" class="form-inline">
            <select name="doctorId" required>
                <option value="">-- 选择医生 --</option>
                <c:forEach items="${doctors}" var="d">
                    <option value="${d.id}">${d.realName} (${d.jobTitle})</option>
                </c:forEach>
            </select>

            <input type="date" name="workDateParam" required title="选择值班日期">

            <select name="shiftType">
                <option value="全天">全天班</option>
                <option value="上午">上午班</option>
                <option value="下午">下午班</option>
                <option value="夜班">夜班</option>
            </select>

            <button type="submit" class="btn-add">+ 添加排班</button>
        </form>
    </div>

    <table>
        <thead>
        <tr>
            <th>日期</th>
            <th>值班医生</th>
            <th>班次</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="s">
            <tr>
                <td><fmt:formatDate value="${s.workDate}" pattern="yyyy-MM-dd"/></td>
                <td style="font-weight: bold; color: #13c2c2;">${s.doctorName}</td>
                <td>${s.shiftType}</td>
                <td><a href="/admin/schedule/delete?id=${s.id}" class="btn-del">撤销</a></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <a href="/main" class="btn-back">返回主页</a>
</div>
</body>
</html>