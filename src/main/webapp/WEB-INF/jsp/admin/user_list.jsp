<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>用户账号管理</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h2 { border-bottom: 2px solid #1890ff; padding-bottom: 10px; color: #333; }

        /* 添加表单区 */
        .add-box { background: #f9f9f9; padding: 20px; border-radius: 6px; margin-bottom: 30px; border: 1px dashed #ccc; }
        .form-inline { display: flex; gap: 10px; flex-wrap: wrap; align-items: center; }
        input, select { padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        .btn-add { background: #1890ff; color: white; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; }
        .btn-add:hover { background: #40a9ff; }

        /* 表格区 */
        table { width: 100%; border-collapse: collapse; }
        th { background: #fafafa; padding: 12px; text-align: left; border-bottom: 2px solid #eee; }
        td { padding: 12px; border-bottom: 1px solid #eee; color: #555; }
        tr:hover { background: #e6f7ff; }

        .role-tag { padding: 2px 8px; border-radius: 4px; font-size: 12px; color: white; }
        .role-1 { background: #f5222d; } /* 管理员-红 */
        .role-2 { background: #1890ff; } /* 医生-蓝 */
        .role-3 { background: #52c41a; } /* 前台-绿 */
        .role-4 { background: #fa8c16; } /* 药房-橙 */

        .btn-del { color: #ff4d4f; text-decoration: none; font-size: 14px; }
        .btn-del:hover { text-decoration: underline; }
        .btn-back { display: block; margin-top: 20px; color: #666; text-decoration: none; }
    </style>
    <script>
        // 简单的脚本：只有选“医生”时才显示“选择科室”
        function toggleDept(val) {
            var deptSelect = document.getElementById("deptSelect");
            if (val == '2') { // 医生
                deptSelect.style.display = "inline-block";
                deptSelect.required = true;
            } else {
                deptSelect.style.display = "none";
                deptSelect.required = false;
            }
        }
    </script>
</head>
<body>

<div class="container">
    <h2>👥 用户账号管理</h2>

    <div class="add-box">
        <h4>+ 添加新员工</h4>
        <form action="/admin/user/add" method="post" class="form-inline">
            <input type="text" name="username" placeholder="登录账号 (必填)" required>
            <input type="text" name="realName" placeholder="真实姓名 (必填)" required>
            <input type="text" name="password" placeholder="密码 (默认123456)">

            <select name="role" onchange="toggleDept(this.value)" required>
                <option value="">-- 选择角色 --</option>
                <option value="1">管理员</option>
                <option value="2">医生</option>
                <option value="3">前台</option>
                <option value="4">药房</option>
            </select>

            <select name="deptId" id="deptSelect" style="display: none;">
                <option value="">-- 选择所属科室 --</option>
                <c:forEach items="${depts}" var="d">
                    <option value="${d.id}">${d.deptName}</option>
                </c:forEach>
            </select>

            <button type="submit" class="btn-add">创建用户</button>
        </form>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>账号</th>
            <th>姓名</th>
            <th>角色</th>
            <th>所属科室 (仅医生)</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${users}" var="u">
            <tr>
                <td>${u.id}</td>
                <td>${u.username}</td>
                <td>${u.realName}</td>
                <td>
                    <span class="role-tag role-${u.role}">
                        <c:choose>
                            <c:when test="${u.role==1}">管理员</c:when>
                            <c:when test="${u.role==2}">医生</c:when>
                            <c:when test="${u.role==3}">前台</c:when>
                            <c:when test="${u.role==4}">药房</c:when>
                        </c:choose>
                    </span>
                </td>
                <td>
                    <c:if test="${u.role == 2}">
                        <c:forEach items="${depts}" var="d">
                            <c:if test="${d.id == u.deptId}">${d.deptName}</c:if>
                        </c:forEach>
                    </c:if>
                    <c:if test="${u.role != 2}">-</c:if>
                </td>
                <td>
                    <c:if test="${u.id != 1}">
                        <a href="/admin/user/delete?id=${u.id}" class="btn-del" onclick="return confirm('确定要删除这个账号吗？')">删除</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <div style="text-align: center;">
        <a href="/main" class="btn-back">返回主页</a>
    </div>
</div>

</body>
</html>