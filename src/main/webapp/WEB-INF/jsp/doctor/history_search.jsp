<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>患者历史病历</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 30px; border-radius: 8px; max-width: 900px; margin: 0 auto; }
        .search-area { text-align: center; margin-bottom: 30px; }
        input { width: 300px; padding: 10px; border: 2px solid #1890ff; border-radius: 4px; }
        button { padding: 10px 20px; background: #1890ff; color: white; border: none; border-radius: 4px; cursor: pointer; }

        .record-card { border-left: 4px solid #1890ff; background: #f9f9f9; padding: 15px; margin-bottom: 15px; border-radius: 0 4px 4px 0; }
        .record-title { font-weight: bold; margin-bottom: 5px; color: #333; }
        .record-content { color: #666; font-size: 14px; }
    </style>
</head>
<body>
<div class="box">
    <h2 style="text-align: center; color: #333;">📂 患者历史病历库</h2>

    <form action="/doctor/history" method="get" class="search-area">
        <input type="text" name="idCard" placeholder="请输入患者身份证号..." required>
        <button type="submit">查询历史</button>
    </form>

    <c:if test="${not empty msg}"><div style="color: red; text-align: center;">${msg}</div></c:if>

    <c:if test="${patient != null}">
        <div style="margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #eee;">
            <strong>当前患者：</strong> ${patient.name} (${patient.gender}, ${patient.age}岁)
        </div>

        <c:forEach items="${historyList}" var="h">
            <div class="record-card">
                <div class="record-title">诊断结果：${h.diagnosis}</div>
                <div class="record-content">
                    <p><strong>主诉症状：</strong> ${h.symptoms}</p>
                    <p><strong>医生建议：</strong> ${h.doctorAdvice}</p>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty historyList}">
            <div style="text-align: center; color: #999;">该患者暂无历史就诊记录</div>
        </c:if>
    </c:if>

    <div style="text-align: center; margin-top: 20px;">
        <a href="/main" style="color: #666; text-decoration: none;">返回主页</a>
    </div>
</div>
</body>
</html>