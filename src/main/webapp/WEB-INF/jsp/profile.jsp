<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>个人中心</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #f0f2f5; font-family: 'Segoe UI', sans-serif; padding: 20px; }

        .container { max-width: 900px; margin: 30px auto; }

        /* 顶部标题栏 */
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .header h2 { margin: 0; color: #001529; border-left: 5px solid #1890ff; padding-left: 15px; }
        .btn-home { text-decoration: none; color: #555; background: white; padding: 8px 20px; border-radius: 4px; border: 1px solid #ccc; transition: 0.3s; }
        .btn-home:hover { background: #f5f5f5; }

        /* 内容区布局 */
        .content-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 30px; }

        .card { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); }
        .card-title { font-size: 18px; font-weight: bold; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 1px solid #eee; display: flex; align-items: center; gap: 10px; }

        /* 表单样式 */
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; color: #666; font-weight: 500; }
        input { width: 100%; padding: 10px; border: 1px solid #d9d9d9; border-radius: 4px; box-sizing: border-box; transition: 0.3s; }
        input:focus { border-color: #1890ff; outline: none; box-shadow: 0 0 0 2px rgba(24,144,255,0.2); }
        input:disabled { background: #f5f5f5; color: #999; cursor: not-allowed; }

        .btn-save { width: 100%; padding: 10px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; font-weight: 500; transition: 0.3s; }
        .btn-blue { background: #1890ff; color: white; }
        .btn-blue:hover { background: #40a9ff; }
        .btn-red { background: #ff4d4f; color: white; }
        .btn-red:hover { background: #ff7875; }

        .error-msg { background: #fff1f0; border: 1px solid #ffa39e; padding: 10px; border-radius: 4px; color: #cf1322; margin-bottom: 15px; display: flex; align-items: center; gap: 10px; }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2>👤 个人中心 / Personal Center</h2>
        <a href="/main" class="btn-home"><i class="fa-solid fa-house"></i> 返回首页</a>
    </div>

    <c:if test="${not empty msg}">
        <div class="error-msg">
            <i class="fa-solid fa-circle-exclamation"></i> ${msg}
        </div>
    </c:if>

    <div class="content-grid">

        <div class="card">
            <div class="card-title">
                <i class="fa-solid fa-id-card" style="color: #1890ff;"></i> 基本资料
            </div>
            <form action="/profile/updateInfo" method="post">
                <input type="hidden" name="id" value="${LOGIN_USER.id}">

                <div class="form-group">
                    <label>登录账号 (不可修改)</label>
                    <input type="text" value="${LOGIN_USER.username}" disabled>
                </div>

                <div class="form-group">
                    <label>用户角色</label>
                    <input type="text" value="<c:choose><c:when test='${LOGIN_USER.role==1}'>管理员</c:when><c:when test='${LOGIN_USER.role==2}'>医生</c:when><c:when test='${LOGIN_USER.role==3}'>前台</c:when><c:when test='${LOGIN_USER.role==4}'>药房</c:when></c:choose>" disabled>
                </div>

                <div class="form-group">
                    <label>真实姓名</label>
                    <input type="text" name="realName" value="${LOGIN_USER.realName}" required>
                </div>

                <button type="submit" class="btn-save btn-blue">
                    <i class="fa-regular fa-floppy-disk"></i> 保存修改
                </button>
            </form>
        </div>

        <div class="card">
            <div class="card-title">
                <i class="fa-solid fa-shield-halved" style="color: #ff4d4f;"></i> 修改密码
            </div>
            <form action="/profile/updatePwd" method="post">
                <div class="form-group">
                    <label>当前旧密码</label>
                    <input type="password" name="oldPwd" placeholder="请输入正在使用的密码" required>
                </div>

                <div class="form-group">
                    <label>新密码</label>
                    <input type="password" name="newPwd" placeholder="请输入新密码" required>
                </div>

                <div class="form-group">
                    <label>确认新密码</label>
                    <input type="password" name="confirmPwd" placeholder="请再次输入新密码" required oninput="checkPwd(this)">
                </div>

                <button type="submit" class="btn-save btn-red" id="pwdBtn">
                    <i class="fa-solid fa-lock"></i> 确认修改并重新登录
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    // 简单的前端校验：两次密码是否一致
    function checkPwd(input) {
        var newPwd = document.getElementsByName("newPwd")[0].value;
        var btn = document.getElementById("pwdBtn");
        if (input.value !== newPwd) {
            input.style.borderColor = "red";
            btn.disabled = true;
            btn.style.opacity = 0.5;
        } else {
            input.style.borderColor = "#52c41a"; // 绿色
            btn.disabled = false;
            btn.style.opacity = 1;
        }
    }
</script>

</body>
</html>