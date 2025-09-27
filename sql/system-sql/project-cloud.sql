/*
 Navicat Premium Data Transfer

 Source Server         : 10.0.25.46
 Source Server Type    : MySQL
 Source Server Version : 80027
 Source Host           : 10.0.25.46:3307
 Source Schema         : project-cloud

 Target Server Type    : MySQL
 Target Server Version : 80027
 File Encoding         : 65001

 Date: 06/05/2022 11:28:49
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for QRTZ_BLOB_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_BLOB_TRIGGERS`;
CREATE TABLE `QRTZ_BLOB_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_BLOB_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for QRTZ_CALENDARS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_CALENDARS`;
CREATE TABLE `QRTZ_CALENDARS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for QRTZ_CRON_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_CRON_TRIGGERS`;
CREATE TABLE `QRTZ_CRON_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_CRON_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of QRTZ_CRON_TRIGGERS
-- ----------------------------
INSERT INTO `QRTZ_CRON_TRIGGERS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME1', 'DEFAULT', '0/10 * * * * ?', 'Asia/Shanghai');
INSERT INTO `QRTZ_CRON_TRIGGERS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME2', 'DEFAULT', '0/15 * * * * ?', 'Asia/Shanghai');
INSERT INTO `QRTZ_CRON_TRIGGERS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME3', 'DEFAULT', '0/20 * * * * ?', 'Asia/Shanghai');

-- ----------------------------
-- Table structure for QRTZ_FIRED_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_FIRED_TRIGGERS`;
CREATE TABLE `QRTZ_FIRED_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint(0) NOT NULL COMMENT '触发的时间',
  `sched_time` bigint(0) NOT NULL COMMENT '定时器制定的时间',
  `priority` int(0) NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for QRTZ_JOB_DETAILS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_JOB_DETAILS`;
CREATE TABLE `QRTZ_JOB_DETAILS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of QRTZ_JOB_DETAILS
-- ----------------------------
INSERT INTO `QRTZ_JOB_DETAILS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME1', 'DEFAULT', NULL, 'com.project.job.util.QuartzDisallowConcurrentExecution', '0', '1', '0', '0', 0xACED0005737200156F72672E71756172747A2E4A6F62446174614D61709FB083E8BFA9B0CB020000787200266F72672E71756172747A2E7574696C732E537472696E674B65794469727479466C61674D61708208E8C3FBC55D280200015A0013616C6C6F77735472616E7369656E74446174617872001D6F72672E71756172747A2E7574696C732E4469727479466C61674D617013E62EAD28760ACE0200025A000564697274794C00036D617074000F4C6A6176612F7574696C2F4D61703B787001737200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F4000000000000C7708000000100000000174000F5441534B5F50524F504552544945537372001D636F6D2E70726F6A6563742E6A6F622E646F6D61696E2E5379734A6F6200000000000000010200084C000A636F6E63757272656E747400124C6A6176612F6C616E672F537472696E673B4C000E63726F6E45787072657373696F6E71007E00094C000C696E766F6B6554617267657471007E00094C00086A6F6247726F757071007E00094C00056A6F6249647400104C6A6176612F6C616E672F4C6F6E673B4C00076A6F624E616D6571007E00094C000D6D697366697265506F6C69637971007E00094C000673746174757371007E00097872002D636F6D2E70726F6A6563742E636F6D6D6F6E2E636F72652E7765622E646F6D61696E2E42617365456E7469747900000000000000010200074C0008637265617465427971007E00094C000A63726561746554696D657400104C6A6176612F7574696C2F446174653B4C0006706172616D7371007E00034C000672656D61726B71007E00094C000B73656172636856616C756571007E00094C0008757064617465427971007E00094C000A75706461746554696D6571007E000C787074000561646D696E7372000E6A6176612E7574696C2E44617465686A81014B597419030000787077080000017DBCD1219078707400007070707400013174000E302F3130202A202A202A202A203F74001172795461736B2E72794E6F506172616D7374000744454641554C547372000E6A6176612E6C616E672E4C6F6E673B8BE490CC8F23DF0200014A000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000000000000001740018E7B3BBE7BB9FE9BB98E8AEA4EFBC88E697A0E58F82EFBC8974000133740001317800);
INSERT INTO `QRTZ_JOB_DETAILS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME2', 'DEFAULT', NULL, 'com.project.job.util.QuartzDisallowConcurrentExecution', '0', '1', '0', '0', 0xACED0005737200156F72672E71756172747A2E4A6F62446174614D61709FB083E8BFA9B0CB020000787200266F72672E71756172747A2E7574696C732E537472696E674B65794469727479466C61674D61708208E8C3FBC55D280200015A0013616C6C6F77735472616E7369656E74446174617872001D6F72672E71756172747A2E7574696C732E4469727479466C61674D617013E62EAD28760ACE0200025A000564697274794C00036D617074000F4C6A6176612F7574696C2F4D61703B787001737200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F4000000000000C7708000000100000000174000F5441534B5F50524F504552544945537372001D636F6D2E70726F6A6563742E6A6F622E646F6D61696E2E5379734A6F6200000000000000010200084C000A636F6E63757272656E747400124C6A6176612F6C616E672F537472696E673B4C000E63726F6E45787072657373696F6E71007E00094C000C696E766F6B6554617267657471007E00094C00086A6F6247726F757071007E00094C00056A6F6249647400104C6A6176612F6C616E672F4C6F6E673B4C00076A6F624E616D6571007E00094C000D6D697366697265506F6C69637971007E00094C000673746174757371007E00097872002D636F6D2E70726F6A6563742E636F6D6D6F6E2E636F72652E7765622E646F6D61696E2E42617365456E7469747900000000000000010200074C0008637265617465427971007E00094C000A63726561746554696D657400104C6A6176612F7574696C2F446174653B4C0006706172616D7371007E00034C000672656D61726B71007E00094C000B73656172636856616C756571007E00094C0008757064617465427971007E00094C000A75706461746554696D6571007E000C787074000561646D696E7372000E6A6176612E7574696C2E44617465686A81014B597419030000787077080000017DBCD1219078707400007070707400013174000E302F3135202A202A202A202A203F74001572795461736B2E7279506172616D7328277279272974000744454641554C547372000E6A6176612E6C616E672E4C6F6E673B8BE490CC8F23DF0200014A000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000000000000002740018E7B3BBE7BB9FE9BB98E8AEA4EFBC88E69C89E58F82EFBC8974000133740001317800);
INSERT INTO `QRTZ_JOB_DETAILS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME3', 'DEFAULT', NULL, 'com.project.job.util.QuartzDisallowConcurrentExecution', '0', '1', '0', '0', 0xACED0005737200156F72672E71756172747A2E4A6F62446174614D61709FB083E8BFA9B0CB020000787200266F72672E71756172747A2E7574696C732E537472696E674B65794469727479466C61674D61708208E8C3FBC55D280200015A0013616C6C6F77735472616E7369656E74446174617872001D6F72672E71756172747A2E7574696C732E4469727479466C61674D617013E62EAD28760ACE0200025A000564697274794C00036D617074000F4C6A6176612F7574696C2F4D61703B787001737200116A6176612E7574696C2E486173684D61700507DAC1C31660D103000246000A6C6F6164466163746F724900097468726573686F6C6478703F4000000000000C7708000000100000000174000F5441534B5F50524F504552544945537372001D636F6D2E70726F6A6563742E6A6F622E646F6D61696E2E5379734A6F6200000000000000010200084C000A636F6E63757272656E747400124C6A6176612F6C616E672F537472696E673B4C000E63726F6E45787072657373696F6E71007E00094C000C696E766F6B6554617267657471007E00094C00086A6F6247726F757071007E00094C00056A6F6249647400104C6A6176612F6C616E672F4C6F6E673B4C00076A6F624E616D6571007E00094C000D6D697366697265506F6C69637971007E00094C000673746174757371007E00097872002D636F6D2E70726F6A6563742E636F6D6D6F6E2E636F72652E7765622E646F6D61696E2E42617365456E7469747900000000000000010200074C0008637265617465427971007E00094C000A63726561746554696D657400104C6A6176612F7574696C2F446174653B4C0006706172616D7371007E00034C000672656D61726B71007E00094C000B73656172636856616C756571007E00094C0008757064617465427971007E00094C000A75706461746554696D6571007E000C787074000561646D696E7372000E6A6176612E7574696C2E44617465686A81014B597419030000787077080000017DBCD1219078707400007070707400013174000E302F3230202A202A202A202A203F74003872795461736B2E72794D756C7469706C65506172616D7328277279272C20747275652C20323030304C2C203331362E3530442C203130302974000744454641554C547372000E6A6176612E6C616E672E4C6F6E673B8BE490CC8F23DF0200014A000576616C7565787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B02000078700000000000000003740018E7B3BBE7BB9FE9BB98E8AEA4EFBC88E5A49AE58F82EFBC8974000133740001317800);

-- ----------------------------
-- Table structure for QRTZ_LOCKS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_LOCKS`;
CREATE TABLE `QRTZ_LOCKS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of QRTZ_LOCKS
-- ----------------------------
INSERT INTO `QRTZ_LOCKS` VALUES ('ProjectScheduler', 'STATE_ACCESS');
INSERT INTO `QRTZ_LOCKS` VALUES ('ProjectScheduler', 'TRIGGER_ACCESS');

-- ----------------------------
-- Table structure for QRTZ_PAUSED_TRIGGER_GRPS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_PAUSED_TRIGGER_GRPS`;
CREATE TABLE `QRTZ_PAUSED_TRIGGER_GRPS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for QRTZ_SCHEDULER_STATE
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_SCHEDULER_STATE`;
CREATE TABLE `QRTZ_SCHEDULER_STATE`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint(0) NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint(0) NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of QRTZ_SCHEDULER_STATE
-- ----------------------------
INSERT INTO `QRTZ_SCHEDULER_STATE` VALUES ('ProjectScheduler', 'test.interotc.cn1651713334192', 1651718428750, 15000);

-- ----------------------------
-- Table structure for QRTZ_SIMPLE_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_SIMPLE_TRIGGERS`;
CREATE TABLE `QRTZ_SIMPLE_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint(0) NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint(0) NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint(0) NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_SIMPLE_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for QRTZ_SIMPROP_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_SIMPROP_TRIGGERS`;
CREATE TABLE `QRTZ_SIMPROP_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int(0) NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int(0) NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint(0) NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint(0) NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `QRTZ_SIMPROP_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `QRTZ_TRIGGERS` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for QRTZ_TRIGGERS
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_TRIGGERS`;
CREATE TABLE `QRTZ_TRIGGERS`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint(0) NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint(0) NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int(0) NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint(0) NOT NULL COMMENT '开始时间',
  `end_time` bigint(0) NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint(0) NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name`, `job_name`, `job_group`) USING BTREE,
  CONSTRAINT `QRTZ_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `QRTZ_JOB_DETAILS` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of QRTZ_TRIGGERS
-- ----------------------------
INSERT INTO `QRTZ_TRIGGERS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME1', 'DEFAULT', 'TASK_CLASS_NAME1', 'DEFAULT', NULL, 1651713340000, -1, 5, 'PAUSED', 'CRON', 1651713335000, 0, NULL, 2, '');
INSERT INTO `QRTZ_TRIGGERS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME2', 'DEFAULT', 'TASK_CLASS_NAME2', 'DEFAULT', NULL, 1651713345000, -1, 5, 'PAUSED', 'CRON', 1651713335000, 0, NULL, 2, '');
INSERT INTO `QRTZ_TRIGGERS` VALUES ('ProjectScheduler', 'TASK_CLASS_NAME3', 'DEFAULT', 'TASK_CLASS_NAME3', 'DEFAULT', NULL, 1651713340000, -1, 5, 'PAUSED', 'CRON', 1651713335000, 0, NULL, 2, '');

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int(0) NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int(0) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2021-12-15 14:39:22', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2021-12-15 14:39:22', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2021-12-15 14:39:22', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2021-12-15 14:39:22', '', NULL, '是否开启注册用户功能（true开启，false关闭）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(0) NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int(0) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', 'XXX科技', 0, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, 'XXX', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(0) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 150 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (19, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (20, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (21, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (22, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (23, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (24, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (25, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (26, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (27, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (28, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 0, '信誉一般，基本具备支付能力，稍有风险。', 'BBB+', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:13:00', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (101, 1, '信誉一般，基本具备支付能力，稍有风险。', 'BBB', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:13:18', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (102, 2, '信誉一般，基本具备支付能力，稍有风险。', 'BBB-', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:13:32', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (103, 3, '信誉欠佳，支付能力不稳定，有一定的风险。', 'BB+', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:13:46', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (104, 4, '信誉欠佳，支付能力不稳定，有一定的风险。', 'BB', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:14:00', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (105, 5, '信誉欠佳，支付能力不稳定，有一定的风险。', 'BB-', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:14:13', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (106, 6, '信誉较差，近期内支付能力不稳定，有很大风险。', 'B+', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:14:28', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (107, 7, '信誉较差，近期内支付能力不稳定，有很大风险。', 'B', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:14:41', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (108, 8, '信誉较差，近期内支付能力不稳定，有很大风险。', 'B-', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:14:59', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (109, 9, '无评级', '无评级', 'rating', NULL, 'default', 'N', '0', 'admin', '2022-02-15 11:17:26', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (110, 0, '土地使用权', '1', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:12:20', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (111, 0, '采矿权', '2', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:13:11', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (112, 0, '房屋产权', '3', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:13:29', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (113, 0, '海域使用权', '4', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:13:45', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (114, 0, '股权', '5', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:14:06', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (115, 0, '股票', '6', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:14:18', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (116, 0, '应收账款', '7', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:14:35', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (117, 0, '其他', '99', 'guarantytype', NULL, 'default', 'N', '0', 'admin', '2022-02-18 10:15:02', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (118, 0, '文件下载路径', 'https://web.innodealing.com/download/pdf/', 'primaryissue_file_path', NULL, 'default', 'N', '0', 'admin', '2022-03-18 15:38:49', 'admin', '2022-03-18 16:28:17', NULL);
INSERT INTO `sys_dict_data` VALUES (119, 0, '2020', '72447', 'national_gdp', NULL, 'default', 'N', '0', 'admin', '2022-03-18 16:29:33', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (120, 0, 'AAA(0.01%)', 'AAA', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:03:01', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (121, 0, 'AA+(0.014%)', 'AA+', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:05:36', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (122, 0, 'AA(0.02%)', 'AA', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:06:03', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (123, 0, 'AA-(0.04%)', 'AA-', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:06:41', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (124, 0, 'A+(0.07%)', 'A+', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:07:57', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (125, 0, 'A(0.08%)', 'A', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:08:30', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (126, 0, 'A-(0.09%)', 'A-', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:09:36', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (127, 0, 'BBB+(0.16%)', 'BBB+', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:10:29', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (128, 0, 'BBB(0.24%)', 'BBB', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:10:48', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (129, 0, 'BBB-(0.38%)', 'BBB-', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:12:04', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (130, 0, 'BB+(0.55%)', 'BB+', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:12:28', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (131, 0, 'BB(0.81%)', 'BB', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:12:52', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (132, 0, 'BB-(1.34)', 'BB-', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:13:49', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (134, 0, 'B+(2.62%)', 'B+', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:19:12', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (135, 0, 'B(6%)', 'B', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:19:30', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (136, 0, 'B-(9.27%)', 'B-', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:20:41', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (137, 0, 'CCC+(21.3%)', 'CCC+', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:21:11', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (138, 0, 'CCC(21.98%)', 'CCC', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:21:34', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (139, 0, 'CCC-(34.36%)', 'CCC-', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:22:04', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (140, 0, 'C(58.22%)', 'C', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:22:28', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (141, 0, '已违约', 'D', 'ratings', NULL, 'default', 'N', '0', 'admin', '2022-03-23 16:23:07', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (142, 0, '32', '推荐', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:43:09', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (143, 1, '27', '快讯', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:43:20', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (144, 2, '45', '会议纪要', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:43:34', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (145, 3, '47', 'DM研究', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:43:49', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (146, 4, '48', '监管政策', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:44:08', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (147, 5, '10', '非标大事', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:44:25', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (148, 6, '9', '地产追踪', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:44:42', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (149, 7, '31', '高收益债重磅', 'title', NULL, 'default', 'N', '0', 'admin', '2022-04-06 16:45:07', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 107 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '主体评级', 'rating', '0', 'admin', '2022-02-15 11:05:29', '', NULL, '地产的财务指标的主体评级');
INSERT INTO `sys_dict_type` VALUES (101, '担保物类型', 'guarantytype', '0', 'admin', '2022-02-18 10:11:46', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (103, '一级发行文件路径', 'primaryissue_file_path', '0', 'admin', '2022-03-18 15:38:04', 'admin', '2022-03-18 16:10:25', '一级发行附件路径');
INSERT INTO `sys_dict_type` VALUES (104, '城投评分全国人均gdp', 'national_gdp', '0', 'admin', '2022-03-18 16:28:59', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (105, 'DM评级对应违约率', 'ratings', '0', 'admin', '2022-03-23 15:55:26', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (106, '标题名称', 'title', '0', 'admin', '2022-04-06 16:41:39', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2021-12-15 14:39:22', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示信息',
  `access_time` datetime(0) NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 384 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '1', '用户密码错误', '2021-12-15 14:44:28');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-15 14:44:40');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-16 11:20:23');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-17 10:04:30');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '192.168.0.1', '0', '登录成功', '2021-12-22 17:41:32');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '192.168.0.1', '0', '退出成功', '2021-12-22 17:42:39');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-22 17:43:54');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-22 17:43:59');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 13:57:55');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 14:52:54');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 14:54:31');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 14:55:11');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 14:55:21');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 14:57:53');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 14:58:09');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 14:58:54');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 14:59:02');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 14:59:43');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 15:43:49');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 15:43:56');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 15:49:30');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 15:52:02');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 15:53:27');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 15:57:17');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 15:58:46');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 15:59:12');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:00:09');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:00:50');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 16:00:57');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:04:38');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:04:49');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:14:30');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:15:29');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 16:15:43');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:15:56');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:16:25');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:16:29');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:21:33');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:37:51');
INSERT INTO `sys_logininfor` VALUES (139, 'admin', '127.0.0.1', '1', '用户密码不在指定范围', '2021-12-28 16:37:58');
INSERT INTO `sys_logininfor` VALUES (140, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:38:06');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:40:22');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:40:33');
INSERT INTO `sys_logininfor` VALUES (143, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-28 16:51:58');
INSERT INTO `sys_logininfor` VALUES (144, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-28 16:52:02');
INSERT INTO `sys_logininfor` VALUES (145, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:41:25');
INSERT INTO `sys_logininfor` VALUES (146, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:41:27');
INSERT INTO `sys_logininfor` VALUES (147, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:41:33');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:41:33');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:44:05');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:44:05');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:45:08');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:45:08');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:45:21');
INSERT INTO `sys_logininfor` VALUES (154, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:45:21');
INSERT INTO `sys_logininfor` VALUES (155, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:45:30');
INSERT INTO `sys_logininfor` VALUES (156, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:45:30');
INSERT INTO `sys_logininfor` VALUES (157, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-29 15:45:37');
INSERT INTO `sys_logininfor` VALUES (158, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-29 15:45:38');
INSERT INTO `sys_logininfor` VALUES (159, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:38:18');
INSERT INTO `sys_logininfor` VALUES (160, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:38:18');
INSERT INTO `sys_logininfor` VALUES (161, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:38:25');
INSERT INTO `sys_logininfor` VALUES (162, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:38:25');
INSERT INTO `sys_logininfor` VALUES (163, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:38:33');
INSERT INTO `sys_logininfor` VALUES (164, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:38:33');
INSERT INTO `sys_logininfor` VALUES (165, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:39:01');
INSERT INTO `sys_logininfor` VALUES (166, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:39:01');
INSERT INTO `sys_logininfor` VALUES (167, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:39:34');
INSERT INTO `sys_logininfor` VALUES (168, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:39:34');
INSERT INTO `sys_logininfor` VALUES (169, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:41:27');
INSERT INTO `sys_logininfor` VALUES (170, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:41:27');
INSERT INTO `sys_logininfor` VALUES (171, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:44:04');
INSERT INTO `sys_logininfor` VALUES (172, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:44:04');
INSERT INTO `sys_logininfor` VALUES (173, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:46:09');
INSERT INTO `sys_logininfor` VALUES (174, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:46:09');
INSERT INTO `sys_logininfor` VALUES (175, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-29 16:48:40');
INSERT INTO `sys_logininfor` VALUES (176, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-29 16:48:40');
INSERT INTO `sys_logininfor` VALUES (177, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-29 17:08:47');
INSERT INTO `sys_logininfor` VALUES (178, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-29 17:13:04');
INSERT INTO `sys_logininfor` VALUES (179, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-29 17:13:08');
INSERT INTO `sys_logininfor` VALUES (180, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-29 17:13:34');
INSERT INTO `sys_logininfor` VALUES (181, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-29 17:13:43');
INSERT INTO `sys_logininfor` VALUES (182, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-29 17:14:12');
INSERT INTO `sys_logininfor` VALUES (183, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 10:40:01');
INSERT INTO `sys_logininfor` VALUES (184, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 10:40:04');
INSERT INTO `sys_logininfor` VALUES (185, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 10:40:16');
INSERT INTO `sys_logininfor` VALUES (186, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 10:40:17');
INSERT INTO `sys_logininfor` VALUES (187, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 10:43:41');
INSERT INTO `sys_logininfor` VALUES (188, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 10:43:41');
INSERT INTO `sys_logininfor` VALUES (189, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 10:44:08');
INSERT INTO `sys_logininfor` VALUES (190, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 10:44:09');
INSERT INTO `sys_logininfor` VALUES (191, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-30 10:46:34');
INSERT INTO `sys_logininfor` VALUES (192, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-30 10:46:34');
INSERT INTO `sys_logininfor` VALUES (193, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-30 10:46:40');
INSERT INTO `sys_logininfor` VALUES (194, 'admin', '10.0.4.170', '0', '退出成功', '2021-12-30 10:46:40');
INSERT INTO `sys_logininfor` VALUES (195, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:47:39');
INSERT INTO `sys_logininfor` VALUES (196, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:47:40');
INSERT INTO `sys_logininfor` VALUES (197, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:49:35');
INSERT INTO `sys_logininfor` VALUES (198, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:49:35');
INSERT INTO `sys_logininfor` VALUES (199, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:50:37');
INSERT INTO `sys_logininfor` VALUES (200, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:50:37');
INSERT INTO `sys_logininfor` VALUES (201, 'admin', '10.0.4.169', '0', '登录成功', '2021-12-30 10:51:05');
INSERT INTO `sys_logininfor` VALUES (202, 'admin', '10.0.4.169', '0', '退出成功', '2021-12-30 10:51:06');
INSERT INTO `sys_logininfor` VALUES (203, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:51:10');
INSERT INTO `sys_logininfor` VALUES (204, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:51:10');
INSERT INTO `sys_logininfor` VALUES (205, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:55:49');
INSERT INTO `sys_logininfor` VALUES (206, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:55:49');
INSERT INTO `sys_logininfor` VALUES (207, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:56:41');
INSERT INTO `sys_logininfor` VALUES (208, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:56:42');
INSERT INTO `sys_logininfor` VALUES (209, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:57:58');
INSERT INTO `sys_logininfor` VALUES (210, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:57:58');
INSERT INTO `sys_logininfor` VALUES (211, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 10:59:33');
INSERT INTO `sys_logininfor` VALUES (212, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 10:59:34');
INSERT INTO `sys_logininfor` VALUES (213, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 11:10:36');
INSERT INTO `sys_logininfor` VALUES (214, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 11:10:38');
INSERT INTO `sys_logininfor` VALUES (215, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 11:17:43');
INSERT INTO `sys_logininfor` VALUES (216, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 12:26:22');
INSERT INTO `sys_logininfor` VALUES (217, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 13:18:14');
INSERT INTO `sys_logininfor` VALUES (218, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 13:19:20');
INSERT INTO `sys_logininfor` VALUES (219, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 13:19:23');
INSERT INTO `sys_logininfor` VALUES (220, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 13:20:49');
INSERT INTO `sys_logininfor` VALUES (221, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 13:20:55');
INSERT INTO `sys_logininfor` VALUES (222, 'admin', '127.0.0.1', '0', '退出成功', '2021-12-30 13:23:13');
INSERT INTO `sys_logininfor` VALUES (223, 'admin', '127.0.0.1', '0', '登录成功', '2021-12-30 13:23:18');
INSERT INTO `sys_logininfor` VALUES (224, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 13:35:59');
INSERT INTO `sys_logininfor` VALUES (225, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 13:36:04');
INSERT INTO `sys_logininfor` VALUES (226, 'admin', '10.0.4.170', '0', '登录成功', '2021-12-30 13:39:35');
INSERT INTO `sys_logininfor` VALUES (227, 'admin', '10.0.5.103', '0', '登录成功', '2021-12-30 13:57:43');
INSERT INTO `sys_logininfor` VALUES (228, 'admin', '10.0.5.103', '0', '退出成功', '2021-12-30 14:01:18');
INSERT INTO `sys_logininfor` VALUES (229, 'admin', '10.0.5.103', '0', '登录成功', '2021-12-30 14:01:23');
INSERT INTO `sys_logininfor` VALUES (230, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 14:12:26');
INSERT INTO `sys_logininfor` VALUES (231, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 14:12:34');
INSERT INTO `sys_logininfor` VALUES (232, 'admin', '10.0.25.30', '0', '退出成功', '2021-12-30 14:14:20');
INSERT INTO `sys_logininfor` VALUES (233, 'admin', '10.0.25.30', '0', '登录成功', '2021-12-30 14:14:29');
INSERT INTO `sys_logininfor` VALUES (234, 'admin', '10.0.25.46', '0', '登录成功', '2021-12-30 17:05:21');
INSERT INTO `sys_logininfor` VALUES (235, 'admin', '10.0.25.46', '0', '退出成功', '2021-12-30 17:05:31');
INSERT INTO `sys_logininfor` VALUES (236, 'admin', '10.0.4.170', '0', '登录成功', '2022-01-04 13:49:04');
INSERT INTO `sys_logininfor` VALUES (237, 'admin', '127.0.0.1', '1', '用户密码错误', '2022-01-04 14:10:01');
INSERT INTO `sys_logininfor` VALUES (238, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:17:35');
INSERT INTO `sys_logininfor` VALUES (239, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:20:07');
INSERT INTO `sys_logininfor` VALUES (240, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:21:04');
INSERT INTO `sys_logininfor` VALUES (241, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:24:24');
INSERT INTO `sys_logininfor` VALUES (242, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:27:11');
INSERT INTO `sys_logininfor` VALUES (243, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:33:06');
INSERT INTO `sys_logininfor` VALUES (244, 'admin', '127.0.0.1', '0', '退出成功', '2022-01-04 14:33:16');
INSERT INTO `sys_logininfor` VALUES (245, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:33:27');
INSERT INTO `sys_logininfor` VALUES (246, 'admin', '127.0.0.1', '0', '退出成功', '2022-01-04 14:33:34');
INSERT INTO `sys_logininfor` VALUES (247, 'admin', '127.0.0.1', '0', '退出成功', '2022-01-04 14:33:35');
INSERT INTO `sys_logininfor` VALUES (248, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:33:42');
INSERT INTO `sys_logininfor` VALUES (249, 'admin', '127.0.0.1', '0', '退出成功', '2022-01-04 14:33:52');
INSERT INTO `sys_logininfor` VALUES (250, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:35:50');
INSERT INTO `sys_logininfor` VALUES (251, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:46:47');
INSERT INTO `sys_logininfor` VALUES (252, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 14:51:06');
INSERT INTO `sys_logininfor` VALUES (253, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 15:05:17');
INSERT INTO `sys_logininfor` VALUES (254, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-04 15:08:32');
INSERT INTO `sys_logininfor` VALUES (255, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-05 09:02:04');
INSERT INTO `sys_logininfor` VALUES (256, 'admin', '127.0.0.1', '0', '登录成功', '2022-01-06 15:59:22');
INSERT INTO `sys_logininfor` VALUES (257, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-19 10:30:27');
INSERT INTO `sys_logininfor` VALUES (258, 'admin', '10.0.25.46', '0', '退出成功', '2022-01-19 10:30:38');
INSERT INTO `sys_logininfor` VALUES (259, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-19 10:30:46');
INSERT INTO `sys_logininfor` VALUES (260, 'admin', '10.0.25.46', '0', '退出成功', '2022-01-19 10:30:56');
INSERT INTO `sys_logininfor` VALUES (261, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-19 14:01:53');
INSERT INTO `sys_logininfor` VALUES (262, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-19 14:03:48');
INSERT INTO `sys_logininfor` VALUES (263, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-19 15:52:34');
INSERT INTO `sys_logininfor` VALUES (264, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 16:12:06');
INSERT INTO `sys_logininfor` VALUES (265, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-19 16:12:16');
INSERT INTO `sys_logininfor` VALUES (266, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 16:12:43');
INSERT INTO `sys_logininfor` VALUES (267, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-19 16:12:53');
INSERT INTO `sys_logininfor` VALUES (268, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 16:21:01');
INSERT INTO `sys_logininfor` VALUES (269, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-19 16:23:11');
INSERT INTO `sys_logininfor` VALUES (270, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 16:23:22');
INSERT INTO `sys_logininfor` VALUES (271, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-19 16:23:32');
INSERT INTO `sys_logininfor` VALUES (272, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 17:06:54');
INSERT INTO `sys_logininfor` VALUES (273, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 17:07:19');
INSERT INTO `sys_logininfor` VALUES (274, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-19 17:16:10');
INSERT INTO `sys_logininfor` VALUES (275, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-20 08:59:01');
INSERT INTO `sys_logininfor` VALUES (276, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-20 09:01:53');
INSERT INTO `sys_logininfor` VALUES (277, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-20 09:16:16');
INSERT INTO `sys_logininfor` VALUES (278, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-20 09:20:12');
INSERT INTO `sys_logininfor` VALUES (279, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-20 09:20:22');
INSERT INTO `sys_logininfor` VALUES (280, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-20 09:20:48');
INSERT INTO `sys_logininfor` VALUES (281, 'admin', '10.0.25.30', '0', '退出成功', '2022-01-20 09:20:58');
INSERT INTO `sys_logininfor` VALUES (282, 'admin', '10.0.25.46', '0', '登录成功', '2022-01-20 09:26:24');
INSERT INTO `sys_logininfor` VALUES (283, 'admin', '10.0.25.30', '0', '登录成功', '2022-01-20 09:28:28');
INSERT INTO `sys_logininfor` VALUES (284, 'admin', '10.0.25.46', '0', '退出成功', '2022-01-20 16:12:30');
INSERT INTO `sys_logininfor` VALUES (285, 'admin', '10.0.4.192', '0', '登录成功', '2022-02-08 10:32:39');
INSERT INTO `sys_logininfor` VALUES (286, 'admin', '10.0.4.192', '0', '退出成功', '2022-02-08 10:32:50');
INSERT INTO `sys_logininfor` VALUES (287, 'admin', '10.0.25.46', '0', '登录成功', '2022-02-14 14:36:10');
INSERT INTO `sys_logininfor` VALUES (288, 'admin', '10.0.25.46', '0', '退出成功', '2022-02-14 14:36:20');
INSERT INTO `sys_logininfor` VALUES (289, 'admin', '10.0.4.170', '0', '登录成功', '2022-02-15 10:51:41');
INSERT INTO `sys_logininfor` VALUES (290, 'admin', '10.0.25.46', '0', '登录成功', '2022-02-15 11:03:15');
INSERT INTO `sys_logininfor` VALUES (291, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-16 10:20:34');
INSERT INTO `sys_logininfor` VALUES (292, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-17 14:52:32');
INSERT INTO `sys_logininfor` VALUES (293, 'admin', '10.0.4.171', '0', '退出成功', '2022-02-17 14:52:43');
INSERT INTO `sys_logininfor` VALUES (294, 'admin', '10.0.4.170', '0', '登录成功', '2022-02-18 09:57:07');
INSERT INTO `sys_logininfor` VALUES (295, 'admin', '10.0.4.170', '0', '退出成功', '2022-02-18 09:57:18');
INSERT INTO `sys_logininfor` VALUES (296, 'admin', '10.0.4.170', '0', '登录成功', '2022-02-18 09:59:13');
INSERT INTO `sys_logininfor` VALUES (297, 'admin', '10.0.4.170', '0', '退出成功', '2022-02-18 09:59:23');
INSERT INTO `sys_logininfor` VALUES (298, 'admin', '10.0.4.170', '0', '登录成功', '2022-02-18 09:59:50');
INSERT INTO `sys_logininfor` VALUES (299, 'admin', '10.0.4.170', '0', '退出成功', '2022-02-18 10:00:00');
INSERT INTO `sys_logininfor` VALUES (300, 'admin', '10.0.25.46', '0', '登录成功', '2022-02-18 10:08:52');
INSERT INTO `sys_logininfor` VALUES (301, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-18 10:10:14');
INSERT INTO `sys_logininfor` VALUES (302, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-18 11:14:15');
INSERT INTO `sys_logininfor` VALUES (303, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-28 14:13:42');
INSERT INTO `sys_logininfor` VALUES (304, 'admin', '10.0.4.171', '0', '退出成功', '2022-02-28 14:13:53');
INSERT INTO `sys_logininfor` VALUES (305, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-28 14:14:57');
INSERT INTO `sys_logininfor` VALUES (306, 'admin', '10.0.4.171', '0', '退出成功', '2022-02-28 14:15:07');
INSERT INTO `sys_logininfor` VALUES (307, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-28 14:18:56');
INSERT INTO `sys_logininfor` VALUES (308, 'admin', '10.0.4.171', '0', '登录成功', '2022-02-28 14:51:30');
INSERT INTO `sys_logininfor` VALUES (309, 'admin', '10.0.4.170', '0', '登录成功', '2022-03-02 13:59:40');
INSERT INTO `sys_logininfor` VALUES (310, 'admin', '10.0.25.46', '0', '登录成功', '2022-03-03 17:01:09');
INSERT INTO `sys_logininfor` VALUES (311, 'admin', '10.0.25.46', '0', '退出成功', '2022-03-03 17:03:21');
INSERT INTO `sys_logininfor` VALUES (312, 'admin', '10.0.25.46', '0', '登录成功', '2022-03-03 17:03:31');
INSERT INTO `sys_logininfor` VALUES (313, 'admin', '10.0.25.46', '0', '退出成功', '2022-03-04 14:13:29');
INSERT INTO `sys_logininfor` VALUES (314, 'admin', '10.0.25.46', '0', '登录成功', '2022-03-04 14:13:37');
INSERT INTO `sys_logininfor` VALUES (315, 'admin', '10.0.25.56', '0', '登录成功', '2022-03-17 16:48:35');
INSERT INTO `sys_logininfor` VALUES (316, 'admin', '10.0.25.56', '0', '退出成功', '2022-03-17 16:48:46');
INSERT INTO `sys_logininfor` VALUES (317, 'admin', '10.0.25.56', '0', '登录成功', '2022-03-17 16:49:16');
INSERT INTO `sys_logininfor` VALUES (318, 'admin', '10.0.25.56', '0', '退出成功', '2022-03-17 16:49:26');
INSERT INTO `sys_logininfor` VALUES (319, 'admin', '10.0.25.46', '0', '登录成功', '2022-03-18 13:54:49');
INSERT INTO `sys_logininfor` VALUES (320, 'admin', '10.0.25.46', '0', '退出成功', '2022-03-18 13:55:00');
INSERT INTO `sys_logininfor` VALUES (321, 'admin', '10.0.25.46', '0', '登录成功', '2022-03-18 13:59:42');
INSERT INTO `sys_logininfor` VALUES (322, 'admin', '10.0.25.56', '0', '登录成功', '2022-03-18 14:10:29');
INSERT INTO `sys_logininfor` VALUES (323, 'admin', '10.0.4.184', '0', '登录成功', '2022-03-18 14:11:14');
INSERT INTO `sys_logininfor` VALUES (324, 'admin', '10.0.4.184', '0', '登录成功', '2022-03-18 15:13:35');
INSERT INTO `sys_logininfor` VALUES (325, 'admin', '10.0.4.184', '0', '登录成功', '2022-03-18 16:08:24');
INSERT INTO `sys_logininfor` VALUES (326, 'admin', '10.0.4.184', '0', '登录成功', '2022-03-18 16:27:28');
INSERT INTO `sys_logininfor` VALUES (327, 'admin', '10.0.25.56', '0', '登录成功', '2022-03-23 15:45:08');
INSERT INTO `sys_logininfor` VALUES (328, 'admin', '10.0.25.56', '0', '退出成功', '2022-03-23 15:45:19');
INSERT INTO `sys_logininfor` VALUES (329, 'admin', '10.0.4.171', '0', '登录成功', '2022-03-23 15:47:01');
INSERT INTO `sys_logininfor` VALUES (330, 'admin', '10.0.4.184', '0', '登录成功', '2022-03-28 15:16:06');
INSERT INTO `sys_logininfor` VALUES (331, 'admin', '10.0.25.56', '0', '登录成功', '2022-04-01 10:17:28');
INSERT INTO `sys_logininfor` VALUES (332, 'admin', '10.0.25.56', '0', '退出成功', '2022-04-01 10:17:38');
INSERT INTO `sys_logininfor` VALUES (333, 'admin', '10.0.4.184', '0', '登录成功', '2022-04-06 10:02:55');
INSERT INTO `sys_logininfor` VALUES (334, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-06 13:39:17');
INSERT INTO `sys_logininfor` VALUES (335, 'admin', '10.0.4.170', '0', '登录成功', '2022-04-06 16:34:03');
INSERT INTO `sys_logininfor` VALUES (336, 'admin', '10.0.4.170', '0', '退出成功', '2022-04-06 16:34:13');
INSERT INTO `sys_logininfor` VALUES (337, 'admin', '10.0.4.170', '0', '登录成功', '2022-04-06 16:41:10');
INSERT INTO `sys_logininfor` VALUES (338, 'admin', '10.0.25.56', '0', '登录成功', '2022-04-06 17:00:25');
INSERT INTO `sys_logininfor` VALUES (339, 'admin', '10.0.4.170', '0', '退出成功', '2022-04-07 09:07:12');
INSERT INTO `sys_logininfor` VALUES (340, 'admin', '10.0.4.170', '0', '退出成功', '2022-04-07 09:07:12');
INSERT INTO `sys_logininfor` VALUES (341, 'admin', '10.0.4.170', '0', '登录成功', '2022-04-07 09:07:14');
INSERT INTO `sys_logininfor` VALUES (342, 'admin', '10.0.4.170', '0', '退出成功', '2022-04-07 09:07:24');
INSERT INTO `sys_logininfor` VALUES (343, 'admin', '10.0.25.56', '0', '退出成功', '2022-04-07 11:24:02');
INSERT INTO `sys_logininfor` VALUES (344, 'admin', '10.0.25.56', '0', '登录成功', '2022-04-07 11:24:06');
INSERT INTO `sys_logininfor` VALUES (345, 'admin', '10.0.25.32', '0', '登录成功', '2022-04-07 14:01:48');
INSERT INTO `sys_logininfor` VALUES (346, 'admin1', '127.0.0.1', '1', '用户密码错误', '2022-04-11 15:07:07');
INSERT INTO `sys_logininfor` VALUES (347, 'admin1', '127.0.0.1', '1', '用户密码错误', '2022-04-11 15:07:16');
INSERT INTO `sys_logininfor` VALUES (348, '', '127.0.0.1', '1', '用户/密码必须填写', '2022-04-11 15:07:25');
INSERT INTO `sys_logininfor` VALUES (349, 'admin1', '127.0.0.1', '1', '用户密码错误', '2022-04-11 15:08:10');
INSERT INTO `sys_logininfor` VALUES (350, 'admin1', '127.0.0.1', '1', '用户密码错误', '2022-04-11 15:08:23');
INSERT INTO `sys_logininfor` VALUES (351, 'admin1', '127.0.0.1', '1', '用户密码错误', '2022-04-11 15:08:40');
INSERT INTO `sys_logininfor` VALUES (352, 'admin1', '127.0.0.1', '1', '用户密码错误', '2022-04-11 15:08:57');
INSERT INTO `sys_logininfor` VALUES (353, 'admin', '10.0.25.56', '0', '登录成功', '2022-04-18 09:13:56');
INSERT INTO `sys_logininfor` VALUES (354, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 10:24:52');
INSERT INTO `sys_logininfor` VALUES (355, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 11:16:21');
INSERT INTO `sys_logininfor` VALUES (356, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 11:16:35');
INSERT INTO `sys_logininfor` VALUES (357, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 11:16:51');
INSERT INTO `sys_logininfor` VALUES (358, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 11:19:56');
INSERT INTO `sys_logininfor` VALUES (359, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 16:14:27');
INSERT INTO `sys_logininfor` VALUES (360, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 16:27:49');
INSERT INTO `sys_logininfor` VALUES (361, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-18 16:31:08');
INSERT INTO `sys_logininfor` VALUES (362, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 16:31:23');
INSERT INTO `sys_logininfor` VALUES (363, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-18 16:56:17');
INSERT INTO `sys_logininfor` VALUES (364, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-18 16:57:54');
INSERT INTO `sys_logininfor` VALUES (365, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-19 08:54:58');
INSERT INTO `sys_logininfor` VALUES (366, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-19 08:55:20');
INSERT INTO `sys_logininfor` VALUES (367, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-19 13:40:15');
INSERT INTO `sys_logininfor` VALUES (368, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-19 13:40:23');
INSERT INTO `sys_logininfor` VALUES (369, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-20 08:52:17');
INSERT INTO `sys_logininfor` VALUES (370, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-20 08:52:27');
INSERT INTO `sys_logininfor` VALUES (371, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-20 10:24:43');
INSERT INTO `sys_logininfor` VALUES (372, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-20 10:24:51');
INSERT INTO `sys_logininfor` VALUES (373, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-20 13:39:41');
INSERT INTO `sys_logininfor` VALUES (374, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-20 13:39:50');
INSERT INTO `sys_logininfor` VALUES (375, 'admin', '127.0.0.1', '0', '退出成功', '2022-04-20 16:58:26');
INSERT INTO `sys_logininfor` VALUES (376, 'admin', '127.0.0.1', '0', '登录成功', '2022-04-21 08:56:23');
INSERT INTO `sys_logininfor` VALUES (377, 'admin', '10.0.25.46', '0', '登录成功', '2022-05-04 10:02:26');
INSERT INTO `sys_logininfor` VALUES (378, 'admin', '10.0.25.46', '0', '退出成功', '2022-05-05 09:25:54');
INSERT INTO `sys_logininfor` VALUES (379, 'admin', '10.0.25.46', '0', '登录成功', '2022-05-05 09:26:00');
INSERT INTO `sys_logininfor` VALUES (380, 'admin', '10.0.4.73', '0', '登录成功', '2022-05-05 09:53:19');
INSERT INTO `sys_logininfor` VALUES (381, 'admin', '10.0.4.73', '0', '登录成功', '2022-05-05 09:53:31');
INSERT INTO `sys_logininfor` VALUES (382, 'admin', '127.0.0.1', '0', '登录成功', '2022-05-05 10:08:47');
INSERT INTO `sys_logininfor` VALUES (383, 'admin', '10.0.25.46', '0', '登录成功', '2022-05-06 08:59:08');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(0) NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int(0) NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `is_frame` int(0) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int(0) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2006 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '内部管理', 0, 0, 'system', NULL, '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2021-12-15 14:39:22', 'admin', '2022-04-07 13:59:17', '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', 1, 0, 'M', '1', '0', '', 'monitor', 'admin', '2021-12-15 14:39:22', 'admin', '2022-04-07 13:56:07', '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', 1, 0, 'M', '1', '0', '', 'tool', 'admin', '2021-12-15 14:39:22', 'admin', '2022-04-07 13:56:17', '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, 'XXX官网', 0, 4, 'http://ruoyi.vip', NULL, '', 0, 0, 'M', '1', '0', '', 'guide', 'admin', '2021-12-15 14:39:22', 'admin', '2022-04-07 13:56:02', 'XXX官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2021-12-15 14:39:22', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2021-12-15 14:39:22', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2021-12-15 14:39:22', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2021-12-15 14:39:22', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2021-12-15 14:39:22', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2021-12-15 14:39:22', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2021-12-15 14:39:22', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2021-12-15 14:39:22', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2021-12-15 14:39:22', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2021-12-15 14:39:22', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2021-12-15 14:39:22', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, 'Sentinel控制台', 2, 3, 'http://localhost:8718', '', '', 0, 0, 'C', '0', '0', 'monitor:sentinel:list', 'sentinel', 'admin', '2021-12-15 14:39:22', '', NULL, '流量控制菜单');
INSERT INTO `sys_menu` VALUES (112, 'Nacos控制台', 2, 4, 'http://localhost:8848/nacos', '', '', 0, 0, 'C', '0', '0', 'monitor:nacos:list', 'nacos', 'admin', '2021-12-15 14:39:22', '', NULL, '服务治理菜单');
INSERT INTO `sys_menu` VALUES (113, 'Admin控制台', 2, 5, 'http://localhost:9100/login', '', '', 0, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2021-12-15 14:39:22', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (114, '表单构建', 3, 1, 'build', 'tool/build/index', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2021-12-15 14:39:22', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (115, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2021-12-15 14:39:22', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (116, '系统接口', 3, 3, 'http://localhost:8099/swagger-ui/index.html', '', '', 0, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2021-12-15 14:39:22', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'system/operlog/index', '', 1, 0, 'C', '0', '0', 'system:operlog:list', 'form', 'admin', '2021-12-15 14:39:22', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'system/logininfor/index', '', 1, 0, 'C', '0', '0', 'system:logininfor:list', 'logininfor', 'admin', '2021-12-15 14:39:22', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1001, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门查询', 103, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门新增', 103, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门修改', 103, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '部门删除', 103, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位查询', 104, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位新增', 104, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位修改', 104, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位删除', 104, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '岗位导出', 104, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数查询', 106, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数新增', 106, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数修改', 106, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数删除', 106, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '参数导出', 106, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告查询', 107, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告新增', 107, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告修改', 107, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '公告删除', 107, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作查询', 500, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:operlog:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '操作删除', 500, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:operlog:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '日志导出', 500, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:operlog:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录查询', 501, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '登录删除', 501, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '日志导出', 501, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 7, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 115, 1, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 115, 2, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 115, 3, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 115, 2, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 115, 4, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 115, 5, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '监管管理', 0, 1, '/aa', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'icon', 'admin', '2022-04-07 13:58:34', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2001, '系统管理', 1, 10, 'sys', 'system/sys/index', NULL, 1, 1, 'C', '0', '0', 'system:system:list', 'system', 'admin', '2022-04-19 09:12:53', 'admin', '2022-04-20 11:21:30', '');
INSERT INTO `sys_menu` VALUES (2002, '系统查询', 2001, 1, '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:system:query', '#', 'admin', '2022-04-19 09:14:17', 'admin', '2022-04-20 11:21:39', '');
INSERT INTO `sys_menu` VALUES (2003, '系统新增', 2001, 2, '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:system:add', '#', 'admin', '2022-04-19 09:14:43', 'admin', '2022-04-20 13:40:19', '');
INSERT INTO `sys_menu` VALUES (2004, '系统修改', 2001, 3, '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:system:edit', '#', 'admin', '2022-04-19 09:15:07', 'admin', '2022-04-20 13:40:27', '');
INSERT INTO `sys_menu` VALUES (2005, '系统删除', 2001, 4, '', NULL, NULL, 1, 0, 'F', '0', '0', 'system:system:remove', '#', 'admin', '2022-04-19 09:15:55', 'admin', '2022-04-20 13:40:33', '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int(0) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 XXX新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2021-12-15 14:39:22', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 XXX系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2021-12-15 14:39:22', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int(0) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int(0) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int(0) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime(0) NULL DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`oper_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 240 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '代码生成', 6, 'com.project.gen.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/gen/importTable', '127.0.0.1', '', 'npddm_annual_develop', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2021-12-17 10:31:46');
INSERT INTO `sys_oper_log` VALUES (101, '代码生成', 8, 'com.project.gen.controller.GenController.batchGenCode()', 'GET', 1, 'admin', NULL, '/gen/batchGenCode', '127.0.0.1', '', NULL, NULL, 0, NULL, '2021-12-17 10:31:54');
INSERT INTO `sys_oper_log` VALUES (102, '代码生成', 8, 'com.project.gen.controller.GenController.batchGenCode()', 'GET', 1, 'admin', NULL, '/gen/batchGenCode', '127.0.0.1', '', NULL, NULL, 0, NULL, '2021-12-30 13:26:40');
INSERT INTO `sys_oper_log` VALUES (103, '代码生成', 6, 'com.project.gen.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/gen/importTable', '127.0.0.1', '', 't_bond_basic_info_ext', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-01-06 15:59:54');
INSERT INTO `sys_oper_log` VALUES (104, '代码生成', 3, 'com.project.gen.controller.GenController.remove()', 'DELETE', 1, 'admin', NULL, '/gen/27', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-01-06 16:00:16');
INSERT INTO `sys_oper_log` VALUES (105, '代码生成', 6, 'com.project.gen.controller.GenController.importTableSave()', 'POST', 1, 'admin', NULL, '/gen/importTable', '127.0.0.1', '', 't_bond_basic_info', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-01-06 16:00:23');
INSERT INTO `sys_oper_log` VALUES (106, '代码生成', 8, 'com.project.gen.controller.GenController.batchGenCode()', 'GET', 1, 'admin', NULL, '/gen/batchGenCode', '127.0.0.1', '', NULL, NULL, 0, NULL, '2022-01-06 16:00:32');
INSERT INTO `sys_oper_log` VALUES (107, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.170', '', '{\"createBy\":\"admin\",\"dictName\":\"主体评级\",\"remark\":\"地产的财务指标的主体评级\",\"params\":{},\"dictType\":\"rating\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:05:29');
INSERT INTO `sys_oper_log` VALUES (108, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"BBB+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉一般，基本具备支付能力，稍有风险。\",\"createBy\":\"admin\",\"default\":false,\"cssClass\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:13:01');
INSERT INTO `sys_oper_log` VALUES (109, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"BBB\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉一般，基本具备支付能力，稍有风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:13:18');
INSERT INTO `sys_oper_log` VALUES (110, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"BBB-\",\"listClass\":\"default\",\"dictSort\":2,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉一般，基本具备支付能力，稍有风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:13:32');
INSERT INTO `sys_oper_log` VALUES (111, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"BB+\",\"listClass\":\"default\",\"dictSort\":3,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉欠佳，支付能力不稳定，有一定的风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:13:46');
INSERT INTO `sys_oper_log` VALUES (112, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"BB\",\"listClass\":\"default\",\"dictSort\":4,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉欠佳，支付能力不稳定，有一定的风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:14:00');
INSERT INTO `sys_oper_log` VALUES (113, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"BB-\",\"listClass\":\"default\",\"dictSort\":5,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉欠佳，支付能力不稳定，有一定的风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:14:14');
INSERT INTO `sys_oper_log` VALUES (114, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"B+\",\"listClass\":\"default\",\"dictSort\":6,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉较差，近期内支付能力不稳定，有很大风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:14:28');
INSERT INTO `sys_oper_log` VALUES (115, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"B\",\"listClass\":\"default\",\"dictSort\":7,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉较差，近期内支付能力不稳定，有很大风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:14:42');
INSERT INTO `sys_oper_log` VALUES (116, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"B-\",\"listClass\":\"default\",\"dictSort\":8,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"信誉较差，近期内支付能力不稳定，有很大风险。\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:14:59');
INSERT INTO `sys_oper_log` VALUES (117, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"无评级\",\"listClass\":\"default\",\"dictSort\":9,\"params\":{},\"dictType\":\"rating\",\"dictLabel\":\"无评级\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:17:26');
INSERT INTO `sys_oper_log` VALUES (118, '字典类型', 9, 'com.project.system.controller.SysDictTypeController.refreshCache()', 'DELETE', 1, 'admin', NULL, '/dict/type/refreshCache', '10.0.4.170', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-15 11:17:34');
INSERT INTO `sys_oper_log` VALUES (119, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.171', '', '{\"createBy\":\"admin\",\"dictName\":\"担保物类型\",\"params\":{},\"dictType\":\"guarantytype\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:11:46');
INSERT INTO `sys_oper_log` VALUES (120, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"1\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"土地使用权\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:12:20');
INSERT INTO `sys_oper_log` VALUES (121, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"2\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"采矿权\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:13:11');
INSERT INTO `sys_oper_log` VALUES (122, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"3\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"房屋产权\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:13:29');
INSERT INTO `sys_oper_log` VALUES (123, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"4\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"海域使用权\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:13:45');
INSERT INTO `sys_oper_log` VALUES (124, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"5\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"股权\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:14:06');
INSERT INTO `sys_oper_log` VALUES (125, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"6\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"股票\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:14:18');
INSERT INTO `sys_oper_log` VALUES (126, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"7\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"应收账款\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:14:35');
INSERT INTO `sys_oper_log` VALUES (127, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"99\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"guarantytype\",\"dictLabel\":\"其他\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:15:02');
INSERT INTO `sys_oper_log` VALUES (128, '字典类型', 9, 'com.project.system.controller.SysDictTypeController.refreshCache()', 'DELETE', 1, 'admin', NULL, '/dict/type/refreshCache', '10.0.4.171', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-02-18 10:15:10');
INSERT INTO `sys_oper_log` VALUES (129, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.170', '', '{\"createBy\":\"admin\",\"dictName\":\"日期\",\"params\":{},\"dictType\":\"dataTime\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-02 14:00:53');
INSERT INTO `sys_oper_log` VALUES (130, '字典类型', 3, 'com.project.system.controller.SysDictTypeController.remove()', 'DELETE', 1, 'admin', NULL, '/dict/type/102', '10.0.4.170', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-02 14:01:37');
INSERT INTO `sys_oper_log` VALUES (131, '菜单管理', 3, 'com.project.system.controller.SysMenuController.remove()', 'DELETE', 1, 'admin', NULL, '/menu/4', '10.0.25.56', '', NULL, '{\"msg\":\"菜单已分配,不允许删除\",\"code\":500}', 0, NULL, '2022-03-18 14:13:54');
INSERT INTO `sys_oper_log` VALUES (132, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.184', '', '{\"createBy\":\"admin\",\"dictName\":\"dm文件路径\",\"params\":{},\"dictType\":\"dm_file_path\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 15:38:05');
INSERT INTO `sys_oper_log` VALUES (133, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.184', '', '{\"dictValue\":\"123\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"dm_file_path\",\"dictLabel\":\"test\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 15:38:49');
INSERT INTO `sys_oper_log` VALUES (134, '字典类型', 2, 'com.project.system.controller.SysDictTypeController.edit()', 'PUT', 1, 'admin', NULL, '/dict/type', '10.0.4.184', '', '{\"createBy\":\"admin\",\"createTime\":1647589084000,\"updateBy\":\"admin\",\"dictName\":\"dm文件路径\",\"remark\":\"一级发行附件路径\",\"dictId\":103,\"params\":{},\"dictType\":\"primaryissue_file_path\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 16:10:05');
INSERT INTO `sys_oper_log` VALUES (135, '字典类型', 2, 'com.project.system.controller.SysDictTypeController.edit()', 'PUT', 1, 'admin', NULL, '/dict/type', '10.0.4.184', '', '{\"createBy\":\"admin\",\"createTime\":1647589084000,\"updateBy\":\"admin\",\"dictName\":\"一级发行文件路径\",\"remark\":\"一级发行附件路径\",\"dictId\":103,\"params\":{},\"dictType\":\"primaryissue_file_path\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 16:10:25');
INSERT INTO `sys_oper_log` VALUES (136, '字典数据', 2, 'com.project.system.controller.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/dict/data', '10.0.4.184', '', '{\"dictValue\":\"https://web.innodealing.com/download/pdf/\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"primaryissue_file_path\",\"dictLabel\":\"primaryissueFilePath\",\"createBy\":\"admin\",\"default\":false,\"isDefault\":\"N\",\"createTime\":1647589129000,\"dictCode\":118,\"updateBy\":\"admin\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 16:11:23');
INSERT INTO `sys_oper_log` VALUES (137, '字典数据', 2, 'com.project.system.controller.SysDictDataController.edit()', 'PUT', 1, 'admin', NULL, '/dict/data', '10.0.4.184', '', '{\"dictValue\":\"https://web.innodealing.com/download/pdf/\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"primaryissue_file_path\",\"dictLabel\":\"文件下载路径\",\"createBy\":\"admin\",\"default\":false,\"isDefault\":\"N\",\"createTime\":1647589129000,\"dictCode\":118,\"updateBy\":\"admin\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 16:28:17');
INSERT INTO `sys_oper_log` VALUES (138, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.184', '', '{\"createBy\":\"admin\",\"dictName\":\"城投评分全国人均gdp\",\"params\":{},\"dictType\":\"national_gdp\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 16:28:59');
INSERT INTO `sys_oper_log` VALUES (139, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.184', '', '{\"dictValue\":\"72447\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"national_gdp\",\"dictLabel\":\"2020\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-18 16:29:33');
INSERT INTO `sys_oper_log` VALUES (140, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.171', '', '{\"dictName\":\"DM评级对应违约率\",\"params\":{},\"dictType\":\"rating\",\"status\":\"0\"}', '{\"msg\":\"新增字典\'DM评级对应违约率\'失败，字典类型已存在\",\"code\":500}', 0, NULL, '2022-03-23 15:53:35');
INSERT INTO `sys_oper_log` VALUES (141, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.171', '', '{\"createBy\":\"admin\",\"dictName\":\"DM评级对应违约率\",\"params\":{},\"dictType\":\"ratings\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 15:55:26');
INSERT INTO `sys_oper_log` VALUES (142, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"AAA\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"AAA(0.01%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:03:01');
INSERT INTO `sys_oper_log` VALUES (143, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"AA+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"AA+(0.014%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:05:36');
INSERT INTO `sys_oper_log` VALUES (144, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"AA\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"AA(0.02%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:06:03');
INSERT INTO `sys_oper_log` VALUES (145, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"AA-\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"AA-(0.04%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:06:41');
INSERT INTO `sys_oper_log` VALUES (146, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"A+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"A+(0.07%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:07:57');
INSERT INTO `sys_oper_log` VALUES (147, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"A\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"A(0.08%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:08:30');
INSERT INTO `sys_oper_log` VALUES (148, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"A-\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"A-(0.09%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:09:36');
INSERT INTO `sys_oper_log` VALUES (149, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BBB+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BBB+(0.16%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:10:29');
INSERT INTO `sys_oper_log` VALUES (150, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BBB\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BBB(0.24%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:10:48');
INSERT INTO `sys_oper_log` VALUES (151, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BBB-\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BBB-(0.38%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:12:04');
INSERT INTO `sys_oper_log` VALUES (152, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BB+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BB+(0.55%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:12:28');
INSERT INTO `sys_oper_log` VALUES (153, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BB\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BB(0.81%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:12:52');
INSERT INTO `sys_oper_log` VALUES (154, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BB-\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BB-(1.34)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:13:49');
INSERT INTO `sys_oper_log` VALUES (155, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"BB+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"BB+(0.55%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:16:43');
INSERT INTO `sys_oper_log` VALUES (156, '字典类型', 3, 'com.project.system.controller.SysDictDataController.remove()', 'DELETE', 1, 'admin', NULL, '/dict/data/133', '10.0.4.171', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:17:02');
INSERT INTO `sys_oper_log` VALUES (157, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"B+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"B+(2.62%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:19:12');
INSERT INTO `sys_oper_log` VALUES (158, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"B\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"B(6%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:19:30');
INSERT INTO `sys_oper_log` VALUES (159, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"B-\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"B-(9.27%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:20:42');
INSERT INTO `sys_oper_log` VALUES (160, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"CCC+\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"CCC+(21.3%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:21:11');
INSERT INTO `sys_oper_log` VALUES (161, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"CCC\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"CCC(21.98%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:21:34');
INSERT INTO `sys_oper_log` VALUES (162, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"CCC-\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"CCC-(34.36%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:22:04');
INSERT INTO `sys_oper_log` VALUES (163, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"C\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"C(58.22%)\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:22:28');
INSERT INTO `sys_oper_log` VALUES (164, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.171', '', '{\"dictValue\":\"D\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"ratings\",\"dictLabel\":\"已违约\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-03-23 16:23:07');
INSERT INTO `sys_oper_log` VALUES (165, '字典类型', 1, 'com.project.system.controller.SysDictTypeController.add()', 'POST', 1, 'admin', NULL, '/dict/type', '10.0.4.170', '', '{\"createBy\":\"admin\",\"dictName\":\"标题名称\",\"params\":{},\"dictType\":\"title\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:41:40');
INSERT INTO `sys_oper_log` VALUES (166, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"推荐\",\"listClass\":\"default\",\"dictSort\":0,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"32\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:43:09');
INSERT INTO `sys_oper_log` VALUES (167, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"快讯\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"27\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:43:20');
INSERT INTO `sys_oper_log` VALUES (168, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"会议纪要\",\"listClass\":\"default\",\"dictSort\":2,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"45\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:43:34');
INSERT INTO `sys_oper_log` VALUES (169, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"DM研究\",\"listClass\":\"default\",\"dictSort\":3,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"47\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:43:49');
INSERT INTO `sys_oper_log` VALUES (170, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"监管政策\",\"listClass\":\"default\",\"dictSort\":4,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"48\",\"createBy\":\"admin\",\"default\":false,\"cssClass\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:44:08');
INSERT INTO `sys_oper_log` VALUES (171, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"非标大事\",\"listClass\":\"default\",\"dictSort\":5,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"10\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:44:25');
INSERT INTO `sys_oper_log` VALUES (172, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"地产追踪\",\"listClass\":\"default\",\"dictSort\":6,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"9\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:44:42');
INSERT INTO `sys_oper_log` VALUES (173, '字典数据', 1, 'com.project.system.controller.SysDictDataController.add()', 'POST', 1, 'admin', NULL, '/dict/data', '10.0.4.170', '', '{\"dictValue\":\"高收益债重磅\",\"listClass\":\"default\",\"dictSort\":7,\"params\":{},\"dictType\":\"title\",\"dictLabel\":\"31\",\"createBy\":\"admin\",\"default\":false,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-06 16:45:07');
INSERT INTO `sys_oper_log` VALUES (174, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '10.0.25.56', '', '{\"visible\":\"0\",\"query\":\"\",\"icon\":\"system\",\"orderNum\":\"1\",\"menuName\":\"内部管理\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"system\",\"children\":[],\"createTime\":1639550362000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":1,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-07 13:55:46');
INSERT INTO `sys_oper_log` VALUES (175, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '10.0.25.56', '', '{\"visible\":\"1\",\"query\":\"\",\"icon\":\"guide\",\"orderNum\":\"4\",\"menuName\":\"XXX官网\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"http://ruoyi.vip\",\"children\":[],\"createTime\":1639550362000,\"updateBy\":\"admin\",\"isFrame\":\"0\",\"menuId\":4,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-07 13:56:02');
INSERT INTO `sys_oper_log` VALUES (176, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '10.0.25.56', '', '{\"visible\":\"1\",\"query\":\"\",\"icon\":\"monitor\",\"orderNum\":\"2\",\"menuName\":\"系统监控\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"monitor\",\"children\":[],\"createTime\":1639550362000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-07 13:56:07');
INSERT INTO `sys_oper_log` VALUES (177, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '10.0.25.56', '', '{\"visible\":\"1\",\"query\":\"\",\"icon\":\"tool\",\"orderNum\":\"3\",\"menuName\":\"系统工具\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"tool\",\"children\":[],\"createTime\":1639550362000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":3,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-07 13:56:17');
INSERT INTO `sys_oper_log` VALUES (178, '菜单管理', 1, 'com.project.system.controller.SysMenuController.add()', 'POST', 1, 'admin', NULL, '/menu', '10.0.25.56', '', '{\"visible\":\"0\",\"icon\":\"icon\",\"orderNum\":\"1\",\"menuName\":\"监管管理\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"/aa\",\"createBy\":\"admin\",\"children\":[],\"isFrame\":\"1\",\"menuType\":\"M\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-07 13:58:34');
INSERT INTO `sys_oper_log` VALUES (179, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '10.0.25.56', '', '{\"visible\":\"0\",\"query\":\"\",\"icon\":\"system\",\"orderNum\":\"0\",\"menuName\":\"内部管理\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"system\",\"children\":[],\"createTime\":1639550362000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":1,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-07 13:59:17');
INSERT INTO `sys_oper_log` VALUES (180, '菜单管理', 1, 'com.project.system.controller.SysMenuController.add()', 'POST', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"system\",\"orderNum\":\"40\",\"menuName\":\"系统管理\",\"params\":{},\"parentId\":1,\"isCache\":\"1\",\"path\":\"system/sys/index\",\"component\":\"system/sys/index\",\"createBy\":\"admin\",\"children\":[],\"isFrame\":\"1\",\"menuType\":\"C\",\"perms\":\"system:sys:list\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:12:53');
INSERT INTO `sys_oper_log` VALUES (181, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"system\",\"orderNum\":\"40\",\"menuName\":\"系统管理\",\"params\":{},\"parentId\":1,\"isCache\":\"1\",\"path\":\"sys\",\"component\":\"system/sys/index\",\"children\":[],\"createTime\":1650330773000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2001,\"menuType\":\"C\",\"perms\":\"system:sys:list\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:13:24');
INSERT INTO `sys_oper_log` VALUES (182, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"system\",\"orderNum\":\"10\",\"menuName\":\"系统管理\",\"params\":{},\"parentId\":1,\"isCache\":\"1\",\"path\":\"sys\",\"component\":\"system/sys/index\",\"children\":[],\"createTime\":1650330773000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2001,\"menuType\":\"C\",\"perms\":\"system:sys:list\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:13:34');
INSERT INTO `sys_oper_log` VALUES (183, '菜单管理', 1, 'com.project.system.controller.SysMenuController.add()', 'POST', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"orderNum\":\"1\",\"menuName\":\"系统查询\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"createBy\":\"admin\",\"children\":[],\"isFrame\":\"1\",\"menuType\":\"F\",\"perms\":\"system:sys:query\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:14:17');
INSERT INTO `sys_oper_log` VALUES (184, '菜单管理', 1, 'com.project.system.controller.SysMenuController.add()', 'POST', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"orderNum\":\"2\",\"menuName\":\"系统新增\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"createBy\":\"admin\",\"children\":[],\"isFrame\":\"1\",\"menuType\":\"F\",\"perms\":\"system:sys:add\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:14:43');
INSERT INTO `sys_oper_log` VALUES (185, '菜单管理', 1, 'com.project.system.controller.SysMenuController.add()', 'POST', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"orderNum\":\"3\",\"menuName\":\"系统修改\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"createBy\":\"admin\",\"children\":[],\"isFrame\":\"1\",\"menuType\":\"F\",\"perms\":\"system:sys:update\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:15:07');
INSERT INTO `sys_oper_log` VALUES (186, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"3\",\"menuName\":\"系统修改\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"path\":\"\",\"children\":[],\"createTime\":1650330907000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2004,\"menuType\":\"F\",\"perms\":\"system:sys:edit\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:15:18');
INSERT INTO `sys_oper_log` VALUES (187, '菜单管理', 1, 'com.project.system.controller.SysMenuController.add()', 'POST', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"orderNum\":\"4\",\"menuName\":\"系统删除\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"createBy\":\"admin\",\"children\":[],\"isFrame\":\"1\",\"menuType\":\"F\",\"perms\":\"system:sys:remove\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 09:15:55');
INSERT INTO `sys_oper_log` VALUES (188, '用户管理', 1, 'com.project.system.controller.SysSystemController.add()', 'POST', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemManager\":\"22222\",\"isHead\":\"N\",\"remark\":\"111111\",\"isPublish\":\"N\",\"systemUrl\":\"http\",\"isHide\":\"N\",\"createBy\":\"admin\",\"systemName\":\"test\",\"maxAssUserNum\":2,\"systemCode\":\"123\",\"createId\":1,\"sortNum\":2}', NULL, 1, 'nested exception is org.apache.ibatis.reflection.ReflectionException: There is no getter for property named \'system_name\' in \'class com.project.system.domain.SysSystem\'', '2022-04-19 15:36:54');
INSERT INTO `sys_oper_log` VALUES (189, '用户管理', 1, 'com.project.system.controller.SysSystemController.add()', 'POST', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":9,\"systemManager\":\"22222\",\"isHead\":\"N\",\"remark\":\"111111\",\"isPublish\":\"N\",\"systemUrl\":\"http\",\"isHide\":\"N\",\"createBy\":\"admin\",\"systemName\":\"test\",\"maxAssUserNum\":2,\"systemCode\":\"123\",\"createId\":1,\"sortNum\":2}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 15:40:58');
INSERT INTO `sys_oper_log` VALUES (190, '用户管理', 2, 'com.project.system.controller.SysSystemController.edit()', 'PUT', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":9,\"systemManager\":\"223222\",\"isHead\":\"N\",\"remark\":\"1111112\",\"isPublish\":\"Y\",\"systemUrl\":\"htt3p\",\"isHide\":\"Y\",\"updateId\":1,\"systemName\":\"test1\",\"maxAssUserNum\":3,\"systemCode\":\"1232\",\"updateBy\":\"admin\",\"sortNum\":4}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 15:42:35');
INSERT INTO `sys_oper_log` VALUES (191, '用户管理', 2, 'com.project.system.controller.SysSystemController.edit()', 'PUT', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":9,\"systemManager\":\"223222\",\"isHead\":\"Y\",\"remark\":\"1111112\",\"isPublish\":\"Y\",\"systemUrl\":\"htt3p\",\"isHide\":\"Y\",\"updateId\":1,\"systemName\":\"test1\",\"maxAssUserNum\":3,\"systemCode\":\"1232\",\"updateBy\":\"admin\",\"sortNum\":4}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 15:43:07');
INSERT INTO `sys_oper_log` VALUES (192, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, NULL, 1, 'nested exception is org.apache.ibatis.binding.BindingException: Parameter \'systemId\' not found. Available parameters are [array, arg0]', '2022-04-19 15:43:33');
INSERT INTO `sys_oper_log` VALUES (193, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, NULL, 1, 'nested exception is org.apache.ibatis.binding.BindingException: Parameter \'systemId\' not found. Available parameters are [array, arg0]', '2022-04-19 15:44:18');
INSERT INTO `sys_oper_log` VALUES (194, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, NULL, 1, 'nested exception is org.apache.ibatis.binding.BindingException: Parameter \'systemId\' not found. Available parameters are [array, arg0]', '2022-04-19 15:46:44');
INSERT INTO `sys_oper_log` VALUES (195, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, NULL, 1, 'nested exception is org.apache.ibatis.binding.BindingException: Parameter \'systemId\' not found. Available parameters are [array, arg0]', '2022-04-19 15:47:18');
INSERT INTO `sys_oper_log` VALUES (196, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 15:48:25');
INSERT INTO `sys_oper_log` VALUES (197, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 15:49:49');
INSERT INTO `sys_oper_log` VALUES (198, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"$2a$10$RS2.zLCXN17avmf8rYbNAuCXsFsY1x5ttEiraI/CE4qyL6YGqbVhS\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":100,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"} 9', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 16:26:51');
INSERT INTO `sys_oper_log` VALUES (199, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/100', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 16:28:22');
INSERT INTO `sys_oper_log` VALUES (200, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"$2a$10$05SkT2bWe5f4beJXE8HNo.UU9jlKdN36Q6NTOMDCVkukx6thwxTZO\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":101,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"} 9', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 16:32:57');
INSERT INTO `sys_oper_log` VALUES (201, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"123456\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"roleIds\":[2],\"status\":\"0\"} 1', '{\"msg\":\"新增用户\'test\'失败，登录账号已存在\",\"code\":500}', 0, NULL, '2022-04-19 16:35:35');
INSERT INTO `sys_oper_log` VALUES (202, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"123456\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"roleIds\":[2],\"status\":\"0\"} 1', '{\"msg\":\"修改用户\'test\'失败，手机号码已存在\",\"code\":500}', 0, NULL, '2022-04-19 16:36:03');
INSERT INTO `sys_oper_log` VALUES (203, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"123456\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"roleIds\":[2],\"status\":\"0\"} 1', '{\"msg\":\"修改用户\'test\'失败，手机号码已存在\",\"code\":500}', 0, NULL, '2022-04-19 16:36:10');
INSERT INTO `sys_oper_log` VALUES (204, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"admin\":false,\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"roleIds\":[2],\"status\":\"0\"} 1', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\r\n### The error may exist in file [D:\\IDE\\projects\\Project-Cloud\\project-modules\\project-system\\target\\classes\\mapper\\system\\SysUserRoleMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_user_role(user_id, role_id) values         (?,?)\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\n; Column \'user_id\' cannot be null; nested exception is java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null', '2022-04-19 16:37:36');
INSERT INTO `sys_oper_log` VALUES (205, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"admin\":false,\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"roleIds\":[2],\"status\":\"0\"} 1', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\r\n### The error may exist in file [D:\\IDE\\projects\\Project-Cloud\\project-modules\\project-system\\target\\classes\\mapper\\system\\SysUserRoleMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_user_role(user_id, role_id) values         (?,?)\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\n; Column \'user_id\' cannot be null; nested exception is java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null', '2022-04-19 16:38:34');
INSERT INTO `sys_oper_log` VALUES (206, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"admin\":false,\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":101,\"roleIds\":[2],\"status\":\"0\"} 1', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 16:39:24');
INSERT INTO `sys_oper_log` VALUES (207, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/101', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 16:54:15');
INSERT INTO `sys_oper_log` VALUES (208, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"$2a$10$qLa99vtxVuExPnT/jTozzuc/j4gnOO9khTwZl1Hh5gqQiHkyA11pi\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":102,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"} 9', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 17:03:18');
INSERT INTO `sys_oper_log` VALUES (209, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/102', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 17:03:40');
INSERT INTO `sys_oper_log` VALUES (210, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"0\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"$2a$10$lToqP94IWwh2WWRKgj8.I.uPK/ZA2Savz71WOBZmfL3Mrn6hd0Upe\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":103,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"} 9', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 17:04:30');
INSERT INTO `sys_oper_log` VALUES (211, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/103', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-19 17:04:47');
INSERT INTO `sys_oper_log` VALUES (212, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"0\",\"phonenumber\":\"17611346019\",\"admin\":false,\"password\":\"$2a$10$c7jTwAu5zmb6Rfgs91UdU.dGpkE2qfbswHciKw5qjGLtLw7E/IvBO\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":104,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 08:53:25');
INSERT INTO `sys_oper_log` VALUES (213, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/104', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:44:09');
INSERT INTO `sys_oper_log` VALUES (214, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"systemIds\":[1,9],\"phonenumber\":\"17611346019\",\"admin\":false,\"remark\":\"test\",\"password\":\"$2a$10$kwJ2lhxibHg31vZFH3HvkuFN8AmKCrSlzi0veNu4zhzzGIyx9g7gi\",\"postIds\":[4],\"email\":\"12345@qq.com\",\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":105,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:49:39');
INSERT INTO `sys_oper_log` VALUES (215, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/105', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:50:53');
INSERT INTO `sys_oper_log` VALUES (216, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[1,9],\"phonenumber\":\"17611346019\",\"admin\":false,\"remark\":\"test\",\"password\":\"$2a$10$TIoVvLJYl3Tcoge8elMLvONtpcKIWylKtDJVwrWh3hIV.KFagDGCG\",\"postIds\":[4],\"email\":\"12345@qq.com\",\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":106,\"createBy\":\"admin\",\"roleIds\":[2],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:52:27');
INSERT INTO `sys_oper_log` VALUES (217, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, NULL, 1, 'test1已分配,不能删除', '2022-04-20 09:54:40');
INSERT INTO `sys_oper_log` VALUES (218, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[9],\"admin\":false,\"remark\":\"test\",\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"roleIds\":[2],\"status\":\"0\"}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\r\n### The error may exist in file [D:\\IDE\\projects\\Project-Cloud\\project-modules\\project-system\\target\\classes\\mapper\\system\\SysUserRoleMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: insert into sys_user_role(user_id, role_id) values         (?,?)\r\n### Cause: java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null\n; Column \'user_id\' cannot be null; nested exception is java.sql.SQLIntegrityConstraintViolationException: Column \'user_id\' cannot be null', '2022-04-20 09:56:29');
INSERT INTO `sys_oper_log` VALUES (219, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[9],\"admin\":false,\"remark\":\"test\",\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":106,\"roleIds\":[2],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:57:17');
INSERT INTO `sys_oper_log` VALUES (220, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"0\",\"systemIds\":[9],\"admin\":false,\"remark\":\"test\",\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":106,\"roleIds\":[2],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:57:56');
INSERT INTO `sys_oper_log` VALUES (221, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[1,9],\"admin\":false,\"remark\":\"test\",\"password\":\"123456\",\"updateBy\":\"admin\",\"postIds\":[4],\"nickName\":\"test\",\"sex\":\"2\",\"deptId\":100,\"params\":{},\"userName\":\"test\",\"userId\":106,\"roleIds\":[2],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:58:27');
INSERT INTO `sys_oper_log` VALUES (222, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/106', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 09:58:44');
INSERT INTO `sys_oper_log` VALUES (223, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '10.0.4.184', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 10:30:51');
INSERT INTO `sys_oper_log` VALUES (224, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[9],\"phonenumber\":\"18247064469\",\"admin\":false,\"password\":\"$2a$10$22ozAOTSGuGxz4FBm/lV6.5SzEIJbznb6qNGhihsqVFgxJQNlqXFq\",\"postIds\":[],\"nickName\":\"wkxtest\",\"deptId\":103,\"params\":{},\"userName\":\"wkxtest\",\"userId\":107,\"createBy\":\"admin\",\"roleIds\":[],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 10:42:47');
INSERT INTO `sys_oper_log` VALUES (225, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"system\",\"orderNum\":\"10\",\"menuName\":\"系统管理\",\"params\":{},\"parentId\":1,\"isCache\":\"1\",\"path\":\"sys\",\"component\":\"system/sys/index\",\"children\":[],\"createTime\":1650330773000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2001,\"menuType\":\"C\",\"perms\":\"system:system:list\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 11:21:30');
INSERT INTO `sys_oper_log` VALUES (226, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"系统查询\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"path\":\"\",\"children\":[],\"createTime\":1650330857000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2002,\"menuType\":\"F\",\"perms\":\"system:system:query\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 11:21:39');
INSERT INTO `sys_oper_log` VALUES (227, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"2\",\"menuName\":\"系统新增\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"path\":\"\",\"children\":[],\"createTime\":1650330883000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2003,\"menuType\":\"F\",\"perms\":\"system:system:add\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 13:40:20');
INSERT INTO `sys_oper_log` VALUES (228, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"3\",\"menuName\":\"系统修改\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"path\":\"\",\"children\":[],\"createTime\":1650330907000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2004,\"menuType\":\"F\",\"perms\":\"system:system:edit\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 13:40:27');
INSERT INTO `sys_oper_log` VALUES (229, '菜单管理', 2, 'com.project.system.controller.SysMenuController.edit()', 'PUT', 1, 'admin', NULL, '/menu', '127.0.0.1', '', '{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"4\",\"menuName\":\"系统删除\",\"params\":{},\"parentId\":2001,\"isCache\":\"0\",\"path\":\"\",\"children\":[],\"createTime\":1650330955000,\"updateBy\":\"admin\",\"isFrame\":\"1\",\"menuId\":2005,\"menuType\":\"F\",\"perms\":\"system:system:remove\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 13:40:33');
INSERT INTO `sys_oper_log` VALUES (230, '用户管理', 3, 'com.project.system.controller.SysUserController.remove()', 'DELETE', 1, 'admin', NULL, '/user/107', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 13:43:02');
INSERT INTO `sys_oper_log` VALUES (231, '用户管理', 1, 'com.project.system.controller.SysUserController.add()', 'POST', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[9],\"phonenumber\":\"\",\"admin\":false,\"password\":\"$2a$10$LRKmET2l1ZgStiRkh8e1Ce/kRn7jrXv6ESjsQUu0OA/m9H2F12WKG\",\"postIds\":[],\"nickName\":\"111\",\"params\":{},\"userName\":\"admin111\",\"userId\":108,\"createBy\":\"admin\",\"roleIds\":[],\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 13:43:22');
INSERT INTO `sys_oper_log` VALUES (232, '用户管理', 1, 'com.project.system.controller.SysSystemController.add()', 'POST', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":10,\"systemManager\":\"1\",\"systemUrl\":\"1\",\"createBy\":\"admin\",\"systemName\":\"测试系统1\",\"systemCode\":\"123569\",\"createId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:04:20');
INSERT INTO `sys_oper_log` VALUES (233, '用户管理', 1, 'com.project.system.controller.SysSystemController.add()', 'POST', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":11,\"systemManager\":\"2\",\"systemUrl\":\"2\",\"createBy\":\"admin\",\"systemName\":\"测试系统2\",\"systemCode\":\"456789\",\"createId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:04:39');
INSERT INTO `sys_oper_log` VALUES (234, '用户管理', 2, 'com.project.system.controller.SysSystemController.edit()', 'PUT', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":10,\"isDelete\":\"N\",\"systemManager\":\"3\",\"systemUrl\":\"3\",\"isHide\":\"N\",\"updateId\":1,\"createBy\":\"admin\",\"systemName\":\"测试系统11\",\"createTime\":1650434660000,\"maxAssUserNum\":30,\"systemCode\":\"123567\",\"updateBy\":\"admin\",\"createId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:04:59');
INSERT INTO `sys_oper_log` VALUES (235, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[9,11,10],\"roles\":[],\"phonenumber\":\"\",\"admin\":false,\"delFlag\":\"0\",\"password\":\"\",\"updateBy\":\"admin\",\"postIds\":[],\"loginIp\":\"\",\"email\":\"\",\"nickName\":\"111\",\"sex\":\"0\",\"avatar\":\"\",\"params\":{},\"userName\":\"admin111\",\"userId\":108,\"sysSystems\":[{\"systemId\":9,\"isDelete\":\"N\",\"systemManager\":\"223222\",\"isPublish\":\"Y\",\"systemUrl\":\"htt3p\",\"isHide\":\"N\",\"systemName\":\"test1\",\"maxAssUserNum\":3,\"systemCode\":\"1232\",\"sortNum\":4}],\"createBy\":\"admin\",\"roleIds\":[],\"createTime\":1650433402000,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:06:13');
INSERT INTO `sys_oper_log` VALUES (236, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/10', '127.0.0.1', '', NULL, NULL, 1, '测试系统11已分配,不能删除', '2022-04-20 14:06:30');
INSERT INTO `sys_oper_log` VALUES (237, '用户管理', 2, 'com.project.system.controller.SysSystemController.edit()', 'PUT', 1, 'admin', NULL, '/system', '127.0.0.1', '', '{\"systemId\":10,\"isDelete\":\"N\",\"systemManager\":\"3\",\"updateTime\":1650434699000,\"systemUrl\":\"3\",\"isHide\":\"N\",\"updateId\":1,\"createBy\":\"admin\",\"systemName\":\"测试系统1\",\"createTime\":1650434660000,\"maxAssUserNum\":30,\"systemCode\":\"123567\",\"updateBy\":\"admin\",\"createId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:06:41');
INSERT INTO `sys_oper_log` VALUES (238, '用户管理', 2, 'com.project.system.controller.SysUserController.edit()', 'PUT', 1, 'admin', NULL, '/user', '127.0.0.1', '', '{\"flag\":\"1\",\"systemIds\":[11,10],\"roles\":[],\"phonenumber\":\"\",\"admin\":false,\"delFlag\":\"0\",\"password\":\"\",\"updateBy\":\"admin\",\"postIds\":[],\"loginIp\":\"\",\"email\":\"\",\"nickName\":\"111\",\"sex\":\"0\",\"avatar\":\"\",\"params\":{},\"userName\":\"admin111\",\"userId\":108,\"sysSystems\":[{\"systemId\":10,\"isDelete\":\"N\",\"systemManager\":\"3\",\"systemUrl\":\"3\",\"isHide\":\"N\",\"systemName\":\"测试系统1\",\"maxAssUserNum\":30,\"systemCode\":\"123567\"},{\"systemId\":11,\"isDelete\":\"N\",\"systemManager\":\"2\",\"systemUrl\":\"2\",\"isHide\":\"N\",\"systemName\":\"测试系统2\",\"maxAssUserNum\":30,\"systemCode\":\"456789\"},{\"systemId\":9,\"isDelete\":\"N\",\"systemManager\":\"223222\",\"isPublish\":\"Y\",\"systemUrl\":\"htt3p\",\"isHide\":\"N\",\"systemName\":\"test1\",\"maxAssUserNum\":3,\"systemCode\":\"1232\",\"sortNum\":4}],\"createBy\":\"admin\",\"roleIds\":[],\"createTime\":1650433402000,\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:06:59');
INSERT INTO `sys_oper_log` VALUES (239, '系统信息管理', 3, 'com.project.system.controller.SysSystemController.remove()', 'DELETE', 1, 'admin', NULL, '/system/9', '127.0.0.1', '', NULL, '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2022-04-20 14:08:08');

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(0) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2021-12-15 14:39:22', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2021-12-15 14:39:22', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(0) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2021-12-15 14:39:22', '', NULL, '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(0) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(0) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(0) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(0) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_system
-- ----------------------------
DROP TABLE IF EXISTS `sys_system`;
CREATE TABLE `sys_system`  (
  `system_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '系统ID',
  `system_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统名称',
  `system_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统代码',
  `max_ass_user_num` int(0) NULL DEFAULT 30 COMMENT '最大分配人数',
  `create_id` bigint(0) NULL DEFAULT NULL COMMENT '创建者ID',
  `create_by` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_id` bigint(0) NULL DEFAULT NULL COMMENT '更新者ID',
  `update_by` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `is_delete` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否删除(Y:是|N：否)',
  `is_hide` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'N' COMMENT '是否隐藏(Y:是|N：否)',
  `is_head` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否置顶(Y:是|N：否)',
  `is_publish` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否发布(Y:是|N：否)',
  `sort_num` int(0) NULL DEFAULT NULL COMMENT '排序字段',
  `system_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统地址',
  `system_manager` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统负责人',
  PRIMARY KEY (`system_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '系统信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_system
-- ----------------------------
INSERT INTO `sys_system` VALUES (1, '非公债业务监测监控', NULL, 30, 1, 'admin', '2022-04-19 15:40:58', NULL, '', NULL, NULL, 'N', 'N', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `sys_system` VALUES (9, 'test1', '1232', 3, 1, 'admin', '2022-04-19 15:40:58', 1, 'admin', '2022-04-19 15:43:07', '1111112', 'N', 'N', 'Y', 'Y', 4, 'htt3p', '223222');
INSERT INTO `sys_system` VALUES (10, '测试系统1', '123567', 30, 1, 'admin', '2022-04-20 14:04:20', 1, 'admin', '2022-04-20 14:06:41', NULL, 'N', 'N', NULL, NULL, NULL, '3', '3');
INSERT INTO `sys_system` VALUES (11, '测试系统2', '456789', 30, 1, 'admin', '2022-04-20 14:04:39', NULL, '', NULL, NULL, 'N', 'N', NULL, NULL, NULL, '2', '2');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(0) NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime(0) NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否是外部用户（0本系统后台管理用户 1非公债前端用户）',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', 'XXX', '00', 'admin@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2021-12-15 14:39:22', 'admin', '2021-12-15 14:39:22', '', NULL, '管理员', '0');
INSERT INTO `sys_user` VALUES (2, 105, 'admin1', 'XXX', '00', 'admin@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2021-12-15 14:39:22', 'admin', '2021-12-15 14:39:22', '', NULL, '测试员', '1');
INSERT INTO `sys_user` VALUES (107, 103, 'wkxtest', 'wkxtest', '00', '', '18247064469', '0', '', '$2a$10$22ozAOTSGuGxz4FBm/lV6.5SzEIJbznb6qNGhihsqVFgxJQNlqXFq', '0', '2', '', NULL, 'admin', '2022-04-20 10:42:47', '', NULL, NULL, '1');
INSERT INTO `sys_user` VALUES (108, NULL, 'admin111', '111', '00', '', '', '0', '', '$2a$10$LRKmET2l1ZgStiRkh8e1Ce/kRn7jrXv6ESjsQUu0OA/m9H2F12WKG', '0', '0', '', NULL, 'admin', '2022-04-20 13:43:22', 'admin', '2022-04-20 14:06:59', NULL, '1');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(0) NOT NULL COMMENT '用户ID',
  `post_id` bigint(0) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(0) NOT NULL COMMENT '用户ID',
  `role_id` bigint(0) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_system
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_system`;
CREATE TABLE `sys_user_system`  (
  `rela_id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '关系ID',
  `user_id` bigint(0) NULL DEFAULT NULL COMMENT '用户ID',
  `system_id` bigint(0) NULL DEFAULT NULL COMMENT '系统ID',
  PRIMARY KEY (`rela_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 206 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户和系统关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_system
-- ----------------------------
INSERT INTO `sys_user_system` VALUES (1, 2, 1);
INSERT INTO `sys_user_system` VALUES (204, 108, 11);
INSERT INTO `sys_user_system` VALUES (205, 108, 10);

SET FOREIGN_KEY_CHECKS = 1;
