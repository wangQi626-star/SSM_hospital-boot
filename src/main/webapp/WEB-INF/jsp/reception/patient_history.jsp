<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>患者病历档案</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { background: white; padding: 30px; border-radius: 8px; max-width: 800px; margin: 0 auto; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        .record-card { border-left: 4px solid #722ed1; background: #f9f9f9; padding: 15px; margin-bottom: 15px; border-radius: 0 4px 4px 0; }
        .record-title { font-weight: bold; margin-bottom: 5px; color: #333; font-size: 16px; }
        .record-content { color: #666; font-size: 14px; line-height: 1.6; }
    </style>
</head>
<body>
<div class="box">
    <h2 style="text-align: center; color: #333; border-bottom: 1px solid #eee; padding-bottom: 15px;">📁 患者病历档案库</h2>

    <c:if test="${patient != null}">
        <div style="margin-bottom: 20px; padding: 15px; background: #e6f7ff; border-radius: 4px; border: 1px solid #91d5ff;">
            <strong>患者信息：</strong> ${patient.name} &nbsp;|&nbsp; ${patient.gender} &nbsp;|&nbsp; ${patient.age}岁 &nbsp;|&nbsp; 身份证：${patient.idCard}
        </div>

        <c:forEach items="${historyList}" var="h">
            <div class="record-card">
                <div class="record-title">👩‍⚕️ 诊断结果：${h.diagnosis}</div>
                <div class="record-content">
                    <p><strong>主诉症状：</strong> ${h.symptoms}</p>
                    <p><strong>医生建议：</strong> ${h.doctorAdvice}</p>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty historyList}">
            <div style="text-align: center; padding: 30px; color: #999;">该患者暂无历史就诊记录</div>
        </c:if>
    </c:if>
</div>
</body>
</html>