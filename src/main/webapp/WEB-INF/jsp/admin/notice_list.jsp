<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>医院公告管理</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .container { max-width: 900px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2 { border-bottom: 2px solid #faad14; padding-bottom: 10px; color: #333; } /* 黄色主题 */

        .add-box { background: #fffbe6; padding: 20px; border-radius: 6px; margin-bottom: 20px; border: 1px dashed #faad14; }
        .form-row { margin-bottom: 10px; }
        input[type="text"] { width: 100%; padding: 8px; border: 1px solid #ffe58f; border-radius: 4px; box-sizing: border-box; }
        textarea { width: 100%; height: 80px; padding: 8px; border: 1px solid #ffe58f; border-radius: 4px; box-sizing: border-box; }
        .btn-add { background: #faad14; color: white; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; }

        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background: #fafafa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 12px; border-bottom: 1px solid #eee; color: #555; }
        .btn-del { color: #ff4d4f; text-decoration: none; }
        .btn-back { display: block; margin-top: 20px; text-align: center; color: #666; text-decoration: none; }
    </style>
</head>
<body>
<div class="container">
    <h2>📢 医院公告发布</h2>

    <div class="add-box">
        <form action="/admin/notice/add" method="post">
            <div class="form-row">
                <input type="text" name="title" placeholder="公告标题 (如: 五一放假通知)" required>
            </div>
            <div class="form-row">
                <textarea name="content" placeholder="公告正文内容..." required></textarea>
            </div>
            <button type="submit" class="btn-add">🚀 发布公告</button>
        </form>
    </div>

    <table>
        <thead>
        <tr>
            <th style="width: 200px;">发布时间</th>
            <th>标题</th>
            <th>内容摘要</th>
            <th style="width: 60px;">操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${list}" var="n">
            <tr>
                <td><fmt:formatDate value="${n.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                <td style="font-weight: bold;">${n.title}</td>
                <td title="${n.content}">
                    <c:choose>
                        <c:when test="${n.content.length() > 20}">${n.content.substring(0, 20)}...</c:when>
                        <c:otherwise>${n.content}</c:otherwise>
                    </c:choose>
                </td>
                <td><a href="/admin/notice/delete?id=${n.id}" class="btn-del" onclick="return confirm('删除不可恢复，确定吗？')">删除</a></td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
    <a href="/main" class="btn-back">返回主页</a>
</div>
</body>
</html>