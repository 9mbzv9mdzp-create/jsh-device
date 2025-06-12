/*
Navicat MySQL Data Transfer

Source Server         : 127.0.0.1
Source Server Version : 80036
Source Host           : 127.0.0.1:3306
Source Database       : jsh_device

Target Server Type    : MYSQL
Target Server Version : 80036
File Encoding         : 65001

Date: 2025-06-12 08:55:32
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
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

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
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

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
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  `OffSet` float DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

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
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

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
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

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
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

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
INSERT INTO `sys_role` VALUES ('1', 'ME管理员', '1', 'ME管理员');
INSERT INTO `sys_role` VALUES ('2', 'ME工程师', '2', 'ME工程师');
INSERT INTO `sys_role` VALUES ('3', 'PE工程师', '3', 'PE工程师');
INSERT INTO `sys_role` VALUES ('4', '技师', '3', '技师');
INSERT INTO `sys_role` VALUES ('5', '操作员', '3', '操作员');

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
) ENGINE=InnoDB AUTO_INCREMENT=307 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
INSERT INTO `sys_uploadoutput_status` VALUES ('58', '2025-03-18 08:00:00', '2025-03-18 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('59', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('60', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('61', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('62', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('63', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('64', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('65', '2025-03-18 20:00:00', '2025-03-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('66', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('67', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('68', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('69', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('70', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('71', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('72', '2025-03-19 08:00:00', '2025-03-19 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('73', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('74', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('75', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('76', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('77', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('78', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('79', '2025-03-19 20:00:00', '2025-03-20 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('80', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('81', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('82', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('83', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('84', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('85', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('86', '2025-03-20 08:00:00', '2025-03-20 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('87', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('88', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('89', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('90', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('91', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('92', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('93', '2025-03-20 20:00:00', '2025-03-21 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('94', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('95', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('96', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('97', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('98', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('99', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('100', '2025-03-21 20:00:00', '2025-03-22 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('101', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('102', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('103', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('104', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('105', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('106', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('107', '2025-03-22 20:00:00', '2025-03-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('108', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('109', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('110', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('111', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('112', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('113', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('114', '2025-03-23 08:00:00', '2025-03-23 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('115', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('116', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('117', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('118', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('119', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('120', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('121', '2025-03-23 20:00:00', '2025-03-24 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('122', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('123', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('124', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('125', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('126', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('127', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('128', '2025-03-24 08:00:00', '2025-03-24 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('129', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('130', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('131', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('132', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('133', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('134', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('135', '2025-03-24 20:00:00', '2025-03-25 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('136', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('137', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('138', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('139', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('140', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('141', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('142', '2025-03-25 08:00:00', '2025-03-25 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('143', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('144', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('145', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('146', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('147', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('148', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('149', '2025-03-25 20:00:00', '2025-03-26 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('150', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('151', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('152', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('153', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('154', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('155', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('156', '2025-03-26 08:00:00', '2025-03-26 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('157', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('158', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('159', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('160', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('161', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('162', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('163', '2025-03-26 20:00:00', '2025-03-27 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('164', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('165', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('166', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('167', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('168', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('169', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('170', '2025-03-27 08:00:00', '2025-03-27 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('171', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('172', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('173', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('174', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('175', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('176', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('177', '2025-03-27 20:00:00', '2025-03-28 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('178', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('179', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('180', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('181', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('182', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('183', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('184', '2025-03-28 20:00:00', '2025-03-29 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('185', '2025-04-03 20:00:00', '2025-04-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('186', '2025-04-03 20:00:00', '2025-04-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('187', '2025-04-03 20:00:00', '2025-04-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('188', '2025-04-03 20:00:00', '2025-04-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('189', '2025-04-03 20:00:00', '2025-04-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('190', '2025-04-03 20:00:00', '2025-04-04 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('191', '2025-04-04 08:00:00', '2025-04-04 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('192', '2025-04-04 08:00:00', '2025-04-04 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('193', '2025-04-04 08:00:00', '2025-04-04 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('194', '2025-04-04 08:00:00', '2025-04-04 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('195', '2025-04-04 08:00:00', '2025-04-04 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('196', '2025-04-04 08:00:00', '2025-04-04 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('197', '2025-04-04 20:00:00', '2025-04-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('198', '2025-04-04 20:00:00', '2025-04-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('199', '2025-04-04 20:00:00', '2025-04-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('200', '2025-04-04 20:00:00', '2025-04-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('201', '2025-04-04 20:00:00', '2025-04-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('202', '2025-04-04 20:00:00', '2025-04-05 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('203', '2025-04-05 08:00:00', '2025-04-05 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('204', '2025-04-05 08:00:00', '2025-04-05 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('205', '2025-04-05 08:00:00', '2025-04-05 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('206', '2025-04-05 08:00:00', '2025-04-05 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('207', '2025-04-05 08:00:00', '2025-04-05 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('208', '2025-04-05 08:00:00', '2025-04-05 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('209', '2025-04-05 20:00:00', '2025-04-06 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('210', '2025-04-05 20:00:00', '2025-04-06 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('211', '2025-04-05 20:00:00', '2025-04-06 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('212', '2025-04-05 20:00:00', '2025-04-06 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('213', '2025-04-05 20:00:00', '2025-04-06 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('214', '2025-04-05 20:00:00', '2025-04-06 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('215', '2025-04-06 08:00:00', '2025-04-06 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('216', '2025-04-06 08:00:00', '2025-04-06 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('217', '2025-04-06 08:00:00', '2025-04-06 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('218', '2025-04-06 08:00:00', '2025-04-06 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('219', '2025-04-06 08:00:00', '2025-04-06 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('220', '2025-04-06 08:00:00', '2025-04-06 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('221', '2025-04-06 20:00:00', '2025-04-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('222', '2025-04-06 20:00:00', '2025-04-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('223', '2025-04-06 20:00:00', '2025-04-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('224', '2025-04-06 20:00:00', '2025-04-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('225', '2025-04-06 20:00:00', '2025-04-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('226', '2025-04-06 20:00:00', '2025-04-07 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('227', '2025-04-07 08:00:00', '2025-04-07 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('228', '2025-04-07 08:00:00', '2025-04-07 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('229', '2025-04-07 08:00:00', '2025-04-07 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('230', '2025-04-07 08:00:00', '2025-04-07 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('231', '2025-04-07 08:00:00', '2025-04-07 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('232', '2025-04-07 08:00:00', '2025-04-07 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('233', '2025-04-07 20:00:00', '2025-04-08 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('234', '2025-04-07 20:00:00', '2025-04-08 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('235', '2025-04-07 20:00:00', '2025-04-08 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('236', '2025-04-07 20:00:00', '2025-04-08 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('237', '2025-04-07 20:00:00', '2025-04-08 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('238', '2025-04-07 20:00:00', '2025-04-08 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('239', '2025-04-08 08:00:00', '2025-04-08 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('240', '2025-04-08 08:00:00', '2025-04-08 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('241', '2025-04-08 08:00:00', '2025-04-08 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('242', '2025-04-08 08:00:00', '2025-04-08 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('243', '2025-04-08 08:00:00', '2025-04-08 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('244', '2025-04-08 08:00:00', '2025-04-08 20:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('245', '2025-04-08 20:00:00', '2025-04-09 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('246', '2025-04-08 20:00:00', '2025-04-09 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('247', '2025-04-08 20:00:00', '2025-04-09 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('248', '2025-04-08 20:00:00', '2025-04-09 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('249', '2025-04-08 20:00:00', '2025-04-09 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('250', '2025-04-08 20:00:00', '2025-04-09 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('251', '2025-04-10 20:00:00', '2025-04-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('252', '2025-04-10 20:00:00', '2025-04-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('253', '2025-04-10 20:00:00', '2025-04-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('254', '2025-04-10 20:00:00', '2025-04-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('255', '2025-04-10 20:00:00', '2025-04-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('256', '2025-04-10 20:00:00', '2025-04-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('257', '2025-04-13 20:00:00', '2025-04-14 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('258', '2025-04-13 20:00:00', '2025-04-14 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('259', '2025-04-13 20:00:00', '2025-04-14 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('260', '2025-04-13 20:00:00', '2025-04-14 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('261', '2025-04-13 20:00:00', '2025-04-14 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('262', '2025-04-13 20:00:00', '2025-04-14 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('263', '2025-04-14 20:00:00', '2025-04-15 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('264', '2025-04-14 20:00:00', '2025-04-15 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('265', '2025-04-14 20:00:00', '2025-04-15 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('266', '2025-04-14 20:00:00', '2025-04-15 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('267', '2025-04-14 20:00:00', '2025-04-15 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('268', '2025-04-14 20:00:00', '2025-04-15 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('269', '2025-04-18 20:00:00', '2025-04-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('270', '2025-04-18 20:00:00', '2025-04-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('271', '2025-04-18 20:00:00', '2025-04-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('272', '2025-04-18 20:00:00', '2025-04-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('273', '2025-04-18 20:00:00', '2025-04-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('274', '2025-04-18 20:00:00', '2025-04-19 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('275', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('276', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('277', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('278', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('279', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('280', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('281', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('282', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('283', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('284', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('285', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('286', '2025-04-22 20:00:00', '2025-04-23 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('287', '2025-05-15 20:00:00', '2025-05-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('288', '2025-05-15 20:00:00', '2025-05-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('289', '2025-05-15 20:00:00', '2025-05-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('290', '2025-05-15 20:00:00', '2025-05-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('291', '2025-05-15 20:00:00', '2025-05-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('292', '2025-05-15 20:00:00', '2025-05-16 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('293', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('294', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('295', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('296', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('297', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('298', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('299', '2025-06-09 20:00:00', '2025-06-10 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('300', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('301', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('302', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('303', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('304', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('305', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');
INSERT INTO `sys_uploadoutput_status` VALUES ('306', '2025-06-10 20:00:00', '2025-06-11 08:00:00', null, '0');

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
INSERT INTO `sys_user` VALUES ('4', '0000000001', '1', '0000000001', '用户1', 'dc4aa581acc96239926ff2caec119989', ' ');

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
) ENGINE=InnoDB AUTO_INCREMENT=1505 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_alarm_dic
-- ----------------------------
INSERT INTO `wcs_alarm_dic` VALUES ('65', '面板急停被按下', 'DB21.00', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('66', '安全门外部急停被按下', 'DB21.01', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('67', '安全门内部急停被按下', 'DB21.02', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('68', 'E99拉带急停被按下', 'DB21.03', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('69', 'NG拉带急停被按下', 'DB21.04', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('70', '安全门被打开', 'DB21.05', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('71', '三联件气压检测异常', 'DB21.06', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('72', '气罐气压检测异常', 'DB21.07', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('73', '电柜温度报警', 'DB21.10', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('74', '停机报警[9]', 'DB21.11', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('75', '机械手本体柜通讯故障', 'DB21.12', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('76', '夹爪远程模块通讯故障', 'DB21.13', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('77', '夹爪阀岛通讯故障', 'DB21.14', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('78', 'A001拉带变频器通讯故障', 'DB21.15', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('79', 'A002拉带变频器通讯故障', 'DB21.16', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('80', 'A003拉带变频器通讯故障', 'DB21.17', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('81', 'A004拉带变频器通讯故障', 'DB21.20', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('82', '拉带IO模块通讯故障', 'DB21.21', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('83', '停机报警[18]', 'DB21.22', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('84', '停机报警[19]', 'DB21.23', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('85', '需内部按钮确认才可以启动', 'DB21.24', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('86', '夹爪1无记忆有检测', 'DB21.25', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('87', '夹爪2无记忆有检测', 'DB21.26', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('88', '夹爪1有记忆无检测，检查是否发生了滑移', 'DB21.27', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('89', '夹爪2有记忆无检测，检查是否发生了滑移', 'DB21.30', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('90', '停机报警[25]', 'DB21.31', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('91', '停机报警[26]', 'DB21.32', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('92', '停机报警[27]', 'DB21.33', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('93', '停机报警[28]', 'DB21.34', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('94', '停机报警[29]', 'DB21.35', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('95', '停机报警[30]', 'DB21.36', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('96', '停机报警[31]', 'DB21.37', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('97', '停机报警[32]', 'DB21.40', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('98', '停机报警[33]', 'DB21.41', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('99', '设备未初始化不得开启自动！', 'DB21.42', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('100', '机械手Z轴不在安全范围外禁止松夹爪', 'DB21.43', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('101', '机械手Z轴不在安全范围外禁止定位', 'DB21.44', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('102', '机械手反馈安全门未复位关闭', 'DB21.45', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('103', '机械手反馈示教器或本体柜急停中', 'DB21.46', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('104', '机械手回复的配方号与实际下发的不匹配', 'DB21.47', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('105', '启动时机械手不在外部运行模式报警', 'DB21.50', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('106', '机械手本体故障中', 'DB21.51', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('107', '机械手心跳信号返回超时，掉线中', 'DB21.52', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('108', '机械手发生了柔性碰撞', 'DB21.53', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('109', '机械手回原超时', 'DB21.54', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('110', '示教器急停被按下', 'DB21.55', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('111', '机械手A1轴扭矩超上限', 'DB21.56', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('112', '机械手A1轴扭矩超下限', 'DB21.57', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('113', '机械手A2轴扭矩超上限', 'DB21.60', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('114', '机械手A2轴扭矩超下限', 'DB21.61', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('115', '机械手A3轴扭矩超上限', 'DB21.62', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('116', '机械手A3轴扭矩超下限', 'DB21.63', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('117', '机械手A4轴扭矩超上限', 'DB21.64', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('118', '机械手A4轴扭矩超下限', 'DB21.65', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('119', '机械手A5轴扭矩超上限', 'DB21.66', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('120', '机械手A5轴扭矩超下限', 'DB21.67', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('121', '机械手A6轴扭矩超上限', 'DB21.70', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('122', '机械手A6轴扭矩超下限', 'DB21.71', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('123', '机械手发生了柔性碰撞,且柔性感应器1仍异常', 'DB21.72', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('124', '机械手发生了柔性碰撞,且柔性感应器2仍异常', 'DB21.73', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('125', '机器人初始化失败', 'DB21.74', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('126', '机器人夹爪1没有输出', 'DB21.75', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('127', '机器人夹爪2没有输出', 'DB21.76', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('128', '机器人变距气缸不在可动作范围', 'DB21.77', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('129', '运行中人为停止设备报警', 'DB21.80', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('130', 'PLC发给机械手位置号错误禁止定位', 'DB21.81', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('131', '夹爪1发生柔性报警', 'DB21.82', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('132', '夹爪2发生柔性报警', 'DB21.83', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('133', 'PLC允许下降前柔性感应器异常', 'DB21.84', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('134', '示教的机器人Z抓取坐标值超低限报警', 'DB21.85', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('135', '停机报警[70]', 'DB21.86', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('136', '停机报警[71]', 'DB21.87', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('137', '停机报警[72]', 'DB21.90', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('138', '停机报警[73]', 'DB21.91', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('139', '停机报警[74]', 'DB21.92', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('140', '停机报警[75]', 'DB21.93', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('141', '停机报警[76]', 'DB21.94', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('142', '停机报警[77]', 'DB21.95', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('143', '停机报警[78]', 'DB21.96', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('144', '停机报警[79]', 'DB21.97', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('145', '停机报警[80]', 'DB21.100', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('146', '停机报警[81]', 'DB21.101', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('147', '停机报警[82]', 'DB21.102', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('148', '停机报警[83]', 'DB21.103', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('149', '停机报警[84]', 'DB21.104', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('150', '停机报警[85]', 'DB21.105', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('151', '停机报警[86]', 'DB21.106', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('152', '停机报警[87]', 'DB21.107', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('153', '停机报警[88]', 'DB21.110', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('154', '停机报警[89]', 'DB21.111', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('155', '停机报警[90]', 'DB21.112', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('156', '停机报警[91]', 'DB21.113', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('157', '停机报警[92]', 'DB21.114', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('158', '停机报警[93]', 'DB21.115', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('159', '停机报警[94]', 'DB21.116', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('160', '停机报警[95]', 'DB21.117', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('161', '停机报警[96]', 'DB21.120', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('162', '停机报警[97]', 'DB21.121', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('163', '停机报警[98]', 'DB21.122', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('164', '停机报警[99]', 'DB21.123', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('165', '拉带远程站1_子站1通讯断开报警', 'DB21.124', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('166', '拉带远程站1_子站2通讯断开报警', 'DB21.125', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('167', '拉带远程站1_子站3通讯断开报警', 'DB21.126', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('168', '停机报警[103]', 'DB21.127', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('169', '停机报警[104]', 'DB21.130', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('170', '停机报警[105]', 'DB21.131', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('171', '停机报警[106]', 'DB21.132', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('172', '停机报警[107]', 'DB21.133', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('173', '停机报警[108]', 'DB21.134', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('174', '停机报警[109]', 'DB21.135', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('175', '停机报警[110]', 'DB21.136', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('176', '停机报警[111]', 'DB21.137', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('177', '停机报警[112]', 'DB21.140', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('178', '停机报警[113]', 'DB21.141', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('179', '停机报警[114]', 'DB21.142', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('180', '停机报警[115]', 'DB21.143', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('181', '停机报警[116]', 'DB21.144', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('182', '停机报警[117]', 'DB21.145', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('183', '停机报警[118]', 'DB21.146', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('184', '停机报警[119]', 'DB21.147', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('185', '停机报警[120]', 'DB21.150', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('186', '停机报警[121]', 'DB21.151', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('187', '停机报警[122]', 'DB21.152', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('188', '停机报警[123]', 'DB21.153', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('189', '停机报警[124]', 'DB21.154', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('190', '停机报警[125]', 'DB21.155', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('191', '停机报警[126]', 'DB21.156', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('192', '停机报警[127]', 'DB21.157', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('193', '停机报警[128]', 'DB21.160', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('194', '停机报警[129]', 'DB21.161', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('195', '停机报警[130]', 'DB21.162', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('196', '停机报警[131]', 'DB21.163', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('197', '停机报警[132]', 'DB21.164', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('198', '停机报警[133]', 'DB21.165', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('199', '停机报警[134]', 'DB21.166', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('200', '停机报警[135]', 'DB21.167', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('201', '停机报警[136]', 'DB21.170', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('202', '停机报警[137]', 'DB21.171', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('203', '停机报警[138]', 'DB21.172', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('204', '停机报警[139]', 'DB21.173', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('205', '停机报警[140]', 'DB21.174', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('206', '停机报警[141]', 'DB21.175', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('207', '停机报警[142]', 'DB21.176', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('208', '停机报警[143]', 'DB21.177', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('209', '停机报警[144]', 'DB21.180', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('210', '停机报警[145]', 'DB21.181', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('211', '停机报警[146]', 'DB21.182', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('212', '停机报警[147]', 'DB21.183', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('213', '停机报警[148]', 'DB21.184', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('214', '停机报警[149]', 'DB21.185', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('215', '停机报警[150]', 'DB21.186', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('216', '停机报警[151]', 'DB21.187', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('217', '停机报警[152]', 'DB21.190', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('218', '停机报警[153]', 'DB21.191', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('219', '停机报警[154]', 'DB21.192', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('220', '停机报警[155]', 'DB21.193', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('221', '停机报警[156]', 'DB21.194', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('222', '停机报警[157]', 'DB21.195', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('223', '停机报警[158]', 'DB21.196', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('224', '停机报警[159]', 'DB21.197', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('225', '停机报警[160]', 'DB21.200', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('226', '停机报警[161]', 'DB21.201', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('227', '停机报警[162]', 'DB21.202', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('228', '停机报警[163]', 'DB21.203', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('229', '停机报警[164]', 'DB21.204', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('230', '停机报警[165]', 'DB21.205', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('231', '停机报警[166]', 'DB21.206', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('232', '停机报警[167]', 'DB21.207', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('233', '停机报警[168]', 'DB21.210', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('234', '停机报警[169]', 'DB21.211', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('235', '停机报警[170]', 'DB21.212', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('236', '停机报警[171]', 'DB21.213', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('237', '停机报警[172]', 'DB21.214', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('238', '停机报警[173]', 'DB21.215', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('239', '停机报警[174]', 'DB21.216', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('240', '停机报警[175]', 'DB21.217', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('241', '停机报警[176]', 'DB21.220', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('242', '停机报警[177]', 'DB21.221', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('243', '停机报警[178]', 'DB21.222', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('244', '停机报警[179]', 'DB21.223', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('245', '停机报警[180]', 'DB21.224', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('246', '停机报警[181]', 'DB21.225', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('247', '停机报警[182]', 'DB21.226', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('248', '停机报警[183]', 'DB21.227', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('249', '停机报警[184]', 'DB21.230', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('250', '停机报警[185]', 'DB21.231', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('251', '停机报警[186]', 'DB21.232', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('252', '停机报警[187]', 'DB21.233', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('253', '停机报警[188]', 'DB21.234', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('254', '停机报警[189]', 'DB21.235', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('255', '停机报警[190]', 'DB21.236', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('256', '停机报警[191]', 'DB21.237', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('257', '停机报警[192]', 'DB21.240', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('258', '停机报警[193]', 'DB21.241', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('259', '停机报警[194]', 'DB21.242', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('260', '停机报警[195]', 'DB21.243', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('261', '停机报警[196]', 'DB21.244', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('262', '停机报警[197]', 'DB21.245', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('263', '停机报警[198]', 'DB21.246', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('264', '停机报警[199]', 'DB21.247', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('265', '停机报警[200]', 'DB21.250', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('266', '停机报警[201]', 'DB21.251', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('267', '停机报警[202]', 'DB21.252', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('268', '停机报警[203]', 'DB21.253', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('269', '停机报警[204]', 'DB21.254', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('270', '停机报警[205]', 'DB21.255', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('271', '停机报警[206]', 'DB21.256', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('272', '停机报警[207]', 'DB21.257', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('273', '停机报警[208]', 'DB21.260', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('274', '停机报警[209]', 'DB21.261', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('275', '停机报警[210]', 'DB21.262', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('276', '停机报警[211]', 'DB21.263', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('277', '停机报警[212]', 'DB21.264', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('278', '停机报警[213]', 'DB21.265', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('279', '停机报警[214]', 'DB21.266', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('280', '停机报警[215]', 'DB21.267', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('281', '停机报警[216]', 'DB21.270', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('282', '停机报警[217]', 'DB21.271', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('283', '停机报警[218]', 'DB21.272', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('284', '停机报警[219]', 'DB21.273', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('285', '停机报警[220]', 'DB21.274', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('286', '停机报警[221]', 'DB21.275', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('287', '停机报警[222]', 'DB21.276', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('288', '停机报警[223]', 'DB21.277', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('289', '停机报警[224]', 'DB21.280', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('290', '停机报警[225]', 'DB21.281', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('291', '停机报警[226]', 'DB21.282', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('292', '停机报警[227]', 'DB21.283', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('293', '停机报警[228]', 'DB21.284', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('294', '停机报警[229]', 'DB21.285', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('295', '停机报警[230]', 'DB21.286', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('296', '停机报警[231]', 'DB21.287', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('297', '停机报警[232]', 'DB21.290', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('298', '停机报警[233]', 'DB21.291', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('299', '停机报警[234]', 'DB21.292', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('300', '停机报警[235]', 'DB21.293', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('301', '停机报警[236]', 'DB21.294', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('302', '停机报警[237]', 'DB21.295', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('303', '停机报警[238]', 'DB21.296', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('304', '停机报警[239]', 'DB21.297', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('305', '停机报警[240]', 'DB21.300', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('306', '停机报警[241]', 'DB21.301', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('307', '停机报警[242]', 'DB21.302', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('308', '停机报警[243]', 'DB21.303', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('309', '停机报警[244]', 'DB21.304', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('310', '停机报警[245]', 'DB21.305', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('311', '停机报警[246]', 'DB21.306', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('312', '停机报警[247]', 'DB21.307', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('313', '停机报警[248]', 'DB21.310', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('314', '停机报警[249]', 'DB21.311', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('315', '停机报警[250]', 'DB21.312', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('316', '停机报警[251]', 'DB21.313', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('317', '停机报警[252]', 'DB21.314', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('318', '停机报警[253]', 'DB21.315', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('319', '停机报警[254]', 'DB21.316', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('320', '停机报警[255]', 'DB21.317', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('321', '提示：与HMI的通信中断', 'DB21.320', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('322', '提示：当前为维修模式', 'DB21.321', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('323', '提示：安全门已关闭，请人工复位上锁', 'DB21.322', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('324', '提示：机械手旋钮为示教器模式', 'DB21.323', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('325', '提示：机械手旋钮为内部自动模式', 'DB21.324', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('326', '提示：电柜门1打开中', 'DB21.325', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('327', '提示：电柜门2打开中', 'DB21.326', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('328', '提示：电柜门3打开中', 'DB21.327', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('329', '提示：电柜门4打开中', 'DB21.330', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('330', '提示：风扇1故障中', 'DB21.331', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('331', '提示：风扇2故障中', 'DB21.332', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('332', '提示：风扇3故障中', 'DB21.333', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('333', '提示：风扇4故障中', 'DB21.334', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('334', '提示：物流线与机器人断开连接', 'DB21.335', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('335', '提示报警[14]', 'DB21.336', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('336', '提示报警[15]', 'DB21.337', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('337', '提示报警[16]', 'DB21.340', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('338', '提示报警[17]', 'DB21.341', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('339', '提示报警[18]', 'DB21.342', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('340', '提示报警[19]', 'DB21.343', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('341', '提示报警[20]', 'DB21.344', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('342', '提示报警[21]', 'DB21.345', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('343', '提示报警[22]', 'DB21.346', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('344', '提示报警[23]', 'DB21.347', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('345', '提示报警[24]', 'DB21.350', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('346', '提示报警[25]', 'DB21.351', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('347', '提示报警[26]', 'DB21.352', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('348', '提示报警[27]', 'DB21.353', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('349', '提示报警[28]', 'DB21.354', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('350', '提示报警[29]', 'DB21.355', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('351', '提示报警[30]', 'DB21.356', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('352', '提示报警[31]', 'DB21.357', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('353', '提示报警[32]', 'DB21.360', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('354', '提示报警[33]', 'DB21.361', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('355', '提示报警[34]', 'DB21.362', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('356', '提示报警[35]', 'DB21.363', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('357', '提示报警[36]', 'DB21.364', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('358', '提示报警[37]', 'DB21.365', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('359', '提示报警[38]', 'DB21.366', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('360', '提示报警[39]', 'DB21.367', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('361', '提示：夹爪有料或不在手动模式禁止清除夹爪记忆', 'DB21.370', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('362', '提示：初始化条件不足', 'DB21.371', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('363', '提示：机器人待初始化', 'DB21.372', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('364', '提示：取料位有NG料，NG拉带不允许放', 'DB21.373', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('365', '提示报警[44]', 'DB21.374', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('366', '提示报警[45]', 'DB21.375', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('367', '提示报警[46]', 'DB21.376', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('368', '提示报警[47]', 'DB21.377', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('369', '提示报警[48]', 'DB21.380', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('370', '提示报警[49]', 'DB21.381', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('371', '提示报警[50]', 'DB21.382', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('372', '提示报警[51]', 'DB21.383', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('373', '提示报警[52]', 'DB21.384', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('374', '提示报警[53]', 'DB21.385', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('375', '提示报警[54]', 'DB21.386', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('376', '提示报警[55]', 'DB21.387', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('377', '提示报警[56]', 'DB21.390', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('378', '提示报警[57]', 'DB21.391', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('379', '提示报警[58]', 'DB21.392', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('380', '提示报警[59]', 'DB21.393', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('381', '提示报警[60]', 'DB21.394', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('382', '提示报警[61]', 'DB21.395', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('383', '提示报警[62]', 'DB21.396', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('384', '提示报警[63]', 'DB21.397', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('385', '提示报警[64]', 'DB21.400', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('386', '提示报警[65]', 'DB21.401', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('387', '提示报警[66]', 'DB21.402', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('388', '提示报警[67]', 'DB21.403', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('389', '提示报警[68]', 'DB21.404', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('390', '提示报警[69]', 'DB21.405', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('391', '提示报警[70]', 'DB21.406', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('392', '提示报警[71]', 'DB21.407', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('393', '提示报警[72]', 'DB21.410', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('394', '提示报警[73]', 'DB21.411', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('395', '提示报警[74]', 'DB21.412', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('396', '提示报警[75]', 'DB21.413', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('397', '提示报警[76]', 'DB21.414', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('398', '提示报警[77]', 'DB21.415', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('399', '提示报警[78]', 'DB21.416', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('400', '提示报警[79]', 'DB21.417', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('401', '提示报警[80]', 'DB21.420', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('402', '提示报警[81]', 'DB21.421', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('403', '提示报警[82]', 'DB21.422', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('404', '提示报警[83]', 'DB21.423', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('405', '提示报警[84]', 'DB21.424', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('406', '提示报警[85]', 'DB21.425', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('407', '提示报警[86]', 'DB21.426', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('408', '提示报警[87]', 'DB21.427', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('409', '提示报警[88]', 'DB21.430', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('410', '提示报警[89]', 'DB21.431', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('411', '提示报警[90]', 'DB21.432', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('412', '提示报警[91]', 'DB21.433', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('413', '提示报警[92]', 'DB21.434', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('414', '提示报警[93]', 'DB21.435', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('415', '提示报警[94]', 'DB21.436', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('416', '提示报警[95]', 'DB21.437', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('417', '提示报警[96]', 'DB21.440', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('418', '提示报警[97]', 'DB21.441', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('419', '提示报警[98]', 'DB21.442', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('420', '提示报警[99]', 'DB21.443', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('421', '提示报警[100]', 'DB21.444', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('422', '提示报警[101]', 'DB21.445', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('423', '提示报警[102]', 'DB21.446', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('424', '提示报警[103]', 'DB21.447', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('425', '提示报警[104]', 'DB21.450', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('426', '提示报警[105]', 'DB21.451', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('427', '提示报警[106]', 'DB21.452', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('428', '提示报警[107]', 'DB21.453', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('429', '提示报警[108]', 'DB21.454', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('430', '提示报警[109]', 'DB21.455', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('431', '提示报警[110]', 'DB21.456', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('432', '提示报警[111]', 'DB21.457', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('433', '提示报警[112]', 'DB21.460', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('434', '提示报警[113]', 'DB21.461', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('435', '提示报警[114]', 'DB21.462', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('436', '提示报警[115]', 'DB21.463', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('437', '提示报警[116]', 'DB21.464', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('438', '提示报警[117]', 'DB21.465', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('439', '提示报警[118]', 'DB21.466', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('440', '提示报警[119]', 'DB21.467', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('441', '提示报警[120]', 'DB21.470', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('442', '提示报警[121]', 'DB21.471', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('443', '提示报警[122]', 'DB21.472', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('444', '提示报警[123]', 'DB21.473', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('445', '提示报警[124]', 'DB21.474', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('446', '提示报警[125]', 'DB21.475', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('447', '提示报警[126]', 'DB21.476', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('448', '提示报警[127]', 'DB21.477', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('449', '提示报警[128]', 'DB21.480', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('450', '提示报警[129]', 'DB21.481', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('451', '提示报警[130]', 'DB21.482', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('452', '提示报警[131]', 'DB21.483', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('453', '提示报警[132]', 'DB21.484', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('454', '提示报警[133]', 'DB21.485', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('455', '提示报警[134]', 'DB21.486', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('456', '提示报警[135]', 'DB21.487', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('457', '提示报警[136]', 'DB21.490', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('458', '提示报警[137]', 'DB21.491', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('459', '提示报警[138]', 'DB21.492', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('460', '提示报警[139]', 'DB21.493', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('461', '提示报警[140]', 'DB21.494', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('462', '提示报警[141]', 'DB21.495', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('463', '提示报警[142]', 'DB21.496', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('464', '提示报警[143]', 'DB21.497', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('465', '提示报警[144]', 'DB21.500', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('466', '提示报警[145]', 'DB21.501', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('467', '提示报警[146]', 'DB21.502', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('468', '提示报警[147]', 'DB21.503', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('469', '提示报警[148]', 'DB21.504', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('470', '提示报警[149]', 'DB21.505', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('471', '提示报警[150]', 'DB21.506', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('472', '提示报警[151]', 'DB21.507', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('473', '提示报警[152]', 'DB21.510', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('474', '提示报警[153]', 'DB21.511', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('475', '提示报警[154]', 'DB21.512', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('476', '提示报警[155]', 'DB21.513', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('477', '提示报警[156]', 'DB21.514', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('478', '提示报警[157]', 'DB21.515', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('479', '提示报警[158]', 'DB21.516', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('480', '提示报警[159]', 'DB21.517', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('481', '提示报警[160]', 'DB21.520', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('482', '提示报警[161]', 'DB21.521', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('483', '提示报警[162]', 'DB21.522', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('484', '提示报警[163]', 'DB21.523', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('485', '提示报警[164]', 'DB21.524', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('486', '提示报警[165]', 'DB21.525', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('487', '提示报警[166]', 'DB21.526', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('488', '提示报警[167]', 'DB21.527', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('489', '提示报警[168]', 'DB21.530', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('490', '提示报警[169]', 'DB21.531', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('491', '提示报警[170]', 'DB21.532', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('492', '提示报警[171]', 'DB21.533', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('493', '提示报警[172]', 'DB21.534', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('494', '提示报警[173]', 'DB21.535', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('495', '提示报警[174]', 'DB21.536', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('496', '提示报警[175]', 'DB21.537', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('497', '提示报警[176]', 'DB21.540', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('498', '提示报警[177]', 'DB21.541', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('499', '提示报警[178]', 'DB21.542', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('500', '提示报警[179]', 'DB21.543', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('501', '提示报警[180]', 'DB21.544', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('502', '提示报警[181]', 'DB21.545', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('503', '提示报警[182]', 'DB21.546', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('504', '提示报警[183]', 'DB21.547', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('505', '提示报警[184]', 'DB21.550', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('506', '提示报警[185]', 'DB21.551', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('507', '提示报警[186]', 'DB21.552', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('508', '提示报警[187]', 'DB21.553', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('509', '提示报警[188]', 'DB21.554', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('510', '提示报警[189]', 'DB21.555', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('511', '提示报警[190]', 'DB21.556', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('512', '提示报警[191]', 'DB21.557', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('513', '提示报警[192]', 'DB21.560', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('514', '提示报警[193]', 'DB21.561', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('515', '提示报警[194]', 'DB21.562', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('516', '提示报警[195]', 'DB21.563', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('517', '提示报警[196]', 'DB21.564', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('518', '提示报警[197]', 'DB21.565', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('519', '提示报警[198]', 'DB21.566', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('520', '提示报警[199]', 'DB21.567', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('521', '提示报警[200]', 'DB21.570', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('522', '提示报警[201]', 'DB21.571', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('523', '提示报警[202]', 'DB21.572', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('524', '提示报警[203]', 'DB21.573', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('525', '提示报警[204]', 'DB21.574', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('526', '提示报警[205]', 'DB21.575', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('527', '提示报警[206]', 'DB21.576', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('528', '提示报警[207]', 'DB21.577', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('529', '提示报警[208]', 'DB21.580', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('530', '提示报警[209]', 'DB21.581', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('531', '提示报警[210]', 'DB21.582', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('532', '提示报警[211]', 'DB21.583', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('533', '提示报警[212]', 'DB21.584', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('534', '提示报警[213]', 'DB21.585', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('535', '提示报警[214]', 'DB21.586', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('536', '提示报警[215]', 'DB21.587', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('537', '提示报警[216]', 'DB21.590', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('538', '提示报警[217]', 'DB21.591', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('539', '提示报警[218]', 'DB21.592', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('540', '提示报警[219]', 'DB21.593', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('541', '提示报警[220]', 'DB21.594', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('542', '提示报警[221]', 'DB21.595', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('543', '提示报警[222]', 'DB21.596', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('544', '提示报警[223]', 'DB21.597', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('545', '提示报警[224]', 'DB21.600', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('546', '提示报警[225]', 'DB21.601', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('547', '提示报警[226]', 'DB21.602', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('548', '提示报警[227]', 'DB21.603', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('549', '提示报警[228]', 'DB21.604', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('550', '提示报警[229]', 'DB21.605', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('551', '提示报警[230]', 'DB21.606', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('552', '提示报警[231]', 'DB21.607', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('553', '提示报警[232]', 'DB21.610', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('554', '提示报警[233]', 'DB21.611', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('555', '提示报警[234]', 'DB21.612', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('556', '提示报警[235]', 'DB21.613', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('557', '提示报警[236]', 'DB21.614', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('558', '提示报警[237]', 'DB21.615', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('559', '提示报警[238]', 'DB21.616', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('560', '提示报警[239]', 'DB21.617', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('561', '提示报警[240]', 'DB21.620', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('562', '提示报警[241]', 'DB21.621', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('563', '提示报警[242]', 'DB21.622', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('564', '提示报警[243]', 'DB21.623', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('565', '提示报警[244]', 'DB21.624', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('566', '提示报警[245]', 'DB21.625', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('567', '提示报警[246]', 'DB21.626', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('568', '提示报警[247]', 'DB21.627', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('569', '提示报警[248]', 'DB21.630', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('570', '提示报警[249]', 'DB21.631', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('571', '提示报警[250]', 'DB21.632', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('572', '提示报警[251]', 'DB21.633', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('573', '提示报警[252]', 'DB21.634', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('574', '提示报警[253]', 'DB21.635', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('575', '提示报警[254]', 'DB21.636', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('576', '提示报警[255]', 'DB21.637', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('577', '夹爪1夹爪气缸气缸伸出超时报警', 'DB21.640', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('578', '面板旋钮未切换成手动状态', 'DB21.641', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('579', '急停已按下禁止动作气缸', 'DB21.642', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('580', '夹爪1夹爪气缸伸出动作条件3不满足报警', 'DB21.643', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('581', '夹爪1夹爪气缸伸出动作条件4不满足报警', 'DB21.644', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('582', '夹爪1夹爪气缸伸出动作条件5不满足报警', 'DB21.645', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('583', '夹爪1夹爪气缸伸出动作条件6不满足报警', 'DB21.646', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('584', '夹爪1夹爪气缸伸出动作条件7不满足报警', 'DB21.647', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('585', '夹爪1夹爪气缸伸出动作条件8不满足报警', 'DB21.650', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('586', '夹爪1夹爪气缸伸出动作条件9不满足报警', 'DB21.651', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('587', '夹爪1夹爪气缸气缸缩回超时报警', 'DB21.652', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('588', '面板旋钮未切换成手动状态', 'DB21.653', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('589', '急停已按下禁止动作气缸', 'DB21.654', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('590', '夹爪1夹爪气缸缩回动作条件3不满足报警', 'DB21.655', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('591', '夹爪1夹爪气缸缩回动作条件4不满足报警', 'DB21.656', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('592', '夹爪1夹爪气缸缩回动作条件5不满足报警', 'DB21.657', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('593', '夹爪1夹爪气缸缩回动作条件6不满足报警', 'DB21.660', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('594', '夹爪1夹爪气缸缩回动作条件7不满足报警', 'DB21.661', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('595', '夹爪1夹爪气缸缩回动作条件8不满足报警', 'DB21.662', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('596', '夹爪1夹爪气缸缩回动作条件9不满足报警', 'DB21.663', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('597', '夹爪1夹爪气缸伸出缩回传感器同时有信号报警', 'DB21.664', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('598', '夹爪1夹爪气缸伸出缩回传感器同时无信号报警', 'DB21.665', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('599', '夹爪1夹爪气缸[22]', 'DB21.666', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('600', '夹爪1夹爪气缸[23]', 'DB21.667', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('601', '夹爪1夹爪气缸[24]', 'DB21.670', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('602', '夹爪1夹爪气缸[25]', 'DB21.671', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('603', '夹爪1夹爪气缸[26]', 'DB21.672', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('604', '夹爪1夹爪气缸[27]', 'DB21.673', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('605', '夹爪1夹爪气缸[28]', 'DB21.674', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('606', '夹爪1夹爪气缸[29]', 'DB21.675', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('607', '夹爪1夹紧输出后检测到气压不足报警', 'DB21.676', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('608', '夹爪1夹爪气缸[31]', 'DB21.677', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('609', '夹爪2夹爪气缸气缸伸出超时报警', 'DB21.680', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('610', '面板旋钮未切换成手动状态', 'DB21.681', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('611', '急停已按下禁止动作气缸', 'DB21.682', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('612', '夹爪2夹爪气缸伸出动作条件3不满足报警', 'DB21.683', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('613', '夹爪2夹爪气缸伸出动作条件4不满足报警', 'DB21.684', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('614', '夹爪2夹爪气缸伸出动作条件5不满足报警', 'DB21.685', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('615', '夹爪2夹爪气缸伸出动作条件6不满足报警', 'DB21.686', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('616', '夹爪2夹爪气缸伸出动作条件7不满足报警', 'DB21.687', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('617', '夹爪2夹爪气缸伸出动作条件8不满足报警', 'DB21.690', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('618', '夹爪2夹爪气缸伸出动作条件9不满足报警', 'DB21.691', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('619', '夹爪2夹爪气缸气缸缩回超时报警', 'DB21.692', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('620', '面板旋钮未切换成手动状态', 'DB21.693', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('621', '急停已按下禁止动作气缸', 'DB21.694', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('622', '夹爪2夹爪气缸缩回动作条件3不满足报警', 'DB21.695', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('623', '夹爪2夹爪气缸缩回动作条件4不满足报警', 'DB21.696', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('624', '夹爪2夹爪气缸缩回动作条件5不满足报警', 'DB21.697', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('625', '夹爪2夹爪气缸缩回动作条件6不满足报警', 'DB21.700', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('626', '夹爪2夹爪气缸缩回动作条件7不满足报警', 'DB21.701', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('627', '夹爪2夹爪气缸缩回动作条件8不满足报警', 'DB21.702', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('628', '夹爪2夹爪气缸缩回动作条件9不满足报警', 'DB21.703', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('629', '夹爪2夹爪气缸伸出缩回传感器同时有信号报警', 'DB21.704', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('630', '夹爪2夹爪气缸伸出缩回传感器同时无信号报警', 'DB21.705', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('631', '夹爪2夹爪气缸[22]', 'DB21.706', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('632', '夹爪2夹爪气缸[23]', 'DB21.707', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('633', '夹爪2夹爪气缸[24]', 'DB21.710', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('634', '夹爪2夹爪气缸[25]', 'DB21.711', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('635', '夹爪2夹爪气缸[26]', 'DB21.712', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('636', '夹爪2夹爪气缸[27]', 'DB21.713', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('637', '夹爪2夹爪气缸[28]', 'DB21.714', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('638', '夹爪2夹爪气缸[29]', 'DB21.715', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('639', '夹爪2夹紧输出后检测到气压不足报警', 'DB21.716', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('640', '夹爪2夹爪气缸[31]', 'DB21.717', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('641', '变距气缸气缸伸出超时报警', 'DB21.720', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('642', '面板旋钮未切换成手动状态', 'DB21.721', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('643', '急停已按下禁止动作气缸', 'DB21.722', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('644', '变距气缸伸出动作条件3不满足报警', 'DB21.723', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('645', '变距气缸伸出动作条件4不满足报警', 'DB21.724', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('646', '变距气缸伸出动作条件5不满足报警', 'DB21.725', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('647', '变距气缸伸出动作条件6不满足报警', 'DB21.726', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('648', '变距气缸伸出动作条件7不满足报警', 'DB21.727', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('649', '变距气缸伸出动作条件8不满足报警', 'DB21.730', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('650', '变距气缸伸出动作条件9不满足报警', 'DB21.731', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('651', '变距气缸气缸缩回超时报警', 'DB21.732', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('652', '面板旋钮未切换成手动状态', 'DB21.733', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('653', '急停已按下禁止动作气缸', 'DB21.734', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('654', '变距气缸缩回动作条件3不满足报警', 'DB21.735', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('655', '变距气缸缩回动作条件4不满足报警', 'DB21.736', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('656', '变距气缸缩回动作条件5不满足报警', 'DB21.737', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('657', '变距气缸缩回动作条件6不满足报警', 'DB21.740', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('658', '变距气缸缩回动作条件7不满足报警', 'DB21.741', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('659', '变距气缸缩回动作条件8不满足报警', 'DB21.742', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('660', '变距气缸缩回动作条件9不满足报警', 'DB21.743', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('661', '变距气缸伸出缩回传感器同时有信号报警', 'DB21.744', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('662', '变距气缸伸出缩回传感器同时无信号报警', 'DB21.745', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('663', '变距气缸[22]', 'DB21.746', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('664', '变距气缸[23]', 'DB21.747', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('665', '变距气缸[24]', 'DB21.750', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('666', '变距气缸[25]', 'DB21.751', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('667', '变距气缸[26]', 'DB21.752', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('668', '变距气缸[27]', 'DB21.753', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('669', '变距气缸[28]', 'DB21.754', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('670', '变距气缸[29]', 'DB21.755', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('671', '变距气缸[30]', 'DB21.756', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('672', '变距气缸[31]', 'DB21.757', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('673', '扫码气缸伸出超时报警', 'DB21.760', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('674', '面板旋钮未切换成手动状态', 'DB21.761', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('675', '急停已按下禁止动作气缸', 'DB21.762', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('676', '扫码气缸伸出动作条件3不满足报警', 'DB21.763', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('677', '扫码气缸伸出动作条件4不满足报警', 'DB21.764', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('678', '扫码气缸伸出动作条件5不满足报警', 'DB21.765', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('679', '扫码气缸伸出动作条件6不满足报警', 'DB21.766', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('680', '扫码气缸伸出动作条件7不满足报警', 'DB21.767', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('681', '扫码气缸伸出动作条件8不满足报警', 'DB21.770', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('682', '扫码气缸伸出动作条件9不满足报警', 'DB21.771', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('683', '扫码气缸缩回超时报警', 'DB21.772', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('684', '面板旋钮未切换成手动状态', 'DB21.773', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('685', '急停已按下禁止动作气缸', 'DB21.774', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('686', '扫码气缸缩回动作条件3不满足报警', 'DB21.775', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('687', '扫码气缸缩回动作条件4不满足报警', 'DB21.776', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('688', '扫码气缸缩回动作条件5不满足报警', 'DB21.777', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('689', '扫码气缸缩回动作条件6不满足报警', 'DB21.780', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('690', '扫码气缸缩回动作条件7不满足报警', 'DB21.781', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('691', '扫码气缸缩回动作条件8不满足报警', 'DB21.782', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('692', '扫码气缸缩回动作条件9不满足报警', 'DB21.783', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('693', '扫码气缸伸出缩回传感器同时有信号报警', 'DB21.784', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('694', '扫码气缸伸出缩回传感器同时无信号报警', 'DB21.785', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('695', '786', 'DB21.786', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('696', '787', 'DB21.787', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('697', '790', 'DB21.790', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('698', '791', 'DB21.791', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('699', '792', 'DB21.792', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('700', '793', 'DB21.793', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('701', '794', 'DB21.794', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('702', '795', 'DB21.795', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('703', '796', 'DB21.796', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('704', '797', 'DB21.797', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('705', '气缸5[0]', 'DB21.800', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('706', '气缸5[1]', 'DB21.801', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('707', '气缸5[2]', 'DB21.802', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('708', '气缸5[3]', 'DB21.803', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('709', '气缸5[4]', 'DB21.804', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('710', '气缸5[5]', 'DB21.805', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('711', '气缸5[6]', 'DB21.806', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('712', '气缸5[7]', 'DB21.807', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('713', '气缸5[8]', 'DB21.810', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('714', '气缸5[9]', 'DB21.811', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('715', '气缸5[10]', 'DB21.812', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('716', '气缸5[11]', 'DB21.813', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('717', '气缸5[12]', 'DB21.814', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('718', '气缸5[13]', 'DB21.815', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('719', '气缸5[14]', 'DB21.816', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('720', '气缸5[15]', 'DB21.817', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('721', '气缸5[16]', 'DB21.820', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('722', '气缸5[17]', 'DB21.821', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('723', '气缸5[18]', 'DB21.822', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('724', '气缸5[19]', 'DB21.823', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('725', '气缸5[20]', 'DB21.824', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('726', '气缸5[21]', 'DB21.825', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('727', '气缸5[22]', 'DB21.826', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('728', '气缸5[23]', 'DB21.827', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('729', '气缸5[24]', 'DB21.830', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('730', '气缸5[25]', 'DB21.831', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('731', '气缸5[26]', 'DB21.832', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('732', '气缸5[27]', 'DB21.833', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('733', '气缸5[28]', 'DB21.834', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('734', '气缸5[29]', 'DB21.835', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('735', '气缸5[30]', 'DB21.836', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('736', '气缸5[31]', 'DB21.837', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('737', '气缸6[0]', 'DB21.840', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('738', '气缸6[1]', 'DB21.841', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('739', '气缸6[2]', 'DB21.842', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('740', '气缸6[3]', 'DB21.843', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('741', '气缸6[4]', 'DB21.844', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('742', '气缸6[5]', 'DB21.845', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('743', '气缸6[6]', 'DB21.846', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('744', '气缸6[7]', 'DB21.847', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('745', '气缸6[8]', 'DB21.850', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('746', '气缸6[9]', 'DB21.851', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('747', '气缸6[10]', 'DB21.852', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('748', '气缸6[11]', 'DB21.853', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('749', '气缸6[12]', 'DB21.854', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('750', '气缸6[13]', 'DB21.855', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('751', '气缸6[14]', 'DB21.856', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('752', '气缸6[15]', 'DB21.857', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('753', '气缸6[16]', 'DB21.860', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('754', '气缸6[17]', 'DB21.861', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('755', '气缸6[18]', 'DB21.862', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('756', '气缸6[19]', 'DB21.863', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('757', '气缸6[20]', 'DB21.864', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('758', '气缸6[21]', 'DB21.865', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('759', '气缸6[22]', 'DB21.866', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('760', '气缸6[23]', 'DB21.867', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('761', '气缸6[24]', 'DB21.870', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('762', '气缸6[25]', 'DB21.871', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('763', '气缸6[26]', 'DB21.872', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('764', '气缸6[27]', 'DB21.873', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('765', '气缸6[28]', 'DB21.874', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('766', '气缸6[29]', 'DB21.875', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('767', '气缸6[30]', 'DB21.876', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('768', '气缸6[31]', 'DB21.877', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('769', '气缸7[0]', 'DB21.880', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('770', '气缸7[1]', 'DB21.881', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('771', '气缸7[2]', 'DB21.882', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('772', '气缸7[3]', 'DB21.883', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('773', '气缸7[4]', 'DB21.884', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('774', '气缸7[5]', 'DB21.885', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('775', '气缸7[6]', 'DB21.886', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('776', '气缸7[7]', 'DB21.887', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('777', '气缸7[8]', 'DB21.890', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('778', '气缸7[9]', 'DB21.891', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('779', '气缸7[10]', 'DB21.892', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('780', '气缸7[11]', 'DB21.893', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('781', '气缸7[12]', 'DB21.894', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('782', '气缸7[13]', 'DB21.895', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('783', '气缸7[14]', 'DB21.896', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('784', '气缸7[15]', 'DB21.897', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('785', '气缸7[16]', 'DB21.900', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('786', '气缸7[17]', 'DB21.901', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('787', '气缸7[18]', 'DB21.902', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('788', '气缸7[19]', 'DB21.903', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('789', '气缸7[20]', 'DB21.904', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('790', '气缸7[21]', 'DB21.905', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('791', '气缸7[22]', 'DB21.906', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('792', '气缸7[23]', 'DB21.907', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('793', '气缸7[24]', 'DB21.910', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('794', '气缸7[25]', 'DB21.911', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('795', '气缸7[26]', 'DB21.912', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('796', '气缸7[27]', 'DB21.913', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('797', '气缸7[28]', 'DB21.914', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('798', '气缸7[29]', 'DB21.915', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('799', '气缸7[30]', 'DB21.916', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('800', '气缸7[31]', 'DB21.917', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('801', '气缸8[0]', 'DB21.920', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('802', '气缸8[1]', 'DB21.921', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('803', '气缸8[2]', 'DB21.922', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('804', '气缸8[3]', 'DB21.923', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('805', '气缸8[4]', 'DB21.924', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('806', '气缸8[5]', 'DB21.925', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('807', '气缸8[6]', 'DB21.926', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('808', '气缸8[7]', 'DB21.927', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('809', '气缸8[8]', 'DB21.930', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('810', '气缸8[9]', 'DB21.931', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('811', '气缸8[10]', 'DB21.932', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('812', '气缸8[11]', 'DB21.933', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('813', '气缸8[12]', 'DB21.934', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('814', '气缸8[13]', 'DB21.935', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('815', '气缸8[14]', 'DB21.936', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('816', '气缸8[15]', 'DB21.937', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('817', '气缸8[16]', 'DB21.940', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('818', '气缸8[17]', 'DB21.941', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('819', '气缸8[18]', 'DB21.942', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('820', '气缸8[19]', 'DB21.943', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('821', '气缸8[20]', 'DB21.944', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('822', '气缸8[21]', 'DB21.945', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('823', '气缸8[22]', 'DB21.946', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('824', '气缸8[23]', 'DB21.947', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('825', '气缸8[24]', 'DB21.950', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('826', '气缸8[25]', 'DB21.951', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('827', '气缸8[26]', 'DB21.952', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('828', '气缸8[27]', 'DB21.953', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('829', '气缸8[28]', 'DB21.954', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('830', '气缸8[29]', 'DB21.955', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('831', '气缸8[30]', 'DB21.956', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('832', '气缸8[31]', 'DB21.957', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('833', '气缸9[0]', 'DB21.960', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('834', '气缸9[1]', 'DB21.961', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('835', '气缸9[2]', 'DB21.962', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('836', '气缸9[3]', 'DB21.963', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('837', '气缸9[4]', 'DB21.964', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('838', '气缸9[5]', 'DB21.965', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('839', '气缸9[6]', 'DB21.966', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('840', '气缸9[7]', 'DB21.967', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('841', '气缸9[8]', 'DB21.970', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('842', '气缸9[9]', 'DB21.971', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('843', '气缸9[10]', 'DB21.972', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('844', '气缸9[11]', 'DB21.973', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('845', '气缸9[12]', 'DB21.974', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('846', '气缸9[13]', 'DB21.975', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('847', '气缸9[14]', 'DB21.976', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('848', '气缸9[15]', 'DB21.977', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('849', '气缸9[16]', 'DB21.980', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('850', '气缸9[17]', 'DB21.981', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('851', '气缸9[18]', 'DB21.982', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('852', '气缸9[19]', 'DB21.983', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('853', '气缸9[20]', 'DB21.984', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('854', '气缸9[21]', 'DB21.985', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('855', '气缸9[22]', 'DB21.986', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('856', '气缸9[23]', 'DB21.987', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('857', '气缸9[24]', 'DB21.990', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('858', '气缸9[25]', 'DB21.991', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('859', '气缸9[26]', 'DB21.992', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('860', '气缸9[27]', 'DB21.993', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('861', '气缸9[28]', 'DB21.994', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('862', '气缸9[29]', 'DB21.995', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('863', '气缸9[30]', 'DB21.996', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('864', '气缸9[31]', 'DB21.997', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('865', '气缸10[0]', 'DB21.1000', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('866', '气缸10[1]', 'DB21.1001', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('867', '气缸10[2]', 'DB21.1002', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('868', '气缸10[3]', 'DB21.1003', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('869', '气缸10[4]', 'DB21.1004', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('870', '气缸10[5]', 'DB21.1005', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('871', '气缸10[6]', 'DB21.1006', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('872', '气缸10[7]', 'DB21.1007', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('873', '气缸10[8]', 'DB21.1010', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('874', '气缸10[9]', 'DB21.1011', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('875', '气缸10[10]', 'DB21.1012', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('876', '气缸10[11]', 'DB21.1013', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('877', '气缸10[12]', 'DB21.1014', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('878', '气缸10[13]', 'DB21.1015', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('879', '气缸10[14]', 'DB21.1016', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('880', '气缸10[15]', 'DB21.1017', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('881', '气缸10[16]', 'DB21.1020', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('882', '气缸10[17]', 'DB21.1021', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('883', '气缸10[18]', 'DB21.1022', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('884', '气缸10[19]', 'DB21.1023', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('885', '气缸10[20]', 'DB21.1024', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('886', '气缸10[21]', 'DB21.1025', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('887', '气缸10[22]', 'DB21.1026', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('888', '气缸10[23]', 'DB21.1027', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('889', '气缸10[24]', 'DB21.1030', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('890', '气缸10[25]', 'DB21.1031', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('891', '气缸10[26]', 'DB21.1032', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('892', '气缸10[27]', 'DB21.1033', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('893', '气缸10[28]', 'DB21.1034', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('894', '气缸10[29]', 'DB21.1035', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('895', '气缸10[30]', 'DB21.1036', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('896', '气缸10[31]', 'DB21.1037', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('897', '放料前夹爪1下方检测到电池', 'DB21.1040', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('898', '放料前夹爪1未检测到电池报错', 'DB21.1041', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('899', '放料前夹爪1夹爪未夹紧', 'DB21.1042', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('900', '放料后夹爪1检测到电池报错', 'DB21.1043', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('901', '放料后夹爪1夹爪未打开', 'DB21.1044', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('902', '放料后夹爪1下方未检测到电池', 'DB21.1045', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('903', '1046', 'DB21.1046', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('904', '1047', 'DB21.1047', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('905', '1050', 'DB21.1050', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('906', '1051', 'DB21.1051', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('907', '放料前夹爪2下方检测到电池', 'DB21.1052', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('908', '放料前夹爪2未检测到电池报错', 'DB21.1053', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('909', '放料前夹爪2夹爪未夹紧', 'DB21.1054', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('910', '放料后夹爪2检测到电池报错', 'DB21.1055', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('911', '放料后夹爪2夹爪未打开', 'DB21.1056', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('912', '放料后夹爪2下方未检测到电池', 'DB21.1057', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('913', '1060', 'DB21.1060', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('914', '1061', 'DB21.1061', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('915', '1062', 'DB21.1062', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('916', '1063', 'DB21.1063', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('917', '1064', 'DB21.1064', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('918', '1065', 'DB21.1065', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('919', '1066', 'DB21.1066', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('920', '1067', 'DB21.1067', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('921', '1070', 'DB21.1070', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('922', '提示：夹爪1移位请求超时', 'DB21.1071', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('923', '提示：夹爪2移位请求超时', 'DB21.1072', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('924', '提示：收到定位请求超时', 'DB21.1073', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('925', '提示：到达目标上方超时', 'DB21.1074', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('926', '提示：到达目标位置超时', 'DB21.1075', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('927', '提示：离开完成超时', 'DB21.1076', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('928', '提示：位置号返回错误', 'DB21.1077', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('929', '放料前夹爪1下方检测到电池', 'DB21.1080', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('930', '放料前夹爪1未检测到电池报错', 'DB21.1081', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('931', '放料前夹爪1夹爪未夹紧', 'DB21.1082', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('932', '放料后夹爪1检测到电池报错', 'DB21.1083', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('933', '放料后夹爪1夹爪未打开', 'DB21.1084', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('934', '放料后夹爪1下方未检测到电池', 'DB21.1085', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('935', '1086', 'DB21.1086', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('936', '1087', 'DB21.1087', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('937', '1090', 'DB21.1090', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('938', '1091', 'DB21.1091', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('939', '放料前夹爪2下方检测到电池', 'DB21.1092', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('940', '放料前夹爪2未检测到电池报错', 'DB21.1093', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('941', '放料前夹爪2夹爪未夹紧', 'DB21.1094', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('942', '放料后夹爪2检测到电池报错', 'DB21.1095', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('943', '放料后夹爪2夹爪未打开', 'DB21.1096', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('944', '放料后夹爪2下方未检测到电池', 'DB21.1097', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('945', '1100', 'DB21.1100', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('946', '1101', 'DB21.1101', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('947', '1102', 'DB21.1102', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('948', '1103', 'DB21.1103', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('949', '1104', 'DB21.1104', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('950', '1105', 'DB21.1105', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('951', '1106', 'DB21.1106', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('952', '1107', 'DB21.1107', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('953', '1110', 'DB21.1110', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('954', '提示：夹爪1移位请求超时', 'DB21.1111', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('955', '提示：夹爪2移位请求超时', 'DB21.1112', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('956', '提示：收到定位请求超时', 'DB21.1113', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('957', '提示：到达目标上方超时', 'DB21.1114', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('958', '提示：到达目标位置超时', 'DB21.1115', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('959', '提示：离开完成超时', 'DB21.1116', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('960', '提示：位置号返回错误', 'DB21.1117', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('961', '放料前夹爪1下方检测到电池', 'DB21.1120', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('962', '放料前夹爪1未检测到电池报错', 'DB21.1121', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('963', '放料前夹爪1夹爪未夹紧', 'DB21.1122', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('964', '放料后夹爪1检测到电池报错', 'DB21.1123', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('965', '放料后夹爪1夹爪未打开', 'DB21.1124', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('966', '放料后夹爪1下方未检测到电池', 'DB21.1125', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('967', '1126', 'DB21.1126', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('968', '1127', 'DB21.1127', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('969', '1130', 'DB21.1130', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('970', '1131', 'DB21.1131', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('971', '放料前夹爪2下方检测到电池', 'DB21.1132', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('972', '放料前夹爪2未检测到电池报错', 'DB21.1133', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('973', '放料前夹爪2夹爪未夹紧', 'DB21.1134', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('974', '放料后夹爪2检测到电池报错', 'DB21.1135', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('975', '放料后夹爪2夹爪未打开', 'DB21.1136', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('976', '放料后夹爪2下方未检测到电池', 'DB21.1137', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('977', '1140', 'DB21.1140', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('978', '1141', 'DB21.1141', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('979', '1142', 'DB21.1142', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('980', '1143', 'DB21.1143', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('981', '1144', 'DB21.1144', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('982', '1145', 'DB21.1145', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('983', '1146', 'DB21.1146', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('984', '1147', 'DB21.1147', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('985', '1150', 'DB21.1150', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('986', '提示：夹爪1移位请求超时', 'DB21.1151', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('987', '提示：夹爪2移位请求超时', 'DB21.1152', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('988', '提示：收到定位请求超时', 'DB21.1153', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('989', '提示：到达目标上方超时', 'DB21.1154', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('990', '提示：到达目标位置超时', 'DB21.1155', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('991', '提示：离开完成超时', 'DB21.1156', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('992', '提示：位置号返回错误', 'DB21.1157', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('993', '取料前夹爪1检测到电池报错', 'DB21.1160', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('994', '取料前夹爪1夹爪未打开', 'DB21.1161', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('995', '取料前夹爪1下方未检测到电池', 'DB21.1162', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('996', '取料后夹爪1未检测到电池报错', 'DB21.1163', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('997', '取料后夹爪1夹爪未夹紧', 'DB21.1164', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('998', '取料后夹爪1下方检测到电池', 'DB21.1165', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('999', '夹爪1下降后未检测到电池', 'DB21.1166', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1000', '夹爪1移位请求超时', 'DB21.1167', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1001', '复测位_取[8]', 'DB21.1170', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1002', '复测位_取[9]', 'DB21.1171', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1003', '复测位_取[10]', 'DB21.1172', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1004', '复测位_取[11]', 'DB21.1173', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1005', '复测位_取[12]', 'DB21.1174', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1006', '夹爪1移位请求超时', 'DB21.1175', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1007', '夹爪2移位请求超时', 'DB21.1176', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1008', '取料前夹爪2检测到电池报错', 'DB21.1177', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1009', '取料前夹爪2夹爪未打开', 'DB21.1180', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1010', '取料前夹爪2下方未检测到电池', 'DB21.1181', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1011', '取料后夹爪2未检测到电池报错', 'DB21.1182', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1012', '取料后夹爪2夹爪未夹紧', 'DB21.1183', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1013', '取料后夹爪2下方检测到电池', 'DB21.1184', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1014', '夹爪2下降后未检测到电池', 'DB21.1185', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1015', '夹爪2移位请求超时', 'DB21.1186', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1016', '复测位_取[23]', 'DB21.1187', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1017', '复测位_取[24]', 'DB21.1190', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1018', '复测位_取[25]', 'DB21.1191', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1019', '复测位_取[26]', 'DB21.1192', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1020', '收到定位请求超时', 'DB21.1193', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1021', '到达目标上方超时', 'DB21.1194', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1022', '到达目标位置超时', 'DB21.1195', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1023', '离开完成超时', 'DB21.1196', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1024', '位置号返回错误', 'DB21.1197', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1025', '放料前夹爪1下方检测到电池', 'DB21.1200', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1026', '放料前夹爪1未检测到电池报错', 'DB21.1201', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1027', '放料前夹爪1夹爪未夹紧', 'DB21.1202', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1028', '放料后夹爪1检测到电池报错', 'DB21.1203', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1029', '放料后夹爪1夹爪未打开', 'DB21.1204', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1030', '放料后夹爪1下方未检测到电池', 'DB21.1205', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1031', '复测位_放[6]', 'DB21.1206', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1032', '夹爪1移位请求超时', 'DB21.1207', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1033', '复测位_放[8]', 'DB21.1210', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1034', '复测位_放[9]', 'DB21.1211', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1035', '复测位_放[10]', 'DB21.1212', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1036', '复测位_放[11]', 'DB21.1213', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1037', '复测位_放[12]', 'DB21.1214', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1038', '夹爪1移位请求超时', 'DB21.1215', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1039', '夹爪2移位请求超时', 'DB21.1216', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1040', '放料前夹爪2下方检测到电池', 'DB21.1217', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1041', '放料前夹爪2未检测到电池报错', 'DB21.1220', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1042', '放料前夹爪2夹爪未夹紧', 'DB21.1221', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1043', '放料后夹爪2检测到电池报错', 'DB21.1222', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1044', '放料后夹爪2夹爪未打开', 'DB21.1223', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1045', '放料后夹爪2下方未检测到电池', 'DB21.1224', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1046', '复测位_放[21]', 'DB21.1225', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1047', '夹爪2移位请求超时', 'DB21.1226', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1048', '复测位_放[23]', 'DB21.1227', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1049', '复测位_放[24]', 'DB21.1230', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1050', '复测位_放[25]', 'DB21.1231', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1051', '复测位_放[26]', 'DB21.1232', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1052', '收到定位请求超时', 'DB21.1233', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1053', '到达目标上方超时', 'DB21.1234', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1054', '到达目标位置超时', 'DB21.1235', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1055', '离开完成超时', 'DB21.1236', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1056', '位置号返回错误', 'DB21.1237', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1057', '放料前夹爪1下方检测到电池', 'DB21.1240', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1058', '放料前夹爪1未检测到电池报错', 'DB21.1241', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1059', '放料前夹爪1夹爪未夹紧', 'DB21.1242', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1060', '放料后夹爪1检测到电池报错', 'DB21.1243', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1061', '放料后夹爪1夹爪未打开', 'DB21.1244', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1062', '放料后夹爪1下方未检测到电池', 'DB21.1245', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1063', 'NG拉带[6]', 'DB21.1246', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1064', '夹爪1移位请求超时', 'DB21.1247', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1065', 'NG拉带[8]', 'DB21.1250', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1066', 'NG拉带[9]', 'DB21.1251', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1067', '放料前夹爪2下方检测到电池', 'DB21.1252', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1068', '放料前夹爪2未检测到电池报错', 'DB21.1253', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1069', '放料前夹爪2夹爪未夹紧', 'DB21.1254', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1070', '放料后夹爪2检测到电池报错', 'DB21.1255', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1071', '放料后夹爪2夹爪未打开', 'DB21.1256', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1072', '放料后夹爪2下方未检测到电池', 'DB21.1257', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1073', '1260', 'DB21.1260', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1074', '1261', 'DB21.1261', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1075', '1262', 'DB21.1262', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1076', '1263', 'DB21.1263', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1077', '1264', 'DB21.1264', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1078', '1265', 'DB21.1265', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1079', '1266', 'DB21.1266', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1080', '1267', 'DB21.1267', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1081', '1270', 'DB21.1270', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1082', '提示：夹爪1移位请求超时', 'DB21.1271', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1083', '提示：夹爪2移位请求超时', 'DB21.1272', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1084', '提示：收到定位请求超时', 'DB21.1273', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1085', '提示：到达目标上方超时', 'DB21.1274', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1086', '提示：到达目标位置超时', 'DB21.1275', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1087', '提示：离开完成超时', 'DB21.1276', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1088', '提示：位置号返回错误', 'DB21.1277', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1089', 'E99拉带[0]', 'DB21.1280', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1090', 'E99拉带[1]', 'DB21.1281', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1091', 'E99拉带[2]', 'DB21.1282', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1092', 'E99拉带[3]', 'DB21.1283', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1093', 'E99拉带[4]', 'DB21.1284', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1094', 'E99拉带[5]', 'DB21.1285', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1095', 'E99拉带[6]', 'DB21.1286', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1096', 'E99拉带[7]', 'DB21.1287', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1097', 'E99拉带[8]', 'DB21.1290', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1098', 'E99拉带[9]', 'DB21.1291', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1099', 'E99拉带[10]', 'DB21.1292', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1100', 'E99拉带[11]', 'DB21.1293', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1101', 'E99拉带[12]', 'DB21.1294', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1102', 'E99拉带[13]', 'DB21.1295', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1103', 'E99拉带[14]', 'DB21.1296', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1104', 'E99拉带[15]', 'DB21.1297', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1105', 'E99拉带[16]', 'DB21.1300', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1106', 'E99拉带[17]', 'DB21.1301', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1107', 'E99拉带[18]', 'DB21.1302', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1108', 'E99拉带[19]', 'DB21.1303', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1109', 'E99拉带[20]', 'DB21.1304', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1110', 'E99拉带[21]', 'DB21.1305', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1111', 'E99拉带[22]', 'DB21.1306', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1112', 'E99拉带[23]', 'DB21.1307', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1113', 'E99拉带[24]', 'DB21.1310', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1114', 'E99拉带[25]', 'DB21.1311', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1115', 'E99拉带[26]', 'DB21.1312', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1116', 'E99拉带[27]', 'DB21.1313', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1117', 'E99拉带[28]', 'DB21.1314', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1118', 'E99拉带[29]', 'DB21.1315', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1119', 'E99拉带[30]', 'DB21.1316', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1120', 'E99拉带[31]', 'DB21.1317', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1121', '取料前夹爪1检测到电池报错', 'DB21.1320', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1122', '取料前夹爪1夹爪未打开', 'DB21.1321', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1123', '取料前夹爪1下方未检测到电池', 'DB21.1322', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1124', '取料后夹爪1未检测到电池报错', 'DB21.1323', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1125', '取料后夹爪1夹爪未夹紧', 'DB21.1324', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1126', '取料后夹爪1下方检测到电池', 'DB21.1325', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1127', '夹爪1下降后未检测到电池', 'DB21.1326', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1128', '1327', 'DB21.1327', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1129', '1330', 'DB21.1330', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1130', '1331', 'DB21.1331', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1131', '取料前夹爪2检测到电池报错', 'DB21.1332', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1132', '取料前夹爪2夹爪未打开', 'DB21.1333', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1133', '取料前夹爪2下方未检测到电池', 'DB21.1334', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1134', '取料后夹爪2未检测到电池报错', 'DB21.1335', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1135', '取料后夹爪2夹爪未夹紧', 'DB21.1336', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1136', '取料后夹爪2下方检测到电池', 'DB21.1337', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1137', '夹爪2下降后未检测到电池', 'DB21.1340', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1138', '1341', 'DB21.1341', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1139', '1342', 'DB21.1342', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1140', '1343', 'DB21.1343', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1141', '1344', 'DB21.1344', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1142', '1345', 'DB21.1345', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1143', '1346', 'DB21.1346', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1144', '1347', 'DB21.1347', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1145', '1350', 'DB21.1350', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1146', '提示：夹爪1移位请求超时', 'DB21.1351', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1147', '提示：夹爪2移位请求超时', 'DB21.1352', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1148', '提示：收到定位请求超时', 'DB21.1353', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1149', '提示：到达目标上方超时', 'DB21.1354', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1150', '提示：到达目标位置超时', 'DB21.1355', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1151', '提示：离开完成超时', 'DB21.1356', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1152', '提示：位置号返回错误', 'DB21.1357', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1153', '备用1[0]', 'DB21.1360', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1154', '备用1[1]', 'DB21.1361', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1155', '备用1[2]', 'DB21.1362', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1156', '备用1[3]', 'DB21.1363', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1157', '备用1[4]', 'DB21.1364', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1158', '备用1[5]', 'DB21.1365', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1159', '备用1[6]', 'DB21.1366', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1160', '备用1[7]', 'DB21.1367', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1161', '备用1[8]', 'DB21.1370', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1162', '备用1[9]', 'DB21.1371', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1163', '备用1[10]', 'DB21.1372', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1164', '备用1[11]', 'DB21.1373', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1165', '备用1[12]', 'DB21.1374', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1166', '备用1[13]', 'DB21.1375', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1167', '备用1[14]', 'DB21.1376', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1168', '备用1[15]', 'DB21.1377', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1169', '备用1[16]', 'DB21.1380', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1170', '备用1[17]', 'DB21.1381', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1171', '备用1[18]', 'DB21.1382', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1172', '备用1[19]', 'DB21.1383', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1173', '备用1[20]', 'DB21.1384', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1174', '备用1[21]', 'DB21.1385', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1175', '备用1[22]', 'DB21.1386', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1176', '备用1[23]', 'DB21.1387', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1177', '备用1[24]', 'DB21.1390', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1178', '备用1[25]', 'DB21.1391', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1179', '备用1[26]', 'DB21.1392', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1180', '备用1[27]', 'DB21.1393', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1181', '备用1[28]', 'DB21.1394', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1182', '备用1[29]', 'DB21.1395', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1183', '备用1[30]', 'DB21.1396', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1184', '备用1[31]', 'DB21.1397', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1185', '备用2[0]', 'DB21.1400', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1186', '备用2[1]', 'DB21.1401', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1187', '备用2[2]', 'DB21.1402', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1188', '备用2[3]', 'DB21.1403', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1189', '备用2[4]', 'DB21.1404', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1190', '备用2[5]', 'DB21.1405', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1191', '备用2[6]', 'DB21.1406', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1192', '备用2[7]', 'DB21.1407', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1193', '备用2[8]', 'DB21.1410', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1194', '备用2[9]', 'DB21.1411', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1195', '备用2[10]', 'DB21.1412', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1196', '备用2[11]', 'DB21.1413', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1197', '备用2[12]', 'DB21.1414', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1198', '备用2[13]', 'DB21.1415', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1199', '备用2[14]', 'DB21.1416', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1200', '备用2[15]', 'DB21.1417', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1201', '备用2[16]', 'DB21.1420', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1202', '备用2[17]', 'DB21.1421', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1203', '备用2[18]', 'DB21.1422', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1204', '备用2[19]', 'DB21.1423', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1205', '备用2[20]', 'DB21.1424', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1206', '备用2[21]', 'DB21.1425', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1207', '备用2[22]', 'DB21.1426', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1208', '备用2[23]', 'DB21.1427', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1209', '备用2[24]', 'DB21.1430', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1210', '备用2[25]', 'DB21.1431', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1211', '备用2[26]', 'DB21.1432', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1212', '备用2[27]', 'DB21.1433', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1213', '备用2[28]', 'DB21.1434', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1214', '备用2[29]', 'DB21.1435', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1215', '备用2[30]', 'DB21.1436', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1216', '备用2[31]', 'DB21.1437', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1217', '1901工位拆组盘前物流线反馈托盘电池有无感应器1异常', 'DB21.1440', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1218', '1901工位拆组盘前物流线反馈托盘电池有无感应器2异常', 'DB21.1441', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1219', '1901工位拆组盘前物流线反馈托盘电池有无感应器3异常', 'DB21.1442', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1220', '1901工位机器人拆组盘中物流线断开了拆组请求信号', 'DB21.1443', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1221', '1901工位机器人拆组盘中物流线断开了有无盘信号', 'DB21.1444', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1222', '1901工位机器人拆组盘中物流线断开了顶升到位信号', 'DB21.1445', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1223', '1901工位拆组完成后物流线反馈托盘电池超高感应器异常', 'DB21.1446', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1224', '1901工位拆组完成后物流线反馈托盘电池有无感应器异常', 'DB21.1447', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1225', '1901工位机器人拆组工位记忆有托盘，物流线未给有盘信号', 'DB21.1450', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1226', '1901工位机器人拆组盘中信号异常冲突报警', 'DB21.1451', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1227', '1901工位机器人拆组盘中物流线工位突然报警或人为切到手动模式', 'DB21.1452', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1228', '1453', 'DB21.1453', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1229', '1454', 'DB21.1454', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1230', '1455', 'DB21.1455', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1231', '1456', 'DB21.1456', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1232', '1457', 'DB21.1457', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1233', '提示：1901工位PC扫码超时', 'DB21.1460', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1234', '提示：1901工位PC扫码失败，请到上位机处理', 'DB21.1461', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1235', '提示：1901工位等待物流线托盘就绪给允许拆组盘信号', 'DB21.1462', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1236', '提示：1901工位等待物流线给顶升到位和有无盘信号', 'DB21.1463', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1237', '提示：1901工位PC绑盘超时', 'DB21.1464', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1238', '提示：1901工位等待物流线允许出盘', 'DB21.1465', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1239', '提示：1901工位物流线允许出盘信号未复位', 'DB21.1466', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1240', '提示：1901工位拆组盘物流交互流程初始化条件不足', 'DB21.1467', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1241', '提示：1901工位物流线拆组盘工位不在自动状态或有报警', 'DB21.1470', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1242', '1471', 'DB21.1471', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1243', '1472', 'DB21.1472', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1244', '1473', 'DB21.1473', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1245', '1474', 'DB21.1474', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1246', '1475', 'DB21.1475', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1247', '1476', 'DB21.1476', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1248', '1477', 'DB21.1477', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1249', '1902工位拆组盘前物流线反馈托盘电池有无感应器1异常', 'DB21.1480', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1250', '1902工位拆组盘前物流线反馈托盘电池有无感应器2异常', 'DB21.1481', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1251', '1902工位拆组盘前物流线反馈托盘电池有无感应器3异常', 'DB21.1482', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1252', '1902工位机器人拆组盘中物流线断开了拆组请求信号', 'DB21.1483', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1253', '1902工位机器人拆组盘中物流线断开了有无盘信号', 'DB21.1484', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1254', '1902工位机器人拆组盘中物流线断开了顶升到位信号', 'DB21.1485', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1255', '1902工位拆组完成后物流线反馈托盘电池超高感应器异常', 'DB21.1486', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1256', '1902工位拆组完成后物流线反馈托盘电池有无感应器异常', 'DB21.1487', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1257', '1902工位机器人拆组工位记忆有托盘，物流线未给有盘信号', 'DB21.1490', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1258', '1902工位机器人拆组盘中信号异常冲突报警', 'DB21.1491', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1259', '1902工位机器人拆组盘中物流线工位突然报警或人为切到手动模式', 'DB21.1492', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1260', '1493', 'DB21.1493', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1261', '1494', 'DB21.1494', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1262', '1495', 'DB21.1495', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1263', '1496', 'DB21.1496', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1264', '1497', 'DB21.1497', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1265', '提示：1902工位PC扫码超时', 'DB21.1500', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1266', '提示：1902工位PC扫码失败，请到上位机处理', 'DB21.1501', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1267', '提示：1902工位等待物流线托盘就绪给允许拆组盘信号', 'DB21.1502', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1268', '提示：1902工位等待物流线给顶升到位和有无盘信号', 'DB21.1503', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1269', '提示：1902工位PC绑盘超时', 'DB21.1504', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1270', '提示：1902工位等待物流线允许出盘', 'DB21.1505', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1271', '提示：1902工位物流线允许出盘信号未复位', 'DB21.1506', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1272', '提示：1902工位拆组盘物流交互流程初始化条件不足', 'DB21.1507', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1273', '提示：1902工位物流线拆组盘工位不在自动状态或有报警', 'DB21.1510', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1274', '1511', 'DB21.1511', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1275', '1512', 'DB21.1512', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1276', '1513', 'DB21.1513', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1277', '1514', 'DB21.1514', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1278', '1515', 'DB21.1515', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1279', '1516', 'DB21.1516', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1280', '1517', 'DB21.1517', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1281', '1520', 'DB21.1520', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1282', '1521', 'DB21.1521', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1283', '1522', 'DB21.1522', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1284', '1523', 'DB21.1523', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1285', '1524', 'DB21.1524', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1286', '1525', 'DB21.1525', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1287', '1526', 'DB21.1526', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1288', '1527', 'DB21.1527', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1289', '1530', 'DB21.1530', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1290', '1531', 'DB21.1531', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1291', '1532', 'DB21.1532', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1292', '1533', 'DB21.1533', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1293', '1534', 'DB21.1534', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1294', '1535', 'DB21.1535', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1295', '1536', 'DB21.1536', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1296', '1537', 'DB21.1537', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1297', '1540', 'DB21.1540', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1298', '1541', 'DB21.1541', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1299', '1542', 'DB21.1542', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1300', '1543', 'DB21.1543', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1301', '1544', 'DB21.1544', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1302', '1545', 'DB21.1545', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1303', '1546', 'DB21.1546', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1304', '1547', 'DB21.1547', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1305', '1550', 'DB21.1550', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1306', '1551', 'DB21.1551', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1307', '1552', 'DB21.1552', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1308', '1553', 'DB21.1553', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1309', '1554', 'DB21.1554', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1310', '1555', 'DB21.1555', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1311', '1556', 'DB21.1556', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1312', '1557', 'DB21.1557', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1313', 'A004拉带无安全条件，禁止手动', 'DB21.1560', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1314', 'A004拉带不在手动状态，禁止手动', 'DB21.1561', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1315', 'A004拉带不在手动状态，禁止清除数据', 'DB21.1562', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1316', 'A004拉带入口有电池无感应', 'DB21.1563', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1317', 'A004拉带入口无电池有感应', 'DB21.1564', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1318', 'A004拉带出料防叠传感器未触发', 'DB21.1565', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1319', 'A004拉带入口处无记忆，防叠检测异常', 'DB21.1566', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1320', 'A004拉带出口电池追尾报警', 'DB21.1567', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1321', '1570', 'DB21.1570', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1322', '1571', 'DB21.1571', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1323', 'A004拉带变频器有报警', 'DB21.1572', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1324', 'A004拉带扭矩超限报警', 'DB21.1573', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1325', '1574', 'DB21.1574', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1326', '1575', 'DB21.1575', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1327', '1576', 'DB21.1576', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1328', '1577', 'DB21.1577', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1329', '提示_A004拉带满料请人工取走电池', 'DB21.1580', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1330', '1581', 'DB21.1581', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1331', '1582', 'DB21.1582', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1332', '1583', 'DB21.1583', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1333', '1584', 'DB21.1584', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1334', '1585', 'DB21.1585', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1335', '1586', 'DB21.1586', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1336', '1587', 'DB21.1587', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1337', '1590', 'DB21.1590', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1338', '1591', 'DB21.1591', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1339', '1592', 'DB21.1592', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1340', '1593', 'DB21.1593', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1341', '1594', 'DB21.1594', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1342', '1595', 'DB21.1595', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1343', '1596', 'DB21.1596', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1344', '1597', 'DB21.1597', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1345', '拉带5[0]', 'DB21.1600', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1346', '拉带5[1]', 'DB21.1601', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1347', '拉带5[2]', 'DB21.1602', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1348', '拉带5[3]', 'DB21.1603', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1349', '拉带5[4]', 'DB21.1604', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1350', '拉带5[5]', 'DB21.1605', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1351', '拉带5[6]', 'DB21.1606', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1352', '拉带5[7]', 'DB21.1607', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1353', '拉带5[8]', 'DB21.1610', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1354', '拉带5[9]', 'DB21.1611', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1355', '拉带5[10]', 'DB21.1612', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1356', '拉带5[11]', 'DB21.1613', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1357', '拉带5[12]', 'DB21.1614', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1358', '拉带5[13]', 'DB21.1615', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1359', '拉带5[14]', 'DB21.1616', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1360', '拉带5[15]', 'DB21.1617', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1361', '拉带5[16]', 'DB21.1620', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1362', '拉带5[17]', 'DB21.1621', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1363', '拉带5[18]', 'DB21.1622', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1364', '拉带5[19]', 'DB21.1623', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1365', '拉带5[20]', 'DB21.1624', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1366', '拉带5[21]', 'DB21.1625', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1367', '拉带5[22]', 'DB21.1626', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1368', '拉带5[23]', 'DB21.1627', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1369', '拉带5[24]', 'DB21.1630', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1370', '拉带5[25]', 'DB21.1631', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1371', '拉带5[26]', 'DB21.1632', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1372', '拉带5[27]', 'DB21.1633', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1373', '拉带5[28]', 'DB21.1634', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1374', '拉带5[29]', 'DB21.1635', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1375', '拉带5[30]', 'DB21.1636', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1376', '拉带5[31]', 'DB21.1637', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1377', '拉带6[0]', 'DB21.1640', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1378', '拉带6[1]', 'DB21.1641', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1379', '拉带6[2]', 'DB21.1642', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1380', '拉带6[3]', 'DB21.1643', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1381', '拉带6[4]', 'DB21.1644', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1382', '拉带6[5]', 'DB21.1645', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1383', '拉带6[6]', 'DB21.1646', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1384', '拉带6[7]', 'DB21.1647', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1385', '拉带6[8]', 'DB21.1650', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1386', '拉带6[9]', 'DB21.1651', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1387', '拉带6[10]', 'DB21.1652', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1388', '拉带6[11]', 'DB21.1653', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1389', '拉带6[12]', 'DB21.1654', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1390', '拉带6[13]', 'DB21.1655', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1391', '拉带6[14]', 'DB21.1656', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1392', '拉带6[15]', 'DB21.1657', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1393', '拉带6[16]', 'DB21.1660', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1394', '拉带6[17]', 'DB21.1661', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1395', '拉带6[18]', 'DB21.1662', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1396', '拉带6[19]', 'DB21.1663', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1397', '拉带6[20]', 'DB21.1664', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1398', '拉带6[21]', 'DB21.1665', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1399', '拉带6[22]', 'DB21.1666', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1400', '拉带6[23]', 'DB21.1667', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1401', '拉带6[24]', 'DB21.1670', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1402', '拉带6[25]', 'DB21.1671', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1403', '拉带6[26]', 'DB21.1672', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1404', '拉带6[27]', 'DB21.1673', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1405', '拉带6[28]', 'DB21.1674', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1406', '拉带6[29]', 'DB21.1675', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1407', '拉带6[30]', 'DB21.1676', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1408', '拉带6[31]', 'DB21.1677', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1409', '1680', 'DB21.1680', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1410', 'A001拉带不在手动状态，禁止手动', 'DB21.1681', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1411', 'A001拉带不在手动状态，禁止清除数据', 'DB21.1682', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1412', 'A001拉带当前流程应无电池感应', 'DB21.1683', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1413', 'A001拉带当前流程应有电池感应', 'DB21.1684', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1414', 'A001防追尾传感器未触发报警', 'DB21.1685', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1415', '1686', 'DB21.1686', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1416', 'A001拉带进料超时', 'DB21.1687', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1417', 'A001拉带电池发生了错位或追尾，请人工检查', 'DB21.1690', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1418', '1691', 'DB21.1691', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1419', 'A001拉带变频器有报警', 'DB21.1692', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1420', 'A001拉带扭矩超限报警', 'DB21.1693', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1421', '1694', 'DB21.1694', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1422', '1695', 'DB21.1695', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1423', '1696', 'DB21.1696', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1424', '1697', 'DB21.1697', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1425', '1697', 'DB21.1700', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1426', '提示_A001拉带前站回复完成确认超时', 'DB21.1701', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1427', '1702', 'DB21.1702', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1428', '1703', 'DB21.1703', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1429', '1704', 'DB21.1704', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1430', '1705', 'DB21.1705', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1431', '1706', 'DB21.1706', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1432', '1707', 'DB21.1707', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1433', '1710', 'DB21.1710', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1434', '1711', 'DB21.1711', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1435', '1712', 'DB21.1712', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1436', '1713', 'DB21.1713', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1437', '1714', 'DB21.1714', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1438', '1715', 'DB21.1715', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1439', '1716', 'DB21.1716', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1440', '1717', 'DB21.1717', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1441', '1720', 'DB21.1720', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1442', 'A002拉带不在手动状态，禁止手动', 'DB21.1721', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1443', 'A002拉带不在手动状态，禁止清除数据', 'DB21.1722', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1444', 'A002拉带当前流程应该无电池记忆', 'DB21.1723', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1445', 'A002拉带当前流程应无电池感应', 'DB21.1724', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1446', 'A002拉带当前流程应有电池感应', 'DB21.1725', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1447', 'A002拉带进料时本站和前站都同时检测到', 'DB21.1726', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1448', 'A002拉带进料超时', 'DB21.1727', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1449', 'A002防追尾传感器未触发报警', 'DB21.1730', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1450', 'A002电池发生了错位或追尾，请人工检查', 'DB21.1731', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1451', 'A002拉带变频器有报警', 'DB21.1732', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1452', 'A002拉带扭矩超限报警', 'DB21.1733', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1453', '1734', 'DB21.1734', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1454', '1735', 'DB21.1735', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1455', '1736', 'DB21.1736', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1456', '1737', 'DB21.1737', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1457', '提示_A002拉带前站回复完成确认超时', 'DB21.1740', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1458', '提示_A002拉带上位机回复扫码结果超时', 'DB21.1741', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1459', '1742', 'DB21.1742', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1460', '1743', 'DB21.1743', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1461', '1744', 'DB21.1744', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1462', '1745', 'DB21.1745', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1463', '1746', 'DB21.1746', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1464', '1747', 'DB21.1747', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1465', '1750', 'DB21.1750', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1466', '1751', 'DB21.1751', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1467', '1752', 'DB21.1752', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1468', '1753', 'DB21.1753', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1469', '1754', 'DB21.1754', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1470', '1755', 'DB21.1755', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1471', '1756', 'DB21.1756', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1472', '1757', 'DB21.1757', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1473', 'A003拉带无安全条件，禁止手动', 'DB21.1760', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1474', 'A003拉带不在手动状态，禁止手动', 'DB21.1761', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1475', 'A003拉带不在手动状态，禁止清除数据', 'DB21.1762', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1476', 'A003拉带当前流程应无电池感应', 'DB21.1763', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1477', 'A003拉带当前流程应无电池记忆', 'DB21.1764', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1478', 'A003拉带防追尾传感器未触发报警', 'DB21.1765', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1479', 'A003拉带进料时本站和前站都同时检测到', 'DB21.1766', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1480', 'A003拉带进料超时', 'DB21.1767', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1481', 'A003拉带发生了追尾报警', 'DB21.1770', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1482', 'A003拉带当前流程应有电池感应', 'DB21.1771', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1483', 'A003拉带变频器有报警', 'DB21.1772', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1484', 'A003拉带扭矩超限报警', 'DB21.1773', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1485', '1774', 'DB21.1774', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1486', '1775', 'DB21.1775', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1487', '1776', 'DB21.1776', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1488', '1777', 'DB21.1777', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1489', '提示_A003拉带前站回复完成确认超时', 'DB21.1780', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1490', '提示_A003拉带上位机回复移位请求超时', 'DB21.1781', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1491', '1782', 'DB21.1782', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1492', '1783', 'DB21.1783', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1493', '1784', 'DB21.1784', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1494', '1785', 'DB21.1785', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1495', '1786', 'DB21.1786', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1496', '1787', 'DB21.1787', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1497', '1790', 'DB21.1790', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1498', '1791', 'DB21.1791', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1499', '1792', 'DB21.1792', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1500', '1793', 'DB21.1793', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1501', '1794', 'DB21.1794', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1502', '1795', 'DB21.1795', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1503', '1796', 'DB21.1796', '1');
INSERT INTO `wcs_alarm_dic` VALUES ('1504', '1797', 'DB21.1797', '1');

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
-- Table structure for wcs_autoocv_clear
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_clear`;
CREATE TABLE `wcs_autoocv_clear` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `NormValue` float DEFAULT NULL COMMENT '标准值',
  `TestValue` float DEFAULT NULL COMMENT '测试值',
  `MeanValue` float DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of wcs_autoocv_clear
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_clear_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_clear_h`;
CREATE TABLE `wcs_autoocv_clear_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `NormValue` float DEFAULT NULL COMMENT '标准值',
  `TestValue` float DEFAULT NULL COMMENT '测试值',
  `MeanValue` float DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of wcs_autoocv_clear_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_master
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_master`;
CREATE TABLE `wcs_autoocv_master` (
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
-- Records of wcs_autoocv_master
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_master_h`;
CREATE TABLE `wcs_autoocv_master_h` (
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
-- Records of wcs_autoocv_master_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_test`;
CREATE TABLE `wcs_autoocv_test` (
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
-- Records of wcs_autoocv_test
-- ----------------------------
INSERT INTO `wcs_autoocv_test` VALUES ('1', '', '', '1', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('2', '', '', '2', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('3', '', '', '3', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('4', '', '', '4', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('5', '', '', '5', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('6', '', '', '6', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('7', '', '', '7', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('8', '', '', '8', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('9', '', '', '9', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('10', '', '', '10', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('11', '', '', '11', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('12', '', '', '12', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '');
INSERT INTO `wcs_autoocv_test` VALUES ('13', '', '', '13', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('14', '', '', '14', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('15', '', '', '15', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('16', '', '', '16', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('17', '', '', '17', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('18', '', '', '18', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('19', '', '', '19', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('20', '', '', '20', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('21', '', '', '21', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('22', '', '', '22', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('23', '', '', '23', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('24', '', '', '24', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('25', '', '', '25', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `wcs_autoocv_test` VALUES ('26', '', '', '26', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('27', '', '', '27', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('28', '', '', '28', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('29', '', '', '29', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('30', '', '', '30', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('31', '', '', '31', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('32', '', '', '32', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('33', '', '', '33', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('34', '', '', '34', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('35', '', '', '35', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('36', '', '', '36', '0', '0', '0', '0', '0', '0', '2025-03-04 11:15:39', 'OK');
INSERT INTO `wcs_autoocv_test` VALUES ('37', ' ', ' ', '37', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('38', ' ', ' ', '38', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('39', ' ', ' ', '39', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('40', ' ', ' ', '40', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('41', ' ', ' ', '41', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('42', ' ', ' ', '42', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('43', ' ', ' ', '43', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('44', ' ', ' ', '44', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('45', ' ', ' ', '45', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('46', ' ', ' ', '46', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('47', ' ', ' ', '47', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');
INSERT INTO `wcs_autoocv_test` VALUES ('48', ' ', ' ', '48', '0', '0', '0', '0', '0', '0', '2025-01-07 08:54:21', '0');

-- ----------------------------
-- Table structure for wcs_autoocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_test_h`;
CREATE TABLE `wcs_autoocv_test_h` (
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of wcs_autoocv_test_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_batt
-- ----------------------------
DROP TABLE IF EXISTS `wcs_batt`;
CREATE TABLE `wcs_batt` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of wcs_batt
-- ----------------------------
INSERT INTO `wcs_batt` VALUES ('1', 'TestCode2', '1', '001CEYF0000001EC80100014', '2025-03-18 21:00:46');
INSERT INTO `wcs_batt` VALUES ('2', 'TestCode2', '2', '001CEYF0000008F2C0402385', '2025-03-18 21:00:46');
INSERT INTO `wcs_batt` VALUES ('3', 'TestCode2', '3', '001CEYF0000008F280402616', '2025-03-18 21:00:18');
INSERT INTO `wcs_batt` VALUES ('4', 'TestCode2', '4', ' ', '2025-03-18 21:00:18');
INSERT INTO `wcs_batt` VALUES ('5', 'TestCode2', '5', ' ', '2025-03-18 20:59:22');
INSERT INTO `wcs_batt` VALUES ('6', 'TestCode2', '6', ' ', '2025-03-18 20:59:22');
INSERT INTO `wcs_batt` VALUES ('7', 'TestCode2', '7', ' ', '2025-03-18 20:54:52');
INSERT INTO `wcs_batt` VALUES ('8', 'TestCode2', '8', ' ', '2025-03-18 20:54:52');
INSERT INTO `wcs_batt` VALUES ('9', 'TestCode2', '9', ' ', '2025-03-18 20:53:57');
INSERT INTO `wcs_batt` VALUES ('10', 'TestCode2', '10', ' ', '2025-03-18 20:53:57');
INSERT INTO `wcs_batt` VALUES ('11', 'TestCode2', '11', '001CEYF0000008F2C0406708', '2025-03-18 20:48:47');
INSERT INTO `wcs_batt` VALUES ('12', 'TestCode2', '12', '001CEYF0000008F280400247', '2025-03-18 20:48:47');
INSERT INTO `wcs_batt` VALUES ('13', 'TestCode2', '13', '001CEYF0000008F2F0404914', '2025-03-18 21:23:32');
INSERT INTO `wcs_batt` VALUES ('14', 'TestCode2', '14', '001CEYF0000008F260403642', '2025-03-18 21:23:32');
INSERT INTO `wcs_batt` VALUES ('15', 'TestCode2', '15', '001CEYF0000008F270404210', '2025-03-18 21:21:32');
INSERT INTO `wcs_batt` VALUES ('16', 'TestCode2', '16', '001CEYF0000008F290406857', '2025-03-18 21:21:32');
INSERT INTO `wcs_batt` VALUES ('17', 'TestCode2', '17', '001CEYF0000008F2G0404050', '2025-03-18 21:17:18');
INSERT INTO `wcs_batt` VALUES ('18', 'TestCode2', '18', '001CEYF0000008F2H0401962', '2025-03-18 21:17:18');
INSERT INTO `wcs_batt` VALUES ('19', 'TestCode2', '19', '001CEYF0000008F2D0404488', '2025-03-18 21:08:25');
INSERT INTO `wcs_batt` VALUES ('20', 'TestCode2', '20', '001CEYF0000008F2E0401836', '2025-03-18 21:08:25');
INSERT INTO `wcs_batt` VALUES ('21', 'TestCode2', '21', '001CEYF0000008F110400154', '2025-03-18 21:07:58');
INSERT INTO `wcs_batt` VALUES ('22', 'TestCode2', '22', '001CEYF0000001EC80100034', '2025-03-18 21:07:58');
INSERT INTO `wcs_batt` VALUES ('23', 'TestCode2', '23', '001CEYF0000001EC80100012', '2025-03-18 21:07:05');
INSERT INTO `wcs_batt` VALUES ('24', 'TestCode2', '24', '001CEYF0000008EC00400025', '2025-03-18 21:07:05');
INSERT INTO `wcs_batt` VALUES ('25', 'GQ01L006AB31107', '1', '001CEYF0000008F2F0405224', '2025-03-24 19:05:06');
INSERT INTO `wcs_batt` VALUES ('26', 'GQ01L006AB31107', '2', '001CEYF0000008F2H0401046', '2025-03-24 19:05:06');
INSERT INTO `wcs_batt` VALUES ('27', 'GQ01L006AB31107', '3', '001CEYF0000008F280401320', '2025-03-24 19:03:50');
INSERT INTO `wcs_batt` VALUES ('28', 'GQ01L006AB31107', '4', '001CEYF0000008F2G0403435', '2025-03-24 19:03:50');
INSERT INTO `wcs_batt` VALUES ('29', 'GQ01L006AB31107', '5', '001CEYF0000008F2K0400108', '2025-03-24 19:02:34');
INSERT INTO `wcs_batt` VALUES ('30', 'GQ01L006AB31107', '6', '001CEYF0000008F2A0407108', '2025-03-24 19:02:35');
INSERT INTO `wcs_batt` VALUES ('31', 'GQ01L006AB31107', '7', '001CEYF0000008F3N0500024', '2025-03-24 19:01:17');
INSERT INTO `wcs_batt` VALUES ('32', 'GQ01L006AB31107', '8', '001CEYF0000008F3N0500063', '2025-03-24 19:01:18');
INSERT INTO `wcs_batt` VALUES ('33', 'GQ01L006AB31107', '9', '001CEYF0000008F260403642', '2025-03-24 18:59:58');
INSERT INTO `wcs_batt` VALUES ('34', 'GQ01L006AB31107', '10', '001CEYF0000008F2G0403424', '2025-03-24 18:59:58');
INSERT INTO `wcs_batt` VALUES ('35', 'GQ01L006AB31107', '11', '001CEYF0000008F2F0407009', '2025-03-24 18:57:28');
INSERT INTO `wcs_batt` VALUES ('36', 'GQ01L006AB31107', '12', '001CEYF0000008F110400154', '2025-03-24 18:57:28');
INSERT INTO `wcs_batt` VALUES ('37', 'GQ01L006AB31107', '13', '001CEYF0000008F1C0405638', '2025-03-24 19:30:08');
INSERT INTO `wcs_batt` VALUES ('38', 'GQ01L006AB31107', '14', '001CEYF0000008F2C0400874', '2025-03-24 19:30:09');
INSERT INTO `wcs_batt` VALUES ('39', 'GQ01L006AB31107', '15', '001CEYF0000008F270406738', '2025-03-24 19:27:13');
INSERT INTO `wcs_batt` VALUES ('40', 'GQ01L006AB31107', '16', '001CEYF0000008F1R0407239', '2025-03-24 19:16:10');
INSERT INTO `wcs_batt` VALUES ('41', 'GQ01L006AB31107', '17', '001CEYF0000008F1C0407598', '2025-03-24 19:14:56');
INSERT INTO `wcs_batt` VALUES ('42', 'GQ01L006AB31107', '18', '001CEYF0000008F2J0404742', '2025-03-24 19:14:56');
INSERT INTO `wcs_batt` VALUES ('43', 'GQ01L006AB31107', '19', '001CEYF0000008F2F0404014', '2025-03-24 19:13:41');
INSERT INTO `wcs_batt` VALUES ('44', 'GQ01L006AB31107', '20', '001CEYF0000008F1B0405388', '2025-03-24 19:13:41');
INSERT INTO `wcs_batt` VALUES ('45', 'GQ01L006AB31107', '21', '001CEYF0000008F290402639', '2025-03-24 19:12:26');
INSERT INTO `wcs_batt` VALUES ('46', 'GQ01L006AB31107', '22', '001CEYF0000008ECW0400029', '2025-03-24 19:12:26');
INSERT INTO `wcs_batt` VALUES ('47', 'GQ01L006AB31107', '23', '001CEYF0000008F260402698', '2025-03-24 19:06:21');
INSERT INTO `wcs_batt` VALUES ('48', 'GQ01L006AB31107', '24', '001CEYF0000008F250405445', '2025-03-24 19:06:21');
INSERT INTO `wcs_batt` VALUES ('49', '123', '1', '', '2025-05-24 13:43:21');
INSERT INTO `wcs_batt` VALUES ('50', '123', '2', '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES ('51', '123', '3', '', '2025-05-24 11:15:36');
INSERT INTO `wcs_batt` VALUES ('52', '123', '4', '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES ('53', '123', '5', '', '2025-05-24 11:15:43');
INSERT INTO `wcs_batt` VALUES ('54', '123', '6', '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES ('55', '123', '7', '', '2025-05-24 11:15:49');
INSERT INTO `wcs_batt` VALUES ('56', '123', '8', '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES ('57', '123', '9', '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES ('58', '123', '10', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('59', '123', '11', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('60', '123', '12', '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES ('61', '123', '13', '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES ('62', '123', '14', '', '2025-05-24 10:58:19');
INSERT INTO `wcs_batt` VALUES ('63', '123', '15', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('64', '123', '16', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('65', '123', '17', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('66', '123', '18', '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES ('67', '123', '19', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('68', '123', '20', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('69', '123', '21', '', '2025-05-24 10:58:19');
INSERT INTO `wcs_batt` VALUES ('70', '123', '22', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('71', '123', '23', '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES ('72', '123', '24', '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES ('73', 'jshtest', '1', '', '2025-05-24 11:45:34');
INSERT INTO `wcs_batt` VALUES ('74', 'jshtest', '2', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('75', 'jshtest', '3', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('76', 'jshtest', '4', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('77', 'jshtest', '5', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('78', 'jshtest', '6', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('79', 'jshtest', '7', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('80', 'jshtest', '8', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('81', 'jshtest', '9', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('82', 'jshtest', '10', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('83', 'jshtest', '11', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('84', 'jshtest', '12', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('85', 'jshtest', '13', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('86', 'jshtest', '14', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('87', 'jshtest', '15', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('88', 'jshtest', '16', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('89', 'jshtest', '17', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('90', 'jshtest', '18', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('91', 'jshtest', '19', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('92', 'jshtest', '20', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('93', 'jshtest', '21', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('94', 'jshtest', '22', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('95', 'jshtest', '23', '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES ('96', 'jshtest', '24', '', '2025-05-24 11:22:18');

-- ----------------------------
-- Table structure for wcs_break_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_break_h`;
CREATE TABLE `wcs_break_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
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
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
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
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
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
) ENGINE=InnoDB AUTO_INCREMENT=1810 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_device_production_log
-- ----------------------------
INSERT INTO `wcs_device_production_log` VALUES ('1001', '17', '2025-03-24 18:53:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1002', '17', '2025-03-24 18:53:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1003', '17', '2025-03-24 18:53:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1004', '17', '2025-03-24 18:53:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1005', '17', '2025-03-24 18:53:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1006', '17', '2025-03-24 18:53:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1007', '17', '2025-03-24 18:53:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1008', '17', '2025-03-24 18:53:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1009', '17', '2025-03-24 18:53:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1010', '17', '2025-03-24 18:54:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1011', '17', '2025-03-24 18:54:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1012', '17', '2025-03-24 18:54:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1013', '17', '2025-03-24 18:54:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1014', '17', '2025-03-24 18:54:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1015', '17', '2025-03-24 18:54:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1016', '17', '2025-03-24 18:54:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1017', '17', '2025-03-24 18:54:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1018', '17', '2025-03-24 18:54:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1019', '17', '2025-03-24 18:54:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1020', '17', '2025-03-24 18:54:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1021', '17', '2025-03-24 18:54:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1022', '17', '2025-03-24 18:54:06', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1023', '17', '2025-03-24 18:54:06', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1024', '17', '2025-03-24 18:54:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1025', '17', '2025-03-24 18:54:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1026', '17', '2025-03-24 18:54:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1027', '17', '2025-03-24 18:54:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1028', '17', '2025-03-24 18:54:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1029', '17', '2025-03-24 18:54:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1030', '17', '2025-03-24 18:54:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1031', '17', '2025-03-24 18:54:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1032', '17', '2025-03-24 18:54:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1033', '17', '2025-03-24 18:54:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1034', '17', '2025-03-24 18:54:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1035', '17', '2025-03-24 18:54:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1036', '17', '2025-03-24 18:54:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1037', '17', '2025-03-24 18:54:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1038', '17', '2025-03-24 18:54:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1039', '17', '2025-03-24 18:54:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1040', '17', '2025-03-24 18:54:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1041', '17', '2025-03-24 18:54:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1042', '17', '2025-03-24 18:54:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1043', '17', '2025-03-24 18:54:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1044', '17', '2025-03-24 18:54:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1045', '17', '2025-03-24 18:54:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1046', '17', '2025-03-24 18:54:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1047', '17', '2025-03-24 18:54:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1048', '17', '2025-03-24 18:54:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1049', '17', '2025-03-24 18:54:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1050', '17', '2025-03-24 18:54:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1051', '17', '2025-03-24 18:54:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1052', '17', '2025-03-24 18:54:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1053', '17', '2025-03-24 18:54:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1054', '17', '2025-03-24 18:54:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1055', '17', '2025-03-24 18:54:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1056', '17', '2025-03-24 18:54:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1057', '17', '2025-03-24 18:54:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1058', '17', '2025-03-24 18:54:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1059', '17', '2025-03-24 18:54:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1060', '17', '2025-03-24 18:54:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1061', '17', '2025-03-24 18:54:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1062', '17', '2025-03-24 18:54:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1063', '17', '2025-03-24 18:54:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1064', '17', '2025-03-24 18:54:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1065', '17', '2025-03-24 18:54:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1066', '17', '2025-03-24 18:54:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1067', '17', '2025-03-24 18:54:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1068', '17', '2025-03-24 18:54:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1069', '17', '2025-03-24 18:54:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1070', '17', '2025-03-24 18:54:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1071', '17', '2025-03-24 18:54:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1072', '17', '2025-03-24 18:54:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1073', '17', '2025-03-24 18:54:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1074', '17', '2025-03-24 18:54:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1075', '17', '2025-03-24 18:54:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1076', '17', '2025-03-24 18:54:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1077', '17', '2025-03-24 18:54:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1078', '17', '2025-03-24 18:54:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1079', '17', '2025-03-24 18:54:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1080', '17', '2025-03-24 18:54:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1081', '17', '2025-03-24 18:54:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1082', '17', '2025-03-24 18:54:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1083', '17', '2025-03-24 18:54:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1084', '17', '2025-03-24 18:54:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1085', '17', '2025-03-24 18:54:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1086', '17', '2025-03-24 18:54:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1087', '17', '2025-03-24 18:54:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1088', '17', '2025-03-24 18:54:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1089', '17', '2025-03-24 18:54:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1090', '17', '2025-03-24 18:54:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1091', '17', '2025-03-24 18:54:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1092', '17', '2025-03-24 18:54:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1093', '17', '2025-03-24 18:54:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1094', '17', '2025-03-24 18:54:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1095', '17', '2025-03-24 18:54:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1096', '17', '2025-03-24 18:54:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1097', '17', '2025-03-24 18:54:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1098', '17', '2025-03-24 18:54:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1099', '17', '2025-03-24 18:54:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1100', '17', '2025-03-24 18:54:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1101', '17', '2025-03-24 18:54:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1102', '17', '2025-03-24 18:54:45', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1103', '17', '2025-03-24 18:54:45', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1104', '17', '2025-03-24 18:54:46', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1105', '17', '2025-03-24 18:54:46', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1106', '17', '2025-03-24 18:54:47', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1107', '17', '2025-03-24 18:54:47', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1108', '17', '2025-03-24 18:54:48', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1109', '17', '2025-03-24 18:54:48', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1110', '17', '2025-03-24 18:54:49', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1111', '17', '2025-03-24 18:54:49', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1112', '17', '2025-03-24 18:54:50', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1113', '17', '2025-03-24 18:54:50', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1114', '17', '2025-03-24 18:54:51', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1115', '17', '2025-03-24 18:54:51', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1116', '17', '2025-03-24 18:54:52', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1117', '17', '2025-03-24 18:54:52', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1118', '17', '2025-03-24 18:54:53', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1119', '17', '2025-03-24 18:54:53', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1120', '17', '2025-03-24 18:54:54', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1121', '17', '2025-03-24 18:54:54', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1122', '17', '2025-03-24 18:54:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1123', '17', '2025-03-24 18:54:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1124', '17', '2025-03-24 18:54:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1125', '17', '2025-03-24 18:54:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1126', '17', '2025-03-24 18:54:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1127', '17', '2025-03-24 18:54:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1128', '17', '2025-03-24 18:54:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1129', '17', '2025-03-24 18:54:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1130', '17', '2025-03-24 18:54:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1131', '17', '2025-03-24 18:54:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1132', '17', '2025-03-24 18:55:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1133', '17', '2025-03-24 18:55:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1134', '17', '2025-03-24 18:55:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1135', '17', '2025-03-24 18:55:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1136', '17', '2025-03-24 18:55:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1137', '17', '2025-03-24 18:55:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1138', '17', '2025-03-24 18:55:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1139', '17', '2025-03-24 18:55:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1140', '17', '2025-03-24 18:55:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1141', '17', '2025-03-24 18:55:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1142', '17', '2025-03-24 18:55:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1143', '17', '2025-03-24 18:55:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1144', '17', '2025-03-24 18:55:06', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1145', '17', '2025-03-24 18:55:06', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1146', '17', '2025-03-24 18:55:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1147', '17', '2025-03-24 18:55:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1148', '17', '2025-03-24 18:55:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1149', '17', '2025-03-24 18:55:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1150', '17', '2025-03-24 18:55:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1151', '17', '2025-03-24 18:55:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1152', '17', '2025-03-24 18:55:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1153', '17', '2025-03-24 18:55:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1154', '17', '2025-03-24 18:55:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1155', '17', '2025-03-24 18:55:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1156', '17', '2025-03-24 18:55:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1157', '17', '2025-03-24 18:55:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1158', '17', '2025-03-24 18:55:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1159', '17', '2025-03-24 18:55:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1160', '17', '2025-03-24 18:55:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1161', '17', '2025-03-24 18:55:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1162', '17', '2025-03-24 18:55:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1163', '17', '2025-03-24 18:55:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1164', '17', '2025-03-24 18:55:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1165', '17', '2025-03-24 18:55:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1166', '17', '2025-03-24 18:55:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1167', '17', '2025-03-24 18:55:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1168', '17', '2025-03-24 18:55:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1169', '17', '2025-03-24 18:55:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1170', '17', '2025-03-24 18:55:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1171', '17', '2025-03-24 18:55:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1172', '17', '2025-03-24 18:55:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1173', '17', '2025-03-24 18:55:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1174', '17', '2025-03-24 18:55:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1175', '17', '2025-03-24 18:55:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1176', '17', '2025-03-24 18:55:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1177', '17', '2025-03-24 18:55:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1178', '17', '2025-03-24 18:55:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1179', '17', '2025-03-24 18:55:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1180', '17', '2025-03-24 18:55:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1181', '17', '2025-03-24 18:55:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1182', '17', '2025-03-24 18:55:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1183', '17', '2025-03-24 18:55:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1184', '17', '2025-03-24 18:55:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1185', '17', '2025-03-24 18:55:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1186', '17', '2025-03-24 18:55:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1187', '17', '2025-03-24 18:55:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1188', '17', '2025-03-24 18:55:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1189', '17', '2025-03-24 18:55:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1190', '17', '2025-03-24 18:55:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1191', '17', '2025-03-24 18:55:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1192', '17', '2025-03-24 18:55:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1193', '17', '2025-03-24 18:55:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1194', '17', '2025-03-24 18:55:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1195', '17', '2025-03-24 18:55:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1196', '17', '2025-03-24 18:55:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1197', '17', '2025-03-24 18:55:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1198', '17', '2025-03-24 18:55:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1199', '17', '2025-03-24 18:55:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1200', '17', '2025-03-24 18:55:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1201', '17', '2025-03-24 18:55:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1202', '17', '2025-03-24 18:55:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1203', '17', '2025-03-24 18:55:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1204', '17', '2025-03-24 18:55:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1205', '17', '2025-03-24 18:55:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1206', '17', '2025-03-24 18:55:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1207', '17', '2025-03-24 18:55:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1208', '17', '2025-03-24 18:55:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1209', '17', '2025-03-24 18:55:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1210', '17', '2025-03-24 18:55:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1211', '17', '2025-03-24 18:55:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1212', '17', '2025-03-24 18:55:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1213', '17', '2025-03-24 18:55:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1214', '17', '2025-03-24 18:55:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1215', '17', '2025-03-24 18:55:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1216', '17', '2025-03-24 18:55:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1217', '17', '2025-03-24 18:55:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1218', '17', '2025-03-24 18:55:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1219', '17', '2025-03-24 18:55:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1220', '17', '2025-03-24 18:55:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1221', '17', '2025-03-24 18:55:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1222', '17', '2025-03-24 18:55:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1223', '17', '2025-03-24 18:55:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1224', '17', '2025-03-24 18:55:45', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1225', '17', '2025-03-24 18:55:45', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1226', '17', '2025-03-24 18:55:46', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1227', '17', '2025-03-24 18:55:46', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1228', '17', '2025-03-24 18:55:47', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1229', '17', '2025-03-24 18:55:47', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1230', '17', '2025-03-24 18:55:48', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1231', '17', '2025-03-24 18:55:48', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1232', '17', '2025-03-24 18:55:49', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1233', '17', '2025-03-24 18:55:49', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1234', '17', '2025-03-24 18:55:50', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1235', '17', '2025-03-24 18:55:50', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1236', '17', '2025-03-24 18:55:51', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1237', '17', '2025-03-24 18:55:51', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1238', '17', '2025-03-24 18:55:52', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1239', '17', '2025-03-24 18:55:52', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1240', '17', '2025-03-24 18:55:53', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1241', '17', '2025-03-24 18:55:53', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1242', '17', '2025-03-24 18:55:54', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1243', '17', '2025-03-24 18:55:54', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1244', '17', '2025-03-24 18:55:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1245', '17', '2025-03-24 18:55:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1246', '17', '2025-03-24 18:55:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1247', '17', '2025-03-24 18:55:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1248', '17', '2025-03-24 18:55:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1249', '17', '2025-03-24 18:55:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1250', '17', '2025-03-24 18:55:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1251', '17', '2025-03-24 18:55:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1252', '17', '2025-03-24 18:55:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1253', '17', '2025-03-24 18:55:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1254', '17', '2025-03-24 18:56:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1255', '17', '2025-03-24 18:56:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1256', '17', '2025-03-24 18:56:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1257', '17', '2025-03-24 18:56:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1258', '17', '2025-03-24 18:56:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1259', '17', '2025-03-24 18:56:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1260', '17', '2025-03-24 18:56:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1261', '17', '2025-03-24 18:56:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1262', '17', '2025-03-24 18:56:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1263', '17', '2025-03-24 18:56:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1264', '17', '2025-03-24 18:56:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1265', '17', '2025-03-24 18:56:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1266', '17', '2025-03-24 18:56:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1267', '17', '2025-03-24 18:56:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1268', '17', '2025-03-24 18:56:06', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1269', '17', '2025-03-24 18:56:06', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1270', '17', '2025-03-24 18:56:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1271', '17', '2025-03-24 18:56:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1272', '17', '2025-03-24 18:56:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1273', '17', '2025-03-24 18:56:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1274', '17', '2025-03-24 18:56:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1275', '17', '2025-03-24 18:56:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1276', '17', '2025-03-24 18:56:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1277', '17', '2025-03-24 18:56:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1278', '17', '2025-03-24 18:56:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1279', '17', '2025-03-24 18:56:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1280', '17', '2025-03-24 18:56:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1281', '17', '2025-03-24 18:56:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1282', '17', '2025-03-24 18:56:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1283', '17', '2025-03-24 18:56:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1284', '17', '2025-03-24 18:56:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1285', '17', '2025-03-24 18:56:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1286', '17', '2025-03-24 18:56:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1287', '17', '2025-03-24 18:56:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1288', '17', '2025-03-24 18:56:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1289', '17', '2025-03-24 18:56:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1290', '17', '2025-03-24 18:56:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1291', '17', '2025-03-24 18:56:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1292', '17', '2025-03-24 18:56:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1293', '17', '2025-03-24 18:56:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1294', '17', '2025-03-24 18:56:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1295', '17', '2025-03-24 18:56:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1296', '17', '2025-03-24 18:56:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1297', '17', '2025-03-24 18:56:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1298', '17', '2025-03-24 18:56:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1299', '17', '2025-03-24 18:56:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1300', '17', '2025-03-24 18:56:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1301', '17', '2025-03-24 18:56:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1302', '17', '2025-03-24 18:56:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1303', '17', '2025-03-24 18:56:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1304', '17', '2025-03-24 18:56:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1305', '17', '2025-03-24 18:56:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1306', '17', '2025-03-24 18:56:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1307', '17', '2025-03-24 18:56:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1308', '17', '2025-03-24 18:56:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1309', '17', '2025-03-24 18:56:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1310', '17', '2025-03-24 18:56:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1311', '17', '2025-03-24 18:56:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1312', '17', '2025-03-24 18:56:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1313', '17', '2025-03-24 18:56:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1314', '17', '2025-03-24 18:56:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1315', '17', '2025-03-24 18:56:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1316', '17', '2025-03-24 18:56:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1317', '17', '2025-03-24 18:56:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1318', '17', '2025-03-24 18:56:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1319', '17', '2025-03-24 18:56:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1320', '17', '2025-03-24 18:56:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1321', '17', '2025-03-24 18:56:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1322', '17', '2025-03-24 18:56:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1323', '17', '2025-03-24 18:56:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1324', '17', '2025-03-24 18:56:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1325', '17', '2025-03-24 18:56:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1326', '17', '2025-03-24 18:56:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1327', '17', '2025-03-24 18:56:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1328', '17', '2025-03-24 18:56:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1329', '17', '2025-03-24 18:56:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1330', '17', '2025-03-24 18:56:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1331', '17', '2025-03-24 18:56:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1332', '17', '2025-03-24 18:56:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1333', '17', '2025-03-24 18:56:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1334', '17', '2025-03-24 18:56:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1335', '17', '2025-03-24 18:56:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1336', '17', '2025-03-24 18:56:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1337', '17', '2025-03-24 18:56:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1338', '17', '2025-03-24 18:56:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1339', '17', '2025-03-24 18:56:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1340', '17', '2025-03-24 18:56:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1341', '17', '2025-03-24 18:56:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1342', '17', '2025-03-24 18:56:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1343', '17', '2025-03-24 18:56:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1344', '17', '2025-03-24 18:56:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1345', '17', '2025-03-24 18:56:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1346', '17', '2025-03-24 18:57:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1347', '17', '2025-03-24 18:57:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1348', '17', '2025-03-24 18:58:38', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1349', '17', '2025-03-24 18:58:38', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1350', '17', '2025-03-24 18:59:58', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1351', '17', '2025-03-24 18:59:58', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1352', '17', '2025-03-24 19:00:37', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1353', '17', '2025-03-24 19:00:37', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1354', '17', '2025-03-24 19:01:18', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1355', '17', '2025-03-24 19:01:18', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1356', '17', '2025-03-24 19:01:53', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1357', '17', '2025-03-24 19:01:54', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1358', '17', '2025-03-24 19:02:35', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1359', '17', '2025-03-24 19:02:35', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1360', '17', '2025-03-24 19:03:10', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1361', '17', '2025-03-24 19:03:10', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1362', '17', '2025-03-24 19:03:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1363', '17', '2025-03-24 19:03:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1364', '17', '2025-03-24 19:04:25', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1365', '17', '2025-03-24 19:04:25', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1366', '17', '2025-03-24 19:05:06', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1367', '17', '2025-03-24 19:05:06', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1368', '17', '2025-03-24 19:05:41', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1369', '17', '2025-03-24 19:05:41', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1370', '17', '2025-03-24 19:06:21', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1371', '17', '2025-03-24 19:06:21', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1372', '17', '2025-03-24 19:07:28', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1373', '17', '2025-03-24 19:07:28', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1374', '17', '2025-03-24 19:07:55', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1375', '17', '2025-03-24 19:07:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1376', '17', '2025-03-24 19:08:49', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1377', '17', '2025-03-24 19:08:49', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1378', '17', '2025-03-24 19:09:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1379', '17', '2025-03-24 19:09:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1380', '17', '2025-03-24 19:10:09', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1381', '17', '2025-03-24 19:10:09', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1382', '17', '2025-03-24 19:10:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1383', '17', '2025-03-24 19:10:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1384', '17', '2025-03-24 19:11:46', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1385', '17', '2025-03-24 19:11:46', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1386', '17', '2025-03-24 19:12:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1387', '17', '2025-03-24 19:12:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1388', '17', '2025-03-24 19:13:01', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1389', '17', '2025-03-24 19:13:01', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1390', '17', '2025-03-24 19:13:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1391', '17', '2025-03-24 19:13:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1392', '17', '2025-03-24 19:14:16', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1393', '17', '2025-03-24 19:14:16', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1394', '17', '2025-03-24 19:14:56', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1395', '17', '2025-03-24 19:14:56', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1396', '17', '2025-03-24 19:15:30', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1397', '17', '2025-03-24 19:15:31', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1398', '17', '2025-03-24 19:15:31', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1399', '17', '2025-03-24 19:16:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1400', '17', '2025-03-24 19:16:10', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1401', '17', '2025-03-24 19:16:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1402', '17', '2025-03-24 19:16:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1403', '17', '2025-03-24 19:16:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1404', '17', '2025-03-24 19:16:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1405', '17', '2025-03-24 19:16:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1406', '17', '2025-03-24 19:16:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1407', '17', '2025-03-24 19:16:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1408', '17', '2025-03-24 19:16:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1409', '17', '2025-03-24 19:16:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1410', '17', '2025-03-24 19:16:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1411', '17', '2025-03-24 19:16:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1412', '17', '2025-03-24 19:16:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1413', '17', '2025-03-24 19:16:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1414', '17', '2025-03-24 19:16:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1415', '17', '2025-03-24 19:16:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1416', '17', '2025-03-24 19:16:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1417', '17', '2025-03-24 19:16:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1418', '17', '2025-03-24 19:16:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1419', '17', '2025-03-24 19:16:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1420', '17', '2025-03-24 19:16:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1421', '17', '2025-03-24 19:16:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1422', '17', '2025-03-24 19:16:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1423', '17', '2025-03-24 19:16:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1424', '17', '2025-03-24 19:16:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1425', '17', '2025-03-24 19:16:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1426', '17', '2025-03-24 19:16:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1427', '17', '2025-03-24 19:16:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1428', '17', '2025-03-24 19:16:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1429', '17', '2025-03-24 19:16:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1430', '17', '2025-03-24 19:16:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1431', '17', '2025-03-24 19:16:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1432', '17', '2025-03-24 19:16:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1433', '17', '2025-03-24 19:16:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1434', '17', '2025-03-24 19:16:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1435', '17', '2025-03-24 19:16:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1436', '17', '2025-03-24 19:16:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1437', '17', '2025-03-24 19:16:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1438', '17', '2025-03-24 19:16:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1439', '17', '2025-03-24 19:16:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1440', '17', '2025-03-24 19:16:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1441', '17', '2025-03-24 19:16:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1442', '17', '2025-03-24 19:16:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1443', '17', '2025-03-24 19:16:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1444', '17', '2025-03-24 19:16:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1445', '17', '2025-03-24 19:16:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1446', '17', '2025-03-24 19:16:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1447', '17', '2025-03-24 19:16:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1448', '17', '2025-03-24 19:16:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1449', '17', '2025-03-24 19:16:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1450', '17', '2025-03-24 19:16:34', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1451', '17', '2025-03-24 19:16:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1452', '17', '2025-03-24 19:16:35', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1453', '17', '2025-03-24 19:16:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1454', '17', '2025-03-24 19:16:36', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1455', '17', '2025-03-24 19:16:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1456', '17', '2025-03-24 19:16:37', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1457', '17', '2025-03-24 19:16:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1458', '17', '2025-03-24 19:16:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1459', '17', '2025-03-24 19:16:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1460', '17', '2025-03-24 19:16:39', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1461', '17', '2025-03-24 19:16:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1462', '17', '2025-03-24 19:16:40', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1463', '17', '2025-03-24 19:16:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1464', '17', '2025-03-24 19:16:41', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1465', '17', '2025-03-24 19:16:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1466', '17', '2025-03-24 19:16:42', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1467', '17', '2025-03-24 19:16:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1468', '17', '2025-03-24 19:16:43', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1469', '17', '2025-03-24 19:16:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1470', '17', '2025-03-24 19:16:44', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1471', '17', '2025-03-24 19:16:45', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1472', '17', '2025-03-24 19:16:45', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1473', '17', '2025-03-24 19:16:46', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1474', '17', '2025-03-24 19:16:46', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1475', '17', '2025-03-24 19:16:47', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1476', '17', '2025-03-24 19:16:47', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1477', '17', '2025-03-24 19:16:48', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1478', '17', '2025-03-24 19:16:48', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1479', '17', '2025-03-24 19:16:49', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1480', '17', '2025-03-24 19:16:49', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1481', '17', '2025-03-24 19:16:50', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1482', '17', '2025-03-24 19:16:50', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1483', '17', '2025-03-24 19:16:51', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1484', '17', '2025-03-24 19:16:51', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1485', '17', '2025-03-24 19:16:52', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1486', '17', '2025-03-24 19:16:52', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1487', '17', '2025-03-24 19:16:53', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1488', '17', '2025-03-24 19:16:53', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1489', '17', '2025-03-24 19:16:54', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1490', '17', '2025-03-24 19:16:54', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1491', '17', '2025-03-24 19:16:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1492', '17', '2025-03-24 19:16:55', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1493', '17', '2025-03-24 19:16:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1494', '17', '2025-03-24 19:16:56', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1495', '17', '2025-03-24 19:16:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1496', '17', '2025-03-24 19:16:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1497', '17', '2025-03-24 19:16:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1498', '17', '2025-03-24 19:16:58', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1499', '17', '2025-03-24 19:16:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1500', '17', '2025-03-24 19:16:59', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1501', '17', '2025-03-24 19:17:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1502', '17', '2025-03-24 19:17:00', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1503', '17', '2025-03-24 19:17:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1504', '17', '2025-03-24 19:17:01', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1505', '17', '2025-03-24 19:17:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1506', '17', '2025-03-24 19:17:02', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1507', '17', '2025-03-24 19:17:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1508', '17', '2025-03-24 19:17:03', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1509', '17', '2025-03-24 19:17:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1510', '17', '2025-03-24 19:17:04', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1511', '17', '2025-03-24 19:27:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1512', '17', '2025-03-24 19:28:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1513', '17', '2025-03-24 19:28:41', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1514', '17', '2025-03-24 19:28:41', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1515', '17', '2025-03-24 19:29:09', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1516', '17', '2025-03-24 19:29:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1517', '17', '2025-03-24 19:29:29', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1518', '17', '2025-03-24 19:29:29', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1519', '17', '2025-03-24 19:30:09', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1520', '17', '2025-03-24 19:30:09', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1521', '17', '2025-03-24 19:30:43', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1522', '17', '2025-03-24 19:30:43', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1523', '17', '2025-03-24 19:31:23', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1524', '17', '2025-03-24 19:31:23', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1525', '17', '2025-03-24 19:31:57', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1526', '17', '2025-03-24 19:31:57', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1527', '17', '2025-03-24 19:32:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1528', '17', '2025-03-24 19:32:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1529', '17', '2025-03-24 19:48:33', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1530', '17', '2025-03-24 19:48:33', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1531', '17', '2025-03-24 19:53:03', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1532', '17', '2025-03-24 19:53:06', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1533', '17', '2025-03-24 19:53:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1534', '17', '2025-03-24 19:53:07', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1535', '17', '2025-03-24 19:53:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1536', '17', '2025-03-24 19:53:08', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1537', '17', '2025-03-24 19:53:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1538', '17', '2025-03-24 19:53:09', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1539', '17', '2025-03-24 19:53:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1540', '17', '2025-03-24 19:53:10', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1541', '17', '2025-03-24 19:53:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1542', '17', '2025-03-24 19:53:11', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1543', '17', '2025-03-24 19:53:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1544', '17', '2025-03-24 19:53:12', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1545', '17', '2025-03-24 19:53:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1546', '17', '2025-03-24 19:53:13', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1547', '17', '2025-03-24 19:53:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1548', '17', '2025-03-24 19:53:14', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1549', '17', '2025-03-24 19:53:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1550', '17', '2025-03-24 19:53:15', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1551', '17', '2025-03-24 19:53:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1552', '17', '2025-03-24 19:53:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1553', '17', '2025-03-24 19:53:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1554', '17', '2025-03-24 19:53:17', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1555', '17', '2025-03-24 19:53:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1556', '17', '2025-03-24 19:53:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1557', '17', '2025-03-24 19:53:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1558', '17', '2025-03-24 19:53:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1559', '17', '2025-03-24 19:53:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1560', '17', '2025-03-24 19:53:20', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1561', '17', '2025-03-24 19:53:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1562', '17', '2025-03-24 19:53:21', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1563', '17', '2025-03-24 19:53:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1564', '17', '2025-03-24 19:53:22', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1565', '17', '2025-03-24 19:53:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1566', '17', '2025-03-24 19:53:23', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1567', '17', '2025-03-24 19:53:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1568', '17', '2025-03-24 19:53:24', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1569', '17', '2025-03-24 19:53:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1570', '17', '2025-03-24 19:53:25', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1571', '17', '2025-03-24 19:53:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1572', '17', '2025-03-24 19:53:26', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1573', '17', '2025-03-24 19:53:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1574', '17', '2025-03-24 19:53:27', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1575', '17', '2025-03-24 19:53:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1576', '17', '2025-03-24 19:53:28', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1577', '17', '2025-03-24 19:53:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1578', '17', '2025-03-24 19:53:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1579', '17', '2025-03-24 19:53:29', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1580', '17', '2025-03-24 19:53:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1581', '17', '2025-03-24 19:53:30', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1582', '17', '2025-03-24 19:53:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1583', '17', '2025-03-24 19:53:31', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1584', '17', '2025-03-24 19:53:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1585', '17', '2025-03-24 19:53:32', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1586', '17', '2025-03-24 19:53:33', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1587', '17', '2025-03-24 19:53:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1588', '17', '2025-03-24 19:54:18', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1589', '17', '2025-03-24 19:54:51', 'UpClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1590', '17', '2025-03-24 19:54:51', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1591', '17', '2025-03-24 19:55:19', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1592', '17', '2025-03-24 19:55:19', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1593', '17', '2025-03-24 19:55:38', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1594', '17', '2025-03-24 19:55:38', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1595', '17', '2025-03-24 19:56:17', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1596', '17', '2025-03-24 19:56:17', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1597', '17', '2025-03-24 19:56:50', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1598', '17', '2025-03-24 19:56:50', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1599', '17', '2025-03-24 19:57:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1600', '17', '2025-03-24 19:57:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1601', '17', '2025-03-24 19:58:02', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1602', '17', '2025-03-24 19:58:02', 'UpClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1603', '17', '2025-03-24 19:58:39', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1604', '17', '2025-03-24 19:58:40', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1605', '17', '2025-03-25 12:30:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1606', '17', '2025-03-25 12:30:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1607', '17', '2025-03-25 12:31:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1608', '17', '2025-03-25 12:31:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1609', '17', '2025-03-25 12:32:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1610', '17', '2025-03-25 12:32:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1611', '17', '2025-03-25 12:33:42', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1612', '17', '2025-03-25 12:33:42', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1613', '17', '2025-03-25 12:34:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1614', '17', '2025-03-25 12:34:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1615', '17', '2025-03-25 12:35:18', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1616', '17', '2025-03-25 12:35:18', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1617', '17', '2025-03-25 12:36:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1618', '17', '2025-03-25 12:36:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1619', '17', '2025-03-25 12:37:48', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1620', '17', '2025-03-25 12:37:48', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1621', '17', '2025-03-25 12:40:46', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1622', '17', '2025-03-25 12:40:46', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1623', '17', '2025-03-25 12:41:14', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1624', '17', '2025-03-25 12:41:14', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1625', '17', '2025-03-25 12:41:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1626', '17', '2025-03-25 12:41:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1627', '17', '2025-03-25 12:42:08', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1628', '17', '2025-03-25 12:42:08', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1629', '17', '2025-03-25 16:15:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1630', '17', '2025-03-25 16:15:38', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1631', '17', '2025-03-25 16:15:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1632', '17', '2025-03-25 16:15:57', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1633', '17', '2025-03-25 16:16:16', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1634', '17', '2025-03-25 17:18:13', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1635', '17', '2025-03-25 17:18:13', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1636', '17', '2025-03-25 17:20:38', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1637', '17', '2025-03-25 17:20:38', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1638', '17', '2025-03-25 17:23:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1639', '17', '2025-03-25 17:23:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1640', '17', '2025-03-25 17:25:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1641', '17', '2025-03-25 17:25:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1642', '17', '2025-03-25 17:27:51', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1643', '17', '2025-03-25 17:27:51', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1644', '17', '2025-03-25 17:30:15', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1645', '17', '2025-03-25 17:30:16', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1646', '17', '2025-03-25 17:32:40', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1647', '17', '2025-03-25 17:32:40', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1648', '17', '2025-03-25 17:35:04', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1649', '17', '2025-03-25 17:35:04', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1650', '17', '2025-03-25 17:37:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1651', '17', '2025-03-25 17:37:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1652', '17', '2025-03-25 17:39:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1653', '17', '2025-03-25 17:39:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1654', '17', '2025-03-25 17:42:13', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1655', '17', '2025-03-25 17:42:13', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1656', '17', '2025-03-25 17:44:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1657', '17', '2025-03-25 17:44:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1658', '17', '2025-03-26 14:57:32', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1659', '17', '2025-03-26 14:57:32', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1660', '17', '2025-03-26 14:58:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1661', '17', '2025-03-26 14:58:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1662', '17', '2025-03-26 14:59:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1663', '17', '2025-03-26 14:59:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1664', '17', '2025-03-26 15:21:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1665', '17', '2025-03-26 15:21:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1666', '17', '2025-03-26 15:24:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1667', '17', '2025-03-26 15:24:50', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1668', '17', '2025-03-26 15:25:45', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1669', '17', '2025-03-26 15:25:45', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1670', '17', '2025-03-26 15:26:39', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1671', '17', '2025-03-26 15:26:39', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1672', '17', '2025-03-26 15:27:33', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1673', '17', '2025-03-26 15:27:33', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1674', '17', '2025-03-26 15:28:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1675', '17', '2025-03-26 15:28:28', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1676', '17', '2025-03-26 15:29:21', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1677', '17', '2025-03-26 15:29:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1678', '17', '2025-03-26 15:30:23', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1679', '17', '2025-03-26 15:30:23', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1680', '17', '2025-03-26 15:40:07', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1681', '17', '2025-03-26 15:40:08', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1682', '17', '2025-03-26 15:41:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1683', '17', '2025-03-26 15:41:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1684', '17', '2025-03-26 15:41:53', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1685', '17', '2025-03-26 15:41:53', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1686', '17', '2025-03-26 15:42:45', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1687', '17', '2025-03-26 15:42:45', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1688', '17', '2025-03-26 16:53:07', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1689', '17', '2025-03-26 16:53:07', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1690', '17', '2025-03-26 17:39:35', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1691', '17', '2025-03-26 17:39:35', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1692', '17', '2025-03-26 17:42:03', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1693', '17', '2025-03-26 17:42:03', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1694', '17', '2025-03-26 17:43:23', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1695', '17', '2025-03-26 17:43:23', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1696', '17', '2025-03-26 17:44:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1697', '17', '2025-03-26 17:44:41', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1698', '17', '2025-03-26 17:45:32', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1699', '17', '2025-03-26 17:45:32', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1700', '17', '2025-03-26 17:47:43', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1701', '17', '2025-03-26 17:47:43', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1702', '17', '2025-03-26 17:48:34', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1703', '17', '2025-03-26 17:48:34', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1704', '17', '2025-03-26 17:49:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1705', '17', '2025-03-26 17:49:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1706', '17', '2025-03-26 17:53:56', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1707', '17', '2025-03-26 17:53:56', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1708', '17', '2025-03-26 17:56:19', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1709', '17', '2025-03-26 17:56:19', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1710', '17', '2025-03-26 17:58:54', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1711', '17', '2025-03-26 17:58:55', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1712', '17', '2025-03-26 18:02:30', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1713', '17', '2025-03-26 18:02:30', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1714', '17', '2025-03-26 18:04:52', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1715', '17', '2025-03-26 18:04:52', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1716', '17', '2025-03-26 18:07:16', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1717', '17', '2025-03-26 18:07:16', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1718', '17', '2025-03-26 18:09:38', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1719', '17', '2025-03-26 18:09:38', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1720', '17', '2025-03-26 18:12:00', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1721', '17', '2025-03-26 18:12:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1722', '17', '2025-03-26 18:14:11', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1723', '17', '2025-03-26 18:14:11', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1724', '17', '2025-03-26 18:14:46', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1725', '17', '2025-03-26 18:14:46', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1726', '17', '2025-03-26 18:15:18', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1727', '17', '2025-03-26 18:15:18', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1728', '17', '2025-03-26 18:17:25', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1729', '17', '2025-03-26 18:17:25', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1730', '17', '2025-03-26 18:17:57', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1731', '17', '2025-03-26 18:17:57', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1732', '17', '2025-03-26 18:18:29', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1733', '17', '2025-03-26 18:18:29', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1734', '17', '2025-03-26 18:19:00', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1735', '17', '2025-03-26 18:19:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1736', '17', '2025-03-28 15:18:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1737', '17', '2025-03-28 15:18:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1738', '17', '2025-03-28 15:22:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1739', '17', '2025-03-28 15:22:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1740', '17', '2025-03-28 15:24:48', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1741', '17', '2025-03-28 15:24:48', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1742', '17', '2025-03-28 15:31:05', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1743', '17', '2025-03-28 15:31:05', 'DownClaw', '1', '0');
INSERT INTO `wcs_device_production_log` VALUES ('1744', '17', '2025-04-04 17:21:13', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1745', '17', '2025-04-04 17:21:13', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1746', '17', '2025-04-04 17:22:32', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1747', '17', '2025-04-04 17:22:32', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1748', '17', '2025-04-04 17:35:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1749', '17', '2025-04-04 17:35:02', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1750', '17', '2025-04-04 17:35:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1751', '17', '2025-04-04 17:35:22', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1752', '17', '2025-04-04 17:41:21', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1753', '17', '2025-04-04 17:41:21', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1754', '17', '2025-04-04 17:42:40', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1755', '17', '2025-04-04 17:42:40', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1756', '17', '2025-04-04 17:50:16', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1757', '17', '2025-04-04 17:50:16', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1758', '17', '2025-04-04 17:51:35', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1759', '17', '2025-04-04 17:51:35', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1760', '17', '2025-04-04 17:52:53', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1761', '17', '2025-04-04 17:52:53', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1762', '17', '2025-04-04 17:54:10', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1763', '17', '2025-04-04 17:54:10', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1764', '17', '2025-04-04 17:55:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1765', '17', '2025-04-04 17:55:26', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1766', '17', '2025-04-04 17:56:43', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1767', '17', '2025-04-04 17:56:43', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1768', '17', '2025-04-04 17:58:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1769', '17', '2025-04-04 17:58:01', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1770', '17', '2025-04-04 17:59:20', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1771', '17', '2025-04-04 17:59:20', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1772', '17', '2025-04-04 18:00:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1773', '17', '2025-04-04 18:00:37', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1774', '17', '2025-04-04 18:01:54', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1775', '17', '2025-04-04 18:01:54', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1776', '17', '2025-04-04 19:04:19', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1777', '17', '2025-04-04 19:04:19', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1778', '17', '2025-04-04 19:06:57', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1779', '17', '2025-04-04 19:06:57', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1780', '17', '2025-04-04 19:14:34', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1781', '17', '2025-04-04 19:14:34', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1782', '17', '2025-04-04 19:23:11', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1783', '17', '2025-04-04 19:23:11', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1784', '17', '2025-04-04 19:24:43', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1785', '17', '2025-04-04 19:24:43', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1786', '17', '2025-04-04 19:26:14', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1787', '17', '2025-04-04 19:26:14', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1788', '17', '2025-04-04 19:27:44', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1789', '17', '2025-04-04 19:27:44', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1790', '17', '2025-04-04 19:29:57', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1791', '17', '2025-04-04 19:29:57', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1792', '17', '2025-04-04 19:31:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1793', '17', '2025-04-04 19:31:27', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1794', '17', '2025-04-07 20:01:42', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1795', '17', '2025-04-07 20:01:43', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1796', '17', '2025-04-07 20:03:03', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1797', '17', '2025-04-07 20:03:03', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1798', '17', '2025-04-07 20:06:26', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1799', '17', '2025-04-07 20:06:26', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1800', '17', '2025-04-07 20:18:11', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1801', '17', '2025-04-07 20:18:11', 'DownClaw', '1', '2');
INSERT INTO `wcs_device_production_log` VALUES ('1802', '17', '2025-04-07 21:07:51', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1803', '17', '2025-04-07 21:07:53', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1804', '17', '2025-04-07 21:09:12', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1805', '17', '2025-04-07 21:09:12', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1806', '17', '2025-04-07 21:10:30', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1807', '17', '2025-04-07 21:10:30', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1808', '17', '2025-04-07 21:11:47', 'DownClaw', '1', '1');
INSERT INTO `wcs_device_production_log` VALUES ('1809', '17', '2025-04-07 21:11:47', 'DownClaw', '1', '1');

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
-- Table structure for wcs_fullscan_data
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data`;
CREATE TABLE `wcs_fullscan_data` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdateTime` datetime DEFAULT NULL,
  `Result` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data
-- ----------------------------
INSERT INTO `wcs_fullscan_data` VALUES ('1', 'Testcode001', '1', '0ALCESJ23KD00DCBPMbc5a53', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('2', 'Testcode001', '2', '0ALCESJ23KD00DCBPMfb49f4', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('3', 'Testcode001', '3', '0ALCESJ23KD00DCBPMca6929', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('4', 'Testcode001', '4', '0ALCESJ23KD00DCBPMf975bc', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('5', 'Testcode001', '5', '0ALCESJ23KD00DCBPM7e9202', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('6', 'Testcode001', '6', '0ALCESJ23KD00DCBPM31eee3', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('7', 'Testcode001', '7', '0ALCESJ23KD00DCBPM5117e5', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('8', 'Testcode001', '8', '0ALCESJ23KD00DCBPMd1bfbd', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('9', 'Testcode001', '9', '0ALCESJ23KD00DCBPM0e49f9', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('10', 'Testcode001', '10', '0ALCESJ23KD00DCBPMb49c1e', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('11', 'Testcode001', '11', '0ALCESJ23KD00DCBPMb41b42', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('12', 'Testcode001', '12', '0ALCESJ23KD00DCBPM31367d', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('13', 'Testcode001', '13', '0ALCESJ23KD00DCBPM33caba', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('14', 'Testcode001', '14', '0ALCESJ23KD00DCBPM884fa2', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('15', 'Testcode001', '15', '0ALCESJ23KD00DCBPM88e616', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('16', 'Testcode001', '16', '0ALCESJ23KD00DCBPMa8c732', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('17', 'Testcode001', '17', '0ALCESJ23KD00DCBPM0afee6', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('18', 'Testcode001', '18', '0ALCESJ23KD00DCBPM3c4436', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('19', 'Testcode001', '19', '0ALCESJ23KD00DCBPMa2cd0a', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('20', 'Testcode001', '20', '0ALCESJ23KD00DCBPMc18857', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('21', 'Testcode001', '21', '0ALCESJ23KD00DCBPM0d043c', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('22', 'Testcode001', '22', '0ALCESJ23KD00DCBPMd3eacf', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('23', 'Testcode001', '23', '0ALCESJ23KD00DCBPM57af51', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('24', 'Testcode001', '24', '0ALCESJ23KD00DCBPM10f89f', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('25', 'Testcode001', '25', '0ALCESJ23KD00DCBPMd4f38a', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('26', 'Testcode001', '26', '0ALCESJ23KD00DCBPM30adfc', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('27', 'Testcode001', '27', '0ALCESJ23KD00DCBPMabc838', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('28', 'Testcode001', '28', '0ALCESJ23KD00DCBPM6106e4', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('29', 'Testcode001', '29', '0ALCESJ23KD00DCBPMd55df4', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('30', 'Testcode001', '30', '0ALCESJ23KD00DCBPM0808bc', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('31', 'Testcode001', '31', '0ALCESJ23KD00DCBPMd9219f', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('32', 'Testcode001', '32', '0ALCESJ23KD00DCBPMec3111', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('33', 'Testcode001', '33', '0ALCESJ23KD00DCBPMb65d41', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('34', 'Testcode001', '34', '0ALCESJ23KD00DCBPMb8e70b', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('35', 'Testcode001', '35', '0ALCESJ23KD00DCBPMe4191f', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data` VALUES ('36', 'Testcode001', '36', '0ALCESJ23KD00DCBPM7a285d', '', '1900-01-01 00:00:00', '0');

-- ----------------------------
-- Table structure for wcs_fullscan_data_copy1
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data_copy1`;
CREATE TABLE `wcs_fullscan_data_copy1` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdateTime` datetime DEFAULT NULL,
  `Result` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data_copy1
-- ----------------------------
INSERT INTO `wcs_fullscan_data_copy1` VALUES ('1', 'Testcode001', '1', '0ALCESJ23KD00DCBPMbc5a53', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data_copy1` VALUES ('2', 'Testcode001', '2', '0ALCESJ23KD00DCBPMfb49f4', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data_copy1` VALUES ('3', 'Testcode001', '3', '0ALCESJ23KD00DCBPMca6929', '', '1900-01-01 00:00:00', '0');
INSERT INTO `wcs_fullscan_data_copy1` VALUES ('4', 'Testcode001', '4', '0ALCESJ23KD00DCBPMf975bc', '', '1900-01-01 00:00:00', '0');

-- ----------------------------
-- Table structure for wcs_fullscan_data_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data_h`;
CREATE TABLE `wcs_fullscan_data_h` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdateTime` datetime DEFAULT NULL,
  `Result` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data_h
-- ----------------------------
INSERT INTO `wcs_fullscan_data_h` VALUES ('1', '223', null, null, null, null, null);
INSERT INTO `wcs_fullscan_data_h` VALUES ('2', '4411', null, null, null, null, null);
INSERT INTO `wcs_fullscan_data_h` VALUES ('3', '44', null, null, null, null, null);
INSERT INTO `wcs_fullscan_data_h` VALUES ('4', '44', null, null, null, null, null);

-- ----------------------------
-- Table structure for wcs_fullscan_data_h_copy1
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data_h_copy1`;
CREATE TABLE `wcs_fullscan_data_h_copy1` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ChannelNo` int DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `UpdateTime` datetime DEFAULT NULL,
  `Result` int DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data_h_copy1
-- ----------------------------
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES ('1', '223', null, null, null, null, null);
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES ('2', '4411', null, null, null, null, null);
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES ('3', '44', null, null, null, null, null);
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES ('4', '44', null, null, null, null, null);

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
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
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
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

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
INSERT INTO `wcs_ocvsort_test` VALUES ('37', '2', '', '1', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('38', '2', '', '2', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('39', '2', '', '3', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('40', '2', '', '4', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('41', '2', '', '5', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('42', '2', '', '6', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('43', '2', '', '7', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('44', '2', '', '8', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('45', '2', '', '9', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('46', '2', '', '10', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('47', '2', '', '11', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('48', '2', '', '12', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('49', '2', '', '13', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('50', '2', '', '14', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('51', '2', '', '15', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('52', '2', '', '16', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('53', '2', '', '17', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('54', '2', '', '18', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('55', '2', '', '19', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('56', '2', '', '20', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('57', '2', '', '21', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('58', '2', '', '22', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('59', '2', '', '23', '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_ocvsort_test` VALUES ('60', '2', '', '24', '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('61', '2', '', '25', '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_ocvsort_test` VALUES ('62', '2', '', '26', '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_ocvsort_test` VALUES ('63', '2', '', '27', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('64', '2', '', '28', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('65', '2', '', '29', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('66', '2', '', '30', '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_ocvsort_test` VALUES ('67', '2', '', '31', '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_ocvsort_test` VALUES ('68', '2', '', '32', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('69', '2', '', '33', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('70', '2', '', '34', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('71', '2', '', '35', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('72', '2', '', '36', '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES ('73', '3', '', '37', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('74', '3', '', '38', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('75', '3', '', '39', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('76', '3', '', '40', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('77', '3', '', '41', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('78', '3', '', '42', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('79', '3', '', '43', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('80', '3', '', '44', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('81', '3', '', '45', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('82', '3', '', '46', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('83', '3', '', '47', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('84', '3', '', '48', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('85', '3', '', '49', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('86', '3', '', '50', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('87', '3', '', '51', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('88', '3', '', '52', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('89', '3', '', '53', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('90', '3', '', '54', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('91', '3', '', '55', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('92', '3', '', '56', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('93', '3', '', '57', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('94', '3', '', '58', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('95', '3', '', '59', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('96', '3', '', '60', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('97', '3', '', '61', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('98', '3', '', '62', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('99', '3', '', '63', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('100', '3', '', '64', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('101', '3', '', '65', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('102', '3', '', '66', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('103', '3', '', '67', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('104', '3', '', '68', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('105', '3', '', '69', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('106', '3', '', '70', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('107', '3', '', '71', '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES ('108', '3', '', '72', '', '0', '2025-01-22 08:21:00');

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
-- Table structure for wcs_pnnailalrestrict_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_pnnailalrestrict_test`;
CREATE TABLE `wcs_pnnailalrestrict_test` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=193 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of wcs_pnnailalrestrict_test
-- ----------------------------
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('1', '1', '', '1', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('2', '1', '', '2', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('3', '1', '', '3', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('4', '1', '', '4', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('5', '1', '', '5', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('6', '1', '', '6', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('7', '1', '', '7', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('8', '1', '', '8', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('9', '1', '', '9', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('10', '1', '', '10', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('11', '1', '', '11', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('12', '1', '', '12', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('13', '1', '', '13', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('14', '1', '', '14', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('15', '1', '', '15', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('16', '1', '', '16', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('17', '1', '', '17', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('18', '1', '', '18', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('19', '1', '', '19', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('20', '1', '', '20', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('21', '1', '', '21', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('22', '1', '', '22', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('23', '1', '', '23', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('24', '1', '', '24', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('25', '1', '', '25', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('26', '1', '', '26', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('27', '1', '', '27', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('28', '1', '', '28', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('29', '1', '', '29', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('30', '1', '', '30', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('31', '1', '', '31', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('32', '1', '', '32', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('33', '1', '', '33', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('34', '1', '', '34', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('35', '1', '', '35', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('36', '1', '', '36', '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('37', '1', '', '37', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('38', '1', '', '38', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('39', '1', '', '39', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('40', '1', '', '40', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('41', '1', '', '41', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('42', '1', '', '42', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('43', '1', '', '43', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('44', '1', '', '44', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('45', '1', '', '45', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('46', '1', '', '46', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('47', '1', '', '47', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('48', '1', '', '48', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('49', '2', '', '1', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('50', '2', '', '2', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('51', '2', '', '3', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('52', '2', '', '4', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('53', '2', '', '5', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('54', '2', '', '6', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('55', '2', '', '7', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('56', '2', '', '8', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('57', '2', '', '9', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('58', '2', '', '10', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('59', '2', '', '11', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('60', '2', '', '12', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('61', '2', '', '13', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('62', '2', '', '14', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('63', '2', '', '15', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('64', '2', '', '16', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('65', '2', '', '17', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('66', '2', '', '18', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('67', '2', '', '19', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('68', '2', '', '20', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('69', '2', '', '21', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('70', '2', '', '22', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('71', '2', '', '23', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('72', '2', '', '24', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('73', '2', '', '25', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('74', '2', '', '26', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('75', '2', '', '27', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('76', '2', '', '28', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('77', '2', '', '29', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('78', '2', '', '30', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('79', '2', '', '31', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('80', '2', '', '32', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('81', '2', '', '33', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('82', '2', '', '34', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('83', '2', '', '35', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('84', '2', '', '36', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('85', '2', '', '37', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('86', '2', '', '38', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('87', '2', '', '39', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('88', '2', '', '40', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('89', '2', '', '41', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('90', '2', '', '42', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('91', '2', '', '43', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('92', '2', '', '44', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('93', '2', '', '45', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('94', '2', '', '46', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('95', '2', '', '47', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('96', '2', '', '48', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('97', '3', '', '1', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('98', '3', '', '2', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('99', '3', '', '3', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('100', '3', '', '4', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('101', '3', '', '5', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('102', '3', '', '6', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('103', '3', '', '7', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('104', '3', '', '8', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('105', '3', '', '9', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('106', '3', '', '10', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('107', '3', '', '11', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('108', '3', '', '12', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('109', '3', '', '13', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('110', '3', '', '14', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('111', '3', '', '15', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('112', '3', '', '16', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('113', '3', '', '17', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('114', '3', '', '18', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('115', '3', '', '19', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('116', '3', '', '20', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('117', '3', '', '21', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('118', '3', '', '22', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('119', '3', '', '23', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('120', '3', '', '24', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('121', '3', '', '25', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('122', '3', '', '26', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('123', '3', '', '27', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('124', '3', '', '28', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('125', '3', '', '29', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('126', '3', '', '30', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('127', '3', '', '31', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('128', '3', '', '32', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('129', '3', '', '33', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('130', '3', '', '34', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('131', '3', '', '35', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('132', '3', '', '36', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('133', '3', '', '37', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('134', '3', '', '38', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('135', '3', '', '39', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('136', '3', '', '40', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('137', '3', '', '41', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('138', '3', '', '42', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('139', '3', '', '43', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('140', '3', '', '44', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('141', '3', '', '45', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('142', '3', '', '46', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('143', '3', '', '47', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('144', '3', '', '48', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('145', '4', '', '1', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('146', '4', '', '2', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('147', '4', '', '3', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('148', '4', '', '4', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('149', '4', '', '5', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('150', '4', '', '6', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('151', '4', '', '7', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('152', '4', '', '8', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('153', '4', '', '9', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('154', '4', '', '10', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('155', '4', '', '11', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('156', '4', '', '12', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('157', '4', '', '13', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('158', '4', '', '14', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('159', '4', '', '15', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('160', '4', '', '16', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('161', '4', '', '17', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('162', '4', '', '18', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('163', '4', '', '19', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('164', '4', '', '20', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('165', '4', '', '21', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('166', '4', '', '22', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('167', '4', '', '23', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('168', '4', '', '24', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('169', '4', '', '25', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('170', '4', '', '26', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('171', '4', '', '27', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('172', '4', '', '28', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('173', '4', '', '29', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('174', '4', '', '30', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('175', '4', '', '31', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('176', '4', '', '32', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('177', '4', '', '33', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('178', '4', '', '34', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('179', '4', '', '35', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('180', '4', '', '36', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('181', '4', '', '37', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('182', '4', '', '38', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('183', '4', '', '39', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('184', '4', '', '40', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('185', '4', '', '41', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('186', '4', '', '42', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('187', '4', '', '43', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('188', '4', '', '44', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('189', '4', '', '45', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('190', '4', '', '46', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('191', '4', '', '47', '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES ('192', '4', '', '48', '', '0', '2025-01-22 08:39:00');

-- ----------------------------
-- Table structure for wcs_pnnailalrestrict_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_pnnailalrestrict_test_h`;
CREATE TABLE `wcs_pnnailalrestrict_test_h` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int DEFAULT NULL COMMENT '托盘类型',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ----------------------------
-- Records of wcs_pnnailalrestrict_test_h
-- ----------------------------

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
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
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
  `TrayType` int DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL COMMENT '结果',
  `TestTime` datetime DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=358 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of wcs_stacking_h
-- ----------------------------
INSERT INTO `wcs_stacking_h` VALUES ('70', '1', 'TestCode2', '1', '001CEYF0000001EC80100014', '1', '2025-03-18 21:00:46');
INSERT INTO `wcs_stacking_h` VALUES ('71', '1', 'TestCode2', '2', '001CEYF0000008F2C0402385', '1', '2025-03-18 21:00:46');
INSERT INTO `wcs_stacking_h` VALUES ('72', '1', 'TestCode2', '3', '001CEYF0000008F280402616', '1', '2025-03-18 21:00:18');
INSERT INTO `wcs_stacking_h` VALUES ('73', '1', 'TestCode2', '4', '001CEYF0000008F2H0403769', '1', '2025-03-18 21:00:18');
INSERT INTO `wcs_stacking_h` VALUES ('74', '1', 'TestCode2', '5', '001CEYF0000008F2A0406557', '1', '2025-03-18 20:59:22');
INSERT INTO `wcs_stacking_h` VALUES ('75', '1', 'TestCode2', '6', '001CEYF0000008F2J0400908', '1', '2025-03-18 20:59:22');
INSERT INTO `wcs_stacking_h` VALUES ('76', '1', 'TestCode2', '7', '001CEYF0000008ECT0400063', '1', '2025-03-18 20:54:52');
INSERT INTO `wcs_stacking_h` VALUES ('77', '1', 'TestCode2', '8', '001CEYF0000008F2A0403204', '1', '2025-03-18 20:54:52');
INSERT INTO `wcs_stacking_h` VALUES ('78', '1', 'TestCode2', '9', '001CEYF0000008F2A0407108', '1', '2025-03-18 20:53:57');
INSERT INTO `wcs_stacking_h` VALUES ('79', '1', 'TestCode2', '10', '001CEYF0000008F2J0405053', '1', '2025-03-18 20:53:57');
INSERT INTO `wcs_stacking_h` VALUES ('80', '1', 'TestCode2', '11', '001CEYF0000008F2C0406708', '1', '2025-03-18 20:48:47');
INSERT INTO `wcs_stacking_h` VALUES ('81', '1', 'TestCode2', '12', '001CEYF0000008F280400247', '1', '2025-03-18 20:48:47');
INSERT INTO `wcs_stacking_h` VALUES ('82', '1', 'TestCode2', '13', '001CEYF0000008F2F0404914', '1', '2025-03-18 21:23:32');
INSERT INTO `wcs_stacking_h` VALUES ('83', '1', 'TestCode2', '14', '001CEYF0000008F260403642', '1', '2025-03-18 21:23:32');
INSERT INTO `wcs_stacking_h` VALUES ('84', '1', 'TestCode2', '15', '001CEYF0000008F270404210', '1', '2025-03-18 21:21:32');
INSERT INTO `wcs_stacking_h` VALUES ('85', '1', 'TestCode2', '16', '001CEYF0000008F290406857', '1', '2025-03-18 21:21:32');
INSERT INTO `wcs_stacking_h` VALUES ('86', '1', 'TestCode2', '17', '001CEYF0000008F2G0404050', '1', '2025-03-18 21:17:18');
INSERT INTO `wcs_stacking_h` VALUES ('87', '1', 'TestCode2', '18', '001CEYF0000008F2H0401962', '1', '2025-03-18 21:17:18');
INSERT INTO `wcs_stacking_h` VALUES ('88', '1', 'TestCode2', '19', '001CEYF0000008F2D0404488', '1', '2025-03-18 21:08:25');
INSERT INTO `wcs_stacking_h` VALUES ('89', '1', 'TestCode2', '20', '001CEYF0000008F2E0401836', '1', '2025-03-18 21:08:25');
INSERT INTO `wcs_stacking_h` VALUES ('90', '1', 'TestCode2', '21', '001CEYF0000008F110400154', '1', '2025-03-18 21:07:58');
INSERT INTO `wcs_stacking_h` VALUES ('91', '1', 'TestCode2', '22', '001CEYF0000001EC80100034', '1', '2025-03-18 21:07:58');
INSERT INTO `wcs_stacking_h` VALUES ('92', '1', 'TestCode2', '23', '001CEYF0000001EC80100012', '1', '2025-03-18 21:07:05');
INSERT INTO `wcs_stacking_h` VALUES ('93', '1', 'TestCode2', '24', '001CEYF0000008EC00400025', '1', '2025-03-18 21:07:05');
INSERT INTO `wcs_stacking_h` VALUES ('94', '1', 'TestCode2', '25', '001CEYF0000008F2C0401207', '1', '2025-03-18 21:37:05');
INSERT INTO `wcs_stacking_h` VALUES ('95', '1', 'TestCode2', '26', '001CEYF0000008F2G0405350', '1', '2025-03-18 21:37:05');
INSERT INTO `wcs_stacking_h` VALUES ('96', '1', 'TestCode2', '27', '001CEYF0000008F2H0403515', '1', '2025-03-18 21:33:22');
INSERT INTO `wcs_stacking_h` VALUES ('97', '1', 'TestCode2', '28', '001CEYF0000008F240406740', '1', '2025-03-18 21:33:23');
INSERT INTO `wcs_stacking_h` VALUES ('98', '1', 'TestCode2', '29', '001CEYF0000008EC00400019', '1', '2025-03-18 21:31:31');
INSERT INTO `wcs_stacking_h` VALUES ('99', '1', 'TestCode2', '30', '001CEYF0000008ECX0400053', '1', '2025-03-18 21:31:31');
INSERT INTO `wcs_stacking_h` VALUES ('100', '1', 'TestCode2', '31', '001CEYF0000008F2E0406332', '1', '2025-03-18 21:29:46');
INSERT INTO `wcs_stacking_h` VALUES ('101', '1', 'TestCode2', '32', '001CEYF0000008F2F0407009', '1', '2025-03-18 21:29:46');
INSERT INTO `wcs_stacking_h` VALUES ('102', '1', 'TestCode2', '33', '001CEYF0000008F2G0405346', '1', '2025-03-18 21:28:38');
INSERT INTO `wcs_stacking_h` VALUES ('103', '1', 'TestCode2', '34', '001CEYF0000008F2B0400874', '1', '2025-03-18 21:28:38');
INSERT INTO `wcs_stacking_h` VALUES ('104', '1', 'TestCode2', '35', '001CEYF0000008F2B0406449', '1', '2025-03-18 21:24:26');
INSERT INTO `wcs_stacking_h` VALUES ('105', '1', 'TestCode2', '36', '001CEYF0000008F270400114', '1', '2025-03-18 21:24:26');
INSERT INTO `wcs_stacking_h` VALUES ('106', '2', 'TestCode2', '1', '001CEYF0000008F280402616', '1', '2025-03-20 15:00:49');
INSERT INTO `wcs_stacking_h` VALUES ('107', '2', 'TestCode2', '2', '001CEYF0000008F240406740', '1', '2025-03-20 15:00:49');
INSERT INTO `wcs_stacking_h` VALUES ('108', '2', 'TestCode2', '3', '001CEYF0000008F2A0401982', '1', '2025-03-20 15:00:27');
INSERT INTO `wcs_stacking_h` VALUES ('109', '2', 'TestCode2', '4', '001CEYF0000008F240405551', '1', '2025-03-20 15:00:27');
INSERT INTO `wcs_stacking_h` VALUES ('110', '2', 'TestCode2', '5', '001CEYF0000008F270404210', '1', '2025-03-20 15:00:04');
INSERT INTO `wcs_stacking_h` VALUES ('111', '2', 'TestCode2', '6', '001CEYF0000008F290406857', '1', '2025-03-20 15:00:04');
INSERT INTO `wcs_stacking_h` VALUES ('112', '2', 'TestCode2', '7', '001CEYF0000008EC00400070', '1', '2025-03-20 14:59:41');
INSERT INTO `wcs_stacking_h` VALUES ('113', '2', 'TestCode2', '8', '001CEYF0000008F110400044', '1', '2025-03-20 14:59:41');
INSERT INTO `wcs_stacking_h` VALUES ('114', '2', 'TestCode2', '9', '001CEYF0000008F2E0406332', '1', '2025-03-20 14:55:37');
INSERT INTO `wcs_stacking_h` VALUES ('115', '2', 'TestCode2', '10', '001CEYF0000008ECX0400053', '1', '2025-03-20 14:55:37');
INSERT INTO `wcs_stacking_h` VALUES ('116', '2', 'TestCode2', '11', '001CEYF0000008F2J0400908', '1', '2025-03-20 14:54:45');
INSERT INTO `wcs_stacking_h` VALUES ('117', '2', 'TestCode2', '12', '001CEYF0000008F280400247', '1', '2025-03-20 14:54:45');
INSERT INTO `wcs_stacking_h` VALUES ('118', '2', 'TestCode2', '13', '001CEYF0000008F2J0402446', '1', '2025-03-20 15:03:23');
INSERT INTO `wcs_stacking_h` VALUES ('119', '2', 'TestCode2', '14', '001CEYF0000008F2H0401962', '1', '2025-03-20 15:03:23');
INSERT INTO `wcs_stacking_h` VALUES ('120', '2', 'TestCode2', '15', '001CEYF0000008F2H0403769', '1', '2025-03-20 15:03:00');
INSERT INTO `wcs_stacking_h` VALUES ('121', '2', 'TestCode2', '16', '001CEYF0000008F2A0406557', '1', '2025-03-20 15:03:00');
INSERT INTO `wcs_stacking_h` VALUES ('122', '2', 'TestCode2', '17', '001CEYF0000001EC80100014', '1', '2025-03-20 15:02:37');
INSERT INTO `wcs_stacking_h` VALUES ('123', '2', 'TestCode2', '18', '001CEYF0000008F2C0402385', '1', '2025-03-20 15:02:37');
INSERT INTO `wcs_stacking_h` VALUES ('124', '2', 'TestCode2', '19', '001CEYF0000008F270400114', '1', '2025-03-20 15:02:15');
INSERT INTO `wcs_stacking_h` VALUES ('125', '2', 'TestCode2', '20', '001CEYF0000008F2D0404488', '1', '2025-03-20 15:02:15');
INSERT INTO `wcs_stacking_h` VALUES ('126', '2', 'TestCode2', '21', '001CEYF0000001EC80100034', '1', '2025-03-20 15:01:35');
INSERT INTO `wcs_stacking_h` VALUES ('127', '2', 'TestCode2', '22', '001CEYF0000001EC80100012', '1', '2025-03-20 15:01:35');
INSERT INTO `wcs_stacking_h` VALUES ('128', '2', 'TestCode2', '23', '001CEYF0000008EC00400019', '1', '2025-03-20 15:01:11');
INSERT INTO `wcs_stacking_h` VALUES ('129', '2', 'TestCode2', '24', '001CEYF0000008F2G0404050', '1', '2025-03-20 15:01:11');
INSERT INTO `wcs_stacking_h` VALUES ('130', '2', 'TestCode2', '25', '001CEYF0000008ECT0400063', '1', '2025-03-20 15:17:35');
INSERT INTO `wcs_stacking_h` VALUES ('131', '2', 'TestCode2', '26', '001CEYF0000008F2J0405053', '1', '2025-03-20 15:17:35');
INSERT INTO `wcs_stacking_h` VALUES ('132', '2', 'TestCode2', '27', '001CEYF0000008EC00400025', '1', '2025-03-20 15:17:12');
INSERT INTO `wcs_stacking_h` VALUES ('133', '2', 'TestCode2', '28', '001CEYF0000008F2C0406708', '1', '2025-03-20 15:17:12');
INSERT INTO `wcs_stacking_h` VALUES ('134', '2', 'TestCode2', '29', '001CEYF0000008F2A0403204', '1', '2025-03-20 15:16:50');
INSERT INTO `wcs_stacking_h` VALUES ('135', '2', 'TestCode2', '30', '001CEYF0000008F2G0405346', '1', '2025-03-20 15:16:50');
INSERT INTO `wcs_stacking_h` VALUES ('136', '2', 'TestCode2', '31', '001CEYF0000008F2C0401207', '1', '2025-03-20 15:15:59');
INSERT INTO `wcs_stacking_h` VALUES ('137', '2', 'TestCode2', '32', '001CEYF0000008F2G0405350', '1', '2025-03-20 15:15:59');
INSERT INTO `wcs_stacking_h` VALUES ('138', '2', 'TestCode2', '33', '001CEYF0000008F2H0403515', '1', '2025-03-20 15:06:02');
INSERT INTO `wcs_stacking_h` VALUES ('139', '2', 'TestCode2', '34', '001CEYF0000008F2F0404914', '1', '2025-03-20 15:06:02');
INSERT INTO `wcs_stacking_h` VALUES ('140', '2', 'TestCode2', '35', '001CEYF0000001EC80100006', '1', '2025-03-20 15:05:39');
INSERT INTO `wcs_stacking_h` VALUES ('141', '2', 'TestCode2', '36', '001CEYF0000008ECY0400013', '1', '2025-03-20 15:05:39');
INSERT INTO `wcs_stacking_h` VALUES ('142', '1', 'GQ01L006AB31107', '1', '001CEYF0000008F2F0405224', '1', '2025-03-24 19:05:06');
INSERT INTO `wcs_stacking_h` VALUES ('143', '1', 'GQ01L006AB31107', '2', '001CEYF0000008F2H0401046', '1', '2025-03-24 19:05:06');
INSERT INTO `wcs_stacking_h` VALUES ('144', '1', 'GQ01L006AB31107', '3', '001CEYF0000008F280401320', '1', '2025-03-24 19:03:50');
INSERT INTO `wcs_stacking_h` VALUES ('145', '1', 'GQ01L006AB31107', '4', '001CEYF0000008F2G0403435', '1', '2025-03-24 19:03:50');
INSERT INTO `wcs_stacking_h` VALUES ('146', '1', 'GQ01L006AB31107', '5', '001CEYF0000008F2K0400108', '1', '2025-03-24 19:02:34');
INSERT INTO `wcs_stacking_h` VALUES ('147', '1', 'GQ01L006AB31107', '6', '001CEYF0000008F2A0407108', '1', '2025-03-24 19:02:35');
INSERT INTO `wcs_stacking_h` VALUES ('148', '1', 'GQ01L006AB31107', '7', '001CEYF0000008F3N0500024', '1', '2025-03-24 19:01:17');
INSERT INTO `wcs_stacking_h` VALUES ('149', '1', 'GQ01L006AB31107', '8', '001CEYF0000008F3N0500063', '1', '2025-03-24 19:01:18');
INSERT INTO `wcs_stacking_h` VALUES ('150', '1', 'GQ01L006AB31107', '9', '001CEYF0000008F260403642', '1', '2025-03-24 18:59:58');
INSERT INTO `wcs_stacking_h` VALUES ('151', '1', 'GQ01L006AB31107', '10', '001CEYF0000008F2G0403424', '1', '2025-03-24 18:59:58');
INSERT INTO `wcs_stacking_h` VALUES ('152', '1', 'GQ01L006AB31107', '11', '001CEYF0000008F2F0407009', '1', '2025-03-24 18:57:28');
INSERT INTO `wcs_stacking_h` VALUES ('153', '1', 'GQ01L006AB31107', '12', '001CEYF0000008F110400154', '1', '2025-03-24 18:57:28');
INSERT INTO `wcs_stacking_h` VALUES ('154', '1', 'GQ01L006AB31107', '13', '001CEYF0000008F1C0405638', '1', '2025-03-24 19:30:08');
INSERT INTO `wcs_stacking_h` VALUES ('155', '1', 'GQ01L006AB31107', '14', '001CEYF0000008F2C0400874', '1', '2025-03-24 19:30:09');
INSERT INTO `wcs_stacking_h` VALUES ('156', '1', 'GQ01L006AB31107', '15', '001CEYF0000008F270406738', '1', '2025-03-24 19:27:13');
INSERT INTO `wcs_stacking_h` VALUES ('157', '1', 'GQ01L006AB31107', '16', '001CEYF0000008F1R0407239', '1', '2025-03-24 19:16:10');
INSERT INTO `wcs_stacking_h` VALUES ('158', '1', 'GQ01L006AB31107', '17', '001CEYF0000008F1C0407598', '1', '2025-03-24 19:14:56');
INSERT INTO `wcs_stacking_h` VALUES ('159', '1', 'GQ01L006AB31107', '18', '001CEYF0000008F2J0404742', '1', '2025-03-24 19:14:56');
INSERT INTO `wcs_stacking_h` VALUES ('160', '1', 'GQ01L006AB31107', '19', '001CEYF0000008F2F0404014', '1', '2025-03-24 19:13:41');
INSERT INTO `wcs_stacking_h` VALUES ('161', '1', 'GQ01L006AB31107', '20', '001CEYF0000008F1B0405388', '1', '2025-03-24 19:13:41');
INSERT INTO `wcs_stacking_h` VALUES ('162', '1', 'GQ01L006AB31107', '21', '001CEYF0000008F290402639', '1', '2025-03-24 19:12:26');
INSERT INTO `wcs_stacking_h` VALUES ('163', '1', 'GQ01L006AB31107', '22', '001CEYF0000008ECW0400029', '1', '2025-03-24 19:12:26');
INSERT INTO `wcs_stacking_h` VALUES ('164', '1', 'GQ01L006AB31107', '23', '001CEYF0000008F260402698', '1', '2025-03-24 19:06:21');
INSERT INTO `wcs_stacking_h` VALUES ('165', '1', 'GQ01L006AB31107', '24', '001CEYF0000008F250405445', '1', '2025-03-24 19:06:21');
INSERT INTO `wcs_stacking_h` VALUES ('166', '1', 'GQ01L006AB31107', '25', '001CEYF0000008F270404210', '1', '2025-03-24 19:58:39');
INSERT INTO `wcs_stacking_h` VALUES ('167', '1', 'GQ01L006AB31107', '26', '001CEYF0000008F230400683', '1', '2025-03-24 19:58:40');
INSERT INTO `wcs_stacking_h` VALUES ('168', '1', 'GQ01L006AB31107', '27', '001CEYF0000008F1S0406058', '1', '2025-03-24 19:57:28');
INSERT INTO `wcs_stacking_h` VALUES ('169', '1', 'GQ01L006AB31107', '28', '001CEYF0000008F110400008', '1', '2025-03-24 19:57:28');
INSERT INTO `wcs_stacking_h` VALUES ('170', '1', 'GQ01L006AB31107', '29', '001CEYF0000008F2K0400100', '1', '2025-03-24 19:56:16');
INSERT INTO `wcs_stacking_h` VALUES ('171', '1', 'GQ01L006AB31107', '30', '001CEYF0000008F290401257', '1', '2025-03-24 19:56:17');
INSERT INTO `wcs_stacking_h` VALUES ('172', '1', 'GQ01L006AB31107', '31', '001CEYF0000008F2K0400056', '1', '2025-03-24 19:53:03');
INSERT INTO `wcs_stacking_h` VALUES ('173', '1', 'GQ01L006AB31107', '32', '001CEYF0000008F250405655', '1', '2025-03-24 19:53:06');
INSERT INTO `wcs_stacking_h` VALUES ('174', '1', 'GQ01L006AB31107', '33', '001CEYF0000001EC50100134', '1', '2025-03-24 19:32:37');
INSERT INTO `wcs_stacking_h` VALUES ('175', '1', 'GQ01L006AB31107', '34', '001CEYF0000008F2K0400076', '1', '2025-03-24 19:32:37');
INSERT INTO `wcs_stacking_h` VALUES ('176', '1', 'GQ01L006AB31107', '35', '001CEYF0000001EC80100817', '1', '2025-03-24 19:31:23');
INSERT INTO `wcs_stacking_h` VALUES ('177', '1', 'GQ01L006AB31107', '36', '001CEYF0000008F2J0403224', '1', '2025-03-24 19:31:23');
INSERT INTO `wcs_stacking_h` VALUES ('178', '2', 'GQ01L006AB31109', '1', '001CEYF0000008F3R0500006', '1', '2025-03-25 17:30:15');
INSERT INTO `wcs_stacking_h` VALUES ('179', '2', 'GQ01L006AB31109', '2', '001CEYF0000008F3R0500010', '1', '2025-03-25 17:30:16');
INSERT INTO `wcs_stacking_h` VALUES ('180', '2', 'GQ01L006AB31109', '3', '001CEYF0000008F3R0500014', '1', '2025-03-25 17:27:51');
INSERT INTO `wcs_stacking_h` VALUES ('181', '2', 'GQ01L006AB31109', '4', '001CEYF0000008F3R0500062', '1', '2025-03-25 17:27:51');
INSERT INTO `wcs_stacking_h` VALUES ('182', '2', 'GQ01L006AB31109', '5', '001CEYF0000008F3R0500048', '1', '2025-03-25 17:25:27');
INSERT INTO `wcs_stacking_h` VALUES ('183', '2', 'GQ01L006AB31109', '6', '001CEYF0000008F3R0500028', '1', '2025-03-25 17:25:27');
INSERT INTO `wcs_stacking_h` VALUES ('184', '2', 'GQ01L006AB31109', '7', '001CEYF0000008F3R0500054', '1', '2025-03-25 17:23:02');
INSERT INTO `wcs_stacking_h` VALUES ('185', '2', 'GQ01L006AB31109', '8', '001CEYF0000008F3R0500066', '1', '2025-03-25 17:23:02');
INSERT INTO `wcs_stacking_h` VALUES ('186', '2', 'GQ01L006AB31109', '9', '001CEYF0000008F3R0500040', '1', '2025-03-25 17:20:38');
INSERT INTO `wcs_stacking_h` VALUES ('187', '2', 'GQ01L006AB31109', '10', '001CEYF0000008F3R0500016', '1', '2025-03-25 17:20:38');
INSERT INTO `wcs_stacking_h` VALUES ('188', '2', 'GQ01L006AB31109', '11', '001CEYF0000008F3R0500030', '1', '2025-03-25 17:18:13');
INSERT INTO `wcs_stacking_h` VALUES ('189', '2', 'GQ01L006AB31109', '12', '001CEYF0000008F3R0500044', '1', '2025-03-25 17:18:13');
INSERT INTO `wcs_stacking_h` VALUES ('190', '2', 'GQ01L006AB31109', '13', '001CEYF0000008F3R0500091', '1', '2025-03-25 17:44:37');
INSERT INTO `wcs_stacking_h` VALUES ('191', '2', 'GQ01L006AB31109', '14', '001CEYF0000008F3R0500095', '1', '2025-03-25 17:44:37');
INSERT INTO `wcs_stacking_h` VALUES ('192', '2', 'GQ01L006AB31109', '15', '001CEYF0000008F3R0500058', '1', '2025-03-25 17:42:13');
INSERT INTO `wcs_stacking_h` VALUES ('193', '2', 'GQ01L006AB31109', '16', '001CEYF0000008F3R0500098', '1', '2025-03-25 17:42:13');
INSERT INTO `wcs_stacking_h` VALUES ('194', '2', 'GQ01L006AB31109', '17', '001CEYF0000008F3R0500000', '1', '2025-03-25 17:39:50');
INSERT INTO `wcs_stacking_h` VALUES ('195', '2', 'GQ01L006AB31109', '18', '001CEYF0000008F3R0500038', '1', '2025-03-25 17:39:50');
INSERT INTO `wcs_stacking_h` VALUES ('196', '2', 'GQ01L006AB31109', '19', '001CEYF0000008F3R0500002', '1', '2025-03-25 17:37:27');
INSERT INTO `wcs_stacking_h` VALUES ('197', '2', 'GQ01L006AB31109', '20', '001CEYF0000008F3R0500068', '1', '2025-03-25 17:37:27');
INSERT INTO `wcs_stacking_h` VALUES ('198', '2', 'GQ01L006AB31109', '21', '001CEYF0000008F3R0500024', '1', '2025-03-25 17:35:04');
INSERT INTO `wcs_stacking_h` VALUES ('199', '2', 'GQ01L006AB31109', '22', '001CEYF0000008F3R0500034', '1', '2025-03-25 17:35:04');
INSERT INTO `wcs_stacking_h` VALUES ('200', '2', 'GQ01L006AB31109', '23', '001CEYF0000008F3R0500056', '1', '2025-03-25 17:32:40');
INSERT INTO `wcs_stacking_h` VALUES ('201', '2', 'GQ01L006AB31109', '24', '001CEYF0000008F3R0500020', '1', '2025-03-25 17:32:40');
INSERT INTO `wcs_stacking_h` VALUES ('202', '2', 'GQ01L006AB31109', '25', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('203', '2', 'GQ01L006AB31109', '26', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('204', '2', 'GQ01L006AB31109', '27', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('205', '2', 'GQ01L006AB31109', '28', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('206', '2', 'GQ01L006AB31109', '29', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('207', '2', 'GQ01L006AB31109', '30', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('208', '2', 'GQ01L006AB31109', '31', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('209', '2', 'GQ01L006AB31109', '32', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('210', '2', 'GQ01L006AB31109', '33', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('211', '2', 'GQ01L006AB31109', '34', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('212', '2', 'GQ01L006AB31109', '35', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('213', '2', 'GQ01L006AB31109', '36', '', '0', '2025-03-25 16:27:26');
INSERT INTO `wcs_stacking_h` VALUES ('214', '1', 'GQ01L006AB31102', '1', '001CEYF0000008F3R0500218', '1', '2025-03-26 15:24:50');
INSERT INTO `wcs_stacking_h` VALUES ('215', '1', 'GQ01L006AB31102', '2', '001CEYF0000008F3R0500220', '1', '2025-03-26 15:24:50');
INSERT INTO `wcs_stacking_h` VALUES ('216', '1', 'GQ01L006AB31102', '3', '001CEYF0000008F3R0500118', '1', '2025-03-26 15:21:02');
INSERT INTO `wcs_stacking_h` VALUES ('217', '1', 'GQ01L006AB31102', '4', '001CEYF0000008F3R0500129', '1', '2025-03-26 15:21:02');
INSERT INTO `wcs_stacking_h` VALUES ('218', '1', 'GQ01L006AB31102', '5', '001CEYF0000008F3R0500119', '1', '2025-03-26 14:59:22');
INSERT INTO `wcs_stacking_h` VALUES ('219', '1', 'GQ01L006AB31102', '6', '001CEYF0000008F3R0500136', '1', '2025-03-26 14:59:22');
INSERT INTO `wcs_stacking_h` VALUES ('220', '1', 'GQ01L006AB31102', '7', '001CEYF0000008F3R0500132', '1', '2025-03-26 14:58:27');
INSERT INTO `wcs_stacking_h` VALUES ('221', '1', 'GQ01L006AB31102', '8', '001CEYF0000008F3R0500128', '1', '2025-03-26 14:58:27');
INSERT INTO `wcs_stacking_h` VALUES ('222', '1', 'GQ01L006AB31102', '9', '001CEYF0000008F3R0500133', '1', '2025-03-26 14:57:32');
INSERT INTO `wcs_stacking_h` VALUES ('223', '1', 'GQ01L006AB31102', '10', '001CEYF0000008F3R0500126', '1', '2025-03-26 14:57:32');
INSERT INTO `wcs_stacking_h` VALUES ('224', '1', 'GQ01L006AB31102', '11', '001CEYF0000008F3R0500134', '1', '2025-03-26 14:31:57');
INSERT INTO `wcs_stacking_h` VALUES ('225', '1', 'GQ01L006AB31102', '12', '001CEYF0000008F3R0500123', '1', '2025-03-26 14:31:57');
INSERT INTO `wcs_stacking_h` VALUES ('226', '1', 'GQ01L006AB31102', '13', '001CEYF0000008F3R0500238', '1', '2025-03-26 15:30:23');
INSERT INTO `wcs_stacking_h` VALUES ('227', '1', 'GQ01L006AB31102', '14', '001CEYF0000008F3S0500007', '1', '2025-03-26 15:30:23');
INSERT INTO `wcs_stacking_h` VALUES ('228', '1', 'GQ01L006AB31102', '15', '001CEYF0000008F3R0500227', '1', '2025-03-26 15:29:21');
INSERT INTO `wcs_stacking_h` VALUES ('229', '1', 'GQ01L006AB31102', '16', '001CEYF0000008F3R0500229', '1', '2025-03-26 15:29:22');
INSERT INTO `wcs_stacking_h` VALUES ('230', '1', 'GQ01L006AB31102', '17', '001CEYF0000008F3R0500219', '1', '2025-03-26 15:28:28');
INSERT INTO `wcs_stacking_h` VALUES ('231', '1', 'GQ01L006AB31102', '18', '001CEYF0000008F3S0500000', '1', '2025-03-26 15:28:28');
INSERT INTO `wcs_stacking_h` VALUES ('232', '1', 'GQ01L006AB31102', '19', '001CEYF0000008F3R0500222', '1', '2025-03-26 15:27:33');
INSERT INTO `wcs_stacking_h` VALUES ('233', '1', 'GQ01L006AB31102', '20', '001CEYF0000008F3S0500006', '1', '2025-03-26 15:27:33');
INSERT INTO `wcs_stacking_h` VALUES ('234', '1', 'GQ01L006AB31102', '21', '001CEYF0000008F3R0500127', '1', '2025-03-26 15:26:39');
INSERT INTO `wcs_stacking_h` VALUES ('235', '1', 'GQ01L006AB31102', '22', '001CEYF0000008F3R0500122', '1', '2025-03-26 15:26:39');
INSERT INTO `wcs_stacking_h` VALUES ('236', '1', 'GQ01L006AB31102', '23', '001CEYF0000008F3R0500130', '1', '2025-03-26 15:25:45');
INSERT INTO `wcs_stacking_h` VALUES ('237', '1', 'GQ01L006AB31102', '24', '001CEYF0000008F3R0500131', '1', '2025-03-26 15:25:45');
INSERT INTO `wcs_stacking_h` VALUES ('238', '1', 'GQ01L006AB31102', '25', '001CEYF0000008F3R0500121', '1', '2025-03-26 17:39:35');
INSERT INTO `wcs_stacking_h` VALUES ('239', '1', 'GQ01L006AB31102', '26', '001CEYF0000008F3R0500232', '1', '2025-03-26 17:39:35');
INSERT INTO `wcs_stacking_h` VALUES ('240', '1', 'GQ01L006AB31102', '27', '001CEYF0000008F3R0500234', '1', '2025-03-26 16:53:07');
INSERT INTO `wcs_stacking_h` VALUES ('241', '1', 'GQ01L006AB31102', '28', '001CEYF0000008F3R0500226', '1', '2025-03-26 16:53:07');
INSERT INTO `wcs_stacking_h` VALUES ('242', '1', 'GQ01L006AB31102', '29', '001CEYF0000008F3R0500171', '1', '2025-03-26 15:42:45');
INSERT INTO `wcs_stacking_h` VALUES ('243', '1', 'GQ01L006AB31102', '30', '001CEYF0000008F3R0500210', '1', '2025-03-26 15:42:45');
INSERT INTO `wcs_stacking_h` VALUES ('244', '1', 'GQ01L006AB31102', '31', '001CEYF0000008F3S0500008', '1', '2025-03-26 15:41:53');
INSERT INTO `wcs_stacking_h` VALUES ('245', '1', 'GQ01L006AB31102', '32', '001CEYF0000008F3R0500223', '1', '2025-03-26 15:41:53');
INSERT INTO `wcs_stacking_h` VALUES ('246', '1', 'GQ01L006AB31102', '33', '001CEYF0000008F3R0500225', '1', '2025-03-26 15:41:01');
INSERT INTO `wcs_stacking_h` VALUES ('247', '1', 'GQ01L006AB31102', '34', '001CEYF0000008F3S0500012', '1', '2025-03-26 15:41:01');
INSERT INTO `wcs_stacking_h` VALUES ('248', '1', 'GQ01L006AB31102', '35', '001CEYF0000008F3R0500224', '1', '2025-03-26 15:40:07');
INSERT INTO `wcs_stacking_h` VALUES ('249', '1', 'GQ01L006AB31102', '36', '001CEYF0000008F3S0500004', '1', '2025-03-26 15:40:08');
INSERT INTO `wcs_stacking_h` VALUES ('250', '2', 'GQ01L006AB31103', '1', '001CEYF0000008F3R0500164', '1', '2025-03-26 17:48:34');
INSERT INTO `wcs_stacking_h` VALUES ('251', '2', 'GQ01L006AB31103', '2', '001CEYF0000008F3R0500167', '1', '2025-03-26 17:48:34');
INSERT INTO `wcs_stacking_h` VALUES ('252', '2', 'GQ01L006AB31103', '3', '001CEYF0000008F3R0500143', '1', '2025-03-26 17:47:43');
INSERT INTO `wcs_stacking_h` VALUES ('253', '2', 'GQ01L006AB31103', '4', '001CEYF0000008F3R0500152', '1', '2025-03-26 17:47:43');
INSERT INTO `wcs_stacking_h` VALUES ('254', '2', 'GQ01L006AB31103', '5', '001CEYF0000008F3R0500198', '1', '2025-03-26 17:45:32');
INSERT INTO `wcs_stacking_h` VALUES ('255', '2', 'GQ01L006AB31103', '6', '001CEYF0000008F3R0500213', '1', '2025-03-26 17:45:32');
INSERT INTO `wcs_stacking_h` VALUES ('256', '2', 'GQ01L006AB31103', '7', '001CEYF0000008F3R0500168', '1', '2025-03-26 17:44:41');
INSERT INTO `wcs_stacking_h` VALUES ('257', '2', 'GQ01L006AB31103', '8', '001CEYF0000008F3R0500174', '1', '2025-03-26 17:44:41');
INSERT INTO `wcs_stacking_h` VALUES ('258', '2', 'GQ01L006AB31103', '9', '001CEYF0000008F3R0500176', '1', '2025-03-26 17:43:23');
INSERT INTO `wcs_stacking_h` VALUES ('259', '2', 'GQ01L006AB31103', '10', '001CEYF0000008F3R0500208', '1', '2025-03-26 17:43:23');
INSERT INTO `wcs_stacking_h` VALUES ('260', '2', 'GQ01L006AB31103', '11', '001CEYF0000008F3R0500180', '1', '2025-03-26 17:42:03');
INSERT INTO `wcs_stacking_h` VALUES ('261', '2', 'GQ01L006AB31103', '12', '001CEYF0000008F3R0500184', '1', '2025-03-26 17:42:03');
INSERT INTO `wcs_stacking_h` VALUES ('262', '2', 'GQ01L006AB31103', '13', '001CEYF0000008F3R0500137', '1', '2025-03-26 18:04:52');
INSERT INTO `wcs_stacking_h` VALUES ('263', '2', 'GQ01L006AB31103', '14', '001CEYF0000008F3R0500147', '1', '2025-03-26 18:04:52');
INSERT INTO `wcs_stacking_h` VALUES ('264', '2', 'GQ01L006AB31103', '15', '001CEYF0000008F3R0500149', '1', '2025-03-26 18:02:29');
INSERT INTO `wcs_stacking_h` VALUES ('265', '2', 'GQ01L006AB31103', '16', '001CEYF0000008F3R0500154', '1', '2025-03-26 18:02:30');
INSERT INTO `wcs_stacking_h` VALUES ('266', '2', 'GQ01L006AB31103', '17', '001CEYF0000008F3R0500125', '1', '2025-03-26 17:58:54');
INSERT INTO `wcs_stacking_h` VALUES ('267', '2', 'GQ01L006AB31103', '18', '001CEYF0000008F3R0500233', '1', '2025-03-26 17:58:55');
INSERT INTO `wcs_stacking_h` VALUES ('268', '2', 'GQ01L006AB31103', '19', '001CEYF0000008F3R0500212', '1', '2025-03-26 17:56:19');
INSERT INTO `wcs_stacking_h` VALUES ('269', '2', 'GQ01L006AB31103', '20', '001CEYF0000008F3S0500011', '1', '2025-03-26 17:56:19');
INSERT INTO `wcs_stacking_h` VALUES ('270', '2', 'GQ01L006AB31103', '21', '001CEYF0000008F3S0500009', '1', '2025-03-26 17:53:55');
INSERT INTO `wcs_stacking_h` VALUES ('271', '2', 'GQ01L006AB31103', '22', '001CEYF0000008F3R0500200', '1', '2025-03-26 17:53:56');
INSERT INTO `wcs_stacking_h` VALUES ('272', '2', 'GQ01L006AB31103', '23', '001CEYF0000008F3R0500166', '1', '2025-03-26 17:49:26');
INSERT INTO `wcs_stacking_h` VALUES ('273', '2', 'GQ01L006AB31103', '24', '001CEYF0000008F3R0500142', '1', '2025-03-26 17:49:26');
INSERT INTO `wcs_stacking_h` VALUES ('274', '2', 'GQ01L006AB31103', '25', '001CEYF0000008F3R0500160', '1', '2025-03-26 18:15:18');
INSERT INTO `wcs_stacking_h` VALUES ('275', '2', 'GQ01L006AB31103', '26', '001CEYF0000008F3R0500144', '1', '2025-03-26 18:15:18');
INSERT INTO `wcs_stacking_h` VALUES ('276', '2', 'GQ01L006AB31103', '27', '001CEYF0000008F3R0500153', '1', '2025-03-26 18:14:46');
INSERT INTO `wcs_stacking_h` VALUES ('277', '2', 'GQ01L006AB31103', '28', '001CEYF0000008F3R0500050', '1', '2025-03-26 18:14:46');
INSERT INTO `wcs_stacking_h` VALUES ('278', '2', 'GQ01L006AB31103', '29', '001CEYF0000008F3R0500140', '1', '2025-03-26 18:14:11');
INSERT INTO `wcs_stacking_h` VALUES ('279', '2', 'GQ01L006AB31103', '30', '001CEYF0000008F3R0500162', '1', '2025-03-26 18:14:11');
INSERT INTO `wcs_stacking_h` VALUES ('280', '2', 'GQ01L006AB31103', '31', '001CEYF0000008F3R0500157', '1', '2025-03-26 18:12:00');
INSERT INTO `wcs_stacking_h` VALUES ('281', '2', 'GQ01L006AB31103', '32', '001CEYF0000008F3R0500139', '1', '2025-03-26 18:12:01');
INSERT INTO `wcs_stacking_h` VALUES ('282', '2', 'GQ01L006AB31103', '33', '001CEYF0000008F3R0500156', '1', '2025-03-26 18:09:38');
INSERT INTO `wcs_stacking_h` VALUES ('283', '2', 'GQ01L006AB31103', '34', '001CEYF0000008F3R0500161', '1', '2025-03-26 18:09:38');
INSERT INTO `wcs_stacking_h` VALUES ('284', '2', 'GQ01L006AB31103', '35', '001CEYF0000008F3R0500150', '1', '2025-03-26 18:07:16');
INSERT INTO `wcs_stacking_h` VALUES ('285', '2', 'GQ01L006AB31103', '36', '001CEYF0000008F3R0500138', '1', '2025-03-26 18:07:16');
INSERT INTO `wcs_stacking_h` VALUES ('286', '2', '', '1', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('287', '2', '', '2', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('288', '2', '', '3', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('289', '2', '', '4', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('290', '2', '', '5', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('291', '2', '', '6', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('292', '2', 'GQ01L006AB31106', '7', '001CEYF0000008F250405655', '1', '2025-03-28 15:24:48');
INSERT INTO `wcs_stacking_h` VALUES ('293', '2', 'GQ01L006AB31106', '8', '001CEYF0000001EC50100134', '1', '2025-03-28 15:24:48');
INSERT INTO `wcs_stacking_h` VALUES ('294', '2', 'GQ01L006AB31106', '9', '001CEYF0000008F110400008', '1', '2025-03-28 15:22:26');
INSERT INTO `wcs_stacking_h` VALUES ('295', '2', 'GQ01L006AB31106', '10', '001CEYF0000008F2G0408236', '1', '2025-03-28 15:22:26');
INSERT INTO `wcs_stacking_h` VALUES ('296', '2', 'GQ01L006AB31106', '11', '001CEYF0000008F2K0400102', '1', '2025-03-28 15:18:01');
INSERT INTO `wcs_stacking_h` VALUES ('297', '2', 'GQ01L006AB31106', '12', '001CEYF0000008F3N0500028', '1', '2025-03-28 15:18:01');
INSERT INTO `wcs_stacking_h` VALUES ('298', '2', '', '13', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('299', '2', '', '14', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('300', '2', '', '15', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('301', '2', '', '16', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('302', '2', '', '17', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('303', '2', '', '18', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('304', '2', '', '19', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('305', '2', '', '20', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('306', '2', '', '21', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('307', '2', '', '22', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('308', '2', '', '23', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('309', '2', '', '24', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('310', '2', '', '25', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('311', '2', '', '26', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('312', '2', '', '27', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('313', '2', '', '28', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('314', '2', '', '29', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('315', '2', '', '30', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('316', '2', '', '31', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('317', '2', '', '32', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('318', '2', '', '33', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('319', '2', '', '34', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('320', '2', '', '35', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('321', '2', '', '36', '', '0', '2025-03-28 14:59:54');
INSERT INTO `wcs_stacking_h` VALUES ('322', '2', 'TestCode2', '1', '001CEYF0000008F430500065', '1', '2025-04-04 17:42:40');
INSERT INTO `wcs_stacking_h` VALUES ('323', '2', 'TestCode2', '2', '001CEYF0000008F430500063', '1', '2025-04-04 17:42:40');
INSERT INTO `wcs_stacking_h` VALUES ('324', '2', 'TestCode2', '3', '001CEYF0000008F430500024', '1', '2025-04-04 17:41:21');
INSERT INTO `wcs_stacking_h` VALUES ('325', '2', 'TestCode2', '4', '001CEYF0000008F430500058', '1', '2025-04-04 17:41:21');
INSERT INTO `wcs_stacking_h` VALUES ('326', '2', 'TestCode2', '5', '001CEYF0000008F430500069', '1', '2025-04-04 17:35:22');
INSERT INTO `wcs_stacking_h` VALUES ('327', '2', 'TestCode2', '6', '001CEYF0000008F430500056', '1', '2025-04-04 17:35:22');
INSERT INTO `wcs_stacking_h` VALUES ('328', '2', 'TestCode2', '7', '001CEYF0000008F430500049', '1', '2025-04-04 17:35:02');
INSERT INTO `wcs_stacking_h` VALUES ('329', '2', 'TestCode2', '8', '001CEYF0000008F430500079', '1', '2025-04-04 17:35:02');
INSERT INTO `wcs_stacking_h` VALUES ('330', '2', 'TestCode2', '9', '001CEYF0000008F430500059', '1', '2025-04-04 17:22:32');
INSERT INTO `wcs_stacking_h` VALUES ('331', '2', 'TestCode2', '10', '001CEYF0000008F430500061', '1', '2025-04-04 17:22:32');
INSERT INTO `wcs_stacking_h` VALUES ('332', '2', 'TestCode2', '11', '001CEYF0000008F430500037', '1', '2025-04-04 17:21:13');
INSERT INTO `wcs_stacking_h` VALUES ('333', '2', 'TestCode2', '12', '001CEYF0000008F430500011', '1', '2025-04-04 17:21:13');
INSERT INTO `wcs_stacking_h` VALUES ('334', '2', 'TestCode2', '13', '001CEYF0000008F430500047', '1', '2025-04-04 17:56:43');
INSERT INTO `wcs_stacking_h` VALUES ('335', '2', 'TestCode2', '14', '001CEYF0000008F430500057', '1', '2025-04-04 17:56:43');
INSERT INTO `wcs_stacking_h` VALUES ('336', '2', 'TestCode2', '15', '001CEYF0000008F430500067', '1', '2025-04-04 17:55:26');
INSERT INTO `wcs_stacking_h` VALUES ('337', '2', 'TestCode2', '16', '001CEYF0000008F430500081', '1', '2025-04-04 17:55:26');
INSERT INTO `wcs_stacking_h` VALUES ('338', '2', 'TestCode2', '17', '001CEYF0000008F430500062', '1', '2025-04-04 17:54:10');
INSERT INTO `wcs_stacking_h` VALUES ('339', '2', 'TestCode2', '18', '001CEYF0000008F430500060', '1', '2025-04-04 17:54:10');
INSERT INTO `wcs_stacking_h` VALUES ('340', '2', 'TestCode2', '19', '001CEYF0000008F430500048', '1', '2025-04-04 17:52:53');
INSERT INTO `wcs_stacking_h` VALUES ('341', '2', 'TestCode2', '20', '001CEYF0000008F430500083', '1', '2025-04-04 17:52:53');
INSERT INTO `wcs_stacking_h` VALUES ('342', '2', 'TestCode2', '21', '001CEYF0000008F430500080', '1', '2025-04-04 17:51:35');
INSERT INTO `wcs_stacking_h` VALUES ('343', '2', 'TestCode2', '22', '001CEYF0000008F430500072', '1', '2025-04-04 17:51:35');
INSERT INTO `wcs_stacking_h` VALUES ('344', '2', 'TestCode2', '23', '001CEYF0000008F430500070', '1', '2025-04-04 17:50:16');
INSERT INTO `wcs_stacking_h` VALUES ('345', '2', 'TestCode2', '24', '001CEYF0000008F430500073', '1', '2025-04-04 17:50:16');
INSERT INTO `wcs_stacking_h` VALUES ('346', '2', 'TestCode2', '25', '001CEYF0000008F430500010', '1', '2025-04-04 19:06:57');
INSERT INTO `wcs_stacking_h` VALUES ('347', '2', 'TestCode2', '26', '001CEYF0000008F420500024', '1', '2025-04-04 19:06:57');
INSERT INTO `wcs_stacking_h` VALUES ('348', '2', 'TestCode2', '27', '001CEYF0000008F430500007', '1', '2025-04-04 19:04:18');
INSERT INTO `wcs_stacking_h` VALUES ('349', '2', 'TestCode2', '28', '001CEYF0000008F430500031', '1', '2025-04-04 19:04:19');
INSERT INTO `wcs_stacking_h` VALUES ('350', '2', 'TestCode2', '29', '001CEYF0000008F430500012', '1', '2025-04-04 18:01:54');
INSERT INTO `wcs_stacking_h` VALUES ('351', '2', 'TestCode2', '30', '001CEYF0000008F430500046', '1', '2025-04-04 18:01:54');
INSERT INTO `wcs_stacking_h` VALUES ('352', '2', 'TestCode2', '31', '001CEYF0000008F430500021', '1', '2025-04-04 18:00:37');
INSERT INTO `wcs_stacking_h` VALUES ('353', '2', 'TestCode2', '32', '001CEYF0000008F430500006', '1', '2025-04-04 18:00:37');
INSERT INTO `wcs_stacking_h` VALUES ('354', '2', 'TestCode2', '33', '001CEYF0000008F430500054', '1', '2025-04-04 17:59:20');
INSERT INTO `wcs_stacking_h` VALUES ('355', '2', 'TestCode2', '34', '001CEYF0000008F430500050', '1', '2025-04-04 17:59:20');
INSERT INTO `wcs_stacking_h` VALUES ('356', '2', 'TestCode2', '35', '001CEYF0000008F430500036', '1', '2025-04-04 17:58:01');
INSERT INTO `wcs_stacking_h` VALUES ('357', '2', 'TestCode2', '36', '001CEYF0000008F430500084', '1', '2025-04-04 17:58:01');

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
INSERT INTO `wcs_stacking_test` VALUES ('1', '1', 'TestCode1', '1', '001CEYF0000008F430500039', '1', '2025-04-04 19:29:57');
INSERT INTO `wcs_stacking_test` VALUES ('2', '1', 'TestCode1', '2', '001CEYF0000008F430500030', '1', '2025-04-04 19:29:57');
INSERT INTO `wcs_stacking_test` VALUES ('3', '1', 'TestCode1', '3', '001CEYF0000008F430500033', '1', '2025-04-04 19:27:44');
INSERT INTO `wcs_stacking_test` VALUES ('4', '1', 'TestCode1', '4', '001CEYF0000008F430500034', '1', '2025-04-04 19:27:44');
INSERT INTO `wcs_stacking_test` VALUES ('5', '1', 'TestCode1', '5', '001CEYF0000008F430500051', '1', '2025-04-04 19:26:14');
INSERT INTO `wcs_stacking_test` VALUES ('6', '1', 'TestCode1', '6', '001CEYF0000008F430500013', '1', '2025-04-04 19:26:14');
INSERT INTO `wcs_stacking_test` VALUES ('7', '1', 'TestCode1', '7', '001CEYF0000008F420500008', '1', '2025-04-04 19:24:43');
INSERT INTO `wcs_stacking_test` VALUES ('8', '1', 'TestCode1', '8', '001CEYF0000008F430500022', '1', '2025-04-04 19:24:43');
INSERT INTO `wcs_stacking_test` VALUES ('9', '1', 'TestCode1', '9', '001CEYF0000008F430500042', '1', '2025-04-04 19:23:10');
INSERT INTO `wcs_stacking_test` VALUES ('10', '1', 'TestCode1', '10', '001CEYF0000008F430500009', '1', '2025-04-04 19:23:11');
INSERT INTO `wcs_stacking_test` VALUES ('11', '1', 'TestCode1', '11', '001CEYF0000008F430500055', '1', '2025-04-04 19:14:34');
INSERT INTO `wcs_stacking_test` VALUES ('12', '1', 'TestCode1', '12', '001CEYF0000008F430500035', '1', '2025-04-04 19:14:34');
INSERT INTO `wcs_stacking_test` VALUES ('13', '1', 'TestCode1', '13', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('14', '1', 'TestCode1', '14', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('15', '1', 'TestCode1', '15', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('16', '1', 'TestCode1', '16', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('17', '1', 'TestCode1', '17', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('18', '1', 'TestCode1', '18', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('19', '1', 'TestCode1', '19', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('20', '1', 'TestCode1', '20', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('21', '1', 'TestCode1', '21', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('22', '1', 'TestCode1', '22', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('23', '1', 'TestCode1', '23', '001CEYF0000008F420500020', '1', '2025-04-04 19:31:27');
INSERT INTO `wcs_stacking_test` VALUES ('24', '1', 'TestCode1', '24', '001CEYF0000008F430500045', '1', '2025-04-04 19:31:27');
INSERT INTO `wcs_stacking_test` VALUES ('25', '1', 'TestCode1', '25', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('26', '1', 'TestCode1', '26', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('27', '1', 'TestCode1', '27', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('28', '1', 'TestCode1', '28', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('29', '1', 'TestCode1', '29', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('30', '1', 'TestCode1', '30', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('31', '1', 'TestCode1', '31', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('32', '1', 'TestCode1', '32', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('33', '1', 'TestCode1', '33', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('34', '1', 'TestCode1', '34', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('35', '1', 'TestCode1', '35', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('36', '1', 'TestCode1', '36', '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES ('37', '2', 'GQ01L006AB31110', '1', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('38', '2', 'GQ01L006AB31110', '2', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('39', '2', 'GQ01L006AB31110', '3', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('40', '2', 'GQ01L006AB31110', '4', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('41', '2', 'GQ01L006AB31110', '5', '001CEYF0000008F420500034', '1', '2025-04-07 21:11:47');
INSERT INTO `wcs_stacking_test` VALUES ('42', '2', 'GQ01L006AB31110', '6', '001CEYF0000008F420500038', '1', '2025-04-07 21:11:47');
INSERT INTO `wcs_stacking_test` VALUES ('43', '2', 'GQ01L006AB31110', '7', '001CEYF0000008F420500025', '1', '2025-04-07 21:10:30');
INSERT INTO `wcs_stacking_test` VALUES ('44', '2', 'GQ01L006AB31110', '8', '001CEYF0000008F420500018', '1', '2025-04-07 21:10:30');
INSERT INTO `wcs_stacking_test` VALUES ('45', '2', 'GQ01L006AB31110', '9', '001CEYF0000008F420500013', '1', '2025-04-07 21:09:12');
INSERT INTO `wcs_stacking_test` VALUES ('46', '2', 'GQ01L006AB31110', '10', '001CEYF0000008F420500037', '1', '2025-04-07 21:09:12');
INSERT INTO `wcs_stacking_test` VALUES ('47', '2', 'GQ01L006AB31110', '11', '001CEYF0000008F420500021', '1', '2025-04-07 21:07:51');
INSERT INTO `wcs_stacking_test` VALUES ('48', '2', 'GQ01L006AB31110', '12', '001CEYF0000008F420500036', '1', '2025-04-07 21:07:53');
INSERT INTO `wcs_stacking_test` VALUES ('49', '2', 'GQ01L006AB31110', '13', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('50', '2', 'GQ01L006AB31110', '14', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('51', '2', 'GQ01L006AB31110', '15', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('52', '2', 'GQ01L006AB31110', '16', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('53', '2', 'GQ01L006AB31110', '17', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('54', '2', 'GQ01L006AB31110', '18', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('55', '2', 'GQ01L006AB31110', '19', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('56', '2', 'GQ01L006AB31110', '20', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('57', '2', 'GQ01L006AB31110', '21', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('58', '2', 'GQ01L006AB31110', '22', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('59', '2', 'GQ01L006AB31110', '23', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('60', '2', 'GQ01L006AB31110', '24', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('61', '2', 'GQ01L006AB31110', '25', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('62', '2', 'GQ01L006AB31110', '26', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('63', '2', 'GQ01L006AB31110', '27', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('64', '2', 'GQ01L006AB31110', '28', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('65', '2', 'GQ01L006AB31110', '29', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('66', '2', 'GQ01L006AB31110', '30', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('67', '2', 'GQ01L006AB31110', '31', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('68', '2', 'GQ01L006AB31110', '32', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('69', '2', 'GQ01L006AB31110', '33', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('70', '2', 'GQ01L006AB31110', '34', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('71', '2', 'GQ01L006AB31110', '35', '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES ('72', '2', 'GQ01L006AB31110', '36', '', '0', '2025-04-07 20:05:26');
