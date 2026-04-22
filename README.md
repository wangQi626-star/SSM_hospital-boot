# hospital-boot

基于 Spring Boot + MyBatis-Plus + JSP 的门诊管理示例系统，包含登录、挂号、医生接诊、药房发药、后台管理等功能。

## 1. 需要下载的软件清单

### 必装
- JDK 17（项目 `pom.xml` 指定 `java.version=17`）
- MySQL 8.x（项目使用 `mysql-connector-java:8.0.33`）
- Maven 3.8+（可选，项目自带 Maven Wrapper，可不单独安装）
- Git（可选，用于拉取代码）

### 推荐
- IntelliJ IDEA / VS Code（Java 开发）
- Navicat / DBeaver（数据库可视化管理）
- Postman（接口调试，可选）

## 2. 环境配置

## 2.1 JDK 配置（Windows）
1. 安装 JDK 17。
2. 设置环境变量：
   - `JAVA_HOME` 指向 JDK 安装目录（例如 `C:\Program Files\Java\jdk-17`）
   - 在 `Path` 中追加 `%JAVA_HOME%\bin`
3. 验证：
   - `java -version`
   - `javac -version`

## 2.2 MySQL 配置
1. 启动 MySQL 服务。
2. 创建数据库（名称需与配置一致）：
   - `hospital_db`
3. 在数据库中初始化业务表（项目实体对应表名）：
   - `sys_user`（用户）
   - `department`（科室）
   - `patient`（患者）
   - `registration`（挂号）
   - `medical_record`（病历）
   - `drug`（药品）
   - `doctor_schedule`（排班）
   - `sys_notice`（系统公告）

> 说明：当前仓库未包含 SQL 初始化脚本，请根据上面表名自行建表并准备基础数据（至少需要管理员/医生/前台/药房账号）。

## 2.3 项目配置文件
编辑 `src/main/resources/application.properties`，重点检查以下配置：

- `server.port=8080`
- JSP 视图前后缀
  - `spring.mvc.view.prefix=/WEB-INF/jsp/`
  - `spring.mvc.view.suffix=.jsp`
- 数据源
  - `spring.datasource.url=jdbc:mysql://localhost:3306/hospital_db?...`
  - `spring.datasource.username=root`
  - `spring.datasource.password=123456`（改成你的真实密码）
  - `spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver`

## 3. 如何运行

### 方式 A：使用 Maven Wrapper（推荐）
在项目根目录执行：

```bash
mvnw.cmd spring-boot:run
```

启动成功后访问：
- 登录页：`http://localhost:8080/`

### 方式 B：先打包再运行
```bash
mvnw.cmd clean package -DskipTests
java -jar target/hospital-boot-0.0.1-SNAPSHOT.jar
```

## 4. 关键代码功能介绍

## 4.1 启动入口
- `src/main/java/org/example/hospitalboot/HospitalBootApplication.java`
  - Spring Boot 启动类，程序入口 `main`。

## 4.2 登录与会话
- `src/main/java/org/example/hospitalboot/controller/LoginController.java`
  - `/`：进入登录页。
  - `/login`：校验账号密码，成功后写入 `LOGIN_USER` 到 Session。
  - `/main`：登录后主页，并加载最新系统公告。
  - `/logout`：清理 Session 并退出。
- `src/main/java/org/example/hospitalboot/service/impl/UserServiceImpl.java`
  - `login`：基于 `username + password` 查询用户。

## 4.3 挂号与前台
- `src/main/java/org/example/hospitalboot/controller/RegistrationController.java`
  - `/registration/toRegister`：加载科室+医生，进入挂号页。
  - `/registration/add`：新增患者并创建挂号单（默认挂号费 10 元，状态=0 待就诊）。
- `src/main/java/org/example/hospitalboot/controller/ReceptionController.java`
  - 患者档案维护。
  - 挂号历史查询。
  - 退号（仅待就诊状态允许，置为 -1）。
  - 医生排班查看。

## 4.4 医生接诊
- `src/main/java/org/example/hospitalboot/controller/DoctorController.java`
  - 待诊列表（按医生本人过滤，状态=0）。
  - 接诊完成后写入病历，并将挂号状态改为 1（待取药）。
  - 药品检索、患者历史病历查询。
  - 医生个人排班与工作统计（总量/已完成/待处理）。

## 4.5 药房发药
- `src/main/java/org/example/hospitalboot/controller/PharmacyController.java`
  - 待取药列表（状态=1）。
  - 发药完成后将状态改为 2（已完成）。
  - 药品管理（新增/查看）。
  - 低库存预警（`stock <= 50`）。
  - 发药历史、快速补货。

## 4.6 管理员后台
- `src/main/java/org/example/hospitalboot/controller/AdminController.java`
  - 仪表盘：医生数、患者数、挂号数、收入统计等。
  - 用户管理（含医生账号）。
  - 科室管理。
  - 公告管理（发布/删除）。
  - 排班管理（新增/删除、按日期查看）。

## 4.7 页面与路由关系
- JSP 页面目录：`src/main/webapp/WEB-INF/jsp`
- 典型分组：
  - `admin/*`
  - `doctor/*`
  - `reception/*`
  - `pharmacy/*`

## 5. 角色说明（`sys_user.role`）
- `1`：管理员
- `2`：医生
- `3`：前台
- `4`：药房

## 6. 常见问题

### 6.1 启动报数据库连接失败
- 检查 MySQL 服务是否启动。
- 检查 `application.properties` 中 URL、账号、密码。
- 检查数据库 `hospital_db` 和业务表是否已创建。

### 6.2 页面 404 或 JSP 无法渲染
- 确认已引入 `tomcat-embed-jasper` 和 `jstl`（项目已配置）。
- 确认访问路径是否以控制器映射为准。

### 6.3 登录后无数据
- 多数页面依赖数据库基础数据，请先准备用户、科室、药品、排班等初始记录。

---
如果你愿意，我可以下一步再帮你补一份 `sql/init.sql`（建表 + 基础角色账号 + 测试数据），这样你可以一键初始化后直接登录体验。