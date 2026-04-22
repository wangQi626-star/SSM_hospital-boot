/*
 Navicat Premium Data Transfer

 Source Server         : Mysql
 Source Server Type    : MySQL
 Source Server Version : 80044
 Source Host           : localhost:3306
 Source Schema         : hospital_db

 Target Server Type    : MySQL
 Target Server Version : 80044
 File Encoding         : 65001

 Date: 06/03/2026 23:54:59
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dept_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '科室名称',
  `dept_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '科室描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '科室表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of department
-- ----------------------------
INSERT INTO `department` VALUES (1, '内科', '治疗感冒发烧等内科疾病');
INSERT INTO `department` VALUES (2, '外科', '外伤处理与手术');
INSERT INTO `department` VALUES (3, '儿科', '儿童疾病诊疗');
INSERT INTO `department` VALUES (4, '眼科', '视力矫正与眼部疾病治疗');
INSERT INTO `department` VALUES (5, '口腔科', '牙齿矫正、拔牙与口腔护理');
INSERT INTO `department` VALUES (6, '皮肤科', '皮肤过敏、皮炎等治疗');
INSERT INTO `department` VALUES (7, '骨科', '骨折、关节炎与脊柱治疗');

-- ----------------------------
-- Table structure for doctor_schedule
-- ----------------------------
DROP TABLE IF EXISTS `doctor_schedule`;
CREATE TABLE `doctor_schedule`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `doctor_id` bigint NOT NULL COMMENT '医生ID',
  `work_date` date NOT NULL COMMENT '值班日期',
  `shift_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '全天' COMMENT '班次：全天/上午/下午',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '排班表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of doctor_schedule
-- ----------------------------
INSERT INTO `doctor_schedule` VALUES (1, 2, '2026-01-23', '全天');
INSERT INTO `doctor_schedule` VALUES (2, 2, '2026-01-23', '全天');
INSERT INTO `doctor_schedule` VALUES (3, 5, '2026-01-23', '上午');
INSERT INTO `doctor_schedule` VALUES (4, 6, '2026-01-23', '下午');
INSERT INTO `doctor_schedule` VALUES (5, 2, '2026-01-24', '上午');
INSERT INTO `doctor_schedule` VALUES (6, 7, '2026-01-24', '全天');
INSERT INTO `doctor_schedule` VALUES (7, 8, '2026-01-24', '全天');
INSERT INTO `doctor_schedule` VALUES (8, 5, '2026-01-25', '全天');
INSERT INTO `doctor_schedule` VALUES (9, 6, '2026-01-25', '上午');
INSERT INTO `doctor_schedule` VALUES (10, 2, '2026-01-26', '下午');
INSERT INTO `doctor_schedule` VALUES (11, 8, '2026-01-26', '全天');
INSERT INTO `doctor_schedule` VALUES (12, 7, '2026-01-27', '全天');
INSERT INTO `doctor_schedule` VALUES (13, 5, '2026-01-28', '全天');

-- ----------------------------
-- Table structure for drug
-- ----------------------------
DROP TABLE IF EXISTS `drug`;
CREATE TABLE `drug`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `drug_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '药品名称',
  `price` decimal(10, 2) NOT NULL COMMENT '单价',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存数量',
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '盒' COMMENT '单位',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '药品信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of drug
-- ----------------------------
INSERT INTO `drug` VALUES (1, '阿莫西林胶囊', 25.50, 25, '盒');
INSERT INTO `drug` VALUES (2, '布洛芬缓释胶囊', 32.00, 5, '盒');
INSERT INTO `drug` VALUES (3, '999感冒灵', 15.00, 200, '盒');
INSERT INTO `drug` VALUES (4, '氯雷他定片', 18.00, 200, '盒');
INSERT INTO `drug` VALUES (5, '人工泪液', 28.00, 150, '瓶');
INSERT INTO `drug` VALUES (6, '云南白药喷雾', 45.00, 100, '瓶');
INSERT INTO `drug` VALUES (7, '头孢拉定', 12.50, 300, '板');
INSERT INTO `drug` VALUES (8, '板蓝根颗粒', 10.00, 500, '包');
INSERT INTO `drug` VALUES (9, '云南白药喷雾', 45.00, 100, '瓶');

-- ----------------------------
-- Table structure for medical_record
-- ----------------------------
DROP TABLE IF EXISTS `medical_record`;
CREATE TABLE `medical_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `reg_id` bigint NOT NULL COMMENT '关联挂号单ID',
  `symptoms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '症状描述 (主诉)',
  `diagnosis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '诊断结果',
  `doctor_advice` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '医生建议',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '问诊记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of medical_record
-- ----------------------------
INSERT INTO `medical_record` VALUES (1, 9, '发热，咳嗽', '感冒', '多喝热水，开点感冒灵');
INSERT INTO `medical_record` VALUES (2, 10, '牙疼', '龋齿', '建议拔牙，开点止痛药');
INSERT INTO `medical_record` VALUES (3, 13, '头晕眼花', '高血压', '按时服用降压药，低盐饮食');
INSERT INTO `medical_record` VALUES (4, 14, '肚子疼', '急性肠胃炎', '注意饮食卫生，清淡饮食');
INSERT INTO `medical_record` VALUES (5, 18, '腿部摔伤', '软组织挫伤', '云南白药喷雾，静养一周');
INSERT INTO `medical_record` VALUES (6, 11, '头痛', '上呼吸道感染', '多喝热水');

-- ----------------------------
-- Table structure for patient
-- ----------------------------
DROP TABLE IF EXISTS `patient`;
CREATE TABLE `patient`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '患者姓名',
  `gender` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '男' COMMENT '性别',
  `age` int NULL DEFAULT NULL COMMENT '年龄',
  `id_card` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '身份证号',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '患者表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of patient
-- ----------------------------
INSERT INTO `patient` VALUES (1, '李逍遥', '男', 25, '320101199801011234', '13800000001');
INSERT INTO `patient` VALUES (2, '赵灵儿', '女', 22, '320101200102021234', '13800000002');
INSERT INTO `patient` VALUES (3, '林月如', '女', 23, '320101200003031234', '13800000003');
INSERT INTO `patient` VALUES (4, '景天', '男', 28, '320101199504041234', '13800000004');
INSERT INTO `patient` VALUES (5, '唐雪见', '女', 26, '320101199705051234', '13800000005');
INSERT INTO `patient` VALUES (6, '徐长卿', '男', 30, '320101199306061234', '13800000006');
INSERT INTO `patient` VALUES (7, '茂茂', '男', 27, '320101199607071234', '13800000007');
INSERT INTO `patient` VALUES (8, '龙葵', '女', 100, '320101192308081234', '13800000008');
INSERT INTO `patient` VALUES (9, '重楼', '男', 99, '320101192409091234', '13800000009');
INSERT INTO `patient` VALUES (10, '飞蓬', '男', 35, '320101198810101234', '13800000010');
INSERT INTO `patient` VALUES (11, '紫萱', '女', 32, '320101199111111234', '13800000011');
INSERT INTO `patient` VALUES (12, '云天河', '男', 19, '320101200412121234', '13800000012');
INSERT INTO `patient` VALUES (13, '孙悟空', '男', 500, '320101100001011234', '13900001111');
INSERT INTO `patient` VALUES (14, '猪八戒', '男', 400, '320101110002021234', '13900002222');
INSERT INTO `patient` VALUES (15, '沙悟净', '男', 300, '320101120003031234', '13900003333');
INSERT INTO `patient` VALUES (16, '唐三藏', '男', 30, '320101199004041234', '13900004444');
INSERT INTO `patient` VALUES (17, '白骨精', '女', 100, '320101192305051234', '13900005555');
INSERT INTO `patient` VALUES (18, '武松', '男', 35, '320101198806061234', '13900006666');
INSERT INTO `patient` VALUES (19, '林冲', '男', 38, '320101198507071234', '13900007777');
INSERT INTO `patient` VALUES (20, '鲁智深', '男', 40, '320101198308081234', '13900008888');

-- ----------------------------
-- Table structure for prescription_item
-- ----------------------------
DROP TABLE IF EXISTS `prescription_item`;
CREATE TABLE `prescription_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `record_id` bigint NOT NULL COMMENT '关联问诊记录ID',
  `drug_id` bigint NOT NULL COMMENT '药品ID',
  `quantity` int NOT NULL COMMENT '开药数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '处方药品明细' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of prescription_item
-- ----------------------------

-- ----------------------------
-- Table structure for registration
-- ----------------------------
DROP TABLE IF EXISTS `registration`;
CREATE TABLE `registration`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `patient_id` bigint NOT NULL COMMENT '患者ID',
  `doctor_id` bigint NOT NULL COMMENT '医生ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '挂号科室',
  `reg_fee` decimal(10, 2) NOT NULL COMMENT '挂号费',
  `status` int NULL DEFAULT 0 COMMENT '状态: 0-待就诊, 1-待取药, 2-已完成',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '挂号时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '挂号单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of registration
-- ----------------------------
INSERT INTO `registration` VALUES (1, 1, 2, 1, 10.00, 2, '2026-01-18 21:04:56');
INSERT INTO `registration` VALUES (2, 2, 2, 1, 10.00, 2, '2026-01-19 21:04:56');
INSERT INTO `registration` VALUES (3, 3, 5, 2, 10.00, 2, '2026-01-20 21:04:56');
INSERT INTO `registration` VALUES (4, 4, 5, 2, 10.00, 2, '2026-01-20 21:04:56');
INSERT INTO `registration` VALUES (5, 5, 6, 3, 10.00, 2, '2026-01-21 21:04:56');
INSERT INTO `registration` VALUES (6, 6, 6, 3, 10.00, 2, '2026-01-21 21:04:56');
INSERT INTO `registration` VALUES (7, 7, 7, 4, 10.00, 2, '2026-01-22 21:04:56');
INSERT INTO `registration` VALUES (8, 8, 7, 4, 10.00, 2, '2026-01-22 21:04:56');
INSERT INTO `registration` VALUES (9, 9, 2, 1, 10.00, 1, '2026-01-23 21:04:56');
INSERT INTO `registration` VALUES (10, 10, 8, 5, 10.00, 1, '2026-01-23 21:04:56');
INSERT INTO `registration` VALUES (11, 11, 2, 1, 10.00, 1, '2026-01-23 21:04:56');
INSERT INTO `registration` VALUES (12, 12, 5, 2, 10.00, 0, '2026-01-23 21:04:56');
INSERT INTO `registration` VALUES (13, 13, 2, 1, 10.00, 2, '2026-01-13 21:52:35');
INSERT INTO `registration` VALUES (14, 14, 2, 1, 10.00, 2, '2026-01-14 21:52:35');
INSERT INTO `registration` VALUES (15, 15, 2, 1, 10.00, 2, '2026-01-15 21:52:35');
INSERT INTO `registration` VALUES (16, 16, 2, 1, 10.00, 2, '2026-01-15 21:52:35');
INSERT INTO `registration` VALUES (17, 17, 2, 1, 10.00, 2, '2026-01-16 21:52:35');
INSERT INTO `registration` VALUES (18, 18, 5, 2, 10.00, 2, '2026-01-17 21:52:35');
INSERT INTO `registration` VALUES (19, 19, 5, 2, 10.00, 2, '2026-01-17 21:52:35');
INSERT INTO `registration` VALUES (20, 20, 5, 2, 10.00, 2, '2026-01-18 21:52:35');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '内容',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '关于系统上线运行的通知', '各位同事：新版医院管理系统已正式上线，请大家规范操作。', '2026-01-23 21:21:26');
INSERT INTO `sys_notice` VALUES (2, '【紧急】关于本周末服务器停机维护的通知', '各位同事请注意，系统将于本周日凌晨 00:00 - 04:00 进行升级维护，期间无法登录，请提前处理完手头工作。', '2026-01-22 21:52:35');
INSERT INTO `sys_notice` VALUES (3, '2026年春节放假安排', '根据国家法定节假日规定，医院行政部门放假7天。急诊、住院部照常轮班。祝大家新春快乐！', '2026-01-21 21:52:35');
INSERT INTO `sys_notice` VALUES (4, '【喜讯】我院张内科医生荣获“市级先进个人”称号', '热烈祝贺内科张医生在全市医疗技能大赛中获得一等奖！希望大家向他学习。', '2026-01-18 21:52:35');
INSERT INTO `sys_notice` VALUES (5, '关于规范抗生素使用的管理规定', '药房及各科室医生请注意，严格控制抗生素处方量，药房需严格审核后方可发药。', '2026-01-13 21:52:35');
INSERT INTO `sys_notice` VALUES (6, '食堂下周菜谱更新通知', '下周食堂将新增：红烧狮子头、宫保鸡丁，欢迎大家品尝。', '2026-01-11 21:52:35');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账号',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `role` int NOT NULL COMMENT '角色: 1-管理员, 2-医生, 3-前台, 4-药房',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '科室ID (仅医生需要)',
  `job_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '职称 (仅医生需要)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '123456', '超级管理员', 1, NULL, NULL);
INSERT INTO `sys_user` VALUES (2, 'doc1', '123456', '张医生', 2, 1, '主任医师');
INSERT INTO `sys_user` VALUES (3, 'front', '123456', '小美前台', 3, NULL, NULL);
INSERT INTO `sys_user` VALUES (4, 'pharm', '123456', '李药师', 4, NULL, NULL);
INSERT INTO `sys_user` VALUES (5, 'doc_eye', '123456', '王眼科', 2, 4, '主治医师');
INSERT INTO `sys_user` VALUES (6, 'doc_tooth', '123456', '刘牙医', 2, 5, '副主任医师');
INSERT INTO `sys_user` VALUES (7, 'doc_skin', '123456', '陈皮肤', 2, 6, '医师');
INSERT INTO `sys_user` VALUES (8, 'doc_bone', '123456', '赵骨科', 2, 7, '主任医师');

SET FOREIGN_KEY_CHECKS = 1;
