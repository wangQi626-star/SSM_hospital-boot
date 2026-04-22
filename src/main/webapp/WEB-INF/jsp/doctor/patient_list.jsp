<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>医生工作台 - 待诊患者</title>
    <style>
        body { background: #f0f2f5; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; }

        /* 顶部标题栏 */
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .header h2 { color: #333; margin: 0; border-left: 5px solid #1890ff; padding-left: 15px; }
        .btn-home { text-decoration: none; color: #666; font-size: 14px; background: white; padding: 8px 15px; border-radius: 4px; border: 1px solid #ddd; }

        /* 表格卡片 */
        .card { background: white; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); overflow: hidden; }

        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 15px; text-align: left; color: #555; font-weight: 600; border-bottom: 1px solid #f0f0f0; }
        td { padding: 15px; border-bottom: 1px solid #f0f0f0; color: #333; }
        tr:last-child td { border-bottom: none; }
        tr:hover { background-color: #e6f7ff; } /* 鼠标悬停变色 */

        /* 状态标签 */
        .tag { background: #e6f7ff; color: #1890ff; padding: 4px 8px; border-radius: 4px; font-size: 12px; border: 1px solid #91d5ff; }

        /* 按钮 */
        .btn-action {
            background: #1890ff; color: white; padding: 8px 16px;
            text-decoration: none; border-radius: 4px; font-size: 14px;
            transition: all 0.3s;
        }
        .btn-action:hover { background: #40a9ff; box-shadow: 0 2px 8px rgba(24,144,255,0.4); }

        .empty-tips { padding: 40px; text-align: center; color: #999; }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2>🩺 待诊患者列表</h2>
        <a href="/main" class="btn-home">返回主页</a>
    </div>

    <div class="card">
        <table>
            <thead>
            <tr>
                <th>挂号单号</th>
                <th>患者姓名</th>
                <th>挂号时间</th>
                <th>状态</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${list}" var="reg">
                <tr>
                    <td>#${reg.id}</td>
                    <td style="font-weight: bold; font-size: 16px;">${reg.patientName}</td>
                    <td><fmt:formatDate value="${reg.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                    <td><span class="tag">等待就诊</span></td>
                    <td>
                        <a href="/doctor/consult/${reg.id}" class="btn-action">开始接诊</a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty list}">
                <tr>
                    <td colspan="5" class="empty-tips">暂无待诊患者，您可以休息一下 ☕</td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>