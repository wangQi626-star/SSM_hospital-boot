<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>现场挂号办理</title>
    <style>
        body { font-family: sans-serif; padding: 20px; background: #f0f2f5; }
        .form-box {
            background: white;
            padding: 30px;
            border-radius: 8px;
            width: 500px;
            margin: 0 auto;
        }
        h2 { text-align: center; border-bottom: 1px solid #eee; padding-bottom: 10px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, select {
            width: 100%; padding: 8px; box-sizing: border-box;
            border: 1px solid #ccc; border-radius: 4px;
        }
        .btn-submit {
            width: 100%; background: #1890ff; color: white; padding: 10px;
            border: none; border-radius: 4px; cursor: pointer; font-size: 16px;
        }
        .btn-back { display: block; text-align: center; margin-top: 10px; color: #666; }
    </style>
</head>
<body>

<div class="form-box">
    <h2>📋 现场挂号办理</h2>

    <form action="/registration/add" method="post">
        <div class="form-group">
            <label>患者姓名：</label>
            <input type="text" name="name" required placeholder="请输入患者真实姓名">
        </div>

        <div class="form-group">
            <label>身份证号：</label>
            <input type="text" name="idCard" required placeholder="请输入身份证号">
        </div>

        <div class="form-group">
            <label>性别：</label>
            <select name="gender">
                <option value="男">男</option>
                <option value="女">女</option>
            </select>
        </div>

        <div class="form-group">
            <label>年龄：</label>
            <input type="number" name="age" required>
        </div>

        <div class="form-group">
            <label>联系电话：</label>
            <input type="text" name="phone">
        </div>

        <hr>

        <div class="form-group">
            <label>选择科室：</label>
            <select name="deptId" required>
                <option value="">-- 请选择科室 --</option>
                <c:forEach items="${depts}" var="dept">
                    <option value="${dept.id}">${dept.deptName}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label>选择医生：</label>
            <select name="doctorId" required>
                <option value="">-- 请选择医生 --</option>
                <c:forEach items="${doctors}" var="doc">
                    <option value="${doc.id}">${doc.realName} (${doc.jobTitle})</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-group">
            <label>挂号费用：</label>
            <input type="text" value="10.00 元" disabled style="background: #eee;">
        </div>

        <button type="submit" class="btn-submit">确认挂号</button>
        <a href="/main" class="btn-back">返回主页</a>
    </form>
</div>

</body>
</html>