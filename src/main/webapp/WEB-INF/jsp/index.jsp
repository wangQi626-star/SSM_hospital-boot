<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>智慧医院管理系统 - 工作台</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* ============ 全局样式 ============ */
        :root {
            --primary-color: #1890ff;   /* 医疗蓝 */
            --success-color: #52c41a;   /* 成功绿 */
            --warning-color: #faad14;   /* 警告黄 */
            --danger-color: #ff4d4f;    /* 危险红 */
            --bg-color: #f0f2f5;        /* 背景灰 */
            --card-bg: #ffffff;
            --text-main: #333333;
            --text-sub: #666666;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
        }

        /* ============ 顶部导航栏 ============ */
        .navbar {
            background: linear-gradient(90deg, #001529 0%, #002c55 100%);
            color: white;
            padding: 0 40px;
            height: 64px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }

        .navbar-brand {
            font-size: 20px;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            font-size: 14px;
        }

        .role-badge {
            padding: 2px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
        }
        /* 角色标签颜色 */
        .badge-admin { background: #ff4d4f; color: white; }
        .badge-doc { background: #1890ff; color: white; }
        .badge-front { background: #722ed1; color: white; }
        .badge-pharm { background: #52c41a; color: white; }

        .btn-logout {
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            transition: 0.3s;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        .btn-logout:hover { color: white; }

        /* ============ 主内容区域 ============ */
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }

        /* ============ 公告栏 ============ */
        .notice-wrapper {
            background: #fffbe6;
            border: 1px solid #ffe58f;
            border-radius: 4px;
            padding: 10px 20px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            color: #d48806;
            box-shadow: 0 2px 6px rgba(0,0,0,0.02);
        }
        .notice-icon { margin-right: 15px; font-size: 18px; }

        /* ============ 功能卡片网格 ============ */
        .role-section {
            animation: fadeIn 0.5s ease-in-out;
        }

        .section-title {
            font-size: 24px;
            margin-bottom: 20px;
            border-left: 5px solid var(--primary-color);
            padding-left: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .section-subtitle {
            font-size: 14px;
            color: var(--text-sub);
            font-weight: normal;
        }

        .grid-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 25px;
        }

        /* ============ 核心：美化后的卡片按钮 ============ */
        .menu-card {
            background: var(--card-bg);
            border-radius: 12px;
            padding: 30px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            border: 1px solid #e8e8e8;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
            text-decoration: none;
            color: var(--text-main);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 160px; /* 固定高度，整齐 */
        }

        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            border-color: var(--primary-color);
        }

        .menu-icon {
            font-size: 40px;
            margin-bottom: 15px;
            color: var(--primary-color);
            transition: 0.3s;
        }

        .menu-card:hover .menu-icon {
            transform: scale(1.1);
        }

        .menu-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .menu-desc {
            font-size: 12px;
            color: var(--text-sub);
        }

        /* 不同颜色的卡片主题 */
        .theme-blue .menu-icon { color: #1890ff; }
        .theme-green .menu-icon { color: #52c41a; }
        .theme-orange .menu-icon { color: #fa8c16; }
        .theme-red .menu-icon { color: #ff4d4f; }
        .theme-purple .menu-icon { color: #722ed1; }
        .theme-cyan .menu-icon { color: #13c2c2; }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="navbar-brand">
        <i class="fa-solid fa-hospital-user"></i> 智慧医院多端管理系统
    </div>
    <div class="user-info">
        <span>欢迎,
            <a href="/profile" style="color: white; text-decoration: underline; font-weight: bold;" title="点击进入个人中心">
                ${LOGIN_USER.realName}
            </a>
        </span>

        <c:choose>
            <c:when test="${LOGIN_USER.role == 1}"><span class="role-badge badge-admin">管理员</span></c:when>
            <c:when test="${LOGIN_USER.role == 2}"><span class="role-badge badge-doc">医生</span></c:when>
            <c:when test="${LOGIN_USER.role == 3}"><span class="role-badge badge-front">前台</span></c:when>
            <c:when test="${LOGIN_USER.role == 4}"><span class="role-badge badge-pharm">药房</span></c:when>
        </c:choose>

        <a href="/profile" class="btn-logout" style="margin-right: 10px;">
            <i class="fa-solid fa-user-gear"></i> 个人中心
        </a>

        <a href="/logout" class="btn-logout">
            <i class="fa-solid fa-right-from-bracket"></i> 退出
        </a>
    </div>
</div>

<div class="container">

    <c:if test="${not empty sysNotice}">
        <div class="notice-wrapper">
            <i class="fa-solid fa-bullhorn notice-icon"></i>
            <marquee direction="left" scrollamount="8" style="flex: 1; font-weight: 500;">
                <span style="margin-right: 30px;">${sysNotice.title}</span>
                <span style="color: #666; font-weight: normal;">${sysNotice.content} (${sysNotice.createTime})</span>
            </marquee>
        </div>
    </c:if>


    <c:if test="${LOGIN_USER.role == 1}">
        <div class="role-section">
            <div class="section-title">
                管理员工作台
                <span class="section-subtitle">系统运维与核心数据管理</span>
            </div>
            <div class="grid-container">
                <a href="/admin/dashboard" class="menu-card theme-blue">
                    <i class="fa-solid fa-chart-pie menu-icon"></i>
                    <div class="menu-title">运营数据大屏</div>
                    <div class="menu-desc">可视化查看医院核心指标</div>
                </a>

                <a href="/admin/users" class="menu-card theme-orange">
                    <i class="fa-solid fa-users-gear menu-icon"></i>
                    <div class="menu-title">用户账号管理</div>
                    <div class="menu-desc">管理医生、前台、药房账号</div>
                </a>

                <a href="/admin/depts" class="menu-card theme-purple">
                    <i class="fa-solid fa-building-user menu-icon"></i>
                    <div class="menu-title">科室设置</div>
                    <div class="menu-desc">创建与维护医院科室</div>
                </a>

                <a href="/admin/notices" class="menu-card theme-red">
                    <i class="fa-solid fa-scroll menu-icon"></i>
                    <div class="menu-title">公告发布</div>
                    <div class="menu-desc">全院通知信息发布</div>
                </a>

                <a href="/admin/schedules" class="menu-card theme-cyan">
                    <i class="fa-regular fa-calendar-check menu-icon"></i>
                    <div class="menu-title">排班管理</div>
                    <div class="menu-desc">制定医生的值班计划</div>
                </a>
            </div>
        </div>
    </c:if>

    <c:if test="${LOGIN_USER.role == 2}">
        <div class="role-section">
            <div class="section-title">
                医生诊疗工作台
                <span class="section-subtitle">患者接诊与医疗记录</span>
            </div>
            <div class="grid-container">
                <a href="/doctor/patients" class="menu-card theme-blue">
                    <i class="fa-solid fa-user-doctor menu-icon"></i>
                    <div class="menu-title">查看待诊患者</div>
                    <div class="menu-desc">开始今天的接诊工作</div>
                </a>

                <a href="/doctor/drugs" class="menu-card theme-green">
                    <i class="fa-solid fa-capsules menu-icon"></i>
                    <div class="menu-title">药品库存查询</div>
                    <div class="menu-desc">开方前查询药品余量</div>
                </a>

                <a href="/doctor/history" class="menu-card theme-orange">
                    <i class="fa-solid fa-clock-rotate-left menu-icon"></i>
                    <div class="menu-title">患者历史病历</div>
                    <div class="menu-desc">查询患者过往诊断记录</div>
                </a>

                <a href="/doctor/schedule" class="menu-card theme-cyan">
                    <i class="fa-regular fa-calendar-days menu-icon"></i>
                    <div class="menu-title">我的排班表</div>
                    <div class="menu-desc">查看近期的值班安排</div>
                </a>

                <a href="/doctor/stats" class="menu-card theme-purple">
                    <i class="fa-solid fa-chart-line menu-icon"></i>
                    <div class="menu-title">工作量统计</div>
                    <div class="menu-desc">查看个人累计接诊数据</div>
                </a>
            </div>
        </div>
    </c:if>

    <c:if test="${LOGIN_USER.role == 3}">
        <div class="role-section">
            <div class="section-title">
                前台服务中心
                <span class="section-subtitle">挂号登记与接待服务</span>
            </div>
            <div class="grid-container">
                <a href="/registration/toRegister" class="menu-card theme-blue">
                    <i class="fa-solid fa-pen-to-square menu-icon"></i>
                    <div class="menu-title">现场挂号办理</div>
                    <div class="menu-desc">录入信息并分配医生</div>
                </a>

                <a href="/reception/history" class="menu-card theme-red">
                    <i class="fa-solid fa-list-check menu-icon"></i>
                    <div class="menu-title">挂号记录 & 退号</div>
                    <div class="menu-desc">查询流水或处理退号</div>
                </a>

                <a href="/reception/patients" class="menu-card theme-orange">
                    <i class="fa-solid fa-address-card menu-icon"></i>
                    <div class="menu-title">患者档案库</div>
                    <div class="menu-desc">管理与修改患者信息</div>
                </a>

                <a href="/reception/schedules" class="menu-card theme-cyan">
                    <i class="fa-solid fa-calendar-week menu-icon"></i>
                    <div class="menu-title">查询值班表</div>
                    <div class="menu-desc">回答患者关于医生排班的咨询</div>
                </a>
            </div>
        </div>
    </c:if>

    <c:if test="${LOGIN_USER.role == 4}">
        <div class="role-section">
            <div class="section-title">
                药房管理中心
                <span class="section-subtitle">药品分发与库存控制</span>
            </div>
            <div class="grid-container">
                <a href="/pharmacy/list" class="menu-card theme-blue">
                    <i class="fa-solid fa-pills menu-icon"></i>
                    <div class="menu-title">处方审核发药</div>
                    <div class="menu-desc">处理医生开具的处方</div>
                </a>

                <a href="/pharmacy/replenish" class="menu-card theme-green">
                    <i class="fa-solid fa-truck-ramp-box menu-icon"></i>
                    <div class="menu-title">快速补货入库</div>
                    <div class="menu-desc">新到药品快速登记入库</div>
                </a>

                <a href="/pharmacy/drugs" class="menu-card theme-purple">
                    <i class="fa-solid fa-boxes-stacked menu-icon"></i>
                    <div class="menu-title">药品库存管理</div>
                    <div class="menu-desc">维护所有药品基础信息</div>
                </a>

                <a href="/pharmacy/lowStock" class="menu-card theme-red">
                    <i class="fa-solid fa-triangle-exclamation menu-icon"></i>
                    <div class="menu-title">库存缺货预警</div>
                    <div class="menu-desc">查看当前急需补货的药品</div>
                </a>

                <a href="/pharmacy/history" class="menu-card theme-cyan">
                    <i class="fa-solid fa-file-invoice menu-icon"></i>
                    <div class="menu-title">发药历史记录</div>
                    <div class="menu-desc">追溯过往的发药操作</div>
                </a>
            </div>
        </div>
    </c:if>

</div>

</body>
</html>