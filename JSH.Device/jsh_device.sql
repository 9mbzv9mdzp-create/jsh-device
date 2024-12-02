/*
Navicat MySQL Data Transfer

Source Server         : localhost
Source Server Version : 50613
Source Host           : 127.0.0.1:3306
Source Database       : jsh_device

Target Server Type    : MYSQL
Target Server Version : 50613
File Encoding         : 65001

Date: 2024-12-02 09:34:43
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
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8;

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
INSERT INTO `wcs_alarm_dic` VALUES ('15', '运行中进料口异常', 'V8019.6', '22', 'V8018');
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
INSERT INTO `wcs_alarm_dic` VALUES ('41', '预留', 'V8023.0', '16', 'V8022');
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
  `DBLocation` varchar(255) DEFAULT NULL,
  `StartFlag` int(11) DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int(11) DEFAULT NULL,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT;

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
INSERT INTO `wcs_alarm_h` VALUES ('86', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '0', '2024-12-02 09:20:12', '1900-01-01 00:00:00');
INSERT INTO `wcs_alarm_h` VALUES ('87', '18', '急停中', 'V8020.1', '9', '1', '0', '2024-12-02 09:20:12', '1900-01-01 00:00:00');
INSERT INTO `wcs_alarm_h` VALUES ('88', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '0', '2024-12-02 09:20:12', '1900-01-01 00:00:00');
INSERT INTO `wcs_alarm_h` VALUES ('89', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '0', '2024-12-02 09:20:12', '1900-01-01 00:00:00');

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
INSERT INTO `wcs_ocv_master` VALUES ('1', '1', null, '0.5', null, null, '0.006', null, '2024-11-30 09:25:43', '0');
INSERT INTO `wcs_ocv_master` VALUES ('2', '2', null, '1', null, null, null, null, null, null);

-- ----------------------------
-- Table structure for wcs_ocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master_h`;
CREATE TABLE `wcs_ocv_master_h` (
  `ID` int(11) NOT NULL,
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
INSERT INTO `wcs_ocv_test` VALUES ('1', null, null, null, null, null, null, null, null, null, null, null, null, null);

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
