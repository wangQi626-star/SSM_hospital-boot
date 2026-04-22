<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>个人工作统计</title>
    <style>
        body { background: #f0f2f5; font-family: sans-serif; padding: 20px; }
        .box { max-width: 800px; margin: 0 auto; }
        .header { text-align: center; margin-bottom: 30px; }

        .cards { display: flex; gap: 20px; justify-content: center; }
        .card { background: white; padding: 30px; border-radius: 10px; width: 200px; text-align: center; box-shadow: 0 4px 10px rgba(0,0,0,0.05); }
        .num { font-size: 40px; font-weight: bold; margin: 10px 0; }
        .label { color: #888; font-size: 14px; }

        .c1 .num { color: #1890ff; }
        .c2 .num { color: #52c41a; }
        .c3 .num { color: #fa8c16; }

        .btn-back { display: block; text-align: center; margin-top: 40px; text-decoration: none; color: #555; background: white; width: 100px; padding: 10px; margin-left: auto; margin-right: auto; border-radius: 20px; }
    </style>
</head>
<body>
<div class="box">
    <div class="header">
        <h2>📈 个人工作量统计</h2>
        <p>数据实时更新，记录您的每一份辛勤付出</p>
    </div>

    <div class="cards">
        <div class="card c1">
            <div class="label">累计接诊 (人次)</div>
            <div class="num">${totalCount}</div>
        </div>
        <div class="card c2">
            <div class="label">已完成/出院</div>
            <div class="num">${finishedCount}</div>
        </div>
        <div class="card c3">
            <div class="label">当前处理中</div>
            <div class="num">${waitingCount}</div>
        </div>
    </div>

    <a href="/main" class="btn-back">返回主页</a>
</div>
</body>
</html>