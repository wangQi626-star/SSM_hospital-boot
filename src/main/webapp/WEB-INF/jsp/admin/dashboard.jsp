<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>医院运营数据大屏</title>
    <script src="https://cdn.jsdelivr.net/npm/echarts@5.4.3/dist/echarts.min.js"></script>
    <style>
        body { background: #f0f2f5; font-family: 'Segoe UI', sans-serif; padding: 20px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .header h2 { margin: 0; color: #001529; }

        /* 顶部四个数据卡片 */
        .cards { display: flex; gap: 20px; margin-bottom: 20px; }
        .card { flex: 1; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); }
        .card-title { color: #888; font-size: 14px; margin-bottom: 10px; }
        .card-num { font-size: 32px; font-weight: bold; color: #333; }

        /* 图表区域 */
        .charts { display: flex; gap: 20px; }
        .chart-box { flex: 1; background: white; padding: 20px; border-radius: 8px; height: 400px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); }

        .btn-back { padding: 8px 15px; background: white; border: 1px solid #ccc; text-decoration: none; color: #333; border-radius: 4px; transition: 0.3s; }
        .btn-back:hover { background: #f5f5f5; }
    </style>
</head>
<body>

<div class="header">
    <h2>📊 医院运营数据中心</h2>
    <a href="/main" class="btn-back">返回主页</a>
</div>

<div class="cards">
    <div class="card">
        <div class="card-title">👨‍⚕️ 在职医生</div>
        <div class="card-num">${doctorCount} 人</div>
    </div>
    <div class="card">
        <div class="card-title">🤒 总患者数</div>
        <div class="card-num">${patientCount} 人</div>
    </div>
    <div class="card">
        <div class="card-title">📝 累计挂号</div>
        <div class="card-num">${regCount} 单</div>
    </div>
    <div class="card">
        <div class="card-title">💰 累计营收</div>
        <div class="card-num" style="color: #cf1322;">¥ ${income}</div>
    </div>
</div>

<div class="charts">
    <div class="chart-box" id="chart1"></div>
    <div class="chart-box" id="chart2"></div>
</div>

<script>
    // --- 图表 1: 热门科室挂号占比 (饼图 - 动态数据) ---
    var chart1 = echarts.init(document.getElementById('chart1'));
    var option1 = {
        title: { text: '科室挂号实时占比', left: 'center' },
        tooltip: { trigger: 'item' },
        legend: { bottom: '5%', left: 'center' },
        color: ['#5470c6', '#91cc75', '#fac858', '#ee6666', '#73c0de'],
        series: [
            {
                name: '挂号数量',
                type: 'pie',
                radius: ['40%', '70%'],
                itemStyle: { borderRadius: 10, borderColor: '#fff', borderWidth: 2 },
                data: [
                    // 修改点：我去掉了这里的注释符号，防止 JSP 解析错误
                    { value: ${cntInternal}, name: '内科' },
                    { value: ${cntSurgery}, name: '外科' },
                    { value: ${cntPediatrics}, name: '儿科' },
                    { value: ${cntEye}, name: '眼科' },
                    { value: ${cntTooth}, name: '口腔科' }
                ]
            }
        ]
    };
    chart1.setOption(option1);

    // --- 图表 2: 就诊趋势 (折线图 - 保持静态展示，作为趋势演示) ---
    var chart2 = echarts.init(document.getElementById('chart2'));
    var option2 = {
        title: { text: '近七日就诊流量趋势', left: 'center' },
        tooltip: { trigger: 'axis' },
        xAxis: {
            type: 'category',
            data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日']
        },
        yAxis: { type: 'value' },
        series: [
            {
                data: [8, 15, 12, 20, 18, 25, 22], // 模拟数据
                type: 'line',
                smooth: true,
                areaStyle: { opacity: 0.3 },
                itemStyle: { color: '#1890ff' }
            }
        ]
    };
    chart2.setOption(option2);

    // 窗口大小改变时自动调整图表
    window.onresize = function() {
        chart1.resize();
        chart2.resize();
    };
</script>

</body>
</html>