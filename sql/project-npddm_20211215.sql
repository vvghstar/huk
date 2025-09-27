/*
Navicat MySQL Data Transfer

Source Server         : 本地库-8.0
Source Server Version : 80027
Source Host           : 192.168.0.128:3306
Source Database       : project-npddm

Target Server Type    : MYSQL
Target Server Version : 80027
File Encoding         : 65001

Date: 2021-12-17 10:55:29
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `gen_table`
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='代码生成业务表';

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES ('1', 'npddm_annual_develop', '测试代码生成', null, null, 'NpddmAnnualDevelop', 'crud', 'com.project.npddm', 'npddm', 'develop', '测试代码生成', 'project', '0', '/', null, 'admin', '2021-12-17 10:31:46', '', null, null);

-- ----------------------------
-- Table structure for `gen_table_column`
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` varchar(64) DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) DEFAULT '' COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='代码生成业务表字段';

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES ('1', '1', 'id', null, 'bigint', 'Long', 'id', '1', '1', null, '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2021-12-17 10:31:46', '', null);
INSERT INTO `gen_table_column` VALUES ('2', '1', 'stat_year', '测试字段1', 'int', 'Long', 'statYear', '0', '0', null, '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2021-12-17 10:31:46', '', null);
INSERT INTO `gen_table_column` VALUES ('3', '1', 'swap_new_amt', '测试字段2', 'bigint', 'Long', 'swapNewAmt', '0', '0', null, '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2021-12-17 10:31:46', '', null);
INSERT INTO `gen_table_column` VALUES ('4', '1', 'option_new_amt', '测试字段3', 'bigint', 'Long', 'optionNewAmt', '0', '0', null, '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2021-12-17 10:31:46', '', null);
INSERT INTO `gen_table_column` VALUES ('5', '1', 'swap_continue_amt', '测试字段4', 'bigint', 'Long', 'swapContinueAmt', '0', '0', null, '1', '1', '1', '1', 'EQ', 'input', '', '5', 'admin', '2021-12-17 10:31:46', '', null);
INSERT INTO `gen_table_column` VALUES ('6', '1', 'option_continue_amt', '测试字段5', 'bigint', 'Long', 'optionContinueAmt', '0', '0', null, '1', '1', '1', '1', 'EQ', 'input', '', '6', 'admin', '2021-12-17 10:31:46', '', null);

-- ----------------------------
-- Table structure for `npddm_annual_develop`
-- ----------------------------
DROP TABLE IF EXISTS `npddm_annual_develop`;
CREATE TABLE `npddm_annual_develop` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `stat_year` int DEFAULT NULL COMMENT '测试字段1',
  `swap_new_amt` bigint DEFAULT NULL COMMENT '测试字段2',
  `option_new_amt` bigint DEFAULT NULL COMMENT '测试字段3',
  `swap_continue_amt` bigint DEFAULT NULL COMMENT '测试字段4',
  `option_continue_amt` bigint DEFAULT NULL COMMENT '测试字段5',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='测试代码生成';

-- ----------------------------
-- Records of npddm_annual_develop
-- ----------------------------
INSERT INTO `npddm_annual_develop` VALUES ('1', '2012', '10', '0', '10', '10');
INSERT INTO `npddm_annual_develop` VALUES ('2', '2013', '166', '1', '79', '79');
INSERT INTO `npddm_annual_develop` VALUES ('3', '2014', '3956', '1114', '1949', '1949');
INSERT INTO `npddm_annual_develop` VALUES ('4', '2015', '5455', '4013', '3190', '3190');
INSERT INTO `npddm_annual_develop` VALUES ('5', '2016', '1998', '3474', '4290', '4290');
INSERT INTO `npddm_annual_develop` VALUES ('6', '2017', '2478', '5011', '3666', '3666');
INSERT INTO `npddm_annual_develop` VALUES ('7', '2018', '2054', '6718', '3467', '3467');
INSERT INTO `npddm_annual_develop` VALUES ('8', '2019', '5582', '12823', '6227', '6227');
INSERT INTO `npddm_annual_develop` VALUES ('9', '2020', '21531', '26045', '12781', '12781');
INSERT INTO `npddm_annual_develop` VALUES ('16', '2021', '119100081', '8011174', '8000095', null);
