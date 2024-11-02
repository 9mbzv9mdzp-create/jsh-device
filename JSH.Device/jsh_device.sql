/*
Navicat MySQL Data Transfer

Source Server         : localhost
Source Server Version : 50613
Source Host           : 127.0.0.1:3306
Source Database       : jsh_device

Target Server Type    : MYSQL
Target Server Version : 50613
File Encoding         : 65001

Date: 2024-10-29 08:55:30
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for wcsdeviceconfigdetail
-- ----------------------------
DROP TABLE IF EXISTS `wcsdeviceconfigdetail`;
CREATE TABLE `wcsdeviceconfigdetail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ConfigType` tinyint(4) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  `ConfigData` varchar(2048) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wcsdeviceconfigdetail
-- ----------------------------
INSERT INTO `wcsdeviceconfigdetail` VALUES ('1', '123', '33', '44');
