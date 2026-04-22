<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>接诊中 - ${patient.name}</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; display: flex; justify-content: center; }
        .main-box { width: 1000px; display: flex; gap: 20px; }

        /* 左侧：患者卡片 */
        .left-panel { flex: 1; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); height: fit-content; }
        .avatar { width: 60px; height: 60px; background: #ddd; border-radius: 50%; margin: 0 auto 10px; display: flex; align-items: center; justify-content: center; font-size: 24px; }
        .info-item { margin-bottom: 15px; border-bottom: 1px dashed #eee; padding-bottom: 10px; }
        .info-label { color: #888; font-size: 13px; margin-bottom: 5px; }
        .info-val { font-size: 16px; color: #333; font-weight: 500; }

        /* 右侧：诊断表单 */
        .right-panel { flex: 3; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h3 { margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 15px; color: #1890ff; }

        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-weight: bold; color: #333; }
        textarea { width: 100%; height: 80px; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-family: sans-serif; box-sizing: border-box; resize: vertical; }
        textarea:focus { border-color: #1890ff; outline: none; }

        .btn-submit { background: #52c41a; color: white; padding: 12px 30px; border: none; border-radius: 4px; font-size: 16px; cursor: pointer; float: right; }
        .btn-submit:hover { background: #73d13d; }
    </style>
</head>
<body>

<div class="main-box">
    <div class="left-panel">
        <div class="avatar">👤</div>
        <div style="text-align: center; margin-bottom: 20px; font-size: 20px; font-weight: bold;">${patient.name}</div>

        <div class="info-item">
            <div class="info-label">性别 / 年龄</div>
            <div class="info-val">${patient.gender} / ${patient.age}岁</div>
        </div>
        <div class="info-item">
            <div class="info-label">身份证号</div>
            <div class="info-val">${patient.idCard}</div>
        </div>
        <div class="info-item">
            <div class="info-label">联系电话</div>
            <div class="info-val">${patient.phone}</div>
        </div>
        <div class="info-item">
            <div class="info-label">当前挂号单ID</div>
            <div class="info-val">#${reg.id}</div>
        </div>
        <div style="text-align: center; margin-top: 15px;">
            <a href="/doctor/history?idCard=${patient.idCard}" target="_blank" style="display:inline-block; padding:8px 15px; background:#1890ff; color:white; border-radius:4px; text-decoration:none; font-size:14px;">查看历史病历</a>
        </div>
    </div>

    <div class="right-panel">
        <h3>📝 填写病历</h3>
        <form action="/doctor/finish" method="post">
            <input type="hidden" name="regId" value="${reg.id}">

            <div class="form-group">
                <label>主诉 (Symptoms)：</label>
                <textarea name="symptoms" placeholder="患者哪里不舒服？例如：头痛3天，伴有发热..." required></textarea>
            </div>

            <div class="form-group">
                <label>诊断结果 (Diagnosis)：</label>
                <textarea name="diagnosis" placeholder="例如：上呼吸道感染" required></textarea>
            </div>

            <div class="form-group">
                <label>医嘱 (Doctor Advice)：</label>
                <textarea name="doctorAdvice" placeholder="例如：多喝水，注意休息，禁辛辣。" required></textarea>
            </div>

            <button type="submit" class="btn-submit">✅ 提交诊断 & 结束就诊</button>
        </form>
    </div>
</div>

</body>
</html>