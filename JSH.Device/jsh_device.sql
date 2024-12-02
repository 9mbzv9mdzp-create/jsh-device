/*
Navicat MySQL Data Transfer

Source Server         : 127.0.0.1_3306
Source Server Version : 50613
Source Host           : 127.0.0.1:3306
Source Database       : jsh_device

Target Server Type    : MYSQL
Target Server Version : 50613
File Encoding         : 65001

Date: 2024-12-02 08:58:03
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `srName` varchar(255) DEFAULT NULL COMMENT '角色名称',
  `srJurisdiction` varchar(500) DEFAULT '' COMMENT '权限',
  `srBriefIntroduction` varchar(500) DEFAULT NULL COMMENT '角色简介',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES ('1', '管理员', '', '超级管理员');
INSERT INTO `sys_role` VALUES ('2', '开发者', '', '开发人员');
INSERT INTO `sys_role` VALUES ('3', '测试者', '', '测试人员');
INSERT INTO `sys_role` VALUES ('4', 'ME', '', 'ME');
INSERT INTO `sys_role` VALUES ('5', 'PRD', '', 'PRD');
INSERT INTO `sys_role` VALUES ('6', '其他', '', '外星人');

-- ----------------------------
-- Table structure for sys_uploadoutput_status
-- ----------------------------
DROP TABLE IF EXISTS `sys_uploadoutput_status`;
CREATE TABLE `sys_uploadoutput_status` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  `UploadTime` datetime DEFAULT NULL,
  `UploadStatus` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_uploadoutput_status
-- ----------------------------

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `ID` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `suCardNum` varchar(50) DEFAULT NULL COMMENT '卡号',
  `suSRID` int(11) DEFAULT NULL COMMENT '所属角色',
  `suAccountNum` varchar(255) DEFAULT NULL COMMENT '账号',
  `suName` varchar(255) DEFAULT NULL COMMENT '名称',
  `suPwd` varchar(255) DEFAULT NULL COMMENT '密码',
  `suBriefIntroduction` varchar(500) NOT NULL DEFAULT '' COMMENT '用户简介',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES ('1', '00001', '1', 'admin', '管理员', 'd4a28aad4d2391f69ecaf0386bb4e10d', '');
INSERT INTO `sys_user` VALUES ('2', '00002', '2', 'pengjiahong', '彭嘉红', '1fee4701ec02c43f83c7acd13170414f', '');
INSERT INTO `sys_user` VALUES ('3', '00003', '3', '233', '季伯常', '271ba7a76ff2bd4552da5062d2e587d6', 'fuck your mother erevy day');

-- ----------------------------
-- Table structure for wcs_device_config_detail
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_config_detail`;
CREATE TABLE `wcs_device_config_detail` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ConfigType` tinyint(4) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `ConfigData` varchar(2048) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_device_config_detail
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_device_production_log
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_production_log`;
CREATE TABLE `wcs_device_production_log` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `DeviceID` varchar(255) DEFAULT NULL,
  `OperationTime` datetime DEFAULT NULL,
  `OperationType` varchar(255) DEFAULT NULL,
  `CycleCount` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_device_production_log
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_dic_alarm
-- ----------------------------
DROP TABLE IF EXISTS `wcs_dic_alarm`;
CREATE TABLE `wcs_dic_alarm` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `AlarmName` varchar(255) DEFAULT NULL,
  `SinganlDB` varchar(255) DEFAULT NULL,
  `DBLocation` varchar(255) DEFAULT NULL,
  `StartFlag` int(11) DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int(11) DEFAULT NULL,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_dic_alarm
-- ----------------------------
INSERT INTO `wcs_dic_alarm` VALUES ('1', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('2', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('3', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('4', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('5', null, null, null, null, null, null, null);

-- ----------------------------
-- Table structure for wcs_key_value_config
-- ----------------------------
DROP TABLE IF EXISTS `wcs_key_value_config`;
CREATE TABLE `wcs_key_value_config` (
  `ID` int(11) DEFAULT NULL,
  `DeviceId` varchar(255) DEFAULT NULL,
  `ConfigKey` varchar(255) DEFAULT NULL,
  `ConfigValue` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_key_value_config
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_master
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master`;
CREATE TABLE `wcs_ocv_master` (
  `ID` int(11) NOT NULL,
  `ChannelNo` int(11) DEFAULT NULL,
  `StandardValue` float DEFAULT NULL,
  `TestValue` float DEFAULT NULL,
  `ErrorSet` float DEFAULT NULL,
  `AcutalError` float DEFAULT NULL,
  `TestReuslt` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `OffSet` float DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_ocv_master
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master_h`;
CREATE TABLE `wcs_ocv_master_h` (
  `ID` int(11) NOT NULL,
  `ChannelNo` int(11) DEFAULT NULL,
  `StandardValue` float DEFAULT NULL,
  `TestValue` float DEFAULT NULL,
  `ErrorSet` float DEFAULT NULL,
  `AcutalError` float DEFAULT NULL,
  `TestReuslt` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `OffSet` float DEFAULT NULL,
  `InsertTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_master_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_meter
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_meter`;
CREATE TABLE `wcs_ocv_meter` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `MeterType` varchar(255) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `SignalName` varchar(255) DEFAULT NULL,
  `SingalWriteCommand` varchar(255) DEFAULT NULL,
  `SingalReadCommand` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_ocv_meter
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test`;
CREATE TABLE `wcs_ocv_test` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) DEFAULT NULL,
  `BatteryCode` varchar(255) DEFAULT NULL,
  `ChannelNo` int(11) DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `PositivePoleV` float DEFAULT NULL,
  `NegativePoleV` float DEFAULT NULL,
  `ShellVoltage` float DEFAULT NULL,
  `Resistance` float DEFAULT NULL,
  `EnvTemperature` float DEFAULT NULL,
  `CellTemperature` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `Result` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test_h`;
CREATE TABLE `wcs_ocv_test_h` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) DEFAULT NULL,
  `BatteryCode` varchar(255) DEFAULT NULL,
  `ChannelNo` int(11) DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `PositivePoleV` float DEFAULT NULL,
  `NegativePoleV` float DEFAULT NULL,
  `ShellVoltage` float DEFAULT NULL,
  `Resistance` float DEFAULT NULL,
  `EnvTemperature` float DEFAULT NULL,
  `CellTemperature` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `Result` varchar(255) DEFAULT NULL,
  `InsertTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_screen_config
-- ----------------------------
DROP TABLE IF EXISTS `wcs_screen_config`;
CREATE TABLE `wcs_screen_config` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `SignalDB` varchar(255) DEFAULT NULL,
  `ControlName` varchar(255) DEFAULT NULL,
  `ControlToolTip` varchar(255) DEFAULT NULL,
  `ControlType` int(11) DEFAULT NULL,
  `DataType` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_screen_config
-- ----------------------------
INSERT INTO `wcs_screen_config` VALUES ('1', 'VW7200', 'PC工位1侧推气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('2', 'VW7202', 'PC工位2侧推气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('3', 'VW7204', 'PC竖向测试气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('4', 'VW7206', 'PC竖向测位气缸缩回', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('5', 'VW7208', 'PC旋转气缸工位1去测试位', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('6', 'VW7210', 'PC旋转气缸工位2去测试位', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('7', 'VW7212', 'PC左右测试气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('8', 'VW7214', 'PC左右升降气缸上升', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('9', 'VW7216', 'PC左右升降气缸下降', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('10', 'VW7218', 'PCB通道1开关', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('11', 'VW7220', 'PCB通道2开关', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('12', 'VW7300', 'PC手动屏蔽蜂鸣器', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('13', 'VW7302', 'PC安全门屏蔽', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('14', 'V8040.0', '急停', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('15', 'V8040.1', '复位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('16', 'V8040.2', '启动', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('17', 'V8040.3', '停止', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('18', 'V8040.4', '手自动', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('19', 'V8040.5', '换型切换', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('20', 'V8040.6', '放料位电池有无检测', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('21', 'V8040.7', '电柜左侧门禁', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('22', 'V8041.0', '电柜右侧门禁', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('23', 'V8041.1', '电柜风扇报警', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('24', 'V8041.2', '光栅信号1', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('25', 'V8041.3', '三联件气压表信号', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('26', 'V8041.4', '安全_急停', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('27', 'V8041.5', '工位1侧推缩回到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('28', 'V8041.6', '工位2侧推缩回到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('29', 'V8041.7', '竖向测试气缸升到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('30', 'V8042.0', '竖向测试气缸降到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('31', 'V8042.1', '旋转气缸 工位1在测试位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('32', 'V8042.2', '旋转气缸 工位2在测试位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('33', 'V8042.3', '左测试气缸伸到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('34', 'V8042.4', '左测试气缸缩到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('35', 'V8042.5', '右测试气缸伸到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('36', 'V8042.6', '右测试气缸缩到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('37', 'V8042.7', '左升降气缸升到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('38', 'V8043.0', '左升降气缸降到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('39', 'V8043.1', '右升降气缸升到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('40', 'V8043.2', '右升降气缸降到位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('41', 'V8140.0', '启动指示灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('42', 'V8140.1', '停止指示灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('43', 'V8140.2', '复位指示灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('44', 'V8140.3', '三色灯红灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('45', 'V8140.4', '三色灯黄灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('46', 'V8140.5', '三色灯绿灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('47', 'V8140.6', '蜂鸣器', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('48', 'V8140.7', '电柜灯', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('49', 'V8141.0', '开PCB板1', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('50', 'V8141.1', '开PCB板2', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('51', 'V8141.2', '工位1侧推气缸伸出', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('52', 'V8141.3', '工位2侧推气缸伸出', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('53', 'V8141.4', '竖向测试气缸伸出', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('54', 'V8141.5', '竖向测试气缸缩回', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('55', 'V8141.6', '旋转气缸 工位1去测试位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('56', 'V8141.7', '旋转气缸 工位2去测试位', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('57', 'V8142.0', '左右测试气缸伸出', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('58', 'V8142.1', '左右升降气缸上升', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('59', 'V8142.2', '左右升降气缸下降', '', '1', 'byte');
INSERT INTO `wcs_screen_config` VALUES ('60', 'V8142.3', '安全继电器复位', '', '1', 'byte');
