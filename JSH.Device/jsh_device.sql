/*
Navicat MySQL Data Transfer

Source Server         : 127.0.0.1
Source Server Version : 80036
Source Host           : 127.0.0.1:3306
Source Database       : jsh_device

Target Server Type    : MYSQL
Target Server Version : 80036
File Encoding         : 65001

Date: 2025-03-14 11:03:58
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for avic_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `avic_ocv_test`;
CREATE TABLE `avic_ocv_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `Voltage` float DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float DEFAULT NULL COMMENT '正极壳电压',
  `NegativePoleV` float DEFAULT NULL COMMENT '负极壳电压',
  `ShellVoltage` float DEFAULT NULL COMMENT '壳电压',
  `Resistance` float DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果 0：未测试、1：测试ok、2：测试ng、3：已分选',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of avic_ocv_test
-- ----------------------------
INSERT INTO `avic_ocv_test` VALUES ('1', 'AC010001000124271', '0ALCESJ23KD00DCBPM000131', '1', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('2', 'AC010001000124271', '0ALCESJ23KD00DCBPM000132', '2', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('3', 'AC010001000124271', '0ALCESJ23KD00DC9Y0040235', '3', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('4', 'AC010001000124271', '0ALCESJ23KD00DCBPM000155', '4', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('5', 'AC010001000124271', '0ALCESJ23KD00DCBPM000161', '5', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('6', 'AC010001000124271', '0ALCESJ23KD00DCBPM000015', '6', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('7', 'AC010001000124271', '0ALCESJ23KD00DCBPM000164', '7', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('8', 'AC010001000124271', '0ALCESJ23KD00DCBNM040166', '8', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('9', 'AC010001000124271', '0ALCESJ23KD00DCBPM000152', '9', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES ('10', 'AC010001000124271', '0ALCESJ23KD00DCBNM040093', '10', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('11', 'AC010001000124271', '0ALCESJ23KD00DCBNM040076', '11', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('12', 'AC010001000124271', '0ALCESJ23KD00DCB1M040232', '12', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('13', 'AC010001000124271', '0ALCESJ23KD00DD1C0040215', '13', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('14', 'AC010001000124271', '0ALCESJ23KD00DCBPM000158', '14', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('15', 'AC010001000124271', '0ALCESJ23KD00DCBPM000061', '15', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('16', 'AC010001000124271', '0ALCESJ23KD00DCCBL040207', '16', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('17', 'AC010001000124271', '0ALCESJ23KD00DCBPM000163', '17', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('18', 'AC010001000124271', '0ALCESJ23KD00DCBPM000141', '18', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES ('19', 'AC010001000124271', '0ALCESJ23KD00DCAEM040187', '19', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('20', 'AC010001000124271', '0ALCESJ23KD00DCBPM000056', '20', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('21', 'AC010001000124271', '0ALCESJ23KD00DCBPM000148', '21', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('22', 'AC010001000124271', '0ALCESJ23KD00DCBPM000162', '22', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('23', 'AC010001000124271', '0ALCESJ23KD00DCBNM040204', '23', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('24', 'AC010001000124271', '0ALCESJ23KD00DCC3ML40476', '24', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('25', 'AC010001000124271', '0ALCESJ23KD00DCBPM000062', '25', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('26', 'AC010001000124271', '0ALCESJ23KD00DCCBL040208', '26', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('27', 'AC010001000124271', '0ALCESJ23KD00DCBPM000193', '27', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES ('28', 'AC010001000124271', '0ALCESJ23KD00DCBPM000142', '28', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('29', 'AC010001000124271', '0ALCESJ23KD00DCAEM040188', '29', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('30', 'AC010001000124271', '0ALCESJ23KD00DCBPM000057', '30', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('31', 'AC010001000124271', '0ALCESJ23KD00DCBPM000149', '31', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('32', 'AC010001000124271', '0ALCESJ23KD00DCBPM000165', '32', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('33', 'AC010001000124271', '0ALCESJ23KD00DCBNM040205', '33', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('34', 'AC010001000124271', '0ALCESJ23KD00DCC3ML40477', '34', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('35', 'AC010001000124271', '0ALCESJ23KD00DCBPM000063', '35', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('36', 'AC010001000124271', '0ALCESJ23KD00DCCBL040209', '36', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES ('37', ' ', ' ', '37', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('38', ' ', ' ', '38', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('39', ' ', ' ', '39', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('40', ' ', ' ', '40', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('41', ' ', ' ', '41', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('42', ' ', ' ', '42', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('43', ' ', ' ', '43', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('44', ' ', ' ', '44', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('45', ' ', ' ', '45', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('46', ' ', ' ', '46', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('47', ' ', ' ', '47', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES ('48', ' ', ' ', '48', '0', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');

-- ----------------------------
-- Table structure for avic_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `avic_ocv_test_h`;
CREATE TABLE `avic_ocv_test_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `Voltage` float DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float DEFAULT NULL COMMENT '正极壳电压',
  `NegativePoleV` float DEFAULT NULL COMMENT '负极壳电压',
  `ShellVoltage` float DEFAULT NULL COMMENT '壳电压',
  `Resistance` float DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果 0：未测试、1：测试ok、2：测试ng、3：已分选',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of avic_ocv_test_h
-- ----------------------------

-- ----------------------------
-- Table structure for fast_ocv_clear
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_clear`;
CREATE TABLE `fast_ocv_clear` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `NormValue` float DEFAULT NULL COMMENT '标准值',
  `TestValue` float DEFAULT NULL COMMENT '测试值',
  `MeanValue` float DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fast_ocv_clear
-- ----------------------------
INSERT INTO `fast_ocv_clear` VALUES ('1', '1', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('2', '2', '0', '0.05', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('3', '3', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('4', '4', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('5', '5', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('6', '6', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('7', '7', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('8', '8', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('9', '9', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('10', '10', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('11', '11', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('12', '12', '0', '0.08', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('13', '13', '0', '0.08', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES ('14', '14', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('15', '15', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('16', '16', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('17', '17', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('18', '18', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('19', '19', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('20', '20', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('21', '21', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('22', '22', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('23', '23', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('24', '24', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('25', '25', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('26', '26', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('27', '27', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('28', '28', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('29', '29', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('30', '30', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('31', '31', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('32', '32', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('33', '33', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('34', '34', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('35', '35', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES ('36', '36', '0', '0.03', '0', '', '2021-10-09 14:20:00');

-- ----------------------------
-- Table structure for fast_ocv_clear_h
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_clear_h`;
CREATE TABLE `fast_ocv_clear_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `NormValue` float DEFAULT NULL COMMENT '标准值',
  `TestValue` float DEFAULT NULL COMMENT '测试值',
  `MeanValue` float DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fast_ocv_clear_h
-- ----------------------------
INSERT INTO `fast_ocv_clear_h` VALUES ('1', '1', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('2', '1', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('3', '2', '0', '0.05', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('4', '3', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('5', '4', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('6', '5', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('7', '6', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('8', '7', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('9', '8', '0', '0.07', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('10', '9', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('11', '10', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('12', '11', '0', '0.06', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('13', '12', '0', '0.08', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('14', '13', '0', '0.08', '0', '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('15', '14', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('16', '15', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('17', '16', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('18', '17', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('19', '18', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('20', '19', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('21', '20', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('22', '21', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('23', '22', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('24', '23', '0', '0.08', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('25', '24', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('26', '25', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('27', '26', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('28', '27', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('29', '28', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('30', '29', '0', '0.06', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('31', '30', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('32', '31', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('33', '32', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('34', '33', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('35', '34', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('36', '35', '0', '0.03', '0', '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES ('37', '36', '0', '0.03', '0', '', '2021-10-09 14:20:00');

-- ----------------------------
-- Table structure for fast_ocv_master
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_master`;
CREATE TABLE `fast_ocv_master` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `NormValue` float DEFAULT NULL COMMENT '标准值',
  `TestValue` float DEFAULT NULL COMMENT '测试值',
  `ErrorSet` float DEFAULT NULL COMMENT '误差',
  `AllowErrorSet` float DEFAULT NULL COMMENT '允许差值',
  `Result` varchar(255) DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `OffSet` float DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fast_ocv_master
-- ----------------------------
INSERT INTO `fast_ocv_master` VALUES ('1', '1', '0.499', '0.4982', '-0.001', '0', 'OK', '2021-10-09 14:19:00', '-0.0002');
INSERT INTO `fast_ocv_master` VALUES ('2', '2', '0.5', '0.5164', '-0.0001', '0', 'OK', '2021-10-09 14:19:00', '-0.0183');
INSERT INTO `fast_ocv_master` VALUES ('3', '3', '0.504', '0.5097', '-0.0001', '0', 'OK', '2021-10-09 14:19:00', '-0.0116');
INSERT INTO `fast_ocv_master` VALUES ('4', '4', '0.501', '0.5025', '-0.0001', '0', 'OK', '2021-10-09 14:19:00', '-0.0034');
INSERT INTO `fast_ocv_master` VALUES ('5', '5', '0.501', '0.504', '-0.0003', '0', 'OK', '2021-10-09 14:19:00', '-0.0067');
INSERT INTO `fast_ocv_master` VALUES ('6', '6', '0.503', '0.5147', '-0.0003', '0', 'OK', '2021-10-09 14:19:00', '-0.0134');
INSERT INTO `fast_ocv_master` VALUES ('7', '7', '0.502', '0.5166', '-0.0007', '0', 'OK', '2021-10-09 14:19:00', '-0.0189');
INSERT INTO `fast_ocv_master` VALUES ('8', '8', '0.498', '0.5269', '0.0001', '0', 'OK', '2021-10-09 14:19:00', '-0.03');
INSERT INTO `fast_ocv_master` VALUES ('9', '9', '0.499', '0.5022', '-0.0002', '0', 'OK', '2021-10-09 14:19:00', '-0.004');
INSERT INTO `fast_ocv_master` VALUES ('10', '10', '0.501', '0.5019', '-0.0002', '0', 'OK', '2021-10-09 14:19:00', '0.0043');
INSERT INTO `fast_ocv_master` VALUES ('11', '11', '0.499', '0.5076', '0.0002', '0', 'OK', '2021-10-09 14:19:00', '-0.0108');
INSERT INTO `fast_ocv_master` VALUES ('12', '12', '0.501', '0.4971', '-0.0001', '0', 'OK', '2021-10-09 14:19:00', '0.001');
INSERT INTO `fast_ocv_master` VALUES ('13', '13', '0.5', '0.5115', '-0.0003', '0', 'OK', '2021-10-09 14:19:00', '-0.0132');
INSERT INTO `fast_ocv_master` VALUES ('14', '14', '0.501', '0.4975', '0', '0', 'OK', '2021-10-09 14:20:00', '0.0005');
INSERT INTO `fast_ocv_master` VALUES ('15', '15', '0.501', '0.5027', '0', '0', 'OK', '2021-10-09 14:20:00', '-0.0027');
INSERT INTO `fast_ocv_master` VALUES ('16', '16', '0.498', '0.5001', '0.0002', '0', 'OK', '2021-10-09 14:20:00', '0.0027');
INSERT INTO `fast_ocv_master` VALUES ('17', '17', '0.5', '0.5115', '-0.0002', '0', 'OK', '2021-10-09 14:20:00', '-0.0133');
INSERT INTO `fast_ocv_master` VALUES ('18', '18', '0.498', '0.5002', '-0.0002', '0', 'OK', '2021-10-09 14:20:00', '-0.004');
INSERT INTO `fast_ocv_master` VALUES ('19', '19', '0.499', '0.5076', '0', '0', 'OK', '2021-10-09 14:20:00', '-0.0096');
INSERT INTO `fast_ocv_master` VALUES ('20', '20', '0.5', '0.5038', '0.0002', '0', 'OK', '2021-10-09 14:20:00', '-0.004');
INSERT INTO `fast_ocv_master` VALUES ('21', '21', '0.501', '0.5289', '-0.0004', '0', 'OK', '2021-10-09 14:20:00', '-0.0325');
INSERT INTO `fast_ocv_master` VALUES ('22', '22', '0.498', '0.5193', '-0.0004', '0', 'OK', '2021-10-09 14:20:00', '-0.0189');
INSERT INTO `fast_ocv_master` VALUES ('23', '23', '0.5', '0.5109', '0', '0', 'OK', '2021-10-09 14:20:00', '-0.0109');
INSERT INTO `fast_ocv_master` VALUES ('24', '24', '0.5', '0.537', '-0.0002', '0', 'OK', '2021-10-09 14:20:00', '-0.0388');
INSERT INTO `fast_ocv_master` VALUES ('25', '25', '0.498', '0.4975', '0.0003', '0', 'OK', '2021-10-09 14:20:00', '-0.0008');
INSERT INTO `fast_ocv_master` VALUES ('26', '26', '0.498', '0.5044', '-0.0001', '0', 'OK', '2021-10-09 14:20:00', '-0.0073');
INSERT INTO `fast_ocv_master` VALUES ('27', '27', '0.499', '0.4873', '0.0006', '0', 'OK', '2021-10-09 14:20:00', '0.0121');
INSERT INTO `fast_ocv_master` VALUES ('28', '28', '0.501', '0.5172', '-0.0006', '0', 'OK', '2021-10-09 14:20:00', '-0.0176');
INSERT INTO `fast_ocv_master` VALUES ('29', '29', '0.5', '0.5003', '0.0004', '0', 'OK', '2021-10-09 14:20:00', '-0.0027');
INSERT INTO `fast_ocv_master` VALUES ('30', '30', '0.502', '0.4982', '0', '0', 'OK', '2021-10-09 14:20:00', '0.0018');
INSERT INTO `fast_ocv_master` VALUES ('31', '31', '0.501', '0.5008', '-0.0001', '0', 'OK', '2021-10-09 14:20:00', '0.0003');
INSERT INTO `fast_ocv_master` VALUES ('32', '32', '0.501', '0.5013', '0', '0', 'OK', '2021-10-09 14:20:00', '-0.0003');
INSERT INTO `fast_ocv_master` VALUES ('33', '33', '0.502', '0.4988', '0.0003', '0', 'OK', '2021-10-09 14:20:00', '0.0019');
INSERT INTO `fast_ocv_master` VALUES ('34', '34', '0.503', '0.5117', '0', '0', 'OK', '2021-10-09 14:20:00', '-0.0147');
INSERT INTO `fast_ocv_master` VALUES ('35', '35', '0.502', '0.5118', '0', '0', 'OK', '2021-10-09 14:20:00', '-0.0148');
INSERT INTO `fast_ocv_master` VALUES ('36', '36', '0.5', '0.4886', '-0.0001', '0', 'OK', '2021-10-09 14:20:00', '0.0095');

-- ----------------------------
-- Table structure for fast_ocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_master_h`;
CREATE TABLE `fast_ocv_master_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `NormValue` float DEFAULT NULL COMMENT '标准值',
  `TestValue` float DEFAULT NULL COMMENT '测试值',
  `ErrorSet` float DEFAULT NULL COMMENT '误差',
  `AllowErrorSet` float DEFAULT NULL COMMENT '允许差值',
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `OffSet` float DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fast_ocv_master_h
-- ----------------------------

-- ----------------------------
-- Table structure for fast_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_test`;
CREATE TABLE `fast_ocv_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `Voltage` float DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '测试结果',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fast_ocv_test
-- ----------------------------
INSERT INTO `fast_ocv_test` VALUES ('1', '', '', '1', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('2', '', '', '2', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('3', '', '', '3', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('4', '', '', '4', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('5', '', '', '5', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('6', '', '', '6', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('7', '', '', '7', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('8', '', '', '8', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('9', '', '', '9', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('10', '', '', '10', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('11', '', '', '11', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('12', '', '', '12', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES ('13', '', '', '13', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('14', '', '', '14', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('15', '', '', '15', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('16', '', '', '16', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('17', '', '', '17', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('18', '', '', '18', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('19', '', '', '19', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('20', '', '', '20', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('21', '', '', '21', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('22', '', '', '22', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('23', '', '', '23', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('24', '', '', '24', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('25', '', '', '25', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES ('26', '', '', '26', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('27', '', '', '27', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('28', '', '', '28', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('29', '', '', '29', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('30', '', '', '30', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('31', '', '', '31', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('32', '', '', '32', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('33', '', '', '33', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('34', '', '', '34', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('35', '', '', '35', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('36', '', '', '36', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES ('37', ' ', ' ', '37', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('38', ' ', ' ', '38', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('39', ' ', ' ', '39', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('40', ' ', ' ', '40', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('41', ' ', ' ', '41', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('42', ' ', ' ', '42', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('43', ' ', ' ', '43', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('44', ' ', ' ', '44', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('45', ' ', ' ', '45', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('46', ' ', ' ', '46', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('47', ' ', ' ', '47', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES ('48', ' ', ' ', '48', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');

-- ----------------------------
-- Table structure for fast_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_test_h`;
CREATE TABLE `fast_ocv_test_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `Voltage` float DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '测试结果',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of fast_ocv_test_h
-- ----------------------------
INSERT INTO `fast_ocv_test_h` VALUES ('1', '', '', '1', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');

-- ----------------------------
-- Table structure for sys_mes_config_table
-- ----------------------------
DROP TABLE IF EXISTS `sys_mes_config_table`;
CREATE TABLE `sys_mes_config_table` (
  `CellFlag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `mes_interfacename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `mes_ParamName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `mes_ParamValue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `mes_ParamEnable` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_mes_config_table
-- ----------------------------
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'operation', 'FORMN3', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'operationRevision', '#', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'psw', 'XJsd2021L*3', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'resource', 'OCVTS00A', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'site', '2550111', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'timeout', '50000', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'url', 'http://xjmes1.catlbattery.com:8103/atlmeswebservice/CellTestIntegrationServiceService?wsdl', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'getCellListByTrayId', 'user', 'SUP_XJ1_L3', '0', '获取电芯列表(getCellListByTrayId)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'AVERAGE1', '实测值平均值1', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'AVERAGE2', '实测值平均值2', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'CALIBTATION1', '测试结果1', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'CALIBTATION2', '测试结果2', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'COMPENSATE1', '最终补偿值1', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'COMPENSATE2', '最终补偿值2', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'dcGroup', '*', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'dcGroupRevision', '#', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'DcGroupSequence', 'B', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'DcMode', 'AUTO_DCG', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'MasterResult', 'NZCSZ1-3', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'Material', '', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'MaterialRevision', '', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'operation', 'TSOCV1', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'operationRevision', '#', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'psw', 'XJsd2021L*3', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'resource', 'OCVTS00A', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'Sfc', '', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'site', '2550', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'timeout', '30000', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'url', 'http://xjmes1.catlbattery.com:8103/atlmeswebservice/DataCollectForResourceFAIServiceService?wsdl', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'user', 'SUP_XJ1_L3', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'dcGroupRevision', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'DcGroupSequence', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'mode', '1', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'modeProcessSfc', 'MODE_PASS_SFC_POST_DC', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'operation', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'operationRevision', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'ProcessLot', '1', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'psw', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'resource', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'site', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'timeout', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'url', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollectMedian_TSOCVB', 'user', 'abcdeeee', '0', 'OCV测试中位数上传(KmedianServiceService)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'activityID', 'EAP_WS', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'ChannelParamName', 'CHANNELID', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'ChannelParamType', 'TEXT', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'dcGroup', '*', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'dcGroupRevision', '#', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'isDispositionRequired', 'False', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'isDispositionRequiredSpecified', 'False', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'modeProcessSfc', 'MODE_PASS_SFC_POST_DC', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'OcvParamName', 'OCV', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'OcvParamType', 'NUMBER', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'operation', 'TSOCV1', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'operationRevision', '#', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'psw', 'XJsd2021L*3', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'ResiParamName', 'IMP', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'ResiParamType', 'NUMBER', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'resource', 'OCVTS00A', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'shellvoltageName', 'OCVV', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'shellvoltageName2', 'OCVA', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'shellvoltageType', 'NUMBER', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'shellvoltageType2', 'NUMBER', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'site', '2550', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'TemperatureParamName', 'TEMPERATURE', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'TemperatureParamType', 'NUMBER', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'timeout', '5000', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'url', 'http://xjmes1.catlbattery.com:8103/atlmeswebservice/MiDataCollectForProcessLotForEachServiceService?wsdl', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'user', 'SUP_XJ1_L3', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `srName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '角色名称',
  `srJurisdiction` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT '' COMMENT '权限',
  `srBriefIntroduction` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '角色简介',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
  `ID` int NOT NULL AUTO_INCREMENT,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  `UploadTime` datetime DEFAULT NULL,
  `UploadStatus` int DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_uploadoutput_status
-- ----------------------------
INSERT INTO `sys_uploadoutput_status` VALUES ('1', '2024-12-02 20:00:00', '2024-12-03 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('2', '2024-12-02 20:00:00', '2024-12-03 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('3', '2024-12-03 08:00:00', '2024-12-03 20:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('4', '2024-12-03 20:00:00', '2024-12-04 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('5', '2024-12-04 20:00:00', '2024-12-05 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('6', '2024-12-04 20:00:00', '2024-12-05 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('7', '2024-12-05 20:00:00', '2024-12-06 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('8', '2024-12-08 20:00:00', '2024-12-09 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('9', '2024-12-09 20:00:00', '2024-12-10 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('10', '2024-12-11 20:00:00', '2024-12-12 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('11', '2024-12-12 20:00:00', '2024-12-13 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('12', '2024-12-15 20:00:00', '2024-12-16 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('13', '2024-12-16 20:00:00', '2024-12-17 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('14', '2024-12-17 20:00:00', '2024-12-18 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('15', '2024-12-18 08:00:00', '2024-12-18 20:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('16', '2024-12-18 20:00:00', '2024-12-19 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('17', '2024-12-19 08:00:00', '2024-12-19 20:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('18', '2024-12-19 20:00:00', '2024-12-20 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('19', '2024-12-22 20:00:00', '2024-12-23 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('20', '2024-12-23 08:00:00', '2024-12-23 20:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('21', '2024-12-23 20:00:00', '2024-12-24 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('22', '2024-12-24 20:00:00', '2024-12-25 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('23', '2024-12-25 20:00:00', '2024-12-26 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('24', '2024-12-26 20:00:00', '2024-12-27 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('25', '2024-12-29 20:00:00', '2024-12-30 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('26', '2024-12-30 20:00:00', '2024-12-31 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('27', '2025-01-02 20:00:00', '2025-01-03 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('28', '2025-01-05 20:00:00', '2025-01-06 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('29', '2025-01-06 20:00:00', '2025-01-07 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('30', '2025-01-07 20:00:00', '2025-01-08 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('31', '2025-01-08 20:00:00', '2025-01-09 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('32', '2025-01-08 20:00:00', '2025-01-09 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('33', '2025-01-09 20:00:00', '2025-01-10 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('34', '2025-01-09 20:00:00', '2025-01-10 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('35', '2025-01-09 20:00:00', '2025-01-10 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('36', '2025-01-09 20:00:00', '2025-01-10 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('37', '2025-01-13 20:00:00', '2025-01-14 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('38', '2025-01-13 20:00:00', '2025-01-14 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('39', '2025-01-13 20:00:00', '2025-01-14 08:00:00', null, '1');
INSERT INTO `sys_uploadoutput_status` VALUES ('40', '2025-01-15 20:00:00', '2025-01-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('41', '2025-01-17 20:00:00', '2025-01-18 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('42', '2025-01-20 20:00:00', '2025-01-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('43', '2025-01-21 20:00:00', '2025-01-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('44', '2025-03-03 20:00:00', '2025-03-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('45', '2025-03-03 20:00:00', '2025-03-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('46', '2025-03-04 20:00:00', '2025-03-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('47', '2025-03-04 20:00:00', '2025-03-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('48', '2025-03-06 20:00:00', '2025-03-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('49', '2025-03-06 20:00:00', '2025-03-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('50', '2025-03-09 20:00:00', '2025-03-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('51', '2025-03-09 20:00:00', '2025-03-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('52', '2025-03-10 20:00:00', '2025-03-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('53', '2025-03-10 20:00:00', '2025-03-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('54', '2025-03-11 20:00:00', '2025-03-12 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('55', '2025-03-11 20:00:00', '2025-03-12 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('56', '2025-03-12 20:00:00', '2025-03-13 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('57', '2025-03-12 20:00:00', '2025-03-13 08:00:00', null, '0');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `ID` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `suCardNum` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '卡号',
  `suSRID` int DEFAULT NULL COMMENT '所属角色',
  `suAccountNum` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '账号',
  `suName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '名称',
  `suPwd` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '密码',
  `suBriefIntroduction` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '用户简介',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES ('1', '00001', '1', 'admin', '管理员', 'd4a28aad4d2391f69ecaf0386bb4e10d', '');
INSERT INTO `sys_user` VALUES ('3', '00003', '1', '233', '233', '271ba7a76ff2bd4552da5062d2e587d6', ' ');
INSERT INTO `sys_user` VALUES ('4', '00004', '3', 'jiboda', 'PRD', '00f46b7334ec3ff974e480c939375f22', ' ');

-- ----------------------------
-- Table structure for sys_user_finger
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_finger`;
CREATE TABLE `sys_user_finger` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int DEFAULT NULL,
  `FingerId` int DEFAULT NULL,
  PRIMARY KEY (`Id` DESC) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user_finger
-- ----------------------------
INSERT INTO `sys_user_finger` VALUES ('9', '3', '0');
INSERT INTO `sys_user_finger` VALUES ('8', '5', '1');

-- ----------------------------
-- Table structure for sys_user_operation
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_operation`;
CREATE TABLE `sys_user_operation` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OperaTime` datetime DEFAULT NULL,
  `Info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_user_operation
-- ----------------------------
INSERT INTO `sys_user_operation` VALUES ('12', '2025-02-27 08:39:51', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('13', '2025-02-27 08:40:15', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[DayShift]--修改前:[20:00:00] 修改后:[20:01:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES ('14', '2025-02-27 08:41:01', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[DayShift]--修改前:[20:01:00] 修改后:[20:02:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES ('15', '2025-02-27 08:43:01', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('16', '2025-02-27 08:43:51', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[白班交班时间 ]--修改前:[20:02:00] 修改后:[20:03:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES ('17', '2025-02-27 08:45:44', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('18', '2025-02-27 08:45:49', '登录超时长时间未操作，自动注销，请重新登录！');
INSERT INTO `sys_user_operation` VALUES ('19', '2025-02-27 08:45:52', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('20', '2025-02-27 08:46:59', '提示[超级管理员]:233_[00003]-->保存参数成功');
INSERT INTO `sys_user_operation` VALUES ('21', '2025-02-27 08:47:07', '提示[超级管理员]:233_[00003]-->保存参数成功');
INSERT INTO `sys_user_operation` VALUES ('22', '2025-02-27 08:48:37', '提示[超级管理员]:233_[00003]-->保存参数成功');
INSERT INTO `sys_user_operation` VALUES ('23', '2025-02-27 08:50:03', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('24', '2025-02-27 08:51:09', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[1111] 修改后:[33333] path:HandleOCVConfig.PLCConfig.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES ('25', '2025-02-27 08:52:16', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('26', '2025-02-27 08:52:25', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[33333] 修改后:[44444] path:HandleOCVConfig.PLCConfig.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES ('27', '2025-02-27 08:54:42', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('28', '2025-02-27 08:55:15', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('29', '2025-02-27 08:56:24', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('30', '2025-02-27 08:57:39', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('31', '2025-02-27 08:57:47', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[44444] 修改后:[66666] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES ('32', '2025-02-27 08:58:57', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('33', '2025-02-27 08:59:05', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[66666] 修改后:[11123] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES ('34', '2025-02-27 09:04:42', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('35', '2025-02-27 09:04:48', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[PLC通信配置-设备名称]--修改前:[11123] 修改后:[趣味无穷] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES ('36', '2025-02-27 09:05:02', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[HandleOCVConfig-白班交班时间 ]--修改前:[20:03:00] 修改后:[20:04:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES ('37', '2025-02-27 09:05:56', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('38', '2025-02-27 09:06:03', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[PLC通信配置-设备名称]--修改前:[趣味无穷] 修改后:[qwe] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES ('39', '2025-02-27 09:06:25', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[-左右允许差值]--修改前:[0] 修改后:[1] path:HandErrorSetLr\r\n操作内容：修改了[-左右手动补偿值]--修改前:[0] 修改后:[2] path:HandOffsetLr\r\n操作内容：修改了[-竖向允许差值]--修改前:[0] 修改后:[3] path:HandErrorSetOd\r\n操作内容：修改了[-竖向手动补偿值]--修改前:[0] 修改后:[4] path:HandOffsetOd\r\n');
INSERT INTO `sys_user_operation` VALUES ('40', '2025-02-27 09:08:31', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES ('41', '2025-02-27 09:08:40', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[左右允许差值]--修改前:[1] 修改后:[0] path:HandErrorSetLr\r\n操作内容：修改了[左右手动补偿值]--修改前:[2] 修改后:[0] path:HandOffsetLr\r\n操作内容：修改了[竖向允许差值]--修改前:[3] 修改后:[0] path:HandErrorSetOd\r\n操作内容：修改了[竖向手动补偿值]--修改前:[4] 修改后:[0] path:HandOffsetOd\r\n');

-- ----------------------------
-- Table structure for wcs_alarm_dic
-- ----------------------------
DROP TABLE IF EXISTS `wcs_alarm_dic`;
CREATE TABLE `wcs_alarm_dic` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `AlarmInfo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SignalDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `DeviceID` int NOT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_alarm_dic
-- ----------------------------
INSERT INTO `wcs_alarm_dic` VALUES ('1', '设备气压不足', 'V8018.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('2', '工1侧推气缸伸出报警', 'V8018.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('3', '工1侧推气缸缩回报警', 'V8018.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('4', '工2侧推气缸伸出报警', 'V8018.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('5', '工2侧推气缸缩回报警', 'V8018.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('6', '竖向测试气缸伸出报警', 'V8018.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('7', '竖向测试气缸缩回报警', 'V8018.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('8', '旋转气缸工1去测试报警', 'V8018.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('9', '旋转气缸工2去测试报警', 'V8019.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('10', '左右测试气缸伸出报警', 'V8019.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('11', '左右测试气缸缩回报警', 'V8019.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('12', '左右升降气缸上升报警', 'V8019.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('13', '左右升降气缸下降报警', 'V8019.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('14', '风扇报警1', 'V8019.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('15', '运行中进料口异常(光栅报警)', 'V8019.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('16', '电柜左门禁报警', 'V8019.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('17', '电柜右门禁报警', 'V8020.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('18', '急停中', 'V8020.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('19', '上机OCV测试超时', 'V8020.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('20', '扫码结果不正确', 'V8020.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('21', '测试NG', 'V8020.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('22', '电池防反', 'V8020.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('23', '预留', 'V8020.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('24', '预留', 'V8020.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('25', '预留', 'V8021.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('26', '预留', 'V8021.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('27', '预留', 'V8021.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('28', '预留', 'V8021.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('29', '预留', 'V8021.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('30', '预留', 'V8021.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('31', '预留', 'V8021.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('32', '预留', 'V8021.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('33', '初始化未完成', 'V8022.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('34', '初始化自动状态', 'V8022.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('35', '左右升降气缸未在上升', 'V8022.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('36', '左右测试气缸未缩回', 'V8022.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('37', '上机禁止移', 'V8022.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('38', '测试结果错', 'V8022.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('39', '上机反馈错误结果超时', 'V8022.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('40', '上机允许移超时', 'V8022.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('41', '上位机测试型号匹配错误', 'V8023.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('42', '预留', 'V8023.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('43', '预留', 'V8023.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('44', '预留', 'V8023.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('45', '预留', 'V8023.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('46', '预留', 'V8023.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('47', '预留', 'V8023.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('48', '预留', 'V8023.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('49', '预留', 'V8024.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('50', '预留', 'V8024.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('51', '预留', 'V8024.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('52', '预留', 'V8024.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('53', '预留', 'V8024.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('54', '预留', 'V8024.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('55', '预留', 'V8024.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('56', '预留', 'V8024.7', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('57', '预留', 'V8025.0', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('58', '预留', 'V8025.1', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('59', '预留', 'V8025.2', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('60', '预留', 'V8025.3', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('61', '预留', 'V8025.4', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('62', '预留', 'V8025.5', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('63', '预留', 'V8025.6', '3');
INSERT INTO `wcs_alarm_dic` VALUES ('64', '预留', 'V8025.7', '3');

-- ----------------------------
-- Table structure for wcs_alarm_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_alarm_h`;
CREATE TABLE `wcs_alarm_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int NOT NULL,
  `AlarmID` int DEFAULT NULL,
  `AlarmInfo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SignalDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `DBLocation` int DEFAULT NULL,
  `StartFlag` int DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int DEFAULT NULL,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_alarm_h
-- ----------------------------
INSERT INTO `wcs_alarm_h` VALUES ('6', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 10:22:45', '2024-11-30 10:23:17');
INSERT INTO `wcs_alarm_h` VALUES ('7', '3', '18', '急停中', 'V8020.1', '9', '1', '1', '2024-11-30 10:22:45', '2024-11-30 10:24:22');
INSERT INTO `wcs_alarm_h` VALUES ('8', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 10:36:44', '2024-11-30 10:54:08');
INSERT INTO `wcs_alarm_h` VALUES ('9', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '1', '2024-11-30 10:54:11', '2024-11-30 11:32:00');
INSERT INTO `wcs_alarm_h` VALUES ('10', '3', '9', '旋转气缸工2去测试报警', 'V8019.0', '16', '1', '1', '2024-11-30 10:54:11', '2024-11-30 11:32:00');
INSERT INTO `wcs_alarm_h` VALUES ('11', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '1', '2024-11-30 11:32:18', '2024-11-30 11:33:00');
INSERT INTO `wcs_alarm_h` VALUES ('12', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 11:43:54', '2024-11-30 11:45:35');
INSERT INTO `wcs_alarm_h` VALUES ('13', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 11:45:37', '2024-11-30 11:47:07');
INSERT INTO `wcs_alarm_h` VALUES ('14', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-11-30 11:55:51', '2024-11-30 11:56:26');
INSERT INTO `wcs_alarm_h` VALUES ('15', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-11-30 11:56:46', '2024-11-30 11:56:50');
INSERT INTO `wcs_alarm_h` VALUES ('16', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-11-30 11:58:02', '2024-11-30 11:59:35');
INSERT INTO `wcs_alarm_h` VALUES ('17', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 13:46:54', '2024-11-30 13:47:13');
INSERT INTO `wcs_alarm_h` VALUES ('18', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-11-30 14:20:21', '2024-11-30 14:21:23');
INSERT INTO `wcs_alarm_h` VALUES ('19', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-11-30 14:21:25', '2024-11-30 14:24:46');
INSERT INTO `wcs_alarm_h` VALUES ('20', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 14:24:49', '2024-11-30 14:25:07');
INSERT INTO `wcs_alarm_h` VALUES ('21', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 14:28:30', '2024-11-30 14:29:26');
INSERT INTO `wcs_alarm_h` VALUES ('22', '3', '8', '旋转气缸工1去测试报警', 'V8018.7', '31', '1', '3', '2024-11-30 14:29:28', '2024-11-30 14:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('23', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 14:52:26', '2024-11-30 14:52:28');
INSERT INTO `wcs_alarm_h` VALUES ('24', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 14:53:39', '2024-11-30 14:53:41');
INSERT INTO `wcs_alarm_h` VALUES ('25', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:10:43', '2024-11-30 15:10:53');
INSERT INTO `wcs_alarm_h` VALUES ('26', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:11:21', '2024-11-30 15:11:52');
INSERT INTO `wcs_alarm_h` VALUES ('27', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:12:45', '2024-11-30 15:15:17');
INSERT INTO `wcs_alarm_h` VALUES ('28', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:15:35', '2024-11-30 15:18:32');
INSERT INTO `wcs_alarm_h` VALUES ('29', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:18:59', '2024-11-30 15:20:15');
INSERT INTO `wcs_alarm_h` VALUES ('30', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 15:23:35', '2024-11-30 15:24:18');
INSERT INTO `wcs_alarm_h` VALUES ('31', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:28:13', '2024-11-30 15:31:13');
INSERT INTO `wcs_alarm_h` VALUES ('32', '3', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-11-30 15:32:36', '2024-11-30 15:35:29');
INSERT INTO `wcs_alarm_h` VALUES ('33', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:35:54', '2024-11-30 15:42:36');
INSERT INTO `wcs_alarm_h` VALUES ('34', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:43:00', '2024-11-30 15:43:42');
INSERT INTO `wcs_alarm_h` VALUES ('35', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:45:42', '2024-11-30 15:52:08');
INSERT INTO `wcs_alarm_h` VALUES ('36', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:58:41', '2024-11-30 15:58:42');
INSERT INTO `wcs_alarm_h` VALUES ('37', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 15:59:10', '2024-11-30 16:02:13');
INSERT INTO `wcs_alarm_h` VALUES ('38', '3', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-11-30 16:05:11', '2024-11-30 16:06:08');
INSERT INTO `wcs_alarm_h` VALUES ('39', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-11-30 16:06:09', '2024-11-30 16:06:15');
INSERT INTO `wcs_alarm_h` VALUES ('40', '3', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-11-30 16:07:58', '2024-11-30 16:11:41');
INSERT INTO `wcs_alarm_h` VALUES ('41', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:13:58', '2024-11-30 16:14:00');
INSERT INTO `wcs_alarm_h` VALUES ('42', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:17:04', '2024-11-30 16:17:06');
INSERT INTO `wcs_alarm_h` VALUES ('43', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:17:13', '2024-11-30 16:17:14');
INSERT INTO `wcs_alarm_h` VALUES ('44', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 16:17:15', '2024-11-30 16:17:16');
INSERT INTO `wcs_alarm_h` VALUES ('45', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:39:02', '2024-11-30 16:39:34');
INSERT INTO `wcs_alarm_h` VALUES ('46', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-11-30 16:47:08', '2024-11-30 16:48:23');
INSERT INTO `wcs_alarm_h` VALUES ('47', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:48:27', '2024-11-30 16:50:43');
INSERT INTO `wcs_alarm_h` VALUES ('48', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:50:45', '2024-11-30 16:52:56');
INSERT INTO `wcs_alarm_h` VALUES ('49', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-11-30 16:52:58', '2024-11-30 16:53:50');
INSERT INTO `wcs_alarm_h` VALUES ('50', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 17:00:32', '2024-11-30 17:00:33');
INSERT INTO `wcs_alarm_h` VALUES ('51', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-11-30 17:06:38', '2024-11-30 17:06:40');
INSERT INTO `wcs_alarm_h` VALUES ('52', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-11-30 17:07:22', '2024-11-30 17:07:26');
INSERT INTO `wcs_alarm_h` VALUES ('53', '3', '1', '设备气压不足', 'V8018.0', '24', '1', '3', '2024-12-02 08:48:44', '2024-12-02 08:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('54', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 08:48:44', '2024-12-02 08:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('55', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 08:48:45', '2024-12-02 08:50:01');
INSERT INTO `wcs_alarm_h` VALUES ('56', '3', '1', '设备气压不足', 'V8018.0', '24', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('57', '3', '10', '左右测试气缸伸出报警', 'V8019.1', '17', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('58', '3', '11', '左右测试气缸缩回报警', 'V8019.2', '18', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('59', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('60', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('61', '3', '37', '上机禁止移', 'V8022.4', '28', '1', '3', '2024-12-02 08:50:23', '2024-12-02 09:02:06');
INSERT INTO `wcs_alarm_h` VALUES ('62', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('63', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('64', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('65', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:02:08', '2024-12-02 09:07:18');
INSERT INTO `wcs_alarm_h` VALUES ('66', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('67', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('68', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('69', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:07:23', '2024-12-02 09:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('70', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('71', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('72', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('73', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:08:40', '2024-12-02 09:10:13');
INSERT INTO `wcs_alarm_h` VALUES ('74', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('75', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('76', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('77', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:10:22', '2024-12-02 09:11:21');
INSERT INTO `wcs_alarm_h` VALUES ('78', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('79', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('80', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('81', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:11:29', '2024-12-02 09:13:50');
INSERT INTO `wcs_alarm_h` VALUES ('82', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('83', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('84', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('85', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:15:47', '2024-12-02 09:18:07');
INSERT INTO `wcs_alarm_h` VALUES ('86', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('87', '3', '18', '急停中', 'V8020.1', '9', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('88', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('89', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '3', '2024-12-02 09:20:12', '2024-12-02 09:54:04');
INSERT INTO `wcs_alarm_h` VALUES ('90', '3', '18', '急停中', 'V8020.1', '9', '1', '1', '2024-12-05 09:47:03', '2024-12-05 09:54:40');
INSERT INTO `wcs_alarm_h` VALUES ('91', '3', '36', '左右测试气缸未缩回', 'V8022.3', '27', '1', '1', '2024-12-05 10:02:18', '2024-12-05 10:03:12');
INSERT INTO `wcs_alarm_h` VALUES ('92', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:16:54', '2024-12-05 10:16:55');
INSERT INTO `wcs_alarm_h` VALUES ('93', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:16:59', '2024-12-05 10:17:00');
INSERT INTO `wcs_alarm_h` VALUES ('94', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:17:01', '2024-12-05 10:17:02');
INSERT INTO `wcs_alarm_h` VALUES ('95', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:17:06', '2024-12-05 10:17:09');
INSERT INTO `wcs_alarm_h` VALUES ('96', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 10:23:47', '2024-12-05 10:24:05');
INSERT INTO `wcs_alarm_h` VALUES ('97', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:24:06', '2024-12-05 10:24:09');
INSERT INTO `wcs_alarm_h` VALUES ('98', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:24:10', '2024-12-05 10:24:11');
INSERT INTO `wcs_alarm_h` VALUES ('99', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 10:41:06', '2024-12-05 10:41:14');
INSERT INTO `wcs_alarm_h` VALUES ('100', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:41:14', '2024-12-05 10:41:15');
INSERT INTO `wcs_alarm_h` VALUES ('101', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:41:16', '2024-12-05 10:41:17');
INSERT INTO `wcs_alarm_h` VALUES ('102', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:44:49', '2024-12-05 10:44:53');
INSERT INTO `wcs_alarm_h` VALUES ('103', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:45:01', '2024-12-05 10:45:02');
INSERT INTO `wcs_alarm_h` VALUES ('104', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:47:52', '2024-12-05 10:47:56');
INSERT INTO `wcs_alarm_h` VALUES ('105', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:47:59', '2024-12-05 10:48:01');
INSERT INTO `wcs_alarm_h` VALUES ('106', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:48:31', '2024-12-05 10:48:34');
INSERT INTO `wcs_alarm_h` VALUES ('107', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 10:51:40', '2024-12-05 10:51:44');
INSERT INTO `wcs_alarm_h` VALUES ('108', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 10:51:44', '2024-12-05 10:51:45');
INSERT INTO `wcs_alarm_h` VALUES ('109', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 10:52:38', '2024-12-05 10:55:31');
INSERT INTO `wcs_alarm_h` VALUES ('110', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:08:06', '2024-12-05 11:08:15');
INSERT INTO `wcs_alarm_h` VALUES ('111', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:15', '2024-12-05 11:08:17');
INSERT INTO `wcs_alarm_h` VALUES ('112', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:18', '2024-12-05 11:08:19');
INSERT INTO `wcs_alarm_h` VALUES ('113', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:22', '2024-12-05 11:08:25');
INSERT INTO `wcs_alarm_h` VALUES ('114', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:31', '2024-12-05 11:08:32');
INSERT INTO `wcs_alarm_h` VALUES ('115', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:35', '2024-12-05 11:08:36');
INSERT INTO `wcs_alarm_h` VALUES ('116', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:42', '2024-12-05 11:08:43');
INSERT INTO `wcs_alarm_h` VALUES ('117', '3', '15', '运行中进料口异常', 'V8019.6', '22', '1', '1', '2024-12-05 11:08:44', '2024-12-05 11:08:45');
INSERT INTO `wcs_alarm_h` VALUES ('118', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:13:18', '2024-12-05 11:13:22');
INSERT INTO `wcs_alarm_h` VALUES ('119', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:15:45', '2024-12-05 11:15:55');
INSERT INTO `wcs_alarm_h` VALUES ('120', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:24:00', '2024-12-05 11:24:08');
INSERT INTO `wcs_alarm_h` VALUES ('121', '3', '35', '左右升降气缸未在上升', 'V8022.2', '26', '1', '1', '2024-12-05 11:24:14', '2024-12-05 11:24:42');
INSERT INTO `wcs_alarm_h` VALUES ('122', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:25:38', '2024-12-05 11:26:01');
INSERT INTO `wcs_alarm_h` VALUES ('123', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:28:31', '2024-12-05 11:29:37');
INSERT INTO `wcs_alarm_h` VALUES ('124', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:29:44', '2024-12-05 11:29:46');
INSERT INTO `wcs_alarm_h` VALUES ('125', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:30:55', '2024-12-05 11:31:04');
INSERT INTO `wcs_alarm_h` VALUES ('126', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:37:51', '2024-12-05 11:40:39');
INSERT INTO `wcs_alarm_h` VALUES ('127', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:40:46', '2024-12-05 11:41:20');
INSERT INTO `wcs_alarm_h` VALUES ('128', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 11:49:12', '2024-12-05 11:49:40');
INSERT INTO `wcs_alarm_h` VALUES ('129', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:54:31', '2024-12-05 11:56:29');
INSERT INTO `wcs_alarm_h` VALUES ('130', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 11:57:58', '2024-12-05 13:36:13');
INSERT INTO `wcs_alarm_h` VALUES ('131', '3', '1', '设备气压不足', 'V8018.0', '24', '1', '1', '2024-12-05 13:36:19', '2024-12-05 13:38:17');
INSERT INTO `wcs_alarm_h` VALUES ('132', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '3', '2024-12-05 13:36:19', '2024-12-05 13:40:49');
INSERT INTO `wcs_alarm_h` VALUES ('133', '3', '18', '急停中', 'V8020.1', '9', '1', '1', '2024-12-05 13:36:19', '2024-12-05 13:36:31');
INSERT INTO `wcs_alarm_h` VALUES ('134', '3', '3', '工1侧推气缸缩回报警', 'V8018.2', '26', '1', '1', '2024-12-05 13:37:01', '2024-12-05 13:38:17');
INSERT INTO `wcs_alarm_h` VALUES ('135', '3', '4', '工2侧推气缸伸出报警', 'V8018.3', '27', '1', '1', '2024-12-05 13:37:01', '2024-12-05 13:38:17');
INSERT INTO `wcs_alarm_h` VALUES ('136', '3', '17', '电柜右门禁报警', 'V8020.0', '8', '1', '1', '2024-12-05 13:41:30', '2024-12-05 13:42:48');
INSERT INTO `wcs_alarm_h` VALUES ('137', '3', '3', '工1侧推气缸缩回报警', 'V8018.2', '26', '1', '3', '2024-12-05 13:43:02', '2024-12-05 13:49:23');
INSERT INTO `wcs_alarm_h` VALUES ('138', '3', '4', '工2侧推气缸伸出报警', 'V8018.3', '27', '1', '3', '2024-12-05 13:43:02', '2024-12-05 13:49:23');
INSERT INTO `wcs_alarm_h` VALUES ('139', '3', '2', '工1侧推气缸伸出报警', 'V8018.1', '25', '1', '3', '2024-12-05 13:49:58', '2024-12-05 13:50:10');
INSERT INTO `wcs_alarm_h` VALUES ('140', '3', '5', '工2侧推气缸缩回报警', 'V8018.4', '28', '1', '3', '2024-12-05 13:49:58', '2024-12-05 13:50:10');
INSERT INTO `wcs_alarm_h` VALUES ('141', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '3', '2024-12-05 13:53:18', '2024-12-05 13:56:35');
INSERT INTO `wcs_alarm_h` VALUES ('142', '3', '19', '上机OCV测试超时', 'V8020.2', '10', '1', '1', '2024-12-05 13:56:44', '2024-12-05 13:56:48');
INSERT INTO `wcs_alarm_h` VALUES ('143', '3', '21', '测试NG', 'V8020.4', '12', '1', '3', '2024-12-05 13:56:51', '2024-12-05 14:00:08');
INSERT INTO `wcs_alarm_h` VALUES ('144', '3', '3', '工1侧推气缸缩回报警', 'V8018.2', '26', '1', '1', '2024-12-05 14:00:27', '2024-12-05 14:01:03');
INSERT INTO `wcs_alarm_h` VALUES ('145', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:18', '2024-12-05 15:12:22');
INSERT INTO `wcs_alarm_h` VALUES ('146', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:24', '2024-12-05 15:12:24');
INSERT INTO `wcs_alarm_h` VALUES ('147', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:26', '2024-12-05 15:12:27');
INSERT INTO `wcs_alarm_h` VALUES ('148', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:29', '2024-12-05 15:12:30');
INSERT INTO `wcs_alarm_h` VALUES ('149', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:31', '2024-12-05 15:12:31');
INSERT INTO `wcs_alarm_h` VALUES ('150', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:33', '2024-12-05 15:12:39');
INSERT INTO `wcs_alarm_h` VALUES ('151', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:12:46', '2024-12-05 15:12:52');
INSERT INTO `wcs_alarm_h` VALUES ('152', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:13:00', '2024-12-05 15:16:05');
INSERT INTO `wcs_alarm_h` VALUES ('153', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:07', '2024-12-05 15:16:14');
INSERT INTO `wcs_alarm_h` VALUES ('154', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:19', '2024-12-05 15:16:24');
INSERT INTO `wcs_alarm_h` VALUES ('155', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:25', '2024-12-05 15:16:29');
INSERT INTO `wcs_alarm_h` VALUES ('156', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:31', '2024-12-05 15:16:36');
INSERT INTO `wcs_alarm_h` VALUES ('157', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:46', '2024-12-05 15:16:48');
INSERT INTO `wcs_alarm_h` VALUES ('158', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:48', '2024-12-05 15:16:52');
INSERT INTO `wcs_alarm_h` VALUES ('159', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:54', '2024-12-05 15:16:55');
INSERT INTO `wcs_alarm_h` VALUES ('160', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:56', '2024-12-05 15:16:57');
INSERT INTO `wcs_alarm_h` VALUES ('161', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:16:58', '2024-12-05 15:16:59');
INSERT INTO `wcs_alarm_h` VALUES ('162', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:17:07', '2024-12-05 15:22:59');
INSERT INTO `wcs_alarm_h` VALUES ('163', '3', '21', '测试NG', 'V8020.4', '12', '1', '1', '2024-12-05 15:26:50', '2024-12-05 15:28:00');
INSERT INTO `wcs_alarm_h` VALUES ('164', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:36:54', '2024-12-05 15:37:06');
INSERT INTO `wcs_alarm_h` VALUES ('165', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:18', '2024-12-05 15:37:20');
INSERT INTO `wcs_alarm_h` VALUES ('166', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:41', '2024-12-05 15:37:42');
INSERT INTO `wcs_alarm_h` VALUES ('167', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:43', '2024-12-05 15:37:44');
INSERT INTO `wcs_alarm_h` VALUES ('168', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:51', '2024-12-05 15:37:53');
INSERT INTO `wcs_alarm_h` VALUES ('169', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:54', '2024-12-05 15:37:57');
INSERT INTO `wcs_alarm_h` VALUES ('170', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:37:59', '2024-12-05 15:38:00');
INSERT INTO `wcs_alarm_h` VALUES ('171', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:38:05', '2024-12-05 15:38:57');
INSERT INTO `wcs_alarm_h` VALUES ('172', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:40:12', '2024-12-05 15:40:15');
INSERT INTO `wcs_alarm_h` VALUES ('173', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:40:25', '2024-12-05 15:40:43');
INSERT INTO `wcs_alarm_h` VALUES ('174', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:40:46', '2024-12-05 15:43:57');
INSERT INTO `wcs_alarm_h` VALUES ('175', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:44:01', '2024-12-05 15:44:14');
INSERT INTO `wcs_alarm_h` VALUES ('176', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:44:16', '2024-12-05 15:44:23');
INSERT INTO `wcs_alarm_h` VALUES ('177', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:44:25', '2024-12-05 15:45:06');
INSERT INTO `wcs_alarm_h` VALUES ('178', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:45:08', '2024-12-05 15:45:31');
INSERT INTO `wcs_alarm_h` VALUES ('179', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:50:37', '2024-12-05 15:50:45');
INSERT INTO `wcs_alarm_h` VALUES ('180', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:50:47', '2024-12-05 15:50:51');
INSERT INTO `wcs_alarm_h` VALUES ('181', '3', '15', '运行中进料口异常(光栅报警)', 'V8019.6', '22', '1', '1', '2024-12-05 15:51:32', '2024-12-05 15:51:33');

-- ----------------------------
-- Table structure for wcs_break_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_break_h`;
CREATE TABLE `wcs_break_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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

-- ----------------------------
-- Table structure for wcs_break_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_break_test`;
CREATE TABLE `wcs_break_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_break_test
-- ----------------------------
INSERT INTO `wcs_break_test` VALUES ('1', '1', '', '1', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('2', '1', '', '2', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('3', '1', '', '3', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('4', '1', '', '4', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('5', '1', '', '5', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('6', '1', '', '6', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('7', '1', '', '7', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('8', '1', '', '8', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('9', '1', '', '9', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('10', '1', '', '10', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('11', '1', '', '11', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('12', '1', '', '12', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('13', '1', '', '13', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('14', '1', '', '14', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('15', '1', '', '15', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('16', '1', '', '16', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('17', '1', '', '17', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('18', '1', '', '18', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('19', '1', '', '19', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('20', '1', '', '20', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('21', '1', '', '21', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('22', '1', '', '22', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('23', '1', '', '23', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('24', '1', '', '24', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('25', '1', '', '25', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('26', '1', '', '26', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('27', '1', '', '27', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('28', '1', '', '28', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('29', '1', '', '29', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('30', '1', '', '30', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('31', '1', '', '31', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('32', '1', '', '32', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('33', '1', '', '33', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('34', '1', '', '34', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('35', '1', '', '35', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('36', '1', '', '36', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES ('37', '2', 'TestCode2', '1', 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('38', '2', 'TestCode2', '2', 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('39', '2', 'TestCode2', '3', 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('40', '2', 'TestCode2', '4', 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('41', '2', 'TestCode2', '5', 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('42', '2', 'TestCode2', '6', 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('43', '2', 'TestCode2', '7', 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('44', '2', 'TestCode2', '8', 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('45', '2', 'TestCode2', '9', 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('46', '2', 'TestCode2', '10', 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('47', '2', 'TestCode2', '11', 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('48', '2', 'TestCode2', '12', 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('49', '2', 'TestCode2', '13', 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('50', '2', 'TestCode2', '14', 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('51', '2', 'TestCode2', '15', 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('52', '2', 'TestCode2', '16', 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('53', '2', 'TestCode2', '17', 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('54', '2', 'TestCode2', '18', 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('55', '2', 'TestCode2', '19', 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('56', '2', 'TestCode2', '20', 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('57', '2', 'TestCode2', '21', 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('58', '2', 'TestCode2', '22', 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('59', '2', '', '23', '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_break_test` VALUES ('60', '2', '', '24', '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_break_test` VALUES ('61', '2', '', '25', '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_break_test` VALUES ('62', '2', '', '26', '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_break_test` VALUES ('63', '2', 'TestCode2', '27', 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('64', '2', 'TestCode2', '28', 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('65', '2', 'TestCode2', '29', 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('66', '2', '', '30', '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_break_test` VALUES ('67', '2', '', '31', '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_break_test` VALUES ('68', '2', 'TestCode2', '32', 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('69', '2', 'TestCode2', '33', 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('70', '2', 'TestCode2', '34', 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('71', '2', 'TestCode2', '35', 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('72', '2', 'TestCode2', '36', 'testcode20250122082136', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES ('73', '3', '', '1', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('74', '3', '', '2', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('75', '3', '', '3', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('76', '3', '', '4', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('77', '3', '', '5', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('78', '3', '', '6', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('79', '3', '', '7', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('80', '3', '', '8', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('81', '3', '', '9', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('82', '3', '', '10', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('83', '3', '', '11', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('84', '3', '', '12', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('85', '3', '', '13', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('86', '3', '', '14', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('87', '3', '', '15', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('88', '3', '', '16', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('89', '3', '', '17', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('90', '3', '', '18', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('91', '3', '', '19', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('92', '3', '', '20', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('93', '3', '', '21', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('94', '3', '', '22', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('95', '3', '', '23', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('96', '3', '', '24', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('97', '3', '', '25', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('98', '3', '', '26', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('99', '3', '', '27', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('100', '3', '', '28', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('101', '3', '', '29', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('102', '3', '', '30', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('103', '3', '', '31', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('104', '3', '', '32', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('105', '3', '', '33', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('106', '3', '', '34', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('107', '3', '', '35', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES ('108', '3', '', '36', '', '0', '2025-01-22 08:40:39');

-- ----------------------------
-- Table structure for wcs_capacitybreak_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitybreak_h`;
CREATE TABLE `wcs_capacitybreak_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitybreak_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_capacitybreak_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitybreak_test`;
CREATE TABLE `wcs_capacitybreak_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitybreak_test
-- ----------------------------
INSERT INTO `wcs_capacitybreak_test` VALUES ('1', '1', '', '1', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('2', '1', '', '2', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('3', '1', '', '3', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('4', '1', '', '4', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('5', '1', '', '5', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('6', '1', '', '6', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('7', '1', '', '7', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('8', '1', '', '8', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('9', '1', '', '9', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('10', '1', '', '10', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('11', '1', '', '11', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('12', '1', '', '12', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('13', '1', '', '13', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('14', '1', '', '14', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('15', '1', '', '15', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('16', '1', '', '16', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('17', '1', '', '17', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('18', '1', '', '18', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('19', '1', '', '19', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('20', '1', '', '20', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('21', '1', '', '21', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('22', '1', '', '22', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('23', '1', '', '23', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('24', '1', '', '24', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('25', '1', '', '25', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('26', '1', '', '26', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('27', '1', '', '27', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('28', '1', '', '28', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('29', '1', '', '29', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('30', '1', '', '30', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('31', '1', '', '31', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('32', '1', '', '32', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('33', '1', '', '33', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('34', '1', '', '34', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('35', '1', '', '35', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('36', '1', '', '36', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES ('37', '2', 'TestCode2', '1', 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('38', '2', 'TestCode2', '2', 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('39', '2', 'TestCode2', '3', 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('40', '2', 'TestCode2', '4', 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('41', '2', 'TestCode2', '5', 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('42', '2', 'TestCode2', '6', 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('43', '2', 'TestCode2', '7', 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('44', '2', 'TestCode2', '8', 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('45', '2', 'TestCode2', '9', 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('46', '2', 'TestCode2', '10', 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('47', '2', 'TestCode2', '11', 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('48', '2', 'TestCode2', '12', 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('49', '2', 'TestCode2', '13', 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('50', '2', 'TestCode2', '14', 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('51', '2', 'TestCode2', '15', 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('52', '2', 'TestCode2', '16', 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('53', '2', 'TestCode2', '17', 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('54', '2', 'TestCode2', '18', 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('55', '2', 'TestCode2', '19', 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('56', '2', 'TestCode2', '20', 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('57', '2', 'TestCode2', '21', 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('58', '2', 'TestCode2', '22', 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('59', '2', '', '23', '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_capacitybreak_test` VALUES ('60', '2', '', '24', '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('61', '2', '', '25', '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_capacitybreak_test` VALUES ('62', '2', '', '26', '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_capacitybreak_test` VALUES ('63', '2', 'TestCode2', '27', 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('64', '2', 'TestCode2', '28', 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('65', '2', 'TestCode2', '29', 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('66', '2', '', '30', '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_capacitybreak_test` VALUES ('67', '2', '', '31', '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_capacitybreak_test` VALUES ('68', '2', 'TestCode2', '32', 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('69', '2', 'TestCode2', '33', 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('70', '2', 'TestCode2', '34', 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('71', '2', 'TestCode2', '35', 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('72', '2', 'TestCode2', '36', 'testcode20250122082136', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES ('73', '3', '', '1', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('74', '3', '', '2', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('75', '3', '', '3', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('76', '3', '', '4', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('77', '3', '', '5', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('78', '3', '', '6', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('79', '3', '', '7', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('80', '3', '', '8', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('81', '3', '', '9', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('82', '3', '', '10', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('83', '3', '', '11', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('84', '3', '', '12', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('85', '3', '', '13', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('86', '3', '', '14', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('87', '3', '', '15', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('88', '3', '', '16', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('89', '3', '', '17', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('90', '3', '', '18', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('91', '3', '', '19', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('92', '3', '', '20', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('93', '3', '', '21', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('94', '3', '', '22', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('95', '3', '', '23', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('96', '3', '', '24', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('97', '3', '', '25', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('98', '3', '', '26', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('99', '3', '', '27', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('100', '3', '', '28', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('101', '3', '', '29', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('102', '3', '', '30', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('103', '3', '', '31', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('104', '3', '', '32', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('105', '3', '', '33', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('106', '3', '', '34', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('107', '3', '', '35', '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES ('108', '3', '', '36', '', '0', '2025-01-22 08:40:39');

-- ----------------------------
-- Table structure for wcs_capacitystacking_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitystacking_h`;
CREATE TABLE `wcs_capacitystacking_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitystacking_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_capacitystacking_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitystacking_test`;
CREATE TABLE `wcs_capacitystacking_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：组盘、2：组盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitystacking_test
-- ----------------------------
INSERT INTO `wcs_capacitystacking_test` VALUES ('1', '1', 'AC010001000124271', '1', '0ALCESJ23KD00DCBPM000131', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('2', '1', 'AC010001000124271', '2', '0ALCESJ23KD00DCBPM000132', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('3', '1', 'AC010001000124271', '3', '0ALCESJ23KD00DC9Y0040235', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('4', '1', 'AC010001000124271', '4', '0ALCESJ23KD00DCBPM000155', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('5', '1', 'AC010001000124271', '5', '0ALCESJ23KD00DCBPM000161', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('6', '1', 'AC010001000124271', '6', '0ALCESJ23KD00DCBPM000015', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('7', '1', 'AC010001000124271', '7', '0ALCESJ23KD00DCBPM000164', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('8', '1', 'AC010001000124271', '8', '0ALCESJ23KD00DCBNM040166', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('9', '1', 'AC010001000124271', '9', '0ALCESJ23KD00DCBPM000152', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('10', '1', 'AC010001000124271', '10', '0ALCESJ23KD00DCBNM040093', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('11', '1', 'AC010001000124271', '11', '0ALCESJ23KD00DCBNM040076', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('12', '1', 'AC010001000124271', '12', '0ALCESJ23KD00DCB1M040232', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('13', '1', 'AC010001000124271', '13', '0ALCESJ23KD00DD1C0040215', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('14', '1', 'AC010001000124271', '14', '0ALCESJ23KD00DCBPM000158', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('15', '1', 'AC010001000124271', '15', '0ALCESJ23KD00DCBPM000061', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('16', '1', 'AC010001000124271', '16', '0ALCESJ23KD00DCCBL040207', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('17', '1', 'AC010001000124271', '17', '0ALCESJ23KD00DCBPM000163', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('18', '1', 'AC010001000124271', '18', '0ALCESJ23KD00DCBPM000141', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('19', '1', 'AC010001000124271', '19', '0ALCESJ23KD00DCAEM040187', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('20', '1', 'AC010001000124271', '20', '0ALCESJ23KD00DCBPM000056', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('21', '1', 'AC010001000124271', '21', '0ALCESJ23KD00DCBPM000148', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('22', '1', 'AC010001000124271', '22', '0ALCESJ23KD00DCBPM000162', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('23', '1', 'AC010001000124271', '23', '0ALCESJ23KD00DCBNM040204', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('24', '1', 'AC010001000124271', '24', '0ALCESJ23KD00DCC3ML40476', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('25', '1', 'AC010001000124271', '25', '0ALCESJ23KD00DCBPM000062', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('26', '1', 'AC010001000124271', '26', '0ALCESJ23KD00DCCBL040208', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('27', '1', 'AC010001000124271', '27', '0ALCESJ23KD00DCBPM000193', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('28', '1', 'AC010001000124271', '28', '0ALCESJ23KD00DCBPM000142', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('29', '1', 'AC010001000124271', '29', '0ALCESJ23KD00DCAEM040188', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('30', '1', 'AC010001000124271', '30', '0ALCESJ23KD00DCBPM000057', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('31', '1', 'AC010001000124271', '31', '0ALCESJ23KD00DCBPM000149', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('32', '1', 'AC010001000124271', '32', '0ALCESJ23KD00DCBPM000165', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('33', '1', 'AC010001000124271', '33', '0ALCESJ23KD00DCBNM040205', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('34', '1', 'AC010001000124271', '34', '0ALCESJ23KD00DCC3ML40477', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('35', '1', 'AC010001000124271', '35', '0ALCESJ23KD00DCBPM000063', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('36', '1', 'AC010001000124271', '36', '0ALCESJ23KD00DCCBL040209', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES ('37', '2', '', '1', '123', '1', '2024-12-26 13:45:18');
INSERT INTO `wcs_capacitystacking_test` VALUES ('38', '2', '', '2', '456', '1', '2024-12-26 13:46:35');
INSERT INTO `wcs_capacitystacking_test` VALUES ('39', '2', '', '3', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('40', '2', '', '4', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('41', '2', '', '5', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('42', '2', '', '6', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('43', '2', '', '7', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('44', '2', '', '8', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('45', '2', '', '9', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('46', '2', '', '10', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('47', '2', '', '11', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('48', '2', '', '12', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('49', '2', '', '13', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('50', '2', '', '14', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('51', '2', '', '15', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('52', '2', '', '16', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('53', '2', '', '17', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('54', '2', '', '18', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('55', '2', '', '19', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('56', '2', '', '20', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('57', '2', '', '21', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('58', '2', '', '22', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('59', '2', '', '23', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('60', '2', '', '24', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('61', '2', '', '25', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('62', '2', '', '26', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('63', '2', '', '27', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('64', '2', '', '28', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('65', '2', '', '29', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('66', '2', '', '30', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('67', '2', '', '31', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('68', '2', '', '32', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('69', '2', '', '33', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('70', '2', '', '34', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('71', '2', '', '35', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES ('72', '2', '', '36', '', '0', '2024-12-24 11:12:01');

-- ----------------------------
-- Table structure for wcs_device_config_detail
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_config_detail`;
CREATE TABLE `wcs_device_config_detail` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ConfigType` tinyint DEFAULT NULL,
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ConfigData` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_device_config_detail
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_device_production_log
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_production_log`;
CREATE TABLE `wcs_device_production_log` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int DEFAULT NULL,
  `OperationTime` datetime DEFAULT NULL,
  `OperationType` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Count` int DEFAULT NULL,
  `Result` int DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
INSERT INTO `wcs_device_production_log` VALUES ('39', '0', '2025-03-04 11:12:50', 'TestOCV', '1', '1');

-- ----------------------------
-- Table structure for wcs_device_type
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_type`;
CREATE TABLE `wcs_device_type` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '设备ID',
  `DeviceType` int DEFAULT NULL COMMENT '设备类型 1拆2组3OCV',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_device_type
-- ----------------------------
INSERT INTO `wcs_device_type` VALUES ('1', '1', '1');
INSERT INTO `wcs_device_type` VALUES ('2', '2', '2');
INSERT INTO `wcs_device_type` VALUES ('3', '3', '3');
INSERT INTO `wcs_device_type` VALUES ('4', '4', '3');

-- ----------------------------
-- Table structure for wcs_dic_alarm
-- ----------------------------
DROP TABLE IF EXISTS `wcs_dic_alarm`;
CREATE TABLE `wcs_dic_alarm` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `AlarmName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SinganlDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `DBLocation` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `StartFlag` int DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int DEFAULT NULL,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_dic_alarm
-- ----------------------------
INSERT INTO `wcs_dic_alarm` VALUES ('1', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('2', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('3', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('4', null, null, null, null, null, null, null);
INSERT INTO `wcs_dic_alarm` VALUES ('5', null, null, null, null, null, null, null);

-- ----------------------------
-- Table structure for wcs_grade_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_grade_test`;
CREATE TABLE `wcs_grade_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：托盘1、2：托盘2、3：托盘3···）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=145 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_grade_test
-- ----------------------------
INSERT INTO `wcs_grade_test` VALUES ('1', '1', ' ', '1', ' ', '0', '2025-01-03 08:54:16');
INSERT INTO `wcs_grade_test` VALUES ('2', '1', ' ', '2', ' ', '0', '2025-01-03 08:55:16');
INSERT INTO `wcs_grade_test` VALUES ('3', '1', '', '3', '', '0', '2025-01-03 08:56:00');
INSERT INTO `wcs_grade_test` VALUES ('4', '1', '', '4', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('5', '1', '', '5', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('6', '1', '', '6', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('7', '1', '', '7', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('8', '1', '', '8', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('9', '1', '', '9', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('10', '1', '', '10', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('11', '1', '', '11', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('12', '1', '', '12', '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES ('13', '1', '', '13', '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES ('14', '1', '', '14', '', '0', '2025-01-03 09:07:00');
INSERT INTO `wcs_grade_test` VALUES ('15', '1', '', '15', '', '0', '2025-01-03 09:08:00');
INSERT INTO `wcs_grade_test` VALUES ('16', '1', '', '16', '', '0', '2025-01-03 09:09:00');
INSERT INTO `wcs_grade_test` VALUES ('17', '1', '', '17', '', '0', '2025-01-03 09:10:00');
INSERT INTO `wcs_grade_test` VALUES ('18', '1', '', '18', '', '0', '2025-01-03 09:11:00');
INSERT INTO `wcs_grade_test` VALUES ('19', '1', '', '19', '', '0', '2025-01-03 09:12:00');
INSERT INTO `wcs_grade_test` VALUES ('20', '1', '', '20', '', '0', '2025-01-03 09:13:00');
INSERT INTO `wcs_grade_test` VALUES ('21', '1', '', '21', '', '0', '2025-01-03 09:14:00');
INSERT INTO `wcs_grade_test` VALUES ('22', '1', '', '22', '', '0', '2025-01-03 09:15:00');
INSERT INTO `wcs_grade_test` VALUES ('23', '1', '', '23', '', '0', '2025-01-03 09:16:00');
INSERT INTO `wcs_grade_test` VALUES ('24', '1', '', '24', '', '0', '2025-01-03 09:17:00');
INSERT INTO `wcs_grade_test` VALUES ('25', '1', '', '25', '', '0', '2025-01-03 09:18:00');
INSERT INTO `wcs_grade_test` VALUES ('26', '1', '', '26', '', '0', '2025-01-03 09:19:00');
INSERT INTO `wcs_grade_test` VALUES ('27', '1', '', '27', '', '0', '2025-01-03 09:20:00');
INSERT INTO `wcs_grade_test` VALUES ('28', '1', '', '28', '', '0', '2025-01-03 09:21:00');
INSERT INTO `wcs_grade_test` VALUES ('29', '1', '', '29', '', '0', '2025-01-03 09:22:00');
INSERT INTO `wcs_grade_test` VALUES ('30', '1', '', '30', '', '0', '2025-01-03 09:23:00');
INSERT INTO `wcs_grade_test` VALUES ('31', '1', '', '31', '', '0', '2025-01-03 09:24:00');
INSERT INTO `wcs_grade_test` VALUES ('32', '1', '', '32', '', '0', '2025-01-03 09:25:00');
INSERT INTO `wcs_grade_test` VALUES ('33', '1', '', '33', '', '0', '2025-01-03 09:26:00');
INSERT INTO `wcs_grade_test` VALUES ('34', '1', '', '34', '', '0', '2025-01-03 09:27:00');
INSERT INTO `wcs_grade_test` VALUES ('35', '1', '', '35', '', '0', '2025-01-03 09:28:00');
INSERT INTO `wcs_grade_test` VALUES ('36', '1', '', '36', '', '0', '2025-01-03 09:29:00');
INSERT INTO `wcs_grade_test` VALUES ('37', '2', ' ', '1', ' ', '0', '2025-01-03 08:56:25');
INSERT INTO `wcs_grade_test` VALUES ('38', '2', ' ', '2', ' ', '0', '2025-01-03 08:56:36');
INSERT INTO `wcs_grade_test` VALUES ('39', '2', '', '3', '', '0', '2025-01-03 08:56:00');
INSERT INTO `wcs_grade_test` VALUES ('40', '2', '', '4', '', '0', '2025-01-03 08:56:00');
INSERT INTO `wcs_grade_test` VALUES ('41', '2', '', '5', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('42', '2', '', '6', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('43', '2', '', '7', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('44', '2', '', '8', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('45', '2', '', '9', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('46', '2', '', '10', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('47', '2', '', '11', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('48', '2', '', '12', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('49', '2', '', '13', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('50', '2', '', '14', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('51', '2', '', '15', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('52', '2', '', '16', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('53', '2', '', '17', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('54', '2', '', '18', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('55', '2', '', '19', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('56', '2', '', '20', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('57', '2', '', '21', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('58', '2', '', '22', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('59', '2', '', '23', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('60', '2', '', '24', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('61', '2', '', '25', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('62', '2', '', '26', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('63', '2', '', '27', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('64', '2', '', '28', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('65', '2', '', '29', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('66', '2', '', '30', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('67', '2', '', '31', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('68', '2', '', '32', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('69', '2', '', '33', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('70', '2', '', '34', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('71', '2', '', '35', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('72', '2', '', '36', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('73', '3', ' ', '1', ' ', '0', '2025-01-03 08:57:28');
INSERT INTO `wcs_grade_test` VALUES ('74', '3', ' ', '2', ' ', '0', '2025-01-03 08:57:40');
INSERT INTO `wcs_grade_test` VALUES ('75', '3', '', '3', '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES ('76', '3', '', '4', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('77', '3', '', '5', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('78', '3', '', '6', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('79', '3', '', '7', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('80', '3', '', '8', '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES ('81', '3', '', '9', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('82', '3', '', '10', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('83', '3', '', '11', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('84', '3', '', '12', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('85', '3', '', '13', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('86', '3', '', '14', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('87', '3', '', '15', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('88', '3', '', '16', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('89', '3', '', '17', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('90', '3', '', '18', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('91', '3', '', '19', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('92', '3', '', '20', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('93', '3', '', '21', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('94', '3', '', '22', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('95', '3', '', '23', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('96', '3', '', '24', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('97', '3', '', '25', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('98', '3', '', '26', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('99', '3', '', '27', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('100', '3', '', '28', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('101', '3', '', '29', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('102', '3', '', '30', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('103', '3', '', '31', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('104', '3', '', '32', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('105', '3', '', '33', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('106', '3', '', '34', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('107', '3', '', '35', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('108', '3', '', '36', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('109', '4', ' ', '1', ' ', '0', '2025-01-03 08:59:12');
INSERT INTO `wcs_grade_test` VALUES ('110', '4', ' ', '2', ' ', '0', '2025-01-03 08:59:25');
INSERT INTO `wcs_grade_test` VALUES ('111', '4', '', '3', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('112', '4', '', '4', '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES ('113', '4', '', '5', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('114', '4', '', '6', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('115', '4', '', '7', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('116', '4', '', '8', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('117', '4', '', '9', '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES ('118', '4', '', '10', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('119', '4', '', '11', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('120', '4', '', '12', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('121', '4', '', '13', '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES ('122', '4', '', '14', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('123', '4', '', '15', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('124', '4', '', '16', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('125', '4', '', '17', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('126', '4', '', '18', '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES ('127', '4', '', '19', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('128', '4', '', '20', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('129', '4', '', '21', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('130', '4', '', '22', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('131', '4', '', '23', '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES ('132', '4', '', '24', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('133', '4', '', '25', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('134', '4', '', '26', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('135', '4', '', '27', '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES ('136', '4', '', '28', '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES ('137', '4', '', '29', '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES ('138', '4', '', '30', '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES ('139', '4', '', '31', '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES ('140', '4', '', '32', '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES ('141', '4', '', '33', '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES ('142', '4', '', '34', '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES ('143', '4', '', '35', '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES ('144', '4', '', '36', '', '0', '2025-01-03 09:06:00');

-- ----------------------------
-- Table structure for wcs_key_value_config
-- ----------------------------
DROP TABLE IF EXISTS `wcs_key_value_config`;
CREATE TABLE `wcs_key_value_config` (
  `ID` int DEFAULT NULL,
  `DeviceId` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ConfigKey` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ConfigValue` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_key_value_config
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocvsort_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocvsort_h`;
CREATE TABLE `wcs_ocvsort_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_ocvsort_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocvsort_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocvsort_test`;
CREATE TABLE `wcs_ocvsort_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：分选盘1、2：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_ocvsort_test
-- ----------------------------
INSERT INTO `wcs_ocvsort_test` VALUES ('1', '1', '', '1', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('2', '1', '', '2', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('3', '1', '', '3', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('4', '1', '', '4', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('5', '1', '', '5', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('6', '1', '', '6', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('7', '1', '', '7', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('8', '1', '', '8', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('9', '1', '', '9', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('10', '1', '', '10', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('11', '1', '', '11', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('12', '1', '', '12', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('13', '1', '', '13', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('14', '1', '', '14', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('15', '1', '', '15', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('16', '1', '', '16', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('17', '1', '', '17', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('18', '1', '', '18', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('19', '1', '', '19', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('20', '1', '', '20', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('21', '1', '', '21', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('22', '1', '', '22', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('23', '1', '', '23', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('24', '1', '', '24', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('25', '1', '', '25', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('26', '1', '', '26', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('27', '1', '', '27', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('28', '1', '', '28', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('29', '1', '', '29', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('30', '1', '', '30', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('31', '1', '', '31', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('32', '1', '', '32', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('33', '1', '', '33', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('34', '1', '', '34', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('35', '1', '', '35', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('36', '1', '', '36', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES ('37', '2', 'TestCode2', '1', 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('38', '2', 'TestCode2', '2', 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('39', '2', 'TestCode2', '3', 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('40', '2', 'TestCode2', '4', 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('41', '2', 'TestCode2', '5', 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('42', '2', 'TestCode2', '6', 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('43', '2', 'TestCode2', '7', 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('44', '2', 'TestCode2', '8', 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('45', '2', 'TestCode2', '9', 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('46', '2', 'TestCode2', '10', 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('47', '2', 'TestCode2', '11', 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('48', '2', 'TestCode2', '12', 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('49', '2', 'TestCode2', '13', 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('50', '2', 'TestCode2', '14', 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('51', '2', 'TestCode2', '15', 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('52', '2', 'TestCode2', '16', 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('53', '2', 'TestCode2', '17', 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('54', '2', 'TestCode2', '18', 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('55', '2', 'TestCode2', '19', 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('56', '2', 'TestCode2', '20', 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('57', '2', 'TestCode2', '21', 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('58', '2', 'TestCode2', '22', 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('59', '2', '', '23', '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_ocvsort_test` VALUES ('60', '2', '', '24', '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('61', '2', '', '25', '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_ocvsort_test` VALUES ('62', '2', '', '26', '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_ocvsort_test` VALUES ('63', '2', 'TestCode2', '27', 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('64', '2', 'TestCode2', '28', 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('65', '2', 'TestCode2', '29', 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('66', '2', '', '30', '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_ocvsort_test` VALUES ('67', '2', '', '31', '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_ocvsort_test` VALUES ('68', '2', 'TestCode2', '32', 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('69', '2', 'TestCode2', '33', 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('70', '2', 'TestCode2', '34', 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('71', '2', 'TestCode2', '35', 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('72', '2', 'TestCode2', '36', 'testcode20250122082136', '6', '2025-01-22 08:21:45');

-- ----------------------------
-- Table structure for wcs_ocv_master
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master`;
CREATE TABLE `wcs_ocv_master` (
  `ID` int NOT NULL,
  `MasterType` int DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `StandardValue` float DEFAULT NULL,
  `TestValue` float DEFAULT NULL,
  `ErrorSet` float DEFAULT NULL,
  `AcutalError` float DEFAULT NULL,
  `TestReuslt` int DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `OffSet` float DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
  `ID` int NOT NULL AUTO_INCREMENT,
  `MasterType` int DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `StandardValue` float DEFAULT NULL,
  `TestValue` float DEFAULT NULL,
  `ErrorSet` float DEFAULT NULL,
  `AcutalError` float DEFAULT NULL,
  `TestReuslt` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `OffSet` float DEFAULT NULL,
  `InsertTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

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
INSERT INTO `wcs_ocv_master_h` VALUES ('13', '0', '0', '0.49857', '0.4986', '0.004', '0.002', '1', '2024-12-06 14:14:51', '-0.002', '2024-12-05 14:14:51');
INSERT INTO `wcs_ocv_master_h` VALUES ('14', '0', '0', '0.49857', '0.4994', '0.004', '0.0012', '1', '2024-12-07 14:14:54', '-0.0012', '2024-12-05 14:14:54');
INSERT INTO `wcs_ocv_master_h` VALUES ('15', '0', '0', '0.49857', '0.4997', '0.004', '0.0009', '1', '2024-12-08 14:14:58', '-0.0009', '2024-12-05 14:14:58');

-- ----------------------------
-- Table structure for wcs_ocv_meter
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_meter`;
CREATE TABLE `wcs_ocv_meter` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `MeterType` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SignalName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SingalWriteCommand` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `SingalReadCommand` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_ocv_meter
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test`;
CREATE TABLE `wcs_ocv_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BatteryType` int DEFAULT NULL,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `PositivePoleV` float DEFAULT NULL,
  `NegativePoleV` float DEFAULT NULL,
  `ShellVoltage` float DEFAULT NULL,
  `Resistance` float DEFAULT NULL,
  `EnvTemperature` float DEFAULT NULL,
  `CellTemperature` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test
-- ----------------------------
INSERT INTO `wcs_ocv_test` VALUES ('1', '2', null, 'Test20241205134100000003', '0', '3291.45', '0.82', '-3290.6', '0', '0.1877', '0', '15', '2024-12-05 15:30:07', '2,5,');

-- ----------------------------
-- Table structure for wcs_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test_h`;
CREATE TABLE `wcs_ocv_test_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BatteryType` int DEFAULT NULL,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `Voltage` float DEFAULT NULL,
  `PositivePoleV` float DEFAULT NULL,
  `NegativePoleV` float DEFAULT NULL,
  `ShellVoltage` float DEFAULT NULL,
  `Resistance` float DEFAULT NULL,
  `EnvTemperature` float DEFAULT NULL,
  `CellTemperature` float DEFAULT NULL,
  `TestTime` datetime DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `InsertTime` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPACT;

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
  `ID` int NOT NULL AUTO_INCREMENT,
  `SignalDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ControlName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ControlToolTip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ControlType` int DEFAULT NULL,
  `DataType` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
-- Table structure for wcs_sort_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_sort_h`;
CREATE TABLE `wcs_sort_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_sort_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_sort_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_sort_test`;
CREATE TABLE `wcs_sort_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：分选盘1、2：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_sort_test
-- ----------------------------
INSERT INTO `wcs_sort_test` VALUES ('1', '1', '', '1', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('2', '1', '', '2', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('3', '1', '', '3', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('4', '1', '', '4', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('5', '1', '', '5', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('6', '1', '', '6', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('7', '1', '', '7', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('8', '1', '', '8', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('9', '1', '', '9', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('10', '1', '', '10', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('11', '1', '', '11', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('12', '1', '', '12', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('13', '1', '', '13', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('14', '1', '', '14', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('15', '1', '', '15', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('16', '1', '', '16', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('17', '1', '', '17', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('18', '1', '', '18', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('19', '1', '', '19', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('20', '1', '', '20', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('21', '1', '', '21', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('22', '1', '', '22', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('23', '1', '', '23', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('24', '1', '', '24', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('25', '1', '', '25', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('26', '1', '', '26', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('27', '1', '', '27', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('28', '1', '', '28', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('29', '1', '', '29', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('30', '1', '', '30', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('31', '1', '', '31', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('32', '1', '', '32', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('33', '1', '', '33', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('34', '1', '', '34', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('35', '1', '', '35', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('36', '1', '', '36', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES ('37', '2', 'TestCode2', '1', 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('38', '2', 'TestCode2', '2', 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('39', '2', 'TestCode2', '3', 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('40', '2', 'TestCode2', '4', 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('41', '2', 'TestCode2', '5', 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('42', '2', 'TestCode2', '6', 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('43', '2', 'TestCode2', '7', 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('44', '2', 'TestCode2', '8', 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('45', '2', 'TestCode2', '9', 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('46', '2', 'TestCode2', '10', 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('47', '2', 'TestCode2', '11', 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('48', '2', 'TestCode2', '12', 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('49', '2', 'TestCode2', '13', 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('50', '2', 'TestCode2', '14', 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('51', '2', 'TestCode2', '15', 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('52', '2', 'TestCode2', '16', 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('53', '2', 'TestCode2', '17', 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('54', '2', 'TestCode2', '18', 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('55', '2', 'TestCode2', '19', 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('56', '2', 'TestCode2', '20', 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('57', '2', 'TestCode2', '21', 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('58', '2', 'TestCode2', '22', 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('59', '2', '', '23', '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_sort_test` VALUES ('60', '2', '', '24', '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_sort_test` VALUES ('61', '2', '', '25', '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_sort_test` VALUES ('62', '2', '', '26', '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_sort_test` VALUES ('63', '2', 'TestCode2', '27', 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('64', '2', 'TestCode2', '28', 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('65', '2', 'TestCode2', '29', 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('66', '2', '', '30', '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_sort_test` VALUES ('67', '2', '', '31', '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_sort_test` VALUES ('68', '2', 'TestCode2', '32', 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('69', '2', 'TestCode2', '33', 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('70', '2', 'TestCode2', '34', 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('71', '2', 'TestCode2', '35', 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES ('72', '2', 'TestCode2', '36', 'testcode20250122082136', '6', '2025-01-22 08:21:45');

-- ----------------------------
-- Table structure for wcs_stacking_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_stacking_h`;
CREATE TABLE `wcs_stacking_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
INSERT INTO `wcs_stacking_h` VALUES ('26', '', '1', '123', '1', '2024-12-24 10:52:37');
INSERT INTO `wcs_stacking_h` VALUES ('27', '', '2', '456', '1', '2024-12-24 10:52:38');
INSERT INTO `wcs_stacking_h` VALUES ('28', '', '1', '123', '1', '2024-12-24 11:01:45');
INSERT INTO `wcs_stacking_h` VALUES ('29', '', '2', '456', '1', '2024-12-24 11:01:46');
INSERT INTO `wcs_stacking_h` VALUES ('30', '', '1', '111', '1', '2024-12-24 11:04:08');
INSERT INTO `wcs_stacking_h` VALUES ('31', '', '2', '222', '1', '2024-12-24 11:04:09');
INSERT INTO `wcs_stacking_h` VALUES ('32', '', '1', '123', '1', '2024-12-26 13:45:18');
INSERT INTO `wcs_stacking_h` VALUES ('33', '', '2', '456', '1', '2024-12-26 13:46:35');

-- ----------------------------
-- Table structure for wcs_stacking_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_stacking_test`;
CREATE TABLE `wcs_stacking_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：组盘、2：组盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_stacking_test
-- ----------------------------
INSERT INTO `wcs_stacking_test` VALUES ('1', '1', 'AC010001000124271', '1', '0ALCESJ23KD00DCBPM000131', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('2', '1', 'AC010001000124271', '2', '0ALCESJ23KD00DCBPM000132', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('3', '1', 'AC010001000124271', '3', '0ALCESJ23KD00DC9Y0040235', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('4', '1', 'AC010001000124271', '4', '0ALCESJ23KD00DCBPM000155', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('5', '1', 'AC010001000124271', '5', '0ALCESJ23KD00DCBPM000161', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('6', '1', 'AC010001000124271', '6', '0ALCESJ23KD00DCBPM000015', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('7', '1', 'AC010001000124271', '7', '0ALCESJ23KD00DCBPM000164', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('8', '1', 'AC010001000124271', '8', '0ALCESJ23KD00DCBNM040166', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('9', '1', 'AC010001000124271', '9', '0ALCESJ23KD00DCBPM000152', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('10', '1', 'AC010001000124271', '10', '0ALCESJ23KD00DCBNM040093', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('11', '1', 'AC010001000124271', '11', '0ALCESJ23KD00DCBNM040076', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('12', '1', 'AC010001000124271', '12', '0ALCESJ23KD00DCB1M040232', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('13', '1', 'AC010001000124271', '13', '0ALCESJ23KD00DD1C0040215', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('14', '1', 'AC010001000124271', '14', '0ALCESJ23KD00DCBPM000158', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('15', '1', 'AC010001000124271', '15', '0ALCESJ23KD00DCBPM000061', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('16', '1', 'AC010001000124271', '16', '0ALCESJ23KD00DCCBL040207', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('17', '1', 'AC010001000124271', '17', '0ALCESJ23KD00DCBPM000163', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('18', '1', 'AC010001000124271', '18', '0ALCESJ23KD00DCBPM000141', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('19', '1', 'AC010001000124271', '19', '0ALCESJ23KD00DCAEM040187', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('20', '1', 'AC010001000124271', '20', '0ALCESJ23KD00DCBPM000056', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('21', '1', 'AC010001000124271', '21', '0ALCESJ23KD00DCBPM000148', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('22', '1', 'AC010001000124271', '22', '0ALCESJ23KD00DCBPM000162', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('23', '1', 'AC010001000124271', '23', '0ALCESJ23KD00DCBNM040204', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('24', '1', 'AC010001000124271', '24', '0ALCESJ23KD00DCC3ML40476', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('25', '1', 'AC010001000124271', '25', '0ALCESJ23KD00DCBPM000062', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('26', '1', 'AC010001000124271', '26', '0ALCESJ23KD00DCCBL040208', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('27', '1', 'AC010001000124271', '27', '0ALCESJ23KD00DCBPM000193', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('28', '1', 'AC010001000124271', '28', '0ALCESJ23KD00DCBPM000142', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('29', '1', 'AC010001000124271', '29', '0ALCESJ23KD00DCAEM040188', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('30', '1', 'AC010001000124271', '30', '0ALCESJ23KD00DCBPM000057', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('31', '1', 'AC010001000124271', '31', '0ALCESJ23KD00DCBPM000149', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('32', '1', 'AC010001000124271', '32', '0ALCESJ23KD00DCBPM000165', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('33', '1', 'AC010001000124271', '33', '0ALCESJ23KD00DCBNM040205', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('34', '1', 'AC010001000124271', '34', '0ALCESJ23KD00DCC3ML40477', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('35', '1', 'AC010001000124271', '35', '0ALCESJ23KD00DCBPM000063', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('36', '1', 'AC010001000124271', '36', '0ALCESJ23KD00DCCBL040209', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_stacking_test` VALUES ('37', '2', '', '1', '123', '1', '2024-12-26 13:45:18');
INSERT INTO `wcs_stacking_test` VALUES ('38', '2', '', '2', '456', '1', '2024-12-26 13:46:35');
INSERT INTO `wcs_stacking_test` VALUES ('39', '2', '', '3', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('40', '2', '', '4', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('41', '2', '', '5', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('42', '2', '', '6', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('43', '2', '', '7', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('44', '2', '', '8', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('45', '2', '', '9', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('46', '2', '', '10', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('47', '2', '', '11', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('48', '2', '', '12', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('49', '2', '', '13', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('50', '2', '', '14', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('51', '2', '', '15', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('52', '2', '', '16', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('53', '2', '', '17', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('54', '2', '', '18', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('55', '2', '', '19', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('56', '2', '', '20', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('57', '2', '', '21', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('58', '2', '', '22', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('59', '2', '', '23', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('60', '2', '', '24', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('61', '2', '', '25', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('62', '2', '', '26', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('63', '2', '', '27', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('64', '2', '', '28', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('65', '2', '', '29', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('66', '2', '', '30', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('67', '2', '', '31', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('68', '2', '', '32', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('69', '2', '', '33', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('70', '2', '', '34', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('71', '2', '', '35', '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_stacking_test` VALUES ('72', '2', '', '36', '', '0', '2024-12-24 11:12:01');
