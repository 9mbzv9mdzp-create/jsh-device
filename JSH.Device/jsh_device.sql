/*
Navicat MySQL Data Transfer

Source Server         : 127.0.0.1_3306
Source Server Version : 50613
Source Host           : 127.0.0.1:3306
Source Database       : jsh_device

Target Server Type    : MYSQL
Target Server Version : 50613
File Encoding         : 65001

Date: 2024-12-06 14:15:11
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
INSERT INTO `sys_role` VALUES ('1', '管理员', '1', '超级管理员');
INSERT INTO `sys_role` VALUES ('2', '开发者', '2', '开发人员'); 
INSERT INTO `sys_role` VALUES ('3', 'ME', '3', 'ME');
INSERT INTO `sys_role` VALUES ('4', 'PRD', '3', 'PRD');
INSERT INTO `sys_role` VALUES ('5', '其他', '3', '外星人');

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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sys_uploadoutput_status
-- ----------------------------
INSERT INTO `sys_uploadoutput_status` VALUES ('1', '2024-12-02 20:00:00', '2024-12-03 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('2', '2024-12-02 20:00:00', '2024-12-03 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('3', '2024-12-03 08:00:00', '2024-12-03 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('4', '2024-12-03 20:00:00', '2024-12-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('5', '2024-12-04 20:00:00', '2024-12-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('6', '2024-12-04 20:00:00', '2024-12-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('7', '2024-12-05 20:00:00', '2024-12-06 08:00:00', null, '0');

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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES ('1', '00001', '1', 'admin', '管理员', 'd4a28aad4d2391f69ecaf0386bb4e10d', '');
INSERT INTO `sys_user` VALUES ('3', '00003', '3', '233', 'ME', '271ba7a76ff2bd4552da5062d2e587d6', ' ');
INSERT INTO `sys_user` VALUES ('4', '00004', '3', 'jiboda', 'PRD', '00f46b7334ec3ff974e480c939375f22', ' ');

-- ----------------------------
-- Table structure for wcs_alarm_dic
-- ----------------------------
DROP TABLE IF EXISTS `wcs_alarm_dic`;
CREATE TABLE `wcs_alarm_dic` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `AlarmInfo` varchar(255) DEFAULT NULL,
  `SignalDB` varchar(255) DEFAULT NULL,
  `DBLocation` int(11) DEFAULT NULL,
  `SignalStartDB` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_alarm_dic
-- ----------------------------
INSERT INTO `wcs_alarm_dic` VALUES ('1', '设备气压不足', 'V8018.0', '24', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('2', '工1侧推气缸伸出报警', 'V8018.1', '25', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('3', '工1侧推气缸缩回报警', 'V8018.2', '26', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('4', '工2侧推气缸伸出报警', 'V8018.3', '27', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('5', '工2侧推气缸缩回报警', 'V8018.4', '28', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('6', '竖向测试气缸伸出报警', 'V8018.5', '29', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('7', '竖向测试气缸缩回报警', 'V8018.6', '30', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('8', '旋转气缸工1去测试报警', 'V8018.7', '31', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('9', '旋转气缸工2去测试报警', 'V8019.0', '16', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('10', '左右测试气缸伸出报警', 'V8019.1', '17', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('11', '左右测试气缸缩回报警', 'V8019.2', '18', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('12', '左右升降气缸上升报警', 'V8019.3', '19', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('13', '左右升降气缸下降报警', 'V8019.4', '20', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('14', '风扇报警1', 'V8019.5', '21', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('16', '电柜左门禁报警', 'V8019.7', '23', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('17', '电柜右门禁报警', 'V8020.0', '8', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('18', '急停中', 'V8020.1', '9', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('19', '上机OCV测试超时', 'V8020.2', '10', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('20', '扫码结果不正确', 'V8020.3', '11', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('21', '测试NG', 'V8020.4', '12', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('22', '电池防反', 'V8020.5', '13', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('23', '预留', 'V8020.6', '14', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('24', '预留', 'V8020.7', '15', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('25', '预留', 'V8021.0', '0', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('26', '预留', 'V8021.1', '1', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('27', '预留', 'V8021.2', '2', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('28', '预留', 'V8021.3', '3', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('29', '预留', 'V8021.4', '4', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('30', '预留', 'V8021.5', '5', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('31', '预留', 'V8021.6', '6', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('32', '预留', 'V8021.7', '7', 'V8018');
INSERT INTO `wcs_alarm_dic` VALUES ('33', '初始化未完成', 'V8022.0', '24', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('34', '初始化自动状态', 'V8022.1', '25', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('35', '左右升降气缸未在上升', 'V8022.2', '26', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('36', '左右测试气缸未缩回', 'V8022.3', '27', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('37', '上机禁止移', 'V8022.4', '28', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('38', '测试结果错', 'V8022.5', '29', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('39', '上机反馈错误结果超时', 'V8022.6', '30', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('40', '上机允许移超时', 'V8022.7', '31', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('41', '上位机测试型号匹配错误', 'V8023.0', '16', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('42', '预留', 'V8023.1', '17', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('43', '预留', 'V8023.2', '18', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('44', '预留', 'V8023.3', '19', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('45', '预留', 'V8023.4', '20', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('46', '预留', 'V8023.5', '21', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('47', '预留', 'V8023.6', '22', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('48', '预留', 'V8023.7', '23', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('49', '预留', 'V8024.0', '8', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('50', '预留', 'V8024.1', '9', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('51', '预留', 'V8024.2', '10', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('52', '预留', 'V8024.3', '11', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('53', '预留', 'V8024.4', '12', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('54', '预留', 'V8024.5', '13', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('55', '预留', 'V8024.6', '14', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('56', '预留', 'V8024.7', '15', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('57', '预留', 'V8025.0', '0', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('58', '预留', 'V8025.1', '1', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('59', '预留', 'V8025.2', '2', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('60', '预留', 'V8025.3', '3', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('61', '预留', 'V8025.4', '4', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('62', '预留', 'V8025.5', '5', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('63', '预留', 'V8025.6', '6', 'V8022');
INSERT INTO `wcs_alarm_dic` VALUES ('64', '预留', 'V8025.7', '7', 'V8022');

-- ----------------------------
-- Table structure for wcs_alarm_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_alarm_h`;
CREATE TABLE `wcs_alarm_h` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `AlarmID` int(11) DEFAULT NULL,
  `AlarmInfo` varchar(255) DEFAULT NULL,
  `SignalDB` varchar(255) DEFAULT NULL,
  `DBLocation` int(11) DEFAULT NULL,
  `StartFlag` int(11) DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int(11) DEFAULT NULL,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_alarm_h
-- ----------------------------
INSERT INTO `wcs_alarm_h` VALUES ('6', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 10:22:45', '2024-11-30 10:23:17');
INSERT INTO `wcs_alarm_h` VALUES ('7', '18', '急停中', 'V8020.1', '9', '1', '1', '2024-11-30 10:22:45', '2024-11-30 10:24:22');
INSERT INTO `wcs_alarm_h` VALUES ('8', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 10:36:44', '2024-11-30 10:54:08');
INSERT INTO `wcs_alarm_h` VALUES ('9', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '1', '2024-11-30 10:54:11', '2024-11-30 11:32:00');
INSERT INTO `wcs_alarm_h` VALUES ('10', '9', '旋转气缸工2去测试报警', 'V8019.0', '16', '1', '1', '2024-11-30 10:54:11', '2024-11-30 11:32:00');
INSERT INTO `wcs_alarm_h` VALUES ('11', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '1', '2024-11-30 11:32:18', '2024-11-30 11:33:00');
INSERT INTO `wcs_alarm_h` VALUES ('12', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 11:43:54', '2024-11-30 11:45:35');
INSERT INTO `wcs_alarm_h` VALUES ('13', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 11:45:37', '2024-11-30 11:47:07');
INSERT INTO `wcs_alarm_h` VALUES ('14', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-11-30 11:55:51', '2024-11-30 11:56:26');
INSERT INTO `wcs_alarm_h` VALUES ('15', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-11-30 11:56:46', '2024-11-30 11:56:50');
INSERT INTO `wcs_alarm_h` VALUES ('16', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-11-30 11:58:02', '2024-11-30 11:59:35');
INSERT INTO `wcs_alarm_h` VALUES ('17', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 13:46:54', '2024-11-30 13:47:13');
INSERT INTO `wcs_alarm_h` VALUES ('18', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-11-30 14:20:21', '2024-11-30 14:21:23');
INSERT INTO `wcs_alarm_h` VALUES ('19', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-11-30 14:21:25', '2024-11-30 14:24:46');
INSERT INTO `wcs_alarm_h` VALUES ('20', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 14:24:49', '2024-11-30 14:25:07');
INSERT INTO `wcs_alarm_h` VALUES ('21', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 14:28:30', '2024-11-30 14:29:26');
INSERT INTO `wcs_alarm_h` VALUES ('22', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 14:29:28', '2024-11-30 14:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('23', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 14:52:26', '2024-11-30 14:52:28');
INSERT INTO `wcs_alarm_h` VALUES ('24', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 14:53:39', '2024-11-30 14:53:41');
INSERT INTO `wcs_alarm_h` VALUES ('25', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:10:43', '2024-11-30 15:10:53');
INSERT INTO `wcs_alarm_h` VALUES ('26', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:11:21', '2024-11-30 15:11:52');
INSERT INTO `wcs_alarm_h` VALUES ('27', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:12:45', '2024-11-30 15:15:17');
INSERT INTO `wcs_alarm_h` VALUES ('28', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:15:35', '2024-11-30 15:18:32');
INSERT INTO `wcs_alarm_h` VALUES ('29', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:18:59', '2024-11-30 15:20:15');
INSERT INTO `wcs_alarm_h` VALUES ('30', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 15:23:35', '2024-11-30 15:24:18');
INSERT INTO `wcs_alarm_h` VALUES ('31', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:28:13', '2024-11-30 15:31:13');
INSERT INTO `wcs_alarm_h` VALUES ('32', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-11-30 15:32:36', '2024-11-30 15:35:29');
INSERT INTO `wcs_alarm_h` VALUES ('33', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:35:54', '2024-11-30 15:42:36');
INSERT INTO `wcs_alarm_h` VALUES ('34', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:43:00', '2024-11-30 15:43:42');
INSERT INTO `wcs_alarm_h` VALUES ('35', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:45:42', '2024-11-30 15:52:08');
INSERT INTO `wcs_alarm_h` VALUES ('36', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:58:41', '2024-11-30 15:58:42');
INSERT INTO `wcs_alarm_h` VALUES ('37', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:59:10', '2024-11-30 16:02:13');
INSERT INTO `wcs_alarm_h` VALUES ('38', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-11-30 16:05:11', '2024-11-30 16:06:08');
INSERT INTO `wcs_alarm_h` VALUES ('39', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 16:06:09', '2024-11-30 16:06:15');
INSERT INTO `wcs_alarm_h` VALUES ('40', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-11-30 16:07:58', '2024-11-30 16:11:41');
INSERT INTO `wcs_alarm_h` VALUES ('41', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:13:58', '2024-11-30 16:14:00');
INSERT INTO `wcs_alarm_h` VALUES ('42', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:17:04', '2024-11-30 16:17:06');
INSERT INTO `wcs_alarm_h` VALUES ('43', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:17:13', '2024-11-30 16:17:14');
INSERT INTO `wcs_alarm_h` VALUES ('44', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:17:15', '2024-11-30 16:17:16');
INSERT INTO `wcs_alarm_h` VALUES ('45', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:39:02', '2024-11-30 16:39:34');
INSERT INTO `wcs_alarm_h` VALUES ('46', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-11-30 16:47:08', '2024-11-30 16:48:23');
INSERT INTO `wcs_alarm_h` VALUES ('47', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:48:27', '2024-11-30 16:50:43');
INSERT INTO `wcs_alarm_h` VALUES ('48', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:50:45', '2024-11-30 16:52:56');
INSERT INTO `wcs_alarm_h` VALUES ('49', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:52:58', '2024-11-30 16:53:50');
INSERT INTO `wcs_alarm_h` VALUES ('50', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 17:00:32', '2024-11-30 17:00:33');
INSERT INTO `wcs_alarm_h` VALUES ('51', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 17:06:38', '2024-11-30 17:06:40');
INSERT INTO `wcs_alarm_h` VALUES ('52', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-11-30 17:07:22', '2024-11-30 17:07:26');
INSERT INTO `wcs_alarm_h` VALUES ('53', '1', '设备气压不足', 'V8018.0', '24', '1', '3', '2024-12-02 08:48:44', '2024-12-02 08:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('54', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 08:48:44', '2024-12-02 08:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('55', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 08:48:45', '2024-12-02 08:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('56', '1', '设备气压不足', 'V8018.0', '24', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('57', '10', '左右测试气缸伸出报警', 'V8019.1', '17', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('58', '11', '左右测试气缸缩回报警', 'V8019.2', '18', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('59', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('60', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('61', '37', '上机禁止移', 'V8022.4', '28', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('62', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('63', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('64', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('65', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('66', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('67', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('68', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('69', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('70', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('71', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('72', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('73', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('74', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('75', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('76', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('77', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('78', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('79', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('80', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('81', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('82', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('83', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('84', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('85', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('86', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('87', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('88', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('89', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('90', '18', '急停中', 'V8020.1', '9', '1', '1', '2024-12-05 09:47:03', '2024-12-05 09:54:40');
INSERT INTO `wcs_alarm_h` VALUES ('91', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '1', '2024-12-05 10:02:18', '2024-12-05 10:03:12');
INSERT INTO `wcs_alarm_h` VALUES ('92', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:16:54', '2024-12-05 10:16:55');
INSERT INTO `wcs_alarm_h` VALUES ('93', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:16:59', '2024-12-05 10:17:00');
INSERT INTO `wcs_alarm_h` VALUES ('94', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:17:01', '2024-12-05 10:17:02');
INSERT INTO `wcs_alarm_h` VALUES ('95', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:17:06', '2024-12-05 10:17:09');
INSERT INTO `wcs_alarm_h` VALUES ('96', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 10:23:47', '2024-12-05 10:24:05');
INSERT INTO `wcs_alarm_h` VALUES ('97', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:24:06', '2024-12-05 10:24:09');
INSERT INTO `wcs_alarm_h` VALUES ('98', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:24:10', '2024-12-05 10:24:11');
INSERT INTO `wcs_alarm_h` VALUES ('99', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 10:41:06', '2024-12-05 10:41:14');
INSERT INTO `wcs_alarm_h` VALUES ('100', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:41:14', '2024-12-05 10:41:15');
INSERT INTO `wcs_alarm_h` VALUES ('101', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:41:16', '2024-12-05 10:41:17');
INSERT INTO `wcs_alarm_h` VALUES ('102', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:44:49', '2024-12-05 10:44:53');
INSERT INTO `wcs_alarm_h` VALUES ('103', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:45:01', '2024-12-05 10:45:02');
INSERT INTO `wcs_alarm_h` VALUES ('104', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:47:52', '2024-12-05 10:47:56');
INSERT INTO `wcs_alarm_h` VALUES ('105', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:47:59', '2024-12-05 10:48:01');
INSERT INTO `wcs_alarm_h` VALUES ('106', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:48:31', '2024-12-05 10:48:34');
INSERT INTO `wcs_alarm_h` VALUES ('107', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 10:51:40', '2024-12-05 10:51:44');
INSERT INTO `wcs_alarm_h` VALUES ('108', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:51:44', '2024-12-05 10:51:45');
INSERT INTO `wcs_alarm_h` VALUES ('109', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 10:52:38', '2024-12-05 10:55:31');
INSERT INTO `wcs_alarm_h` VALUES ('110', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:08:06', '2024-12-05 11:08:15');
INSERT INTO `wcs_alarm_h` VALUES ('111', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:15', '2024-12-05 11:08:17');
INSERT INTO `wcs_alarm_h` VALUES ('112', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:18', '2024-12-05 11:08:19');
INSERT INTO `wcs_alarm_h` VALUES ('113', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:22', '2024-12-05 11:08:25');
INSERT INTO `wcs_alarm_h` VALUES ('114', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:31', '2024-12-05 11:08:32');
INSERT INTO `wcs_alarm_h` VALUES ('115', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:35', '2024-12-05 11:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('116', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:42', '2024-12-05 11:08:43');
INSERT INTO `wcs_alarm_h` VALUES ('117', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:44', '2024-12-05 11:08:45');
INSERT INTO `wcs_alarm_h` VALUES ('118', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:13:18', '2024-12-05 11:13:22');
INSERT INTO `wcs_alarm_h` VALUES ('119', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:15:45', '2024-12-05 11:15:55');
INSERT INTO `wcs_alarm_h` VALUES ('120', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:24:00', '2024-12-05 11:24:08');
INSERT INTO `wcs_alarm_h` VALUES ('121', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '1', '2024-12-05 11:24:14', '2024-12-05 11:24:42');
INSERT INTO `wcs_alarm_h` VALUES ('122', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:25:38', '2024-12-05 11:26:01');
INSERT INTO `wcs_alarm_h` VALUES ('123', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:28:31', '2024-12-05 11:29:37');
INSERT INTO `wcs_alarm_h` VALUES ('124', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:29:44', '2024-12-05 11:29:46');
INSERT INTO `wcs_alarm_h` VALUES ('125', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:30:55', '2024-12-05 11:31:04');
INSERT INTO `wcs_alarm_h` VALUES ('126', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:37:51', '2024-12-05 11:40:39');
INSERT INTO `wcs_alarm_h` VALUES ('127', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:40:46', '2024-12-05 11:41:20');
INSERT INTO `wcs_alarm_h` VALUES ('128', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:49:12', '2024-12-05 11:49:40');
INSERT INTO `wcs_alarm_h` VALUES ('129', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:54:31', '2024-12-05 11:56:29');
INSERT INTO `wcs_alarm_h` VALUES ('130', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:57:58', '2024-12-05 13:36:13');
INSERT INTO `wcs_alarm_h` VALUES ('131', '1', '设备气压不足', 'V8018.0', '24', '1', '1', '2024-12-05 13:36:19', '2024-12-05 13:38:17');
INSERT INTO `wcs_alarm_h` VALUES ('132', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-05 13:36:19', '2024-12-05 13:40:49');
INSERT INTO `wcs_alarm_h` VALUES ('133', '18', '急停中', 'V8020.1', '9', '1', '1', '2024-12-05 13:36:19', '2024-12-05 13:36:31');
INSERT INTO `wcs_alarm_h` VALUES ('134', '3', '工1侧推气缸缩回报警', 'V8018.2', '26', '1', '1', '2024-12-05 13:37:01', '2024-12-05 13:38:17');
INSERT INTO `wcs_alarm_h` VALUES ('135', '4', '工2侧推气缸伸出报警', 'V8018.3', '27', '1', '1', '2024-12-05 13:37:01', '2024-12-05 13:38:17');
INSERT INTO `wcs_alarm_h` VALUES ('136', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-12-05 13:41:30', '2024-12-05 13:42:48');
INSERT INTO `wcs_alarm_h` VALUES ('137', '3', '工1侧推气缸缩回报警', 'V8018.2', '26', '1', '3', '2024-12-05 13:43:02', '2024-12-05 13:49:23');
INSERT INTO `wcs_alarm_h` VALUES ('138', '4', '工2侧推气缸伸出报警', 'V8018.3', '27', '1', '3', '2024-12-05 13:43:02', '2024-12-05 13:49:23');
INSERT INTO `wcs_alarm_h` VALUES ('139', '2', '工1侧推气缸伸出报警', 'V8018.1', '25', '1', '3', '2024-12-05 13:49:58', '2024-12-05 13:50:10');
INSERT INTO `wcs_alarm_h` VALUES ('140', '5', '工2侧推气缸缩回报警', 'V8018.4', '28', '1', '3', '2024-12-05 13:49:58', '2024-12-05 13:50:10');
INSERT INTO `wcs_alarm_h` VALUES ('141', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 13:53:18', '2024-12-05 13:56:35');
INSERT INTO `wcs_alarm_h` VALUES ('142', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 13:56:44', '2024-12-05 13:56:48');
INSERT INTO `wcs_alarm_h` VALUES ('143', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-12-05 13:56:51', '2024-12-05 14:00:08');
INSERT INTO `wcs_alarm_h` VALUES ('144', '3', '工1侧推气缸缩回报警', 'V8018.2', '26', '1', '1', '2024-12-05 14:00:27', '2024-12-05 14:01:03');
INSERT INTO `wcs_alarm_h` VALUES ('145', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:18', '2024-12-05 15:12:22');
INSERT INTO `wcs_alarm_h` VALUES ('146', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:24', '2024-12-05 15:12:24');
INSERT INTO `wcs_alarm_h` VALUES ('147', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:26', '2024-12-05 15:12:27');
INSERT INTO `wcs_alarm_h` VALUES ('148', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:29', '2024-12-05 15:12:30');
INSERT INTO `wcs_alarm_h` VALUES ('149', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:31', '2024-12-05 15:12:31');
INSERT INTO `wcs_alarm_h` VALUES ('150', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:33', '2024-12-05 15:12:39');
INSERT INTO `wcs_alarm_h` VALUES ('151', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:46', '2024-12-05 15:12:52');
INSERT INTO `wcs_alarm_h` VALUES ('152', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:13:00', '2024-12-05 15:16:05');
INSERT INTO `wcs_alarm_h` VALUES ('153', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:07', '2024-12-05 15:16:14');
INSERT INTO `wcs_alarm_h` VALUES ('154', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:19', '2024-12-05 15:16:24');
INSERT INTO `wcs_alarm_h` VALUES ('155', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:25', '2024-12-05 15:16:29');
INSERT INTO `wcs_alarm_h` VALUES ('156', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:31', '2024-12-05 15:16:36');
INSERT INTO `wcs_alarm_h` VALUES ('157', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:46', '2024-12-05 15:16:48');
INSERT INTO `wcs_alarm_h` VALUES ('158', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:48', '2024-12-05 15:16:52');
INSERT INTO `wcs_alarm_h` VALUES ('159', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:54', '2024-12-05 15:16:55');
INSERT INTO `wcs_alarm_h` VALUES ('160', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:56', '2024-12-05 15:16:57');
INSERT INTO `wcs_alarm_h` VALUES ('161', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:58', '2024-12-05 15:16:59');
INSERT INTO `wcs_alarm_h` VALUES ('162', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:17:07', '2024-12-05 15:22:59');
INSERT INTO `wcs_alarm_h` VALUES ('163', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-12-05 15:26:50', '2024-12-05 15:28:00');
INSERT INTO `wcs_alarm_h` VALUES ('164', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:36:54', '2024-12-05 15:37:06');
INSERT INTO `wcs_alarm_h` VALUES ('165', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:18', '2024-12-05 15:37:20');
INSERT INTO `wcs_alarm_h` VALUES ('166', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:41', '2024-12-05 15:37:42');
INSERT INTO `wcs_alarm_h` VALUES ('167', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:43', '2024-12-05 15:37:44');
INSERT INTO `wcs_alarm_h` VALUES ('168', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:51', '2024-12-05 15:37:53');
INSERT INTO `wcs_alarm_h` VALUES ('169', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:54', '2024-12-05 15:37:57');
INSERT INTO `wcs_alarm_h` VALUES ('170', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:59', '2024-12-05 15:38:00');
INSERT INTO `wcs_alarm_h` VALUES ('171', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:38:05', '2024-12-05 15:38:57');
INSERT INTO `wcs_alarm_h` VALUES ('172', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:40:12', '2024-12-05 15:40:15');
INSERT INTO `wcs_alarm_h` VALUES ('173', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:40:25', '2024-12-05 15:40:43');
INSERT INTO `wcs_alarm_h` VALUES ('174', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:40:46', '2024-12-05 15:43:57');
INSERT INTO `wcs_alarm_h` VALUES ('175', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:44:01', '2024-12-05 15:44:14');
INSERT INTO `wcs_alarm_h` VALUES ('176', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:44:16', '2024-12-05 15:44:23');
INSERT INTO `wcs_alarm_h` VALUES ('177', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:44:25', '2024-12-05 15:45:06');
INSERT INTO `wcs_alarm_h` VALUES ('178', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:45:08', '2024-12-05 15:45:31');
INSERT INTO `wcs_alarm_h` VALUES ('179', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:50:37', '2024-12-05 15:50:45');
INSERT INTO `wcs_alarm_h` VALUES ('180', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:50:47', '2024-12-05 15:50:51');
INSERT INTO `wcs_alarm_h` VALUES ('181', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:51:32', '2024-12-05 15:51:33');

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
  `DeviceID` int(255) DEFAULT NULL,
  `OperationTime` datetime DEFAULT NULL,
  `OperationType` varchar(255) DEFAULT NULL,
  `Count` int(11) DEFAULT NULL,
  `Result` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_device_production_log
-- ----------------------------
INSERT INTO `wcs_device_production_log` VALUES ('1', '1', '2024-12-05 13:42:57', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('2', '1', '2024-12-05 13:43:01', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('3', '1', '2024-12-05 13:49:54', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('4', '1', '2024-12-05 13:49:57', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('5', '1', '2024-12-05 13:56:49', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('6', '1', '2024-12-05 14:01:20', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('7', '1', '2024-12-05 14:01:24', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('8', '1', '2024-12-05 14:01:27', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('9', '1', '2024-12-05 14:01:30', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('10', '1', '2024-12-05 14:01:34', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('11', '1', '2024-12-05 14:01:37', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('12', '1', '2024-12-05 14:01:41', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('13', '1', '2024-12-05 14:01:44', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('14', '1', '2024-12-05 14:01:47', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('15', '1', '2024-12-05 14:01:51', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('16', '1', '2024-12-05 14:06:18', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('17', '1', '2024-12-05 14:06:21', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('18', '1', '2024-12-05 14:06:25', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('19', '1', '2024-12-05 14:06:28', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('20', '1', '2024-12-05 14:06:32', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('21', '1', '2024-12-05 14:06:39', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('22', '1', '2024-12-05 14:06:42', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('23', '1', '2024-12-05 14:06:45', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('24', '1', '2024-12-05 14:06:49', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('25', '1', '2024-12-05 14:06:52', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('26', '1', '2024-12-05 15:26:41', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('27', '1', '2024-12-05 15:26:45', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('28', '1', '2024-12-05 15:26:48', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('29', '1', '2024-12-05 15:29:35', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('30', '1', '2024-12-05 15:29:38', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('31', '1', '2024-12-05 15:29:42', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('32', '1', '2024-12-05 15:29:46', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('33', '1', '2024-12-05 15:29:49', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('34', '1', '2024-12-05 15:29:53', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('35', '1', '2024-12-05 15:29:56', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('36', '1', '2024-12-05 15:30:00', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('37', '1', '2024-12-05 15:30:04', 'TestOCV', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('38', '1', '2024-12-05 15:30:07', 'TestOCV', '1', '0');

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
  `MasterType` int(11) DEFAULT NULL,
  `ChannelNo` int(11) DEFAULT NULL,
  `StandardValue` float DEFAULT NULL,
  `TestValue` float DEFAULT NULL,
  `ErrorSet` float DEFAULT NULL,
  `AcutalError` float DEFAULT NULL,
  `TestReuslt` int(11) DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `OffSet` float DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_ocv_master
-- ----------------------------
INSERT INTO `wcs_ocv_master` VALUES ('1', '1', '0', '0.49857', '0.4997', '0.004', '0.0009', '1', '2024-12-05 14:14:58', '-0.0009');
INSERT INTO `wcs_ocv_master` VALUES ('2', '2', null, '0.49911', null, '0.06', null, null, null, null);

-- ----------------------------
-- Table structure for wcs_ocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master_h`;
CREATE TABLE `wcs_ocv_master_h` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `MasterType` int(11) DEFAULT NULL,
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_master_h
-- ----------------------------
INSERT INTO `wcs_ocv_master_h` VALUES ('1', '0', '0', '0.49857', '0.5', '0.004', '0.0011', '1', null, '-0.0011', '2024-12-05 11:30:47');
INSERT INTO `wcs_ocv_master_h` VALUES ('2', '0', '0', '0.49857', '0.499', '0.004', '0.0001', '1', '2024-12-05 14:11:42', '-0.0001', '2024-12-05 14:11:42');
INSERT INTO `wcs_ocv_master_h` VALUES ('3', '0', '0', '0.49857', '0.4995', '0.004', '0.0007', '1', '2024-12-05 14:14:27', '-0.0007', '2024-12-05 14:14:27');
INSERT INTO `wcs_ocv_master_h` VALUES ('4', '0', '0', '0.49857', '0.4981', '0.004', '0.001', '1', '2024-12-05 14:14:30', '-0.001', '2024-12-05 14:14:30');
INSERT INTO `wcs_ocv_master_h` VALUES ('5', '0', '0', '0.49857', '0.4997', '0.004', '0.0007', '1', '2024-12-05 14:14:34', '-0.0007', '2024-12-05 14:14:34');
INSERT INTO `wcs_ocv_master_h` VALUES ('6', '0', '0', '0.49857', '0.4995', '0.004', '0.0007', '1', '2024-12-05 14:14:37', '-0.0007', '2024-12-05 14:14:37');
INSERT INTO `wcs_ocv_master_h` VALUES ('7', '0', '0', '0.49857', '0.4991', '0.004', '0.0004', '1', '2024-12-05 14:14:40', '-0.0004', '2024-12-05 14:14:41');
INSERT INTO `wcs_ocv_master_h` VALUES ('8', '0', '0', '0.49857', '0.4988', '0.004', '0.001', '1', '2024-12-05 14:14:44', '-0.001', '2024-12-05 14:14:44');
INSERT INTO `wcs_ocv_master_h` VALUES ('9', '0', '0', '0.49857', '0.4989', '0.004', '0.0007', '1', '2024-12-05 14:14:47', '-0.0007', '2024-12-05 14:14:47');
INSERT INTO `wcs_ocv_master_h` VALUES ('10', '0', '0', '0.49857', '0.4986', '0.004', '0.002', '1', '2024-12-05 14:14:51', '-0.002', '2024-12-05 14:14:51');
INSERT INTO `wcs_ocv_master_h` VALUES ('11', '0', '0', '0.49857', '0.4994', '0.004', '0.0012', '1', '2024-12-05 14:14:54', '-0.0012', '2024-12-05 14:14:54');
INSERT INTO `wcs_ocv_master_h` VALUES ('12', '0', '0', '0.49857', '0.4997', '0.004', '0.0009', '1', '2024-12-05 14:14:58', '-0.0009', '2024-12-05 14:14:58');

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
  `BatteryType` int(11) DEFAULT NULL,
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test
-- ----------------------------
INSERT INTO `wcs_ocv_test` VALUES ('1', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.82', '-3290.6', '0', '0.1877', '0', '15', '2024-12-05 15:30:07', '2,5,');

-- ----------------------------
-- Table structure for wcs_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test_h`;
CREATE TABLE `wcs_ocv_test_h` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `BatteryType` int(11) DEFAULT NULL,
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
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test_h
-- ----------------------------
INSERT INTO `wcs_ocv_test_h` VALUES ('1', '1', '1', '123123', '1', '3.14', '0.01', '0.01', '0.03', '1.5', '30', '30', '2024-12-05 11:27:01', '1', '2024-12-02 11:27:05');
INSERT INTO `wcs_ocv_test_h` VALUES ('2', '1', '1', '123123', '1', '3.14', '0.01', '0.01', '0.03', '1.5', '30', '30', '2024-12-01 11:27:01', '1', '2024-12-02 11:27:05');
INSERT INTO `wcs_ocv_test_h` VALUES ('3', '2', '2', '22222', '2', '2', '2', '2', '2', '2', '2', '2', '2023-10-10 00:00:00', '2', '2023-10-11 00:00:00');
INSERT INTO `wcs_ocv_test_h` VALUES ('4', '0', null, 'Test20241205134100000000', '0', '0', '0.85', '0.53', '0', '0.4966', '0', '0', '2024-12-05 13:42:57', '2,5,', '2024-12-05 13:42:57');
INSERT INTO `wcs_ocv_test_h` VALUES ('5', '0', null, 'Test20241205134100000000', '0', '0', '0.74', '0.56', '0', '0.4963', '0', '0', '2024-12-05 13:43:01', '2,5,', '2024-12-05 13:43:01');
INSERT INTO `wcs_ocv_test_h` VALUES ('6', '0', null, 'Test20241205134100000000', '0', '0', '0.62', '0.17', '0', '1000000000000', '0', '0', '2024-12-05 13:49:54', '2,5,6,', '2024-12-05 13:49:54');
INSERT INTO `wcs_ocv_test_h` VALUES ('7', '0', null, 'Test20241205134100000000', '0', '0', '-0.76', '0.01', '0', '1000000000000', '0', '0', '2024-12-05 13:49:57', '2,4,5,6,', '2024-12-05 13:49:57');
INSERT INTO `wcs_ocv_test_h` VALUES ('8', '0', null, 'Test20241205134100000000', '0', '-0.01', '1.48', '0.72', '0', '1000000000000', '0', '0', '2024-12-05 13:56:49', '2,5,6,', '2024-12-05 13:56:49');
INSERT INTO `wcs_ocv_test_h` VALUES ('9', '0', null, 'Test20241205134100000000', '0', '0', '-1.44', '-1.72', '0', '0.4974', '0', '0', '2024-12-05 14:01:20', '2,4,5,', '2024-12-05 14:01:20');
INSERT INTO `wcs_ocv_test_h` VALUES ('10', '0', null, 'Test20241205134100000000', '0', '0', '0.1', '-0.45', '0', '0.4979', '0', '0', '2024-12-05 14:01:23', '2,5,', '2024-12-05 14:01:23');
INSERT INTO `wcs_ocv_test_h` VALUES ('11', '0', null, 'Test20241205134100000000', '0', '0', '1.95', '1.07', '0', '0.4982', '0', '0', '2024-12-05 14:01:27', '2,5,', '2024-12-05 14:01:27');
INSERT INTO `wcs_ocv_test_h` VALUES ('12', '0', null, 'Test20241205134100000000', '0', '0', '0.94', '0.34', '0', '0.498', '0', '0', '2024-12-05 14:01:30', '2,5,', '2024-12-05 14:01:30');
INSERT INTO `wcs_ocv_test_h` VALUES ('13', '0', null, 'Test20241205134100000000', '0', '0', '0.78', '0.53', '0', '0.4976', '0', '0', '2024-12-05 14:01:34', '2,5,', '2024-12-05 14:01:34');
INSERT INTO `wcs_ocv_test_h` VALUES ('14', '0', null, 'Test20241205134100000000', '0', '0', '0.01', '0.26', '0', '0.4973', '0', '0', '2024-12-05 14:01:37', '2,5,', '2024-12-05 14:01:37');
INSERT INTO `wcs_ocv_test_h` VALUES ('15', '0', null, 'Test20241205134100000000', '0', '0', '0.13', '1.47', '0', '0.4979', '0', '0', '2024-12-05 14:01:40', '2,5,', '2024-12-05 14:01:40');
INSERT INTO `wcs_ocv_test_h` VALUES ('16', '0', null, 'Test20241205134100000000', '0', '0', '-0.11', '-0.02', '0', '0.4977', '0', '0', '2024-12-05 14:01:44', '2,4,5,', '2024-12-05 14:01:44');
INSERT INTO `wcs_ocv_test_h` VALUES ('17', '0', null, 'Test20241205134100000000', '0', '0', '1', '1.24', '0', '0.4973', '0', '0', '2024-12-05 14:01:47', '2,5,', '2024-12-05 14:01:47');
INSERT INTO `wcs_ocv_test_h` VALUES ('18', '0', null, 'Test20241205134100000000', '0', '0', '0.64', '0.22', '0', '0.498', '0', '0', '2024-12-05 14:01:51', '2,5,', '2024-12-05 14:01:51');
INSERT INTO `wcs_ocv_test_h` VALUES ('19', '0', null, 'Test20241205134100000001', '0', '0', '0.55', '0.18', '0', '1000000000000', '0', '0', '2024-12-05 14:06:18', '2,5,6,', '2024-12-05 14:06:18');
INSERT INTO `wcs_ocv_test_h` VALUES ('20', '0', null, 'Test20241205134100000001', '0', '0', '1.6', '0.94', '0', '1000000000000', '0', '0', '2024-12-05 14:06:21', '2,5,6,', '2024-12-05 14:06:21');
INSERT INTO `wcs_ocv_test_h` VALUES ('21', '0', null, 'Test20241205134100000001', '0', '0', '1.03', '0.99', '0', '1000000000000', '0', '0', '2024-12-05 14:06:25', '2,5,6,', '2024-12-05 14:06:25');
INSERT INTO `wcs_ocv_test_h` VALUES ('22', '0', null, 'Test20241205134100000001', '0', '0', '1.71', '1.32', '0', '1000000000000', '0', '0', '2024-12-05 14:06:28', '2,5,6,', '2024-12-05 14:06:28');
INSERT INTO `wcs_ocv_test_h` VALUES ('23', '0', null, 'Test20241205134100000001', '0', '0', '1.21', '0.74', '0', '1000000000000', '0', '0', '2024-12-05 14:06:32', '2,5,6,', '2024-12-05 14:06:32');
INSERT INTO `wcs_ocv_test_h` VALUES ('24', '0', null, 'Test20241205134100000001', '0', '0', '1.1', '1.22', '0', '1000000000000', '0', '0', '2024-12-05 14:06:38', '2,5,6,', '2024-12-05 14:06:38');
INSERT INTO `wcs_ocv_test_h` VALUES ('25', '0', null, 'Test20241205134100000001', '0', '0', '-0.57', '1.18', '0', '1000000000000', '0', '0', '2024-12-05 14:06:42', '2,4,5,6,', '2024-12-05 14:06:42');
INSERT INTO `wcs_ocv_test_h` VALUES ('26', '0', null, 'Test20241205134100000001', '0', '0', '1.01', '2.27', '0', '1000000000000', '0', '0', '2024-12-05 14:06:45', '2,5,6,', '2024-12-05 14:06:45');
INSERT INTO `wcs_ocv_test_h` VALUES ('27', '0', null, 'Test20241205134100000001', '0', '0', '-0.27', '-0.5', '0', '1000000000000', '0', '0', '2024-12-05 14:06:49', '2,4,5,6,', '2024-12-05 14:06:49');
INSERT INTO `wcs_ocv_test_h` VALUES ('28', '0', null, 'Test20241205134100000001', '0', '0', '2.2', '2.15', '0', '1000000000000', '0', '0', '2024-12-05 14:06:52', '2,5,6,', '2024-12-05 14:06:52');
INSERT INTO `wcs_ocv_test_h` VALUES ('29', '2', null, 'Test20241205134100000002', '0', '-3291.44', '-2.34', '0.03', '0', '0.187', '0', '14.8', '2024-12-05 15:26:41', '2,4,5,', '2024-12-05 15:26:41');
INSERT INTO `wcs_ocv_test_h` VALUES ('30', '2', null, 'Test20241205134100000002', '0', '-3291.45', '-2.01', '0.03', '0', '0.1871', '0', '14.9', '2024-12-05 15:26:45', '2,4,5,', '2024-12-05 15:26:45');
INSERT INTO `wcs_ocv_test_h` VALUES ('31', '2', null, 'Test20241205134100000002', '0', '-3291.45', '-0.46', '0.03', '0', '0.1871', '0', '14.8', '2024-12-05 15:26:48', '2,4,5,', '2024-12-05 15:26:48');
INSERT INTO `wcs_ocv_test_h` VALUES ('32', '2', null, 'Test20241205134100000003', '0', '3291.45', '-0.92', '-6', '0', '0.1883', '0', '15', '2024-12-05 15:29:35', '2,4,5,', '2024-12-05 15:29:35');
INSERT INTO `wcs_ocv_test_h` VALUES ('33', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.74', '-3290.64', '0', '0.1883', '0', '14.9', '2024-12-05 15:29:38', '2,5,', '2024-12-05 15:29:38');
INSERT INTO `wcs_ocv_test_h` VALUES ('34', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.48', '-3290.69', '0', '0.1881', '0', '14.9', '2024-12-05 15:29:42', '2,5,', '2024-12-05 15:29:42');
INSERT INTO `wcs_ocv_test_h` VALUES ('35', '2', null, 'Test20241205134100000003', '0', '3291.45', '2.8', '-3290.73', '0', '0.1878', '0', '14.8', '2024-12-05 15:29:46', '2,5,', '2024-12-05 15:29:46');
INSERT INTO `wcs_ocv_test_h` VALUES ('36', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.72', '-3290.7', '0', '0.1871', '0', '14.9', '2024-12-05 15:29:49', '2,5,', '2024-12-05 15:29:49');
INSERT INTO `wcs_ocv_test_h` VALUES ('37', '2', null, 'Test20241205134100000003', '0', '3291.45', '-1.18', '-3290.64', '0', '0.1875', '0', '15', '2024-12-05 15:29:53', '2,4,5,', '2024-12-05 15:29:53');
INSERT INTO `wcs_ocv_test_h` VALUES ('38', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.81', '-3290.62', '0', '0.1874', '0', '15', '2024-12-05 15:29:56', '2,5,', '2024-12-05 15:29:56');
INSERT INTO `wcs_ocv_test_h` VALUES ('39', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.81', '-3290.61', '0', '0.1875', '0', '15', '2024-12-05 15:30:00', '2,5,', '2024-12-05 15:30:00');
INSERT INTO `wcs_ocv_test_h` VALUES ('40', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.83', '-3290.59', '0', '0.1878', '0', '14.9', '2024-12-05 15:30:04', '2,5,', '2024-12-05 15:30:04');
INSERT INTO `wcs_ocv_test_h` VALUES ('41', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.82', '-3290.6', '0', '0.1877', '0', '15', '2024-12-05 15:30:07', '2,5,', '2024-12-05 15:30:07');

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
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_screen_config
-- ----------------------------
INSERT INTO `wcs_screen_config` VALUES ('1', 'V7200', 'PC工位1侧推气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('2', 'V7202', 'PC工位2侧推气缸缩回', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('3', 'V7204', 'PC竖向测试气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('4', 'V7206', 'PC竖向测位气缸缩回', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('5', 'V7208', 'PC旋转气缸工位1去测试位', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('6', 'V7210', 'PC旋转气缸工位2去测试位', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('7', 'V7212', 'PC左右测试气缸伸出', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('8', 'V7214', 'PC左右升降气缸上升', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('9', 'V7216', 'PC左右升降气缸下降', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('10', 'V7218', 'PCB通道1开关', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('11', 'V7220', 'PCB通道2开关', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('12', 'V7300', 'PC手动屏蔽蜂鸣器', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('13', 'V7302', 'PC安全门屏蔽', '', '2', 'short');
INSERT INTO `wcs_screen_config` VALUES ('14', 'V8040.0', '急停', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('15', 'V8040.1', '复位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('16', 'V8040.2', '启动', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('17', 'V8040.3', '停止', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('18', 'V8040.4', '手自动', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('19', 'V8040.5', '换型切换', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('20', 'V8040.6', '放料位电池有无检测', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('21', 'V8040.7', '电柜左侧门禁', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('22', 'V8041.0', '电柜右侧门禁', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('23', 'V8041.1', '电柜风扇报警', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('24', 'V8041.2', '光栅信号1', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('25', 'V8041.3', '三联件气压表信号', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('26', 'V8041.4', '安全_急停', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('27', 'V8041.5', '工位1侧推缩回到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('28', 'V8041.6', '工位2侧推缩回到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('29', 'V8041.7', '竖向测试气缸升到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('30', 'V8042.0', '竖向测试气缸降到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('31', 'V8042.1', '旋转气缸 工位1在测试位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('32', 'V8042.2', '旋转气缸 工位2在测试位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('33', 'V8042.3', '左测试气缸伸到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('34', 'V8042.4', '左测试气缸缩到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('35', 'V8042.5', '右测试气缸伸到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('36', 'V8042.6', '右测试气缸缩到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('37', 'V8042.7', '左升降气缸升到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('38', 'V8043.0', '左升降气缸降到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('39', 'V8043.1', '右升降气缸升到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('40', 'V8043.2', '右升降气缸降到位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('41', 'V8140.0', '启动指示灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('42', 'V8140.1', '停止指示灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('43', 'V8140.2', '复位指示灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('44', 'V8140.3', '三色灯红灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('45', 'V8140.4', '三色灯黄灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('46', 'V8140.5', '三色灯绿灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('47', 'V8140.6', '蜂鸣器', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('48', 'V8140.7', '电柜灯', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('49', 'V8141.0', '开PCB板1', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('50', 'V8141.1', '开PCB板2', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('51', 'V8141.2', '工位1侧推气缸伸出', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('52', 'V8141.3', '工位2侧推气缸伸出', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('53', 'V8141.4', '竖向测试气缸伸出', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('54', 'V8141.5', '竖向测试气缸缩回', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('55', 'V8141.6', '旋转气缸 工位1去测试位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('56', 'V8141.7', '旋转气缸 工位2去测试位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('57', 'V8142.0', '左右测试气缸伸出', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('58', 'V8142.1', '左右升降气缸上升', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('59', 'V8142.2', '左右升降气缸下降', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('60', 'V8142.3', '安全继电器复位', '', '1', 'bool');
INSERT INTO `wcs_screen_config` VALUES ('61', 'V7002', '探针使用次数清零', null, '3', 'short');
INSERT INTO `wcs_screen_config` VALUES ('62', 'V7304', '屏蔽光栅', null, '2', 'short');

-- ----------------------------
-- Table structure for wcs_stacking_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_stacking_h`;
CREATE TABLE `wcs_stacking_h` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) DEFAULT NULL,
  `ChannelNo` int(11) DEFAULT NULL,
  `BatteryCode` varchar(255) DEFAULT NULL,
  `Result` varchar(255) DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_stacking_h
-- ----------------------------
INSERT INTO `wcs_stacking_h` VALUES ('1', 'AGE1211', '1', '0ALCESJ23KD00DCBPM000131', '1', '2024-12-11 14:11:01');
INSERT INTO `wcs_stacking_h` VALUES ('2', 'Test20241211', '1', '0ALCESJ23KD00DCBPM000131', '1', '2024-12-10 09:00:01');
INSERT INTO `wcs_stacking_h` VALUES ('3', 'Test20241211', '2', '0ALCESJ23KD00DC9Y0040235', '1', '2024-12-10 09:00:03');
INSERT INTO `wcs_stacking_h` VALUES ('4', 'Test20241211', '3', '0ALCESJ23KD00DCBPM000155', '1', '2024-12-10 09:00:05');
INSERT INTO `wcs_stacking_h` VALUES ('5', 'Test20241211', '4', '0ALCESJ23KD00DCBPM000161', '1', '2024-12-10 09:00:07');
INSERT INTO `wcs_stacking_h` VALUES ('6', 'Test20241211', '5', '0ALCESJ23KD00DCBPM000015', '1', '2024-12-10 09:00:09');
INSERT INTO `wcs_stacking_h` VALUES ('7', 'Test20241211', '6', '0ALCESJ23KD00DCBPM000164', '1', '2024-12-10 09:00:11');
INSERT INTO `wcs_stacking_h` VALUES ('8', 'Test20241211', '7', '0ALCESJ23KD00DCBNM040166', '1', '2024-12-10 09:00:13');
INSERT INTO `wcs_stacking_h` VALUES ('9', 'Test20241211', '8', '0ALCESJ23KD00DCBPM000152', '1', '2024-12-10 09:00:15');
INSERT INTO `wcs_stacking_h` VALUES ('10', 'Test20241211', '9', '0ALCESJ23KD00DCBNM040093', '1', '2024-12-10 09:00:17');
INSERT INTO `wcs_stacking_h` VALUES ('11', 'Test20241211', '10', '0ALCESJ23KD00DCBNM040076', '1', '2024-12-10 09:00:19');
INSERT INTO `wcs_stacking_h` VALUES ('12', 'Test20241211', '11', '0ALCESJ23KD00DCB1M040232', '1', '2024-12-10 09:00:21');
INSERT INTO `wcs_stacking_h` VALUES ('13', 'Test20241211', '12', '0ALCESJ23KD00DD1C0040215', '1', '2024-12-10 09:00:23');
INSERT INTO `wcs_stacking_h` VALUES ('14', 'Test20241211', '13', '0ALCESJ23KD00DCBPM000158', '1', '2024-12-10 09:00:25');
INSERT INTO `wcs_stacking_h` VALUES ('15', 'Test20241211', '14', '0ALCESJ23KD00DCBPM000061', '1', '2024-12-10 09:00:27');
INSERT INTO `wcs_stacking_h` VALUES ('16', 'Test20241211', '15', '0ALCESJ23KD00DCCBL040207', '1', '2024-12-10 09:00:29');
INSERT INTO `wcs_stacking_h` VALUES ('17', 'Test20241211', '16', '0ALCESJ23KD00DCBPM000163', '1', '2024-12-10 09:00:31');
INSERT INTO `wcs_stacking_h` VALUES ('18', 'Test20241211', '17', '0ALCESJ23KD00DCBPM000141', '1', '2024-12-10 09:00:33');
INSERT INTO `wcs_stacking_h` VALUES ('19', 'Test20241211', '18', '0ALCESJ23KD00DCAEM040187', '1', '2024-12-10 09:00:35');
INSERT INTO `wcs_stacking_h` VALUES ('20', 'Test20241211', '19', '0ALCESJ23KD00DCBPM000056', '1', '2024-12-10 09:00:37');
INSERT INTO `wcs_stacking_h` VALUES ('21', 'Test20241211', '20', '0ALCESJ23KD00DCBPM000148', '1', '2024-12-10 09:00:39');
INSERT INTO `wcs_stacking_h` VALUES ('22', 'Test20241211', '21', '0ALCESJ23KD00DCBPM000162', '1', '2024-12-10 09:00:41');
INSERT INTO `wcs_stacking_h` VALUES ('23', 'Test20241211', '22', '0ALCESJ23KD00DCBNM040204', '1', '2024-12-10 09:00:43');
INSERT INTO `wcs_stacking_h` VALUES ('24', 'Test20241211', '23', '0ALCESJ23KD00DCC3ML40476', '1', '2024-12-10 09:00:45');
INSERT INTO `wcs_stacking_h` VALUES ('25', 'Test20241211', '24', '0ALCESJ23KD00DD1D0040116', '1', '2024-12-10 09:00:47');

-- ----------------------------
-- Table structure for wcs_break_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_break_h`;
CREATE TABLE `wcs_break_h` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int(11) DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcs_break_h
-- ----------------------------
INSERT INTO `wcs_break_h` VALUES ('1', 'AGE1211', '1', '0ALCESJ23KD00DCBPM000131', '1', '2024-12-11 14:11:01');
INSERT INTO `wcs_break_h` VALUES ('2', 'Test20241211', '1', '0ALCESJ23KD00DCBPM000131', '1', '2024-12-10 09:00:01');
INSERT INTO `wcs_break_h` VALUES ('3', 'Test20241211', '2', '0ALCESJ23KD00DC9Y0040235', '1', '2024-12-10 09:00:03');
INSERT INTO `wcs_break_h` VALUES ('4', 'Test20241211', '3', '0ALCESJ23KD00DCBPM000155', '1', '2024-12-10 09:00:05');
INSERT INTO `wcs_break_h` VALUES ('5', 'Test20241211', '4', '0ALCESJ23KD00DCBPM000161', '1', '2024-12-10 09:00:07');
INSERT INTO `wcs_break_h` VALUES ('6', 'Test20241211', '5', '0ALCESJ23KD00DCBPM000015', '1', '2024-12-10 09:00:09');
INSERT INTO `wcs_break_h` VALUES ('7', 'Test20241211', '6', '0ALCESJ23KD00DCBPM000164', '1', '2024-12-10 09:00:11');
INSERT INTO `wcs_break_h` VALUES ('8', 'Test20241211', '7', '0ALCESJ23KD00DCBNM040166', '1', '2024-12-10 09:00:13');
INSERT INTO `wcs_break_h` VALUES ('9', 'Test20241211', '8', '0ALCESJ23KD00DCBPM000152', '1', '2024-12-10 09:00:15');
INSERT INTO `wcs_break_h` VALUES ('10', 'Test20241211', '9', '0ALCESJ23KD00DCBNM040093', '1', '2024-12-10 09:00:17');
INSERT INTO `wcs_break_h` VALUES ('11', 'Test20241211', '10', '0ALCESJ23KD00DCBNM040076', '1', '2024-12-10 09:00:19');
INSERT INTO `wcs_break_h` VALUES ('12', 'Test20241211', '11', '0ALCESJ23KD00DCB1M040232', '1', '2024-12-10 09:00:21');
INSERT INTO `wcs_break_h` VALUES ('13', 'Test20241211', '12', '0ALCESJ23KD00DD1C0040215', '1', '2024-12-10 09:00:23');
INSERT INTO `wcs_break_h` VALUES ('14', 'Test20241211', '13', '0ALCESJ23KD00DCBPM000158', '1', '2024-12-10 09:00:25');
INSERT INTO `wcs_break_h` VALUES ('15', 'Test20241211', '14', '0ALCESJ23KD00DCBPM000061', '1', '2024-12-10 09:00:27');
INSERT INTO `wcs_break_h` VALUES ('16', 'Test20241211', '15', '0ALCESJ23KD00DCCBL040207', '1', '2024-12-10 09:00:29');
INSERT INTO `wcs_break_h` VALUES ('17', 'Test20241211', '16', '0ALCESJ23KD00DCBPM000163', '1', '2024-12-10 09:00:31');
INSERT INTO `wcs_break_h` VALUES ('18', 'Test20241211', '17', '0ALCESJ23KD00DCBPM000141', '1', '2024-12-10 09:00:33');
INSERT INTO `wcs_break_h` VALUES ('19', 'Test20241211', '18', '0ALCESJ23KD00DCAEM040187', '1', '2024-12-10 09:00:35');
INSERT INTO `wcs_break_h` VALUES ('20', 'Test20241211', '19', '0ALCESJ23KD00DCBPM000056', '1', '2024-12-10 09:00:37');
INSERT INTO `wcs_break_h` VALUES ('21', 'Test20241211', '20', '0ALCESJ23KD00DCBPM000148', '1', '2024-12-10 09:00:39');
INSERT INTO `wcs_break_h` VALUES ('22', 'Test20241211', '21', '0ALCESJ23KD00DCBPM000162', '1', '2024-12-10 09:00:41');
INSERT INTO `wcs_break_h` VALUES ('23', 'Test20241211', '22', '0ALCESJ23KD00DCBNM040204', '1', '2024-12-10 09:00:43');
INSERT INTO `wcs_break_h` VALUES ('24', 'Test20241211', '23', '0ALCESJ23KD00DCC3ML40476', '1', '2024-12-10 09:00:45');
INSERT INTO `wcs_break_h` VALUES ('25', 'Test20241211', '24', '0ALCESJ23KD00DD1D0040116', '1', '2024-12-10 09:00:47');