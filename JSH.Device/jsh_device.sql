/*
 Navicat Premium Dump SQL

 Source Server         : 127.0.0.1
 Source Server Type    : MySQL
 Source Server Version : 80036 (8.0.36)
 Source Host           : 127.0.0.1:3306
 Source Schema         : jsh_device

 Target Server Type    : MySQL
 Target Server Version : 80036 (8.0.36)
 File Encoding         : 65001

 Date: 01/09/2026 10:09:10
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for avic_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `avic_ocv_test`;
CREATE TABLE `avic_ocv_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳电压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳电压',
  `ShellVoltage` float NULL DEFAULT NULL COMMENT '壳电压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果 0：未测试、1：测试ok、2：测试ng、3：已分选',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of avic_ocv_test
-- ----------------------------
INSERT INTO `avic_ocv_test` VALUES (1, 'AC010001000124271', '0ALCESJ23KD00DCBPM000131', 1, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (2, 'AC010001000124271', '0ALCESJ23KD00DCBPM000132', 2, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (3, 'AC010001000124271', '0ALCESJ23KD00DC9Y0040235', 3, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (4, 'AC010001000124271', '0ALCESJ23KD00DCBPM000155', 4, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (5, 'AC010001000124271', '0ALCESJ23KD00DCBPM000161', 5, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (6, 'AC010001000124271', '0ALCESJ23KD00DCBPM000015', 6, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (7, 'AC010001000124271', '0ALCESJ23KD00DCBPM000164', 7, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (8, 'AC010001000124271', '0ALCESJ23KD00DCBNM040166', 8, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (9, 'AC010001000124271', '0ALCESJ23KD00DCBPM000152', 9, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '0');
INSERT INTO `avic_ocv_test` VALUES (10, 'AC010001000124271', '0ALCESJ23KD00DCBNM040093', 10, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (11, 'AC010001000124271', '0ALCESJ23KD00DCBNM040076', 11, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (12, 'AC010001000124271', '0ALCESJ23KD00DCB1M040232', 12, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (13, 'AC010001000124271', '0ALCESJ23KD00DD1C0040215', 13, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (14, 'AC010001000124271', '0ALCESJ23KD00DCBPM000158', 14, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (15, 'AC010001000124271', '0ALCESJ23KD00DCBPM000061', 15, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (16, 'AC010001000124271', '0ALCESJ23KD00DCCBL040207', 16, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (17, 'AC010001000124271', '0ALCESJ23KD00DCBPM000163', 17, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (18, 'AC010001000124271', '0ALCESJ23KD00DCBPM000141', 18, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '1');
INSERT INTO `avic_ocv_test` VALUES (19, 'AC010001000124271', '0ALCESJ23KD00DCAEM040187', 19, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (20, 'AC010001000124271', '0ALCESJ23KD00DCBPM000056', 20, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (21, 'AC010001000124271', '0ALCESJ23KD00DCBPM000148', 21, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (22, 'AC010001000124271', '0ALCESJ23KD00DCBPM000162', 22, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (23, 'AC010001000124271', '0ALCESJ23KD00DCBNM040204', 23, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (24, 'AC010001000124271', '0ALCESJ23KD00DCC3ML40476', 24, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (25, 'AC010001000124271', '0ALCESJ23KD00DCBPM000062', 25, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (26, 'AC010001000124271', '0ALCESJ23KD00DCCBL040208', 26, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (27, 'AC010001000124271', '0ALCESJ23KD00DCBPM000193', 27, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '2');
INSERT INTO `avic_ocv_test` VALUES (28, 'AC010001000124271', '0ALCESJ23KD00DCBPM000142', 28, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (29, 'AC010001000124271', '0ALCESJ23KD00DCAEM040188', 29, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (30, 'AC010001000124271', '0ALCESJ23KD00DCBPM000057', 30, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (31, 'AC010001000124271', '0ALCESJ23KD00DCBPM000149', 31, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (32, 'AC010001000124271', '0ALCESJ23KD00DCBPM000165', 32, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (33, 'AC010001000124271', '0ALCESJ23KD00DCBNM040205', 33, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (34, 'AC010001000124271', '0ALCESJ23KD00DCC3ML40477', 34, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (35, 'AC010001000124271', '0ALCESJ23KD00DCBPM000063', 35, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (36, 'AC010001000124271', '0ALCESJ23KD00DCCBL040209', 36, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:00', '3');
INSERT INTO `avic_ocv_test` VALUES (37, ' ', ' ', 37, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (38, ' ', ' ', 38, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (39, ' ', ' ', 39, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (40, ' ', ' ', 40, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (41, ' ', ' ', 41, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (42, ' ', ' ', 42, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (43, ' ', ' ', 43, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (44, ' ', ' ', 44, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (45, ' ', ' ', 45, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (46, ' ', ' ', 46, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (47, ' ', ' ', 47, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `avic_ocv_test` VALUES (48, ' ', ' ', 48, 0, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');

-- ----------------------------
-- Table structure for avic_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `avic_ocv_test_h`;
CREATE TABLE `avic_ocv_test_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳电压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳电压',
  `ShellVoltage` float NULL DEFAULT NULL COMMENT '壳电压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果 0：未测试、1：测试ok、2：测试ng、3：已分选',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of avic_ocv_test_h
-- ----------------------------

-- ----------------------------
-- Table structure for fast_ocv_clear
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_clear`;
CREATE TABLE `fast_ocv_clear`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `MeanValue` float NULL DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fast_ocv_clear
-- ----------------------------
INSERT INTO `fast_ocv_clear` VALUES (1, 1, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (2, 2, 0, 0.05, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (3, 3, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (4, 4, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (5, 5, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (6, 6, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (7, 7, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (8, 8, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (9, 9, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (10, 10, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (11, 11, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (12, 12, 0, 0.08, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (13, 13, 0, 0.08, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear` VALUES (14, 14, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (15, 15, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (16, 16, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (17, 17, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (18, 18, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (19, 19, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (20, 20, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (21, 21, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (22, 22, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (23, 23, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (24, 24, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (25, 25, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (26, 26, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (27, 27, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (28, 28, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (29, 29, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (30, 30, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (31, 31, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (32, 32, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (33, 33, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (34, 34, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (35, 35, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear` VALUES (36, 36, 0, 0.03, 0, '', '2021-10-09 14:20:00');

-- ----------------------------
-- Table structure for fast_ocv_clear_h
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_clear_h`;
CREATE TABLE `fast_ocv_clear_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `MeanValue` float NULL DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fast_ocv_clear_h
-- ----------------------------
INSERT INTO `fast_ocv_clear_h` VALUES (1, 1, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (2, 1, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (3, 2, 0, 0.05, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (4, 3, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (5, 4, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (6, 5, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (7, 6, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (8, 7, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (9, 8, 0, 0.07, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (10, 9, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (11, 10, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (12, 11, 0, 0.06, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (13, 12, 0, 0.08, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (14, 13, 0, 0.08, 0, '', '2021-10-09 14:19:00');
INSERT INTO `fast_ocv_clear_h` VALUES (15, 14, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (16, 15, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (17, 16, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (18, 17, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (19, 18, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (20, 19, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (21, 20, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (22, 21, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (23, 22, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (24, 23, 0, 0.08, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (25, 24, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (26, 25, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (27, 26, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (28, 27, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (29, 28, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (30, 29, 0, 0.06, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (31, 30, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (32, 31, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (33, 32, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (34, 33, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (35, 34, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (36, 35, 0, 0.03, 0, '', '2021-10-09 14:20:00');
INSERT INTO `fast_ocv_clear_h` VALUES (37, 36, 0, 0.03, 0, '', '2021-10-09 14:20:00');

-- ----------------------------
-- Table structure for fast_ocv_master
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_master`;
CREATE TABLE `fast_ocv_master`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `ErrorSet` float NULL DEFAULT NULL COMMENT '误差',
  `AllowErrorSet` float NULL DEFAULT NULL COMMENT '允许差值',
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `OffSet` float NULL DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fast_ocv_master
-- ----------------------------
INSERT INTO `fast_ocv_master` VALUES (1, 1, 0.499, 0.4982, -0.001, 0, 'OK', '2021-10-09 14:19:00', -0.0002);
INSERT INTO `fast_ocv_master` VALUES (2, 2, 0.5, 0.5164, -0.0001, 0, 'OK', '2021-10-09 14:19:00', -0.0183);
INSERT INTO `fast_ocv_master` VALUES (3, 3, 0.504, 0.5097, -0.0001, 0, 'OK', '2021-10-09 14:19:00', -0.0116);
INSERT INTO `fast_ocv_master` VALUES (4, 4, 0.501, 0.5025, -0.0001, 0, 'OK', '2021-10-09 14:19:00', -0.0034);
INSERT INTO `fast_ocv_master` VALUES (5, 5, 0.501, 0.504, -0.0003, 0, 'OK', '2021-10-09 14:19:00', -0.0067);
INSERT INTO `fast_ocv_master` VALUES (6, 6, 0.503, 0.5147, -0.0003, 0, 'OK', '2021-10-09 14:19:00', -0.0134);
INSERT INTO `fast_ocv_master` VALUES (7, 7, 0.502, 0.5166, -0.0007, 0, 'OK', '2021-10-09 14:19:00', -0.0189);
INSERT INTO `fast_ocv_master` VALUES (8, 8, 0.498, 0.5269, 0.0001, 0, 'OK', '2021-10-09 14:19:00', -0.03);
INSERT INTO `fast_ocv_master` VALUES (9, 9, 0.499, 0.5022, -0.0002, 0, 'OK', '2021-10-09 14:19:00', -0.004);
INSERT INTO `fast_ocv_master` VALUES (10, 10, 0.501, 0.5019, -0.0002, 0, 'OK', '2021-10-09 14:19:00', 0.0043);
INSERT INTO `fast_ocv_master` VALUES (11, 11, 0.499, 0.5076, 0.0002, 0, 'OK', '2021-10-09 14:19:00', -0.0108);
INSERT INTO `fast_ocv_master` VALUES (12, 12, 0.501, 0.4971, -0.0001, 0, 'OK', '2021-10-09 14:19:00', 0.001);
INSERT INTO `fast_ocv_master` VALUES (13, 13, 0.5, 0.5115, -0.0003, 0, 'OK', '2021-10-09 14:19:00', -0.0132);
INSERT INTO `fast_ocv_master` VALUES (14, 14, 0.501, 0.4975, 0, 0, 'OK', '2021-10-09 14:20:00', 0.0005);
INSERT INTO `fast_ocv_master` VALUES (15, 15, 0.501, 0.5027, 0, 0, 'OK', '2021-10-09 14:20:00', -0.0027);
INSERT INTO `fast_ocv_master` VALUES (16, 16, 0.498, 0.5001, 0.0002, 0, 'OK', '2021-10-09 14:20:00', 0.0027);
INSERT INTO `fast_ocv_master` VALUES (17, 17, 0.5, 0.5115, -0.0002, 0, 'OK', '2021-10-09 14:20:00', -0.0133);
INSERT INTO `fast_ocv_master` VALUES (18, 18, 0.498, 0.5002, -0.0002, 0, 'OK', '2021-10-09 14:20:00', -0.004);
INSERT INTO `fast_ocv_master` VALUES (19, 19, 0.499, 0.5076, 0, 0, 'OK', '2021-10-09 14:20:00', -0.0096);
INSERT INTO `fast_ocv_master` VALUES (20, 20, 0.5, 0.5038, 0.0002, 0, 'OK', '2021-10-09 14:20:00', -0.004);
INSERT INTO `fast_ocv_master` VALUES (21, 21, 0.501, 0.5289, -0.0004, 0, 'OK', '2021-10-09 14:20:00', -0.0325);
INSERT INTO `fast_ocv_master` VALUES (22, 22, 0.498, 0.5193, -0.0004, 0, 'OK', '2021-10-09 14:20:00', -0.0189);
INSERT INTO `fast_ocv_master` VALUES (23, 23, 0.5, 0.5109, 0, 0, 'OK', '2021-10-09 14:20:00', -0.0109);
INSERT INTO `fast_ocv_master` VALUES (24, 24, 0.5, 0.537, -0.0002, 0, 'OK', '2021-10-09 14:20:00', -0.0388);
INSERT INTO `fast_ocv_master` VALUES (25, 25, 0.498, 0.4975, 0.0003, 0, 'OK', '2021-10-09 14:20:00', -0.0008);
INSERT INTO `fast_ocv_master` VALUES (26, 26, 0.498, 0.5044, -0.0001, 0, 'OK', '2021-10-09 14:20:00', -0.0073);
INSERT INTO `fast_ocv_master` VALUES (27, 27, 0.499, 0.4873, 0.0006, 0, 'OK', '2021-10-09 14:20:00', 0.0121);
INSERT INTO `fast_ocv_master` VALUES (28, 28, 0.501, 0.5172, -0.0006, 0, 'OK', '2021-10-09 14:20:00', -0.0176);
INSERT INTO `fast_ocv_master` VALUES (29, 29, 0.5, 0.5003, 0.0004, 0, 'OK', '2021-10-09 14:20:00', -0.0027);
INSERT INTO `fast_ocv_master` VALUES (30, 30, 0.502, 0.4982, 0, 0, 'OK', '2021-10-09 14:20:00', 0.0018);
INSERT INTO `fast_ocv_master` VALUES (31, 31, 0.501, 0.5008, -0.0001, 0, 'OK', '2021-10-09 14:20:00', 0.0003);
INSERT INTO `fast_ocv_master` VALUES (32, 32, 0.501, 0.5013, 0, 0, 'OK', '2021-10-09 14:20:00', -0.0003);
INSERT INTO `fast_ocv_master` VALUES (33, 33, 0.502, 0.4988, 0.0003, 0, 'OK', '2021-10-09 14:20:00', 0.0019);
INSERT INTO `fast_ocv_master` VALUES (34, 34, 0.503, 0.5117, 0, 0, 'OK', '2021-10-09 14:20:00', -0.0147);
INSERT INTO `fast_ocv_master` VALUES (35, 35, 0.502, 0.5118, 0, 0, 'OK', '2021-10-09 14:20:00', -0.0148);
INSERT INTO `fast_ocv_master` VALUES (36, 36, 0.5, 0.4886, -0.0001, 0, 'OK', '2021-10-09 14:20:00', 0.0095);

-- ----------------------------
-- Table structure for fast_ocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_master_h`;
CREATE TABLE `fast_ocv_master_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `ErrorSet` float NULL DEFAULT NULL COMMENT '误差',
  `AllowErrorSet` float NULL DEFAULT NULL COMMENT '允许差值',
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `OffSet` float NULL DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fast_ocv_master_h
-- ----------------------------

-- ----------------------------
-- Table structure for fast_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_test`;
CREATE TABLE `fast_ocv_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试结果',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fast_ocv_test
-- ----------------------------
INSERT INTO `fast_ocv_test` VALUES (1, '', '', 1, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (2, '', '', 2, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (3, '', '', 3, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (4, '', '', 4, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (5, '', '', 5, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (6, '', '', 6, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (7, '', '', 7, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (8, '', '', 8, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (9, '', '', 9, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (10, '', '', 10, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (11, '', '', 11, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (12, '', '', 12, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');
INSERT INTO `fast_ocv_test` VALUES (13, '', '', 13, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (14, '', '', 14, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (15, '', '', 15, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (16, '', '', 16, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (17, '', '', 17, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (18, '', '', 18, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (19, '', '', 19, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (20, '', '', 20, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (21, '', '', 21, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (22, '', '', 22, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (23, '', '', 23, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (24, '', '', 24, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (25, '', '', 25, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '电压NG，内阻NG');
INSERT INTO `fast_ocv_test` VALUES (26, '', '', 26, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (27, '', '', 27, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (28, '', '', 28, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (29, '', '', 29, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (30, '', '', 30, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (31, '', '', 31, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (32, '', '', 32, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (33, '', '', 33, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (34, '', '', 34, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (35, '', '', 35, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (36, '', '', 36, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', 'OK');
INSERT INTO `fast_ocv_test` VALUES (37, ' ', ' ', 37, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (38, ' ', ' ', 38, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (39, ' ', ' ', 39, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (40, ' ', ' ', 40, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (41, ' ', ' ', 41, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (42, ' ', ' ', 42, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (43, ' ', ' ', 43, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (44, ' ', ' ', 44, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (45, ' ', ' ', 45, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (46, ' ', ' ', 46, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (47, ' ', ' ', 47, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');
INSERT INTO `fast_ocv_test` VALUES (48, ' ', ' ', 48, 0, 0, 0, 0, 0, 0, '2025-01-07 08:54:21', '0');

-- ----------------------------
-- Table structure for fast_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `fast_ocv_test_h`;
CREATE TABLE `fast_ocv_test_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试结果',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fast_ocv_test_h
-- ----------------------------
INSERT INTO `fast_ocv_test_h` VALUES (1, '', '', 1, 0, 0, 0, 0, 0, 0, '2025-03-04 11:15:39', '');

-- ----------------------------
-- Table structure for sys_mes_config_table
-- ----------------------------
DROP TABLE IF EXISTS `sys_mes_config_table`;
CREATE TABLE `sys_mes_config_table`  (
  `CellFlag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `mes_interfacename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `mes_ParamName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `mes_ParamValue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `mes_ParamEnable` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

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
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'Material', NULL, '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'MaterialRevision', NULL, '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'operation', 'TSOCV1', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'operationRevision', '#', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'psw', 'XJsd2021L*3', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'resource', 'OCVTS00A', '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'MasterTest_TSOCV1', 'Sfc', NULL, '0', 'OCV测试Master上传(dataCollectForResourceFAI)');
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
INSERT INTO `sys_mes_config_table` VALUES ('001CB6H000000', 'TestCollect_TSOCV1', 'activityID', 'EAP_WS1111', '0', 'OCV测试收数加过站(miDataCollectForProcessLotForEach)');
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
CREATE TABLE `sys_role`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `srName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色名称',
  `srJurisdiction` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT '' COMMENT '权限',
  `srBriefIntroduction` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色简介',
  `srRoleDetail` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '角色细分权限',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, 'ME管理员', '1', 'ME管理员', NULL);
INSERT INTO `sys_role` VALUES (2, 'ME工程师', '2', 'ME工程师', NULL);
INSERT INTO `sys_role` VALUES (3, 'PE工程师', '3', 'PE工程师', NULL);
INSERT INTO `sys_role` VALUES (4, '技师', '1', '技师', '[{\"RoleCode\":\"重扫\",\"IsRole\":true},{\"RoleCode\":\"配置\",\"IsRole\":false},{\"RoleCode\":\"停机\",\"IsRole\":false},{\"RoleCode\":\"运行\",\"IsRole\":false},{\"RoleCode\":\"数据\",\"IsRole\":false},{\"RoleCode\":\"系统设置\",\"IsRole\":false},{\"RoleCode\":\"用户管理\",\"IsRole\":false},{\"RoleCode\":\"角色管理\",\"IsRole\":false},{\"RoleCode\":\"规格设置\",\"IsRole\":false},{\"RoleCode\":\"接口参数配置\",\"IsRole\":false},{\"RoleCode\":\"校准工装参数配置\",\"IsRole\":false},{\"RoleCode\":\"通讯IP配置\",\"IsRole\":false},{\"RoleCode\":\"开班自检极差设置\",\"IsRole\":false},{\"RoleCode\":\"内阻补偿\",\"IsRole\":false},{\"RoleCode\":\"校准盘条码\",\"IsRole\":false},{\"RoleCode\":\"清零盘条码\",\"IsRole\":true},{\"RoleCode\":\"工艺配置\",\"IsRole\":false},{\"RoleCode\":\"监控上传设置\",\"IsRole\":false}]');
INSERT INTO `sys_role` VALUES (5, '操作员', '5', '操作员', NULL);
INSERT INTO `sys_role` VALUES (6, '11', '2', '11', '[{\"RoleCode\":\"重扫\",\"IsRole\":false},{\"RoleCode\":\"配置\",\"IsRole\":true},{\"RoleCode\":\"停机\",\"IsRole\":true},{\"RoleCode\":\"运行\",\"IsRole\":true},{\"RoleCode\":\"数据\",\"IsRole\":true},{\"RoleCode\":\"系统设置\",\"IsRole\":false},{\"RoleCode\":\"用户管理\",\"IsRole\":true},{\"RoleCode\":\"角色管理\",\"IsRole\":false},{\"RoleCode\":\"规格设置\",\"IsRole\":false},{\"RoleCode\":\"接口参数配置\",\"IsRole\":false},{\"RoleCode\":\"校准工装参数配置\",\"IsRole\":false},{\"RoleCode\":\"通讯IP配置\",\"IsRole\":false},{\"RoleCode\":\"开班自检极差设置\",\"IsRole\":false},{\"RoleCode\":\"内阻补偿\",\"IsRole\":false},{\"RoleCode\":\"校准盘条码\",\"IsRole\":false},{\"RoleCode\":\"清零盘条码\",\"IsRole\":false},{\"RoleCode\":\"工艺配置\",\"IsRole\":false},{\"RoleCode\":\"监控上传设置\",\"IsRole\":false}]');

-- ----------------------------
-- Table structure for sys_uploadoutput_status
-- ----------------------------
DROP TABLE IF EXISTS `sys_uploadoutput_status`;
CREATE TABLE `sys_uploadoutput_status`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `StartTime` datetime NULL DEFAULT NULL,
  `EndTime` datetime NULL DEFAULT NULL,
  `UploadTime` datetime NULL DEFAULT NULL,
  `UploadStatus` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 522 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_uploadoutput_status
-- ----------------------------
INSERT INTO `sys_uploadoutput_status` VALUES (1, '2024-12-02 20:00:00', '2024-12-03 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (2, '2024-12-02 20:00:00', '2024-12-03 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (3, '2024-12-03 08:00:00', '2024-12-03 20:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (4, '2024-12-03 20:00:00', '2024-12-04 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (5, '2024-12-04 20:00:00', '2024-12-05 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (6, '2024-12-04 20:00:00', '2024-12-05 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (7, '2024-12-05 20:00:00', '2024-12-06 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (8, '2024-12-08 20:00:00', '2024-12-09 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (9, '2024-12-09 20:00:00', '2024-12-10 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (10, '2024-12-11 20:00:00', '2024-12-12 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (11, '2024-12-12 20:00:00', '2024-12-13 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (12, '2024-12-15 20:00:00', '2024-12-16 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (13, '2024-12-16 20:00:00', '2024-12-17 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (14, '2024-12-17 20:00:00', '2024-12-18 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (15, '2024-12-18 08:00:00', '2024-12-18 20:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (16, '2024-12-18 20:00:00', '2024-12-19 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (17, '2024-12-19 08:00:00', '2024-12-19 20:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (18, '2024-12-19 20:00:00', '2024-12-20 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (19, '2024-12-22 20:00:00', '2024-12-23 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (20, '2024-12-23 08:00:00', '2024-12-23 20:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (21, '2024-12-23 20:00:00', '2024-12-24 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (22, '2024-12-24 20:00:00', '2024-12-25 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (23, '2024-12-25 20:00:00', '2024-12-26 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (24, '2024-12-26 20:00:00', '2024-12-27 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (25, '2024-12-29 20:00:00', '2024-12-30 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (26, '2024-12-30 20:00:00', '2024-12-31 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (27, '2025-01-02 20:00:00', '2025-01-03 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (28, '2025-01-05 20:00:00', '2025-01-06 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (29, '2025-01-06 20:00:00', '2025-01-07 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (30, '2025-01-07 20:00:00', '2025-01-08 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (31, '2025-01-08 20:00:00', '2025-01-09 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (32, '2025-01-08 20:00:00', '2025-01-09 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (33, '2025-01-09 20:00:00', '2025-01-10 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (34, '2025-01-09 20:00:00', '2025-01-10 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (35, '2025-01-09 20:00:00', '2025-01-10 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (36, '2025-01-09 20:00:00', '2025-01-10 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (37, '2025-01-13 20:00:00', '2025-01-14 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (38, '2025-01-13 20:00:00', '2025-01-14 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (39, '2025-01-13 20:00:00', '2025-01-14 08:00:00', NULL, 1);
INSERT INTO `sys_uploadoutput_status` VALUES (40, '2025-01-15 20:00:00', '2025-01-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (41, '2025-01-17 20:00:00', '2025-01-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (42, '2025-01-20 20:00:00', '2025-01-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (43, '2025-01-21 20:00:00', '2025-01-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (44, '2025-03-03 20:00:00', '2025-03-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (45, '2025-03-03 20:00:00', '2025-03-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (46, '2025-03-04 20:00:00', '2025-03-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (47, '2025-03-04 20:00:00', '2025-03-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (48, '2025-03-06 20:00:00', '2025-03-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (49, '2025-03-06 20:00:00', '2025-03-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (50, '2025-03-09 20:00:00', '2025-03-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (51, '2025-03-09 20:00:00', '2025-03-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (52, '2025-03-10 20:00:00', '2025-03-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (53, '2025-03-10 20:00:00', '2025-03-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (54, '2025-03-11 20:00:00', '2025-03-12 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (55, '2025-03-11 20:00:00', '2025-03-12 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (56, '2025-03-12 20:00:00', '2025-03-13 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (57, '2025-03-12 20:00:00', '2025-03-13 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (58, '2025-03-18 08:00:00', '2025-03-18 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (59, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (60, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (61, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (62, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (63, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (64, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (65, '2025-03-18 20:00:00', '2025-03-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (66, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (67, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (68, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (69, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (70, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (71, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (72, '2025-03-19 08:00:00', '2025-03-19 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (73, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (74, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (75, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (76, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (77, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (78, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (79, '2025-03-19 20:00:00', '2025-03-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (80, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (81, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (82, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (83, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (84, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (85, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (86, '2025-03-20 08:00:00', '2025-03-20 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (87, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (88, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (89, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (90, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (91, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (92, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (93, '2025-03-20 20:00:00', '2025-03-21 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (94, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (95, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (96, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (97, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (98, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (99, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (100, '2025-03-21 20:00:00', '2025-03-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (101, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (102, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (103, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (104, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (105, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (106, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (107, '2025-03-22 20:00:00', '2025-03-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (108, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (109, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (110, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (111, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (112, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (113, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (114, '2025-03-23 08:00:00', '2025-03-23 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (115, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (116, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (117, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (118, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (119, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (120, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (121, '2025-03-23 20:00:00', '2025-03-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (122, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (123, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (124, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (125, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (126, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (127, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (128, '2025-03-24 08:00:00', '2025-03-24 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (129, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (130, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (131, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (132, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (133, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (134, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (135, '2025-03-24 20:00:00', '2025-03-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (136, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (137, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (138, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (139, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (140, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (141, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (142, '2025-03-25 08:00:00', '2025-03-25 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (143, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (144, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (145, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (146, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (147, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (148, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (149, '2025-03-25 20:00:00', '2025-03-26 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (150, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (151, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (152, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (153, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (154, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (155, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (156, '2025-03-26 08:00:00', '2025-03-26 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (157, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (158, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (159, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (160, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (161, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (162, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (163, '2025-03-26 20:00:00', '2025-03-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (164, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (165, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (166, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (167, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (168, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (169, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (170, '2025-03-27 08:00:00', '2025-03-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (171, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (172, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (173, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (174, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (175, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (176, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (177, '2025-03-27 20:00:00', '2025-03-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (178, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (179, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (180, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (181, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (182, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (183, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (184, '2025-03-28 20:00:00', '2025-03-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (185, '2025-04-03 20:00:00', '2025-04-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (186, '2025-04-03 20:00:00', '2025-04-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (187, '2025-04-03 20:00:00', '2025-04-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (188, '2025-04-03 20:00:00', '2025-04-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (189, '2025-04-03 20:00:00', '2025-04-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (190, '2025-04-03 20:00:00', '2025-04-04 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (191, '2025-04-04 08:00:00', '2025-04-04 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (192, '2025-04-04 08:00:00', '2025-04-04 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (193, '2025-04-04 08:00:00', '2025-04-04 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (194, '2025-04-04 08:00:00', '2025-04-04 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (195, '2025-04-04 08:00:00', '2025-04-04 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (196, '2025-04-04 08:00:00', '2025-04-04 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (197, '2025-04-04 20:00:00', '2025-04-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (198, '2025-04-04 20:00:00', '2025-04-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (199, '2025-04-04 20:00:00', '2025-04-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (200, '2025-04-04 20:00:00', '2025-04-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (201, '2025-04-04 20:00:00', '2025-04-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (202, '2025-04-04 20:00:00', '2025-04-05 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (203, '2025-04-05 08:00:00', '2025-04-05 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (204, '2025-04-05 08:00:00', '2025-04-05 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (205, '2025-04-05 08:00:00', '2025-04-05 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (206, '2025-04-05 08:00:00', '2025-04-05 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (207, '2025-04-05 08:00:00', '2025-04-05 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (208, '2025-04-05 08:00:00', '2025-04-05 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (209, '2025-04-05 20:00:00', '2025-04-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (210, '2025-04-05 20:00:00', '2025-04-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (211, '2025-04-05 20:00:00', '2025-04-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (212, '2025-04-05 20:00:00', '2025-04-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (213, '2025-04-05 20:00:00', '2025-04-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (214, '2025-04-05 20:00:00', '2025-04-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (215, '2025-04-06 08:00:00', '2025-04-06 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (216, '2025-04-06 08:00:00', '2025-04-06 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (217, '2025-04-06 08:00:00', '2025-04-06 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (218, '2025-04-06 08:00:00', '2025-04-06 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (219, '2025-04-06 08:00:00', '2025-04-06 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (220, '2025-04-06 08:00:00', '2025-04-06 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (221, '2025-04-06 20:00:00', '2025-04-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (222, '2025-04-06 20:00:00', '2025-04-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (223, '2025-04-06 20:00:00', '2025-04-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (224, '2025-04-06 20:00:00', '2025-04-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (225, '2025-04-06 20:00:00', '2025-04-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (226, '2025-04-06 20:00:00', '2025-04-07 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (227, '2025-04-07 08:00:00', '2025-04-07 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (228, '2025-04-07 08:00:00', '2025-04-07 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (229, '2025-04-07 08:00:00', '2025-04-07 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (230, '2025-04-07 08:00:00', '2025-04-07 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (231, '2025-04-07 08:00:00', '2025-04-07 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (232, '2025-04-07 08:00:00', '2025-04-07 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (233, '2025-04-07 20:00:00', '2025-04-08 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (234, '2025-04-07 20:00:00', '2025-04-08 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (235, '2025-04-07 20:00:00', '2025-04-08 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (236, '2025-04-07 20:00:00', '2025-04-08 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (237, '2025-04-07 20:00:00', '2025-04-08 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (238, '2025-04-07 20:00:00', '2025-04-08 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (239, '2025-04-08 08:00:00', '2025-04-08 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (240, '2025-04-08 08:00:00', '2025-04-08 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (241, '2025-04-08 08:00:00', '2025-04-08 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (242, '2025-04-08 08:00:00', '2025-04-08 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (243, '2025-04-08 08:00:00', '2025-04-08 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (244, '2025-04-08 08:00:00', '2025-04-08 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (245, '2025-04-08 20:00:00', '2025-04-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (246, '2025-04-08 20:00:00', '2025-04-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (247, '2025-04-08 20:00:00', '2025-04-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (248, '2025-04-08 20:00:00', '2025-04-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (249, '2025-04-08 20:00:00', '2025-04-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (250, '2025-04-08 20:00:00', '2025-04-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (251, '2025-04-10 20:00:00', '2025-04-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (252, '2025-04-10 20:00:00', '2025-04-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (253, '2025-04-10 20:00:00', '2025-04-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (254, '2025-04-10 20:00:00', '2025-04-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (255, '2025-04-10 20:00:00', '2025-04-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (256, '2025-04-10 20:00:00', '2025-04-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (257, '2025-04-13 20:00:00', '2025-04-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (258, '2025-04-13 20:00:00', '2025-04-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (259, '2025-04-13 20:00:00', '2025-04-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (260, '2025-04-13 20:00:00', '2025-04-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (261, '2025-04-13 20:00:00', '2025-04-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (262, '2025-04-13 20:00:00', '2025-04-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (263, '2025-04-14 20:00:00', '2025-04-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (264, '2025-04-14 20:00:00', '2025-04-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (265, '2025-04-14 20:00:00', '2025-04-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (266, '2025-04-14 20:00:00', '2025-04-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (267, '2025-04-14 20:00:00', '2025-04-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (268, '2025-04-14 20:00:00', '2025-04-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (269, '2025-04-18 20:00:00', '2025-04-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (270, '2025-04-18 20:00:00', '2025-04-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (271, '2025-04-18 20:00:00', '2025-04-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (272, '2025-04-18 20:00:00', '2025-04-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (273, '2025-04-18 20:00:00', '2025-04-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (274, '2025-04-18 20:00:00', '2025-04-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (275, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (276, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (277, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (278, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (279, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (280, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (281, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (282, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (283, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (284, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (285, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (286, '2025-04-22 20:00:00', '2025-04-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (287, '2025-05-15 20:00:00', '2025-05-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (288, '2025-05-15 20:00:00', '2025-05-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (289, '2025-05-15 20:00:00', '2025-05-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (290, '2025-05-15 20:00:00', '2025-05-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (291, '2025-05-15 20:00:00', '2025-05-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (292, '2025-05-15 20:00:00', '2025-05-16 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (293, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (294, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (295, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (296, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (297, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (298, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (299, '2025-06-09 20:00:00', '2025-06-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (300, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (301, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (302, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (303, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (304, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (305, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (306, '2025-06-10 20:00:00', '2025-06-11 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (307, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (308, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (309, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (310, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (311, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (312, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (313, '2025-06-26 20:00:00', '2025-06-27 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (314, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (315, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (316, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (317, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (318, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (319, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (320, '2025-06-27 08:00:00', '2025-06-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (321, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (322, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (323, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (324, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (325, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (326, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (327, '2025-06-28 20:00:00', '2025-06-29 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (328, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (329, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (330, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (331, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (332, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (333, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (334, '2025-06-29 08:00:00', '2025-06-29 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (335, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (336, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (337, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (338, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (339, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (340, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (341, '2025-06-29 20:00:00', '2025-06-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (342, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (343, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (344, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (345, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (346, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (347, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (348, '2025-06-30 08:00:00', '2025-06-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (349, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (350, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (351, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (352, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (353, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (354, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (355, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (356, '2025-06-30 20:00:00', '2025-07-01 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (357, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (358, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (359, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (360, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (361, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (362, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (363, '2025-07-08 20:00:00', '2025-07-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (364, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (365, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (366, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (367, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (368, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (369, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (370, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (371, '2025-07-22 20:00:00', '2025-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (372, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (373, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (374, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (375, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (376, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (377, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (378, '2025-07-23 20:00:00', '2025-07-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (379, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (380, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (381, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (382, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (383, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (384, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (385, '2025-08-05 20:00:00', '2025-08-06 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (386, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (387, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (388, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (389, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (390, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (391, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (392, '2025-08-13 20:00:00', '2025-08-14 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (393, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (394, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (395, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (396, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (397, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (398, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (399, '2025-08-27 08:00:00', '2025-08-27 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (400, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (401, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (402, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (403, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (404, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (405, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (406, '2025-08-29 20:00:00', '2025-08-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (407, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (408, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (409, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (410, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (411, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (412, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (413, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (414, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (415, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (416, '2025-08-30 08:00:00', '2025-08-30 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (417, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (418, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (419, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (420, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (421, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (422, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (423, '2025-09-08 20:00:00', '2025-09-09 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (424, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (425, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (426, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (427, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (428, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (429, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (430, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (431, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (432, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (433, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (434, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (435, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (436, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (437, '2025-09-09 20:00:00', '2025-09-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (438, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (439, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (440, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (441, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (442, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (443, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (444, '2025-09-14 20:00:00', '2025-09-15 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (445, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (446, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (447, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (448, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (449, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (450, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (451, '2025-09-17 08:00:00', '2025-09-17 20:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (452, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (453, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (454, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (455, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (456, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (457, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (458, '2025-09-17 20:00:00', '2025-09-18 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (459, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (460, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (461, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (462, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (463, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (464, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (465, '2025-09-18 20:00:00', '2025-09-19 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (466, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (467, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (468, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (469, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (470, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (471, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (472, '2025-09-21 20:00:00', '2025-09-22 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (473, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (474, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (475, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (476, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (477, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (478, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (479, '2025-09-22 20:00:00', '2025-09-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (480, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (481, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (482, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (483, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (484, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (485, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (486, '2025-09-23 20:00:00', '2025-09-24 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (487, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (488, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (489, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (490, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (491, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (492, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (493, '2025-10-29 20:00:00', '2025-10-30 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (494, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (495, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (496, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (497, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (498, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (499, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (500, '2025-10-30 20:00:00', '2025-10-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (501, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (502, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (503, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (504, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (505, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (506, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (507, '2025-11-09 20:00:00', '2025-11-10 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (508, '2026-06-24 20:00:00', '2026-06-25 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (509, '2026-07-19 20:00:00', '2026-07-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (510, '2026-07-19 20:00:00', '2026-07-20 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (511, '2026-07-22 20:00:00', '2026-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (512, '2026-07-22 20:00:00', '2026-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (513, '2026-07-22 20:00:00', '2026-07-23 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (514, '2026-08-27 20:00:00', '2026-08-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (515, '2026-08-27 20:00:00', '2026-08-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (516, '2026-08-27 20:00:00', '2026-08-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (517, '2026-08-27 20:00:00', '2026-08-28 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (518, '2026-08-30 20:00:00', '2026-08-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (519, '2026-08-30 20:00:00', '2026-08-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (520, '2026-08-30 20:00:00', '2026-08-31 08:00:00', NULL, 0);
INSERT INTO `sys_uploadoutput_status` VALUES (521, '2026-08-30 20:00:00', '2026-08-31 08:00:00', NULL, 0);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `ID` int NOT NULL AUTO_INCREMENT COMMENT '编号',
  `suCardNum` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '卡号',
  `suSRID` int NULL DEFAULT NULL COMMENT '所属角色',
  `suAccountNum` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '账号',
  `suName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '名称',
  `suPwd` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '密码',
  `suBriefIntroduction` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '' COMMENT '用户简介',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, '00001', 1, 'admin', '管理员', 'd4a28aad4d2391f69ecaf0386bb4e10d', '');
INSERT INTO `sys_user` VALUES (3, '00003', 1, '233', '233', '271ba7a76ff2bd4552da5062d2e587d6', ' ');
INSERT INTO `sys_user` VALUES (4, '0000000001', 1, '0000000001', '用户1', 'dc4aa581acc96239926ff2caec119989', ' ');
INSERT INTO `sys_user` VALUES (5, '10082', 2, '111', '嘿嘿嘿', '759c0d04a767e74af9aa5a7b85b425fc', '');
INSERT INTO `sys_user` VALUES (6, '100999', 4, '123', '哈哈哈', '50fd061c46ed623d29d567c2875c4280', '');
INSERT INTO `sys_user` VALUES (7, '000444222', 5, '112233', '舒舒服服', '5f60cc4ff910df22ad0acf78c16bdc39', '');
INSERT INTO `sys_user` VALUES (8, '0092334', 1, '12', '123', 'ded5d91844126eedddaf21132a3d9e0b', '');
INSERT INTO `sys_user` VALUES (10, '22', 6, '22', '22', '3a08fe7b8c4da6ed09f21c3ef97efce2', '22');

-- ----------------------------
-- Table structure for sys_user_finger
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_finger`;
CREATE TABLE `sys_user_finger`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NULL DEFAULT NULL,
  `FingerId` int NULL DEFAULT NULL,
  PRIMARY KEY (`Id` DESC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_finger
-- ----------------------------
INSERT INTO `sys_user_finger` VALUES (9, 3, 0);
INSERT INTO `sys_user_finger` VALUES (8, 5, 1);

-- ----------------------------
-- Table structure for sys_user_operation
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_operation`;
CREATE TABLE `sys_user_operation`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OperaTime` datetime NULL DEFAULT NULL,
  `Info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 42 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_operation
-- ----------------------------
INSERT INTO `sys_user_operation` VALUES (12, '2025-02-27 08:39:51', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (13, '2025-02-27 08:40:15', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[DayShift]--修改前:[20:00:00] 修改后:[20:01:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES (14, '2025-02-27 08:41:01', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[DayShift]--修改前:[20:01:00] 修改后:[20:02:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES (15, '2025-02-27 08:43:01', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (16, '2025-02-27 08:43:51', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[白班交班时间 ]--修改前:[20:02:00] 修改后:[20:03:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES (17, '2025-02-27 08:45:44', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (18, '2025-02-27 08:45:49', '登录超时长时间未操作，自动注销，请重新登录！');
INSERT INTO `sys_user_operation` VALUES (19, '2025-02-27 08:45:52', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (20, '2025-02-27 08:46:59', '提示[超级管理员]:233_[00003]-->保存参数成功');
INSERT INTO `sys_user_operation` VALUES (21, '2025-02-27 08:47:07', '提示[超级管理员]:233_[00003]-->保存参数成功');
INSERT INTO `sys_user_operation` VALUES (22, '2025-02-27 08:48:37', '提示[超级管理员]:233_[00003]-->保存参数成功');
INSERT INTO `sys_user_operation` VALUES (23, '2025-02-27 08:50:03', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (24, '2025-02-27 08:51:09', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[1111] 修改后:[33333] path:HandleOCVConfig.PLCConfig.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES (25, '2025-02-27 08:52:16', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (26, '2025-02-27 08:52:25', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[33333] 修改后:[44444] path:HandleOCVConfig.PLCConfig.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES (27, '2025-02-27 08:54:42', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (28, '2025-02-27 08:55:15', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (29, '2025-02-27 08:56:24', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (30, '2025-02-27 08:57:39', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (31, '2025-02-27 08:57:47', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[44444] 修改后:[66666] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES (32, '2025-02-27 08:58:57', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (33, '2025-02-27 08:59:05', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[设备名称]--修改前:[66666] 修改后:[11123] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES (34, '2025-02-27 09:04:42', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (35, '2025-02-27 09:04:48', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[PLC通信配置-设备名称]--修改前:[11123] 修改后:[趣味无穷] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES (36, '2025-02-27 09:05:02', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[HandleOCVConfig-白班交班时间 ]--修改前:[20:03:00] 修改后:[20:04:00] path:HandleOCVConfig.DayShift\r\n');
INSERT INTO `sys_user_operation` VALUES (37, '2025-02-27 09:05:56', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (38, '2025-02-27 09:06:03', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[PLC通信配置-设备名称]--修改前:[趣味无穷] 修改后:[qwe] path:PLC通信配置.DeviceName\r\n');
INSERT INTO `sys_user_operation` VALUES (39, '2025-02-27 09:06:25', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[-左右允许差值]--修改前:[0] 修改后:[1] path:HandErrorSetLr\r\n操作内容：修改了[-左右手动补偿值]--修改前:[0] 修改后:[2] path:HandOffsetLr\r\n操作内容：修改了[-竖向允许差值]--修改前:[0] 修改后:[3] path:HandErrorSetOd\r\n操作内容：修改了[-竖向手动补偿值]--修改前:[0] 修改后:[4] path:HandOffsetOd\r\n');
INSERT INTO `sys_user_operation` VALUES (40, '2025-02-27 09:08:31', '提示[超级管理员]:233_[00003]-->账号密码-->超级管理员:233 卡号:00003 登录成功');
INSERT INTO `sys_user_operation` VALUES (41, '2025-02-27 09:08:40', '提示[超级管理员]:233_[00003]-->保存参数成功操作内容：修改了[左右允许差值]--修改前:[1] 修改后:[0] path:HandErrorSetLr\r\n操作内容：修改了[左右手动补偿值]--修改前:[2] 修改后:[0] path:HandOffsetLr\r\n操作内容：修改了[竖向允许差值]--修改前:[3] 修改后:[0] path:HandErrorSetOd\r\n操作内容：修改了[竖向手动补偿值]--修改前:[4] 修改后:[0] path:HandOffsetOd\r\n');

-- ----------------------------
-- Table structure for wcs_alarm_dic
-- ----------------------------
DROP TABLE IF EXISTS `wcs_alarm_dic`;
CREATE TABLE `wcs_alarm_dic`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `AlarmInfo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SignalDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `DeviceID` int NOT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1505 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_alarm_dic
-- ----------------------------
INSERT INTO `wcs_alarm_dic` VALUES (65, '托盘定位气缸上升超时报警', 'DB150.64.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (66, '托盘定位气缸下降超时报警', 'DB150.64.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (67, '托盘压合气缸上升超时报警', 'DB150.64.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (68, '托盘压合气缸下降超时报警', 'DB150.64.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (69, '防反气缸伸出超时报警', 'DB150.64.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (70, '防反气缸缩回超时报警', 'DB150.64.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (71, '前安全门1打开报警', 'DB150.64.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (72, '前安全门2打开报警', 'DB150.64.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (73, '左安全门1打开报警', 'DB150.65.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (74, '左安全门2打开报警', 'DB150.65.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (75, '右安全门1打开报警', 'DB150.65.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (76, '右安全门2打开报警', 'DB150.65.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (77, '上位机通讯超时报警', 'DB150.65.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (78, '入料超时报警', 'DB150.65.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (79, '托盘定位检测1报警', 'DB150.65.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (80, '托盘定位检测2报警', 'DB150.65.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (81, '出料超时报警', 'DB150.66.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (82, '入口光电检测异常', 'DB150.66.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (83, '有记忆无盘报警', 'DB150.66.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (84, '无记忆有盘报警', 'DB150.66.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (85, '面板急停被按下', 'DB150.66.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (86, '气源压力过低报警', 'DB150.66.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (87, '急停安全继电器未吸合报警', 'DB150.66.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (88, '门禁安全继电器未吸合报警', 'DB150.66.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (89, '强导继电器未吸合报警', 'DB150.67.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (90, '进出口电辊筒故障', 'DB150.67.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (91, '内侧电辊筒故障', 'DB150.67.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (92, '超高检测报警', 'DB150.67.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (93, '上位机未运行', 'DB150.67.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (94, '测试NG请人工处理', 'DB150.67.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (95, '清零NG请人工处理', 'DB150.67.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (96, '检验NG请人工处理', 'DB150.67.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (97, '上位机下发停机', 'DB150.68.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (98, '到位和入口光电同时有信号', 'DB150.68.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (99, '托盘防反检测报警', 'DB150.68.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (100, '左替罪羊1不在位报警', 'DB150.68.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (101, '左替罪羊2不在位报警', 'DB150.68.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (102, '左替罪羊3不在位报警', 'DB150.68.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (103, '右替罪羊1不在位报警', 'DB150.68.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (104, '右替罪羊2不在位报警', 'DB150.68.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (105, '右替罪羊3不在位报警', 'DB150.69.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (106, '托盘到位触发，减速光电未触发', 'DB150.69.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (107, '良率超限报警', 'DB150.69.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (108, '停机报警备用3', 'DB150.69.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (109, '停机报警备用4', 'DB150.69.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (110, '停机报警备用5', 'DB150.69.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (111, '停机报警备用6', 'DB150.69.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (112, '停机报警备用7', 'DB150.69.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (113, '停机报警备用8', 'DB150.70.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (114, '停机报警备用9', 'DB150.70.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (115, '停机报警备用10', 'DB150.70.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (116, '停机报警备用11', 'DB150.70.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (117, '停机报警备用12', 'DB150.70.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (118, '停机报警备用13', 'DB150.70.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (119, '停机报警备用14', 'DB150.70.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (120, '停机报警备用15', 'DB150.70.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (121, '停机报警备用16', 'DB150.71.0', 1);
INSERT INTO `wcs_alarm_dic` VALUES (122, '停机报警备用17', 'DB150.71.1', 1);
INSERT INTO `wcs_alarm_dic` VALUES (123, '停机报警备用18', 'DB150.71.2', 1);
INSERT INTO `wcs_alarm_dic` VALUES (124, '停机报警备用19', 'DB150.71.3', 1);
INSERT INTO `wcs_alarm_dic` VALUES (125, '停机报警备用20', 'DB150.71.4', 1);
INSERT INTO `wcs_alarm_dic` VALUES (126, '停机报警备用21', 'DB150.71.5', 1);
INSERT INTO `wcs_alarm_dic` VALUES (127, '停机报警备用22', 'DB150.71.6', 1);
INSERT INTO `wcs_alarm_dic` VALUES (128, '机器人变距气缸不在可动作范围', 'DB150.71.7', 1);
INSERT INTO `wcs_alarm_dic` VALUES (129, '运行中人为停止设备报警', 'DB21.80', 1);
INSERT INTO `wcs_alarm_dic` VALUES (130, 'PLC发给机械手位置号错误禁止定位', 'DB21.81', 1);
INSERT INTO `wcs_alarm_dic` VALUES (131, '夹爪1发生柔性报警', 'DB21.82', 1);
INSERT INTO `wcs_alarm_dic` VALUES (132, '夹爪2发生柔性报警', 'DB21.83', 1);
INSERT INTO `wcs_alarm_dic` VALUES (133, 'PLC允许下降前柔性感应器异常', 'DB21.84', 1);
INSERT INTO `wcs_alarm_dic` VALUES (134, '示教的机器人Z抓取坐标值超低限报警', 'DB21.85', 1);
INSERT INTO `wcs_alarm_dic` VALUES (135, '停机报警[70]', 'DB21.86', 1);
INSERT INTO `wcs_alarm_dic` VALUES (136, '停机报警[71]', 'DB21.87', 1);
INSERT INTO `wcs_alarm_dic` VALUES (137, '停机报警[72]', 'DB21.90', 1);
INSERT INTO `wcs_alarm_dic` VALUES (138, '停机报警[73]', 'DB21.91', 1);
INSERT INTO `wcs_alarm_dic` VALUES (139, '停机报警[74]', 'DB21.92', 1);
INSERT INTO `wcs_alarm_dic` VALUES (140, '停机报警[75]', 'DB21.93', 1);
INSERT INTO `wcs_alarm_dic` VALUES (141, '停机报警[76]', 'DB21.94', 1);
INSERT INTO `wcs_alarm_dic` VALUES (142, '停机报警[77]', 'DB21.95', 1);
INSERT INTO `wcs_alarm_dic` VALUES (143, '停机报警[78]', 'DB21.96', 1);
INSERT INTO `wcs_alarm_dic` VALUES (144, '停机报警[79]', 'DB21.97', 1);
INSERT INTO `wcs_alarm_dic` VALUES (145, '停机报警[80]', 'DB21.100', 1);
INSERT INTO `wcs_alarm_dic` VALUES (146, '停机报警[81]', 'DB21.101', 1);
INSERT INTO `wcs_alarm_dic` VALUES (147, '停机报警[82]', 'DB21.102', 1);
INSERT INTO `wcs_alarm_dic` VALUES (148, '停机报警[83]', 'DB21.103', 1);
INSERT INTO `wcs_alarm_dic` VALUES (149, '停机报警[84]', 'DB21.104', 1);
INSERT INTO `wcs_alarm_dic` VALUES (150, '停机报警[85]', 'DB21.105', 1);
INSERT INTO `wcs_alarm_dic` VALUES (151, '停机报警[86]', 'DB21.106', 1);
INSERT INTO `wcs_alarm_dic` VALUES (152, '停机报警[87]', 'DB21.107', 1);
INSERT INTO `wcs_alarm_dic` VALUES (153, '停机报警[88]', 'DB21.110', 1);
INSERT INTO `wcs_alarm_dic` VALUES (154, '停机报警[89]', 'DB21.111', 1);
INSERT INTO `wcs_alarm_dic` VALUES (155, '停机报警[90]', 'DB21.112', 1);
INSERT INTO `wcs_alarm_dic` VALUES (156, '停机报警[91]', 'DB21.113', 1);
INSERT INTO `wcs_alarm_dic` VALUES (157, '停机报警[92]', 'DB21.114', 1);
INSERT INTO `wcs_alarm_dic` VALUES (158, '停机报警[93]', 'DB21.115', 1);
INSERT INTO `wcs_alarm_dic` VALUES (159, '停机报警[94]', 'DB21.116', 1);
INSERT INTO `wcs_alarm_dic` VALUES (160, '停机报警[95]', 'DB21.117', 1);
INSERT INTO `wcs_alarm_dic` VALUES (161, '停机报警[96]', 'DB21.120', 1);
INSERT INTO `wcs_alarm_dic` VALUES (162, '停机报警[97]', 'DB21.121', 1);
INSERT INTO `wcs_alarm_dic` VALUES (163, '停机报警[98]', 'DB21.122', 1);
INSERT INTO `wcs_alarm_dic` VALUES (164, '停机报警[99]', 'DB21.123', 1);
INSERT INTO `wcs_alarm_dic` VALUES (165, '拉带远程站1_子站1通讯断开报警', 'DB21.124', 1);
INSERT INTO `wcs_alarm_dic` VALUES (166, '拉带远程站1_子站2通讯断开报警', 'DB21.125', 1);
INSERT INTO `wcs_alarm_dic` VALUES (167, '拉带远程站1_子站3通讯断开报警', 'DB21.126', 1);
INSERT INTO `wcs_alarm_dic` VALUES (168, '停机报警[103]', 'DB21.127', 1);
INSERT INTO `wcs_alarm_dic` VALUES (169, '停机报警[104]', 'DB21.130', 1);
INSERT INTO `wcs_alarm_dic` VALUES (170, '停机报警[105]', 'DB21.131', 1);
INSERT INTO `wcs_alarm_dic` VALUES (171, '停机报警[106]', 'DB21.132', 1);
INSERT INTO `wcs_alarm_dic` VALUES (172, '停机报警[107]', 'DB21.133', 1);
INSERT INTO `wcs_alarm_dic` VALUES (173, '停机报警[108]', 'DB21.134', 1);
INSERT INTO `wcs_alarm_dic` VALUES (174, '停机报警[109]', 'DB21.135', 1);
INSERT INTO `wcs_alarm_dic` VALUES (175, '停机报警[110]', 'DB21.136', 1);
INSERT INTO `wcs_alarm_dic` VALUES (176, '停机报警[111]', 'DB21.137', 1);
INSERT INTO `wcs_alarm_dic` VALUES (177, '停机报警[112]', 'DB21.140', 1);
INSERT INTO `wcs_alarm_dic` VALUES (178, '停机报警[113]', 'DB21.141', 1);
INSERT INTO `wcs_alarm_dic` VALUES (179, '停机报警[114]', 'DB21.142', 1);
INSERT INTO `wcs_alarm_dic` VALUES (180, '停机报警[115]', 'DB21.143', 1);
INSERT INTO `wcs_alarm_dic` VALUES (181, '停机报警[116]', 'DB21.144', 1);
INSERT INTO `wcs_alarm_dic` VALUES (182, '停机报警[117]', 'DB21.145', 1);
INSERT INTO `wcs_alarm_dic` VALUES (183, '停机报警[118]', 'DB21.146', 1);
INSERT INTO `wcs_alarm_dic` VALUES (184, '停机报警[119]', 'DB21.147', 1);
INSERT INTO `wcs_alarm_dic` VALUES (185, '停机报警[120]', 'DB21.150', 1);
INSERT INTO `wcs_alarm_dic` VALUES (186, '停机报警[121]', 'DB21.151', 1);
INSERT INTO `wcs_alarm_dic` VALUES (187, '停机报警[122]', 'DB21.152', 1);
INSERT INTO `wcs_alarm_dic` VALUES (188, '停机报警[123]', 'DB21.153', 1);
INSERT INTO `wcs_alarm_dic` VALUES (189, '停机报警[124]', 'DB21.154', 1);
INSERT INTO `wcs_alarm_dic` VALUES (190, '停机报警[125]', 'DB21.155', 1);
INSERT INTO `wcs_alarm_dic` VALUES (191, '停机报警[126]', 'DB21.156', 1);
INSERT INTO `wcs_alarm_dic` VALUES (192, '停机报警[127]', 'DB21.157', 1);
INSERT INTO `wcs_alarm_dic` VALUES (193, '停机报警[128]', 'DB21.160', 1);
INSERT INTO `wcs_alarm_dic` VALUES (194, '停机报警[129]', 'DB21.161', 1);
INSERT INTO `wcs_alarm_dic` VALUES (195, '停机报警[130]', 'DB21.162', 1);
INSERT INTO `wcs_alarm_dic` VALUES (196, '停机报警[131]', 'DB21.163', 1);
INSERT INTO `wcs_alarm_dic` VALUES (197, '停机报警[132]', 'DB21.164', 1);
INSERT INTO `wcs_alarm_dic` VALUES (198, '停机报警[133]', 'DB21.165', 1);
INSERT INTO `wcs_alarm_dic` VALUES (199, '停机报警[134]', 'DB21.166', 1);
INSERT INTO `wcs_alarm_dic` VALUES (200, '停机报警[135]', 'DB21.167', 1);
INSERT INTO `wcs_alarm_dic` VALUES (201, '停机报警[136]', 'DB21.170', 1);
INSERT INTO `wcs_alarm_dic` VALUES (202, '停机报警[137]', 'DB21.171', 1);
INSERT INTO `wcs_alarm_dic` VALUES (203, '停机报警[138]', 'DB21.172', 1);
INSERT INTO `wcs_alarm_dic` VALUES (204, '停机报警[139]', 'DB21.173', 1);
INSERT INTO `wcs_alarm_dic` VALUES (205, '停机报警[140]', 'DB21.174', 1);
INSERT INTO `wcs_alarm_dic` VALUES (206, '停机报警[141]', 'DB21.175', 1);
INSERT INTO `wcs_alarm_dic` VALUES (207, '停机报警[142]', 'DB21.176', 1);
INSERT INTO `wcs_alarm_dic` VALUES (208, '停机报警[143]', 'DB21.177', 1);
INSERT INTO `wcs_alarm_dic` VALUES (209, '停机报警[144]', 'DB21.180', 1);
INSERT INTO `wcs_alarm_dic` VALUES (210, '停机报警[145]', 'DB21.181', 1);
INSERT INTO `wcs_alarm_dic` VALUES (211, '停机报警[146]', 'DB21.182', 1);
INSERT INTO `wcs_alarm_dic` VALUES (212, '停机报警[147]', 'DB21.183', 1);
INSERT INTO `wcs_alarm_dic` VALUES (213, '停机报警[148]', 'DB21.184', 1);
INSERT INTO `wcs_alarm_dic` VALUES (214, '停机报警[149]', 'DB21.185', 1);
INSERT INTO `wcs_alarm_dic` VALUES (215, '停机报警[150]', 'DB21.186', 1);
INSERT INTO `wcs_alarm_dic` VALUES (216, '停机报警[151]', 'DB21.187', 1);
INSERT INTO `wcs_alarm_dic` VALUES (217, '停机报警[152]', 'DB21.190', 1);
INSERT INTO `wcs_alarm_dic` VALUES (218, '停机报警[153]', 'DB21.191', 1);
INSERT INTO `wcs_alarm_dic` VALUES (219, '停机报警[154]', 'DB21.192', 1);
INSERT INTO `wcs_alarm_dic` VALUES (220, '停机报警[155]', 'DB21.193', 1);
INSERT INTO `wcs_alarm_dic` VALUES (221, '停机报警[156]', 'DB21.194', 1);
INSERT INTO `wcs_alarm_dic` VALUES (222, '停机报警[157]', 'DB21.195', 1);
INSERT INTO `wcs_alarm_dic` VALUES (223, '停机报警[158]', 'DB21.196', 1);
INSERT INTO `wcs_alarm_dic` VALUES (224, '停机报警[159]', 'DB21.197', 1);
INSERT INTO `wcs_alarm_dic` VALUES (225, '停机报警[160]', 'DB21.200', 1);
INSERT INTO `wcs_alarm_dic` VALUES (226, '停机报警[161]', 'DB21.201', 1);
INSERT INTO `wcs_alarm_dic` VALUES (227, '停机报警[162]', 'DB21.202', 1);
INSERT INTO `wcs_alarm_dic` VALUES (228, '停机报警[163]', 'DB21.203', 1);
INSERT INTO `wcs_alarm_dic` VALUES (229, '停机报警[164]', 'DB21.204', 1);
INSERT INTO `wcs_alarm_dic` VALUES (230, '停机报警[165]', 'DB21.205', 1);
INSERT INTO `wcs_alarm_dic` VALUES (231, '停机报警[166]', 'DB21.206', 1);
INSERT INTO `wcs_alarm_dic` VALUES (232, '停机报警[167]', 'DB21.207', 1);
INSERT INTO `wcs_alarm_dic` VALUES (233, '停机报警[168]', 'DB21.210', 1);
INSERT INTO `wcs_alarm_dic` VALUES (234, '停机报警[169]', 'DB21.211', 1);
INSERT INTO `wcs_alarm_dic` VALUES (235, '停机报警[170]', 'DB21.212', 1);
INSERT INTO `wcs_alarm_dic` VALUES (236, '停机报警[171]', 'DB21.213', 1);
INSERT INTO `wcs_alarm_dic` VALUES (237, '停机报警[172]', 'DB21.214', 1);
INSERT INTO `wcs_alarm_dic` VALUES (238, '停机报警[173]', 'DB21.215', 1);
INSERT INTO `wcs_alarm_dic` VALUES (239, '停机报警[174]', 'DB21.216', 1);
INSERT INTO `wcs_alarm_dic` VALUES (240, '停机报警[175]', 'DB21.217', 1);
INSERT INTO `wcs_alarm_dic` VALUES (241, '停机报警[176]', 'DB21.220', 1);
INSERT INTO `wcs_alarm_dic` VALUES (242, '停机报警[177]', 'DB21.221', 1);
INSERT INTO `wcs_alarm_dic` VALUES (243, '停机报警[178]', 'DB21.222', 1);
INSERT INTO `wcs_alarm_dic` VALUES (244, '停机报警[179]', 'DB21.223', 1);
INSERT INTO `wcs_alarm_dic` VALUES (245, '停机报警[180]', 'DB21.224', 1);
INSERT INTO `wcs_alarm_dic` VALUES (246, '停机报警[181]', 'DB21.225', 1);
INSERT INTO `wcs_alarm_dic` VALUES (247, '停机报警[182]', 'DB21.226', 1);
INSERT INTO `wcs_alarm_dic` VALUES (248, '停机报警[183]', 'DB21.227', 1);
INSERT INTO `wcs_alarm_dic` VALUES (249, '停机报警[184]', 'DB21.230', 1);
INSERT INTO `wcs_alarm_dic` VALUES (250, '停机报警[185]', 'DB21.231', 1);
INSERT INTO `wcs_alarm_dic` VALUES (251, '停机报警[186]', 'DB21.232', 1);
INSERT INTO `wcs_alarm_dic` VALUES (252, '停机报警[187]', 'DB21.233', 1);
INSERT INTO `wcs_alarm_dic` VALUES (253, '停机报警[188]', 'DB21.234', 1);
INSERT INTO `wcs_alarm_dic` VALUES (254, '停机报警[189]', 'DB21.235', 1);
INSERT INTO `wcs_alarm_dic` VALUES (255, '停机报警[190]', 'DB21.236', 1);
INSERT INTO `wcs_alarm_dic` VALUES (256, '停机报警[191]', 'DB21.237', 1);
INSERT INTO `wcs_alarm_dic` VALUES (257, '停机报警[192]', 'DB21.240', 1);
INSERT INTO `wcs_alarm_dic` VALUES (258, '停机报警[193]', 'DB21.241', 1);
INSERT INTO `wcs_alarm_dic` VALUES (259, '停机报警[194]', 'DB21.242', 1);
INSERT INTO `wcs_alarm_dic` VALUES (260, '停机报警[195]', 'DB21.243', 1);
INSERT INTO `wcs_alarm_dic` VALUES (261, '停机报警[196]', 'DB21.244', 1);
INSERT INTO `wcs_alarm_dic` VALUES (262, '停机报警[197]', 'DB21.245', 1);
INSERT INTO `wcs_alarm_dic` VALUES (263, '停机报警[198]', 'DB21.246', 1);
INSERT INTO `wcs_alarm_dic` VALUES (264, '停机报警[199]', 'DB21.247', 1);
INSERT INTO `wcs_alarm_dic` VALUES (265, '停机报警[200]', 'DB21.250', 1);
INSERT INTO `wcs_alarm_dic` VALUES (266, '停机报警[201]', 'DB21.251', 1);
INSERT INTO `wcs_alarm_dic` VALUES (267, '停机报警[202]', 'DB21.252', 1);
INSERT INTO `wcs_alarm_dic` VALUES (268, '停机报警[203]', 'DB21.253', 1);
INSERT INTO `wcs_alarm_dic` VALUES (269, '停机报警[204]', 'DB21.254', 1);
INSERT INTO `wcs_alarm_dic` VALUES (270, '停机报警[205]', 'DB21.255', 1);
INSERT INTO `wcs_alarm_dic` VALUES (271, '停机报警[206]', 'DB21.256', 1);
INSERT INTO `wcs_alarm_dic` VALUES (272, '停机报警[207]', 'DB21.257', 1);
INSERT INTO `wcs_alarm_dic` VALUES (273, '停机报警[208]', 'DB21.260', 1);
INSERT INTO `wcs_alarm_dic` VALUES (274, '停机报警[209]', 'DB21.261', 1);
INSERT INTO `wcs_alarm_dic` VALUES (275, '停机报警[210]', 'DB21.262', 1);
INSERT INTO `wcs_alarm_dic` VALUES (276, '停机报警[211]', 'DB21.263', 1);
INSERT INTO `wcs_alarm_dic` VALUES (277, '停机报警[212]', 'DB21.264', 1);
INSERT INTO `wcs_alarm_dic` VALUES (278, '停机报警[213]', 'DB21.265', 1);
INSERT INTO `wcs_alarm_dic` VALUES (279, '停机报警[214]', 'DB21.266', 1);
INSERT INTO `wcs_alarm_dic` VALUES (280, '停机报警[215]', 'DB21.267', 1);
INSERT INTO `wcs_alarm_dic` VALUES (281, '停机报警[216]', 'DB21.270', 1);
INSERT INTO `wcs_alarm_dic` VALUES (282, '停机报警[217]', 'DB21.271', 1);
INSERT INTO `wcs_alarm_dic` VALUES (283, '停机报警[218]', 'DB21.272', 1);
INSERT INTO `wcs_alarm_dic` VALUES (284, '停机报警[219]', 'DB21.273', 1);
INSERT INTO `wcs_alarm_dic` VALUES (285, '停机报警[220]', 'DB21.274', 1);
INSERT INTO `wcs_alarm_dic` VALUES (286, '停机报警[221]', 'DB21.275', 1);
INSERT INTO `wcs_alarm_dic` VALUES (287, '停机报警[222]', 'DB21.276', 1);
INSERT INTO `wcs_alarm_dic` VALUES (288, '停机报警[223]', 'DB21.277', 1);
INSERT INTO `wcs_alarm_dic` VALUES (289, '停机报警[224]', 'DB21.280', 1);
INSERT INTO `wcs_alarm_dic` VALUES (290, '停机报警[225]', 'DB21.281', 1);
INSERT INTO `wcs_alarm_dic` VALUES (291, '停机报警[226]', 'DB21.282', 1);
INSERT INTO `wcs_alarm_dic` VALUES (292, '停机报警[227]', 'DB21.283', 1);
INSERT INTO `wcs_alarm_dic` VALUES (293, '停机报警[228]', 'DB21.284', 1);
INSERT INTO `wcs_alarm_dic` VALUES (294, '停机报警[229]', 'DB21.285', 1);
INSERT INTO `wcs_alarm_dic` VALUES (295, '停机报警[230]', 'DB21.286', 1);
INSERT INTO `wcs_alarm_dic` VALUES (296, '停机报警[231]', 'DB21.287', 1);
INSERT INTO `wcs_alarm_dic` VALUES (297, '停机报警[232]', 'DB21.290', 1);
INSERT INTO `wcs_alarm_dic` VALUES (298, '停机报警[233]', 'DB21.291', 1);
INSERT INTO `wcs_alarm_dic` VALUES (299, '停机报警[234]', 'DB21.292', 1);
INSERT INTO `wcs_alarm_dic` VALUES (300, '停机报警[235]', 'DB21.293', 1);
INSERT INTO `wcs_alarm_dic` VALUES (301, '停机报警[236]', 'DB21.294', 1);
INSERT INTO `wcs_alarm_dic` VALUES (302, '停机报警[237]', 'DB21.295', 1);
INSERT INTO `wcs_alarm_dic` VALUES (303, '停机报警[238]', 'DB21.296', 1);
INSERT INTO `wcs_alarm_dic` VALUES (304, '停机报警[239]', 'DB21.297', 1);
INSERT INTO `wcs_alarm_dic` VALUES (305, '停机报警[240]', 'DB21.300', 1);
INSERT INTO `wcs_alarm_dic` VALUES (306, '停机报警[241]', 'DB21.301', 1);
INSERT INTO `wcs_alarm_dic` VALUES (307, '停机报警[242]', 'DB21.302', 1);
INSERT INTO `wcs_alarm_dic` VALUES (308, '停机报警[243]', 'DB21.303', 1);
INSERT INTO `wcs_alarm_dic` VALUES (309, '停机报警[244]', 'DB21.304', 1);
INSERT INTO `wcs_alarm_dic` VALUES (310, '停机报警[245]', 'DB21.305', 1);
INSERT INTO `wcs_alarm_dic` VALUES (311, '停机报警[246]', 'DB21.306', 1);
INSERT INTO `wcs_alarm_dic` VALUES (312, '停机报警[247]', 'DB21.307', 1);
INSERT INTO `wcs_alarm_dic` VALUES (313, '停机报警[248]', 'DB21.310', 1);
INSERT INTO `wcs_alarm_dic` VALUES (314, '停机报警[249]', 'DB21.311', 1);
INSERT INTO `wcs_alarm_dic` VALUES (315, '停机报警[250]', 'DB21.312', 1);
INSERT INTO `wcs_alarm_dic` VALUES (316, '停机报警[251]', 'DB21.313', 1);
INSERT INTO `wcs_alarm_dic` VALUES (317, '停机报警[252]', 'DB21.314', 1);
INSERT INTO `wcs_alarm_dic` VALUES (318, '停机报警[253]', 'DB21.315', 1);
INSERT INTO `wcs_alarm_dic` VALUES (319, '停机报警[254]', 'DB21.316', 1);
INSERT INTO `wcs_alarm_dic` VALUES (320, '停机报警[255]', 'DB21.317', 1);
INSERT INTO `wcs_alarm_dic` VALUES (321, '提示：与HMI的通信中断', 'DB21.320', 1);
INSERT INTO `wcs_alarm_dic` VALUES (322, '提示：当前为维修模式', 'DB21.321', 1);
INSERT INTO `wcs_alarm_dic` VALUES (323, '提示：安全门已关闭，请人工复位上锁', 'DB21.322', 1);
INSERT INTO `wcs_alarm_dic` VALUES (324, '提示：机械手旋钮为示教器模式', 'DB21.323', 1);
INSERT INTO `wcs_alarm_dic` VALUES (325, '提示：机械手旋钮为内部自动模式', 'DB21.324', 1);
INSERT INTO `wcs_alarm_dic` VALUES (326, '提示：电柜门1打开中', 'DB21.325', 1);
INSERT INTO `wcs_alarm_dic` VALUES (327, '提示：电柜门2打开中', 'DB21.326', 1);
INSERT INTO `wcs_alarm_dic` VALUES (328, '提示：电柜门3打开中', 'DB21.327', 1);
INSERT INTO `wcs_alarm_dic` VALUES (329, '提示：电柜门4打开中', 'DB21.330', 1);
INSERT INTO `wcs_alarm_dic` VALUES (330, '提示：风扇1故障中', 'DB21.331', 1);
INSERT INTO `wcs_alarm_dic` VALUES (331, '提示：风扇2故障中', 'DB21.332', 1);
INSERT INTO `wcs_alarm_dic` VALUES (332, '提示：风扇3故障中', 'DB21.333', 1);
INSERT INTO `wcs_alarm_dic` VALUES (333, '提示：风扇4故障中', 'DB21.334', 1);
INSERT INTO `wcs_alarm_dic` VALUES (334, '提示：物流线与机器人断开连接', 'DB21.335', 1);
INSERT INTO `wcs_alarm_dic` VALUES (335, '提示报警[14]', 'DB21.336', 1);
INSERT INTO `wcs_alarm_dic` VALUES (336, '提示报警[15]', 'DB21.337', 1);
INSERT INTO `wcs_alarm_dic` VALUES (337, '提示报警[16]', 'DB21.340', 1);
INSERT INTO `wcs_alarm_dic` VALUES (338, '提示报警[17]', 'DB21.341', 1);
INSERT INTO `wcs_alarm_dic` VALUES (339, '提示报警[18]', 'DB21.342', 1);
INSERT INTO `wcs_alarm_dic` VALUES (340, '提示报警[19]', 'DB21.343', 1);
INSERT INTO `wcs_alarm_dic` VALUES (341, '提示报警[20]', 'DB21.344', 1);
INSERT INTO `wcs_alarm_dic` VALUES (342, '提示报警[21]', 'DB21.345', 1);
INSERT INTO `wcs_alarm_dic` VALUES (343, '提示报警[22]', 'DB21.346', 1);
INSERT INTO `wcs_alarm_dic` VALUES (344, '提示报警[23]', 'DB21.347', 1);
INSERT INTO `wcs_alarm_dic` VALUES (345, '提示报警[24]', 'DB21.350', 1);
INSERT INTO `wcs_alarm_dic` VALUES (346, '提示报警[25]', 'DB21.351', 1);
INSERT INTO `wcs_alarm_dic` VALUES (347, '提示报警[26]', 'DB21.352', 1);
INSERT INTO `wcs_alarm_dic` VALUES (348, '提示报警[27]', 'DB21.353', 1);
INSERT INTO `wcs_alarm_dic` VALUES (349, '提示报警[28]', 'DB21.354', 1);
INSERT INTO `wcs_alarm_dic` VALUES (350, '提示报警[29]', 'DB21.355', 1);
INSERT INTO `wcs_alarm_dic` VALUES (351, '提示报警[30]', 'DB21.356', 1);
INSERT INTO `wcs_alarm_dic` VALUES (352, '提示报警[31]', 'DB21.357', 1);
INSERT INTO `wcs_alarm_dic` VALUES (353, '提示报警[32]', 'DB21.360', 1);
INSERT INTO `wcs_alarm_dic` VALUES (354, '提示报警[33]', 'DB21.361', 1);
INSERT INTO `wcs_alarm_dic` VALUES (355, '提示报警[34]', 'DB21.362', 1);
INSERT INTO `wcs_alarm_dic` VALUES (356, '提示报警[35]', 'DB21.363', 1);
INSERT INTO `wcs_alarm_dic` VALUES (357, '提示报警[36]', 'DB21.364', 1);
INSERT INTO `wcs_alarm_dic` VALUES (358, '提示报警[37]', 'DB21.365', 1);
INSERT INTO `wcs_alarm_dic` VALUES (359, '提示报警[38]', 'DB21.366', 1);
INSERT INTO `wcs_alarm_dic` VALUES (360, '提示报警[39]', 'DB21.367', 1);
INSERT INTO `wcs_alarm_dic` VALUES (361, '提示：夹爪有料或不在手动模式禁止清除夹爪记忆', 'DB21.370', 1);
INSERT INTO `wcs_alarm_dic` VALUES (362, '提示：初始化条件不足', 'DB21.371', 1);
INSERT INTO `wcs_alarm_dic` VALUES (363, '提示：机器人待初始化', 'DB21.372', 1);
INSERT INTO `wcs_alarm_dic` VALUES (364, '提示：取料位有NG料，NG拉带不允许放', 'DB21.373', 1);
INSERT INTO `wcs_alarm_dic` VALUES (365, '提示报警[44]', 'DB21.374', 1);
INSERT INTO `wcs_alarm_dic` VALUES (366, '提示报警[45]', 'DB21.375', 1);
INSERT INTO `wcs_alarm_dic` VALUES (367, '提示报警[46]', 'DB21.376', 1);
INSERT INTO `wcs_alarm_dic` VALUES (368, '提示报警[47]', 'DB21.377', 1);
INSERT INTO `wcs_alarm_dic` VALUES (369, '提示报警[48]', 'DB21.380', 1);
INSERT INTO `wcs_alarm_dic` VALUES (370, '提示报警[49]', 'DB21.381', 1);
INSERT INTO `wcs_alarm_dic` VALUES (371, '提示报警[50]', 'DB21.382', 1);
INSERT INTO `wcs_alarm_dic` VALUES (372, '提示报警[51]', 'DB21.383', 1);
INSERT INTO `wcs_alarm_dic` VALUES (373, '提示报警[52]', 'DB21.384', 1);
INSERT INTO `wcs_alarm_dic` VALUES (374, '提示报警[53]', 'DB21.385', 1);
INSERT INTO `wcs_alarm_dic` VALUES (375, '提示报警[54]', 'DB21.386', 1);
INSERT INTO `wcs_alarm_dic` VALUES (376, '提示报警[55]', 'DB21.387', 1);
INSERT INTO `wcs_alarm_dic` VALUES (377, '提示报警[56]', 'DB21.390', 1);
INSERT INTO `wcs_alarm_dic` VALUES (378, '提示报警[57]', 'DB21.391', 1);
INSERT INTO `wcs_alarm_dic` VALUES (379, '提示报警[58]', 'DB21.392', 1);
INSERT INTO `wcs_alarm_dic` VALUES (380, '提示报警[59]', 'DB21.393', 1);
INSERT INTO `wcs_alarm_dic` VALUES (381, '提示报警[60]', 'DB21.394', 1);
INSERT INTO `wcs_alarm_dic` VALUES (382, '提示报警[61]', 'DB21.395', 1);
INSERT INTO `wcs_alarm_dic` VALUES (383, '提示报警[62]', 'DB21.396', 1);
INSERT INTO `wcs_alarm_dic` VALUES (384, '提示报警[63]', 'DB21.397', 1);
INSERT INTO `wcs_alarm_dic` VALUES (385, '提示报警[64]', 'DB21.400', 1);
INSERT INTO `wcs_alarm_dic` VALUES (386, '提示报警[65]', 'DB21.401', 1);
INSERT INTO `wcs_alarm_dic` VALUES (387, '提示报警[66]', 'DB21.402', 1);
INSERT INTO `wcs_alarm_dic` VALUES (388, '提示报警[67]', 'DB21.403', 1);
INSERT INTO `wcs_alarm_dic` VALUES (389, '提示报警[68]', 'DB21.404', 1);
INSERT INTO `wcs_alarm_dic` VALUES (390, '提示报警[69]', 'DB21.405', 1);
INSERT INTO `wcs_alarm_dic` VALUES (391, '提示报警[70]', 'DB21.406', 1);
INSERT INTO `wcs_alarm_dic` VALUES (392, '提示报警[71]', 'DB21.407', 1);
INSERT INTO `wcs_alarm_dic` VALUES (393, '提示报警[72]', 'DB21.410', 1);
INSERT INTO `wcs_alarm_dic` VALUES (394, '提示报警[73]', 'DB21.411', 1);
INSERT INTO `wcs_alarm_dic` VALUES (395, '提示报警[74]', 'DB21.412', 1);
INSERT INTO `wcs_alarm_dic` VALUES (396, '提示报警[75]', 'DB21.413', 1);
INSERT INTO `wcs_alarm_dic` VALUES (397, '提示报警[76]', 'DB21.414', 1);
INSERT INTO `wcs_alarm_dic` VALUES (398, '提示报警[77]', 'DB21.415', 1);
INSERT INTO `wcs_alarm_dic` VALUES (399, '提示报警[78]', 'DB21.416', 1);
INSERT INTO `wcs_alarm_dic` VALUES (400, '提示报警[79]', 'DB21.417', 1);
INSERT INTO `wcs_alarm_dic` VALUES (401, '提示报警[80]', 'DB21.420', 1);
INSERT INTO `wcs_alarm_dic` VALUES (402, '提示报警[81]', 'DB21.421', 1);
INSERT INTO `wcs_alarm_dic` VALUES (403, '提示报警[82]', 'DB21.422', 1);
INSERT INTO `wcs_alarm_dic` VALUES (404, '提示报警[83]', 'DB21.423', 1);
INSERT INTO `wcs_alarm_dic` VALUES (405, '提示报警[84]', 'DB21.424', 1);
INSERT INTO `wcs_alarm_dic` VALUES (406, '提示报警[85]', 'DB21.425', 1);
INSERT INTO `wcs_alarm_dic` VALUES (407, '提示报警[86]', 'DB21.426', 1);
INSERT INTO `wcs_alarm_dic` VALUES (408, '提示报警[87]', 'DB21.427', 1);
INSERT INTO `wcs_alarm_dic` VALUES (409, '提示报警[88]', 'DB21.430', 1);
INSERT INTO `wcs_alarm_dic` VALUES (410, '提示报警[89]', 'DB21.431', 1);
INSERT INTO `wcs_alarm_dic` VALUES (411, '提示报警[90]', 'DB21.432', 1);
INSERT INTO `wcs_alarm_dic` VALUES (412, '提示报警[91]', 'DB21.433', 1);
INSERT INTO `wcs_alarm_dic` VALUES (413, '提示报警[92]', 'DB21.434', 1);
INSERT INTO `wcs_alarm_dic` VALUES (414, '提示报警[93]', 'DB21.435', 1);
INSERT INTO `wcs_alarm_dic` VALUES (415, '提示报警[94]', 'DB21.436', 1);
INSERT INTO `wcs_alarm_dic` VALUES (416, '提示报警[95]', 'DB21.437', 1);
INSERT INTO `wcs_alarm_dic` VALUES (417, '提示报警[96]', 'DB21.440', 1);
INSERT INTO `wcs_alarm_dic` VALUES (418, '提示报警[97]', 'DB21.441', 1);
INSERT INTO `wcs_alarm_dic` VALUES (419, '提示报警[98]', 'DB21.442', 1);
INSERT INTO `wcs_alarm_dic` VALUES (420, '提示报警[99]', 'DB21.443', 1);
INSERT INTO `wcs_alarm_dic` VALUES (421, '提示报警[100]', 'DB21.444', 1);
INSERT INTO `wcs_alarm_dic` VALUES (422, '提示报警[101]', 'DB21.445', 1);
INSERT INTO `wcs_alarm_dic` VALUES (423, '提示报警[102]', 'DB21.446', 1);
INSERT INTO `wcs_alarm_dic` VALUES (424, '提示报警[103]', 'DB21.447', 1);
INSERT INTO `wcs_alarm_dic` VALUES (425, '提示报警[104]', 'DB21.450', 1);
INSERT INTO `wcs_alarm_dic` VALUES (426, '提示报警[105]', 'DB21.451', 1);
INSERT INTO `wcs_alarm_dic` VALUES (427, '提示报警[106]', 'DB21.452', 1);
INSERT INTO `wcs_alarm_dic` VALUES (428, '提示报警[107]', 'DB21.453', 1);
INSERT INTO `wcs_alarm_dic` VALUES (429, '提示报警[108]', 'DB21.454', 1);
INSERT INTO `wcs_alarm_dic` VALUES (430, '提示报警[109]', 'DB21.455', 1);
INSERT INTO `wcs_alarm_dic` VALUES (431, '提示报警[110]', 'DB21.456', 1);
INSERT INTO `wcs_alarm_dic` VALUES (432, '提示报警[111]', 'DB21.457', 1);
INSERT INTO `wcs_alarm_dic` VALUES (433, '提示报警[112]', 'DB21.460', 1);
INSERT INTO `wcs_alarm_dic` VALUES (434, '提示报警[113]', 'DB21.461', 1);
INSERT INTO `wcs_alarm_dic` VALUES (435, '提示报警[114]', 'DB21.462', 1);
INSERT INTO `wcs_alarm_dic` VALUES (436, '提示报警[115]', 'DB21.463', 1);
INSERT INTO `wcs_alarm_dic` VALUES (437, '提示报警[116]', 'DB21.464', 1);
INSERT INTO `wcs_alarm_dic` VALUES (438, '提示报警[117]', 'DB21.465', 1);
INSERT INTO `wcs_alarm_dic` VALUES (439, '提示报警[118]', 'DB21.466', 1);
INSERT INTO `wcs_alarm_dic` VALUES (440, '提示报警[119]', 'DB21.467', 1);
INSERT INTO `wcs_alarm_dic` VALUES (441, '提示报警[120]', 'DB21.470', 1);
INSERT INTO `wcs_alarm_dic` VALUES (442, '提示报警[121]', 'DB21.471', 1);
INSERT INTO `wcs_alarm_dic` VALUES (443, '提示报警[122]', 'DB21.472', 1);
INSERT INTO `wcs_alarm_dic` VALUES (444, '提示报警[123]', 'DB21.473', 1);
INSERT INTO `wcs_alarm_dic` VALUES (445, '提示报警[124]', 'DB21.474', 1);
INSERT INTO `wcs_alarm_dic` VALUES (446, '提示报警[125]', 'DB21.475', 1);
INSERT INTO `wcs_alarm_dic` VALUES (447, '提示报警[126]', 'DB21.476', 1);
INSERT INTO `wcs_alarm_dic` VALUES (448, '提示报警[127]', 'DB21.477', 1);
INSERT INTO `wcs_alarm_dic` VALUES (449, '提示报警[128]', 'DB21.480', 1);
INSERT INTO `wcs_alarm_dic` VALUES (450, '提示报警[129]', 'DB21.481', 1);
INSERT INTO `wcs_alarm_dic` VALUES (451, '提示报警[130]', 'DB21.482', 1);
INSERT INTO `wcs_alarm_dic` VALUES (452, '提示报警[131]', 'DB21.483', 1);
INSERT INTO `wcs_alarm_dic` VALUES (453, '提示报警[132]', 'DB21.484', 1);
INSERT INTO `wcs_alarm_dic` VALUES (454, '提示报警[133]', 'DB21.485', 1);
INSERT INTO `wcs_alarm_dic` VALUES (455, '提示报警[134]', 'DB21.486', 1);
INSERT INTO `wcs_alarm_dic` VALUES (456, '提示报警[135]', 'DB21.487', 1);
INSERT INTO `wcs_alarm_dic` VALUES (457, '提示报警[136]', 'DB21.490', 1);
INSERT INTO `wcs_alarm_dic` VALUES (458, '提示报警[137]', 'DB21.491', 1);
INSERT INTO `wcs_alarm_dic` VALUES (459, '提示报警[138]', 'DB21.492', 1);
INSERT INTO `wcs_alarm_dic` VALUES (460, '提示报警[139]', 'DB21.493', 1);
INSERT INTO `wcs_alarm_dic` VALUES (461, '提示报警[140]', 'DB21.494', 1);
INSERT INTO `wcs_alarm_dic` VALUES (462, '提示报警[141]', 'DB21.495', 1);
INSERT INTO `wcs_alarm_dic` VALUES (463, '提示报警[142]', 'DB21.496', 1);
INSERT INTO `wcs_alarm_dic` VALUES (464, '提示报警[143]', 'DB21.497', 1);
INSERT INTO `wcs_alarm_dic` VALUES (465, '提示报警[144]', 'DB21.500', 1);
INSERT INTO `wcs_alarm_dic` VALUES (466, '提示报警[145]', 'DB21.501', 1);
INSERT INTO `wcs_alarm_dic` VALUES (467, '提示报警[146]', 'DB21.502', 1);
INSERT INTO `wcs_alarm_dic` VALUES (468, '提示报警[147]', 'DB21.503', 1);
INSERT INTO `wcs_alarm_dic` VALUES (469, '提示报警[148]', 'DB21.504', 1);
INSERT INTO `wcs_alarm_dic` VALUES (470, '提示报警[149]', 'DB21.505', 1);
INSERT INTO `wcs_alarm_dic` VALUES (471, '提示报警[150]', 'DB21.506', 1);
INSERT INTO `wcs_alarm_dic` VALUES (472, '提示报警[151]', 'DB21.507', 1);
INSERT INTO `wcs_alarm_dic` VALUES (473, '提示报警[152]', 'DB21.510', 1);
INSERT INTO `wcs_alarm_dic` VALUES (474, '提示报警[153]', 'DB21.511', 1);
INSERT INTO `wcs_alarm_dic` VALUES (475, '提示报警[154]', 'DB21.512', 1);
INSERT INTO `wcs_alarm_dic` VALUES (476, '提示报警[155]', 'DB21.513', 1);
INSERT INTO `wcs_alarm_dic` VALUES (477, '提示报警[156]', 'DB21.514', 1);
INSERT INTO `wcs_alarm_dic` VALUES (478, '提示报警[157]', 'DB21.515', 1);
INSERT INTO `wcs_alarm_dic` VALUES (479, '提示报警[158]', 'DB21.516', 1);
INSERT INTO `wcs_alarm_dic` VALUES (480, '提示报警[159]', 'DB21.517', 1);
INSERT INTO `wcs_alarm_dic` VALUES (481, '提示报警[160]', 'DB21.520', 1);
INSERT INTO `wcs_alarm_dic` VALUES (482, '提示报警[161]', 'DB21.521', 1);
INSERT INTO `wcs_alarm_dic` VALUES (483, '提示报警[162]', 'DB21.522', 1);
INSERT INTO `wcs_alarm_dic` VALUES (484, '提示报警[163]', 'DB21.523', 1);
INSERT INTO `wcs_alarm_dic` VALUES (485, '提示报警[164]', 'DB21.524', 1);
INSERT INTO `wcs_alarm_dic` VALUES (486, '提示报警[165]', 'DB21.525', 1);
INSERT INTO `wcs_alarm_dic` VALUES (487, '提示报警[166]', 'DB21.526', 1);
INSERT INTO `wcs_alarm_dic` VALUES (488, '提示报警[167]', 'DB21.527', 1);
INSERT INTO `wcs_alarm_dic` VALUES (489, '提示报警[168]', 'DB21.530', 1);
INSERT INTO `wcs_alarm_dic` VALUES (490, '提示报警[169]', 'DB21.531', 1);
INSERT INTO `wcs_alarm_dic` VALUES (491, '提示报警[170]', 'DB21.532', 1);
INSERT INTO `wcs_alarm_dic` VALUES (492, '提示报警[171]', 'DB21.533', 1);
INSERT INTO `wcs_alarm_dic` VALUES (493, '提示报警[172]', 'DB21.534', 1);
INSERT INTO `wcs_alarm_dic` VALUES (494, '提示报警[173]', 'DB21.535', 1);
INSERT INTO `wcs_alarm_dic` VALUES (495, '提示报警[174]', 'DB21.536', 1);
INSERT INTO `wcs_alarm_dic` VALUES (496, '提示报警[175]', 'DB21.537', 1);
INSERT INTO `wcs_alarm_dic` VALUES (497, '提示报警[176]', 'DB21.540', 1);
INSERT INTO `wcs_alarm_dic` VALUES (498, '提示报警[177]', 'DB21.541', 1);
INSERT INTO `wcs_alarm_dic` VALUES (499, '提示报警[178]', 'DB21.542', 1);
INSERT INTO `wcs_alarm_dic` VALUES (500, '提示报警[179]', 'DB21.543', 1);
INSERT INTO `wcs_alarm_dic` VALUES (501, '提示报警[180]', 'DB21.544', 1);
INSERT INTO `wcs_alarm_dic` VALUES (502, '提示报警[181]', 'DB21.545', 1);
INSERT INTO `wcs_alarm_dic` VALUES (503, '提示报警[182]', 'DB21.546', 1);
INSERT INTO `wcs_alarm_dic` VALUES (504, '提示报警[183]', 'DB21.547', 1);
INSERT INTO `wcs_alarm_dic` VALUES (505, '提示报警[184]', 'DB21.550', 1);
INSERT INTO `wcs_alarm_dic` VALUES (506, '提示报警[185]', 'DB21.551', 1);
INSERT INTO `wcs_alarm_dic` VALUES (507, '提示报警[186]', 'DB21.552', 1);
INSERT INTO `wcs_alarm_dic` VALUES (508, '提示报警[187]', 'DB21.553', 1);
INSERT INTO `wcs_alarm_dic` VALUES (509, '提示报警[188]', 'DB21.554', 1);
INSERT INTO `wcs_alarm_dic` VALUES (510, '提示报警[189]', 'DB21.555', 1);
INSERT INTO `wcs_alarm_dic` VALUES (511, '提示报警[190]', 'DB21.556', 1);
INSERT INTO `wcs_alarm_dic` VALUES (512, '提示报警[191]', 'DB21.557', 1);
INSERT INTO `wcs_alarm_dic` VALUES (513, '提示报警[192]', 'DB21.560', 1);
INSERT INTO `wcs_alarm_dic` VALUES (514, '提示报警[193]', 'DB21.561', 1);
INSERT INTO `wcs_alarm_dic` VALUES (515, '提示报警[194]', 'DB21.562', 1);
INSERT INTO `wcs_alarm_dic` VALUES (516, '提示报警[195]', 'DB21.563', 1);
INSERT INTO `wcs_alarm_dic` VALUES (517, '提示报警[196]', 'DB21.564', 1);
INSERT INTO `wcs_alarm_dic` VALUES (518, '提示报警[197]', 'DB21.565', 1);
INSERT INTO `wcs_alarm_dic` VALUES (519, '提示报警[198]', 'DB21.566', 1);
INSERT INTO `wcs_alarm_dic` VALUES (520, '提示报警[199]', 'DB21.567', 1);
INSERT INTO `wcs_alarm_dic` VALUES (521, '提示报警[200]', 'DB21.570', 1);
INSERT INTO `wcs_alarm_dic` VALUES (522, '提示报警[201]', 'DB21.571', 1);
INSERT INTO `wcs_alarm_dic` VALUES (523, '提示报警[202]', 'DB21.572', 1);
INSERT INTO `wcs_alarm_dic` VALUES (524, '提示报警[203]', 'DB21.573', 1);
INSERT INTO `wcs_alarm_dic` VALUES (525, '提示报警[204]', 'DB21.574', 1);
INSERT INTO `wcs_alarm_dic` VALUES (526, '提示报警[205]', 'DB21.575', 1);
INSERT INTO `wcs_alarm_dic` VALUES (527, '提示报警[206]', 'DB21.576', 1);
INSERT INTO `wcs_alarm_dic` VALUES (528, '提示报警[207]', 'DB21.577', 1);
INSERT INTO `wcs_alarm_dic` VALUES (529, '提示报警[208]', 'DB21.580', 1);
INSERT INTO `wcs_alarm_dic` VALUES (530, '提示报警[209]', 'DB21.581', 1);
INSERT INTO `wcs_alarm_dic` VALUES (531, '提示报警[210]', 'DB21.582', 1);
INSERT INTO `wcs_alarm_dic` VALUES (532, '提示报警[211]', 'DB21.583', 1);
INSERT INTO `wcs_alarm_dic` VALUES (533, '提示报警[212]', 'DB21.584', 1);
INSERT INTO `wcs_alarm_dic` VALUES (534, '提示报警[213]', 'DB21.585', 1);
INSERT INTO `wcs_alarm_dic` VALUES (535, '提示报警[214]', 'DB21.586', 1);
INSERT INTO `wcs_alarm_dic` VALUES (536, '提示报警[215]', 'DB21.587', 1);
INSERT INTO `wcs_alarm_dic` VALUES (537, '提示报警[216]', 'DB21.590', 1);
INSERT INTO `wcs_alarm_dic` VALUES (538, '提示报警[217]', 'DB21.591', 1);
INSERT INTO `wcs_alarm_dic` VALUES (539, '提示报警[218]', 'DB21.592', 1);
INSERT INTO `wcs_alarm_dic` VALUES (540, '提示报警[219]', 'DB21.593', 1);
INSERT INTO `wcs_alarm_dic` VALUES (541, '提示报警[220]', 'DB21.594', 1);
INSERT INTO `wcs_alarm_dic` VALUES (542, '提示报警[221]', 'DB21.595', 1);
INSERT INTO `wcs_alarm_dic` VALUES (543, '提示报警[222]', 'DB21.596', 1);
INSERT INTO `wcs_alarm_dic` VALUES (544, '提示报警[223]', 'DB21.597', 1);
INSERT INTO `wcs_alarm_dic` VALUES (545, '提示报警[224]', 'DB21.600', 1);
INSERT INTO `wcs_alarm_dic` VALUES (546, '提示报警[225]', 'DB21.601', 1);
INSERT INTO `wcs_alarm_dic` VALUES (547, '提示报警[226]', 'DB21.602', 1);
INSERT INTO `wcs_alarm_dic` VALUES (548, '提示报警[227]', 'DB21.603', 1);
INSERT INTO `wcs_alarm_dic` VALUES (549, '提示报警[228]', 'DB21.604', 1);
INSERT INTO `wcs_alarm_dic` VALUES (550, '提示报警[229]', 'DB21.605', 1);
INSERT INTO `wcs_alarm_dic` VALUES (551, '提示报警[230]', 'DB21.606', 1);
INSERT INTO `wcs_alarm_dic` VALUES (552, '提示报警[231]', 'DB21.607', 1);
INSERT INTO `wcs_alarm_dic` VALUES (553, '提示报警[232]', 'DB21.610', 1);
INSERT INTO `wcs_alarm_dic` VALUES (554, '提示报警[233]', 'DB21.611', 1);
INSERT INTO `wcs_alarm_dic` VALUES (555, '提示报警[234]', 'DB21.612', 1);
INSERT INTO `wcs_alarm_dic` VALUES (556, '提示报警[235]', 'DB21.613', 1);
INSERT INTO `wcs_alarm_dic` VALUES (557, '提示报警[236]', 'DB21.614', 1);
INSERT INTO `wcs_alarm_dic` VALUES (558, '提示报警[237]', 'DB21.615', 1);
INSERT INTO `wcs_alarm_dic` VALUES (559, '提示报警[238]', 'DB21.616', 1);
INSERT INTO `wcs_alarm_dic` VALUES (560, '提示报警[239]', 'DB21.617', 1);
INSERT INTO `wcs_alarm_dic` VALUES (561, '提示报警[240]', 'DB21.620', 1);
INSERT INTO `wcs_alarm_dic` VALUES (562, '提示报警[241]', 'DB21.621', 1);
INSERT INTO `wcs_alarm_dic` VALUES (563, '提示报警[242]', 'DB21.622', 1);
INSERT INTO `wcs_alarm_dic` VALUES (564, '提示报警[243]', 'DB21.623', 1);
INSERT INTO `wcs_alarm_dic` VALUES (565, '提示报警[244]', 'DB21.624', 1);
INSERT INTO `wcs_alarm_dic` VALUES (566, '提示报警[245]', 'DB21.625', 1);
INSERT INTO `wcs_alarm_dic` VALUES (567, '提示报警[246]', 'DB21.626', 1);
INSERT INTO `wcs_alarm_dic` VALUES (568, '提示报警[247]', 'DB21.627', 1);
INSERT INTO `wcs_alarm_dic` VALUES (569, '提示报警[248]', 'DB21.630', 1);
INSERT INTO `wcs_alarm_dic` VALUES (570, '提示报警[249]', 'DB21.631', 1);
INSERT INTO `wcs_alarm_dic` VALUES (571, '提示报警[250]', 'DB21.632', 1);
INSERT INTO `wcs_alarm_dic` VALUES (572, '提示报警[251]', 'DB21.633', 1);
INSERT INTO `wcs_alarm_dic` VALUES (573, '提示报警[252]', 'DB21.634', 1);
INSERT INTO `wcs_alarm_dic` VALUES (574, '提示报警[253]', 'DB21.635', 1);
INSERT INTO `wcs_alarm_dic` VALUES (575, '提示报警[254]', 'DB21.636', 1);
INSERT INTO `wcs_alarm_dic` VALUES (576, '提示报警[255]', 'DB21.637', 1);
INSERT INTO `wcs_alarm_dic` VALUES (577, '夹爪1夹爪气缸气缸伸出超时报警', 'DB21.640', 1);
INSERT INTO `wcs_alarm_dic` VALUES (578, '面板旋钮未切换成手动状态', 'DB21.641', 1);
INSERT INTO `wcs_alarm_dic` VALUES (579, '急停已按下禁止动作气缸', 'DB21.642', 1);
INSERT INTO `wcs_alarm_dic` VALUES (580, '夹爪1夹爪气缸伸出动作条件3不满足报警', 'DB21.643', 1);
INSERT INTO `wcs_alarm_dic` VALUES (581, '夹爪1夹爪气缸伸出动作条件4不满足报警', 'DB21.644', 1);
INSERT INTO `wcs_alarm_dic` VALUES (582, '夹爪1夹爪气缸伸出动作条件5不满足报警', 'DB21.645', 1);
INSERT INTO `wcs_alarm_dic` VALUES (583, '夹爪1夹爪气缸伸出动作条件6不满足报警', 'DB21.646', 1);
INSERT INTO `wcs_alarm_dic` VALUES (584, '夹爪1夹爪气缸伸出动作条件7不满足报警', 'DB21.647', 1);
INSERT INTO `wcs_alarm_dic` VALUES (585, '夹爪1夹爪气缸伸出动作条件8不满足报警', 'DB21.650', 1);
INSERT INTO `wcs_alarm_dic` VALUES (586, '夹爪1夹爪气缸伸出动作条件9不满足报警', 'DB21.651', 1);
INSERT INTO `wcs_alarm_dic` VALUES (587, '夹爪1夹爪气缸气缸缩回超时报警', 'DB21.652', 1);
INSERT INTO `wcs_alarm_dic` VALUES (588, '面板旋钮未切换成手动状态', 'DB21.653', 1);
INSERT INTO `wcs_alarm_dic` VALUES (589, '急停已按下禁止动作气缸', 'DB21.654', 1);
INSERT INTO `wcs_alarm_dic` VALUES (590, '夹爪1夹爪气缸缩回动作条件3不满足报警', 'DB21.655', 1);
INSERT INTO `wcs_alarm_dic` VALUES (591, '夹爪1夹爪气缸缩回动作条件4不满足报警', 'DB21.656', 1);
INSERT INTO `wcs_alarm_dic` VALUES (592, '夹爪1夹爪气缸缩回动作条件5不满足报警', 'DB21.657', 1);
INSERT INTO `wcs_alarm_dic` VALUES (593, '夹爪1夹爪气缸缩回动作条件6不满足报警', 'DB21.660', 1);
INSERT INTO `wcs_alarm_dic` VALUES (594, '夹爪1夹爪气缸缩回动作条件7不满足报警', 'DB21.661', 1);
INSERT INTO `wcs_alarm_dic` VALUES (595, '夹爪1夹爪气缸缩回动作条件8不满足报警', 'DB21.662', 1);
INSERT INTO `wcs_alarm_dic` VALUES (596, '夹爪1夹爪气缸缩回动作条件9不满足报警', 'DB21.663', 1);
INSERT INTO `wcs_alarm_dic` VALUES (597, '夹爪1夹爪气缸伸出缩回传感器同时有信号报警', 'DB21.664', 1);
INSERT INTO `wcs_alarm_dic` VALUES (598, '夹爪1夹爪气缸伸出缩回传感器同时无信号报警', 'DB21.665', 1);
INSERT INTO `wcs_alarm_dic` VALUES (599, '夹爪1夹爪气缸[22]', 'DB21.666', 1);
INSERT INTO `wcs_alarm_dic` VALUES (600, '夹爪1夹爪气缸[23]', 'DB21.667', 1);
INSERT INTO `wcs_alarm_dic` VALUES (601, '夹爪1夹爪气缸[24]', 'DB21.670', 1);
INSERT INTO `wcs_alarm_dic` VALUES (602, '夹爪1夹爪气缸[25]', 'DB21.671', 1);
INSERT INTO `wcs_alarm_dic` VALUES (603, '夹爪1夹爪气缸[26]', 'DB21.672', 1);
INSERT INTO `wcs_alarm_dic` VALUES (604, '夹爪1夹爪气缸[27]', 'DB21.673', 1);
INSERT INTO `wcs_alarm_dic` VALUES (605, '夹爪1夹爪气缸[28]', 'DB21.674', 1);
INSERT INTO `wcs_alarm_dic` VALUES (606, '夹爪1夹爪气缸[29]', 'DB21.675', 1);
INSERT INTO `wcs_alarm_dic` VALUES (607, '夹爪1夹紧输出后检测到气压不足报警', 'DB21.676', 1);
INSERT INTO `wcs_alarm_dic` VALUES (608, '夹爪1夹爪气缸[31]', 'DB21.677', 1);
INSERT INTO `wcs_alarm_dic` VALUES (609, '夹爪2夹爪气缸气缸伸出超时报警', 'DB21.680', 1);
INSERT INTO `wcs_alarm_dic` VALUES (610, '面板旋钮未切换成手动状态', 'DB21.681', 1);
INSERT INTO `wcs_alarm_dic` VALUES (611, '急停已按下禁止动作气缸', 'DB21.682', 1);
INSERT INTO `wcs_alarm_dic` VALUES (612, '夹爪2夹爪气缸伸出动作条件3不满足报警', 'DB21.683', 1);
INSERT INTO `wcs_alarm_dic` VALUES (613, '夹爪2夹爪气缸伸出动作条件4不满足报警', 'DB21.684', 1);
INSERT INTO `wcs_alarm_dic` VALUES (614, '夹爪2夹爪气缸伸出动作条件5不满足报警', 'DB21.685', 1);
INSERT INTO `wcs_alarm_dic` VALUES (615, '夹爪2夹爪气缸伸出动作条件6不满足报警', 'DB21.686', 1);
INSERT INTO `wcs_alarm_dic` VALUES (616, '夹爪2夹爪气缸伸出动作条件7不满足报警', 'DB21.687', 1);
INSERT INTO `wcs_alarm_dic` VALUES (617, '夹爪2夹爪气缸伸出动作条件8不满足报警', 'DB21.690', 1);
INSERT INTO `wcs_alarm_dic` VALUES (618, '夹爪2夹爪气缸伸出动作条件9不满足报警', 'DB21.691', 1);
INSERT INTO `wcs_alarm_dic` VALUES (619, '夹爪2夹爪气缸气缸缩回超时报警', 'DB21.692', 1);
INSERT INTO `wcs_alarm_dic` VALUES (620, '面板旋钮未切换成手动状态', 'DB21.693', 1);
INSERT INTO `wcs_alarm_dic` VALUES (621, '急停已按下禁止动作气缸', 'DB21.694', 1);
INSERT INTO `wcs_alarm_dic` VALUES (622, '夹爪2夹爪气缸缩回动作条件3不满足报警', 'DB21.695', 1);
INSERT INTO `wcs_alarm_dic` VALUES (623, '夹爪2夹爪气缸缩回动作条件4不满足报警', 'DB21.696', 1);
INSERT INTO `wcs_alarm_dic` VALUES (624, '夹爪2夹爪气缸缩回动作条件5不满足报警', 'DB21.697', 1);
INSERT INTO `wcs_alarm_dic` VALUES (625, '夹爪2夹爪气缸缩回动作条件6不满足报警', 'DB21.700', 1);
INSERT INTO `wcs_alarm_dic` VALUES (626, '夹爪2夹爪气缸缩回动作条件7不满足报警', 'DB21.701', 1);
INSERT INTO `wcs_alarm_dic` VALUES (627, '夹爪2夹爪气缸缩回动作条件8不满足报警', 'DB21.702', 1);
INSERT INTO `wcs_alarm_dic` VALUES (628, '夹爪2夹爪气缸缩回动作条件9不满足报警', 'DB21.703', 1);
INSERT INTO `wcs_alarm_dic` VALUES (629, '夹爪2夹爪气缸伸出缩回传感器同时有信号报警', 'DB21.704', 1);
INSERT INTO `wcs_alarm_dic` VALUES (630, '夹爪2夹爪气缸伸出缩回传感器同时无信号报警', 'DB21.705', 1);
INSERT INTO `wcs_alarm_dic` VALUES (631, '夹爪2夹爪气缸[22]', 'DB21.706', 1);
INSERT INTO `wcs_alarm_dic` VALUES (632, '夹爪2夹爪气缸[23]', 'DB21.707', 1);
INSERT INTO `wcs_alarm_dic` VALUES (633, '夹爪2夹爪气缸[24]', 'DB21.710', 1);
INSERT INTO `wcs_alarm_dic` VALUES (634, '夹爪2夹爪气缸[25]', 'DB21.711', 1);
INSERT INTO `wcs_alarm_dic` VALUES (635, '夹爪2夹爪气缸[26]', 'DB21.712', 1);
INSERT INTO `wcs_alarm_dic` VALUES (636, '夹爪2夹爪气缸[27]', 'DB21.713', 1);
INSERT INTO `wcs_alarm_dic` VALUES (637, '夹爪2夹爪气缸[28]', 'DB21.714', 1);
INSERT INTO `wcs_alarm_dic` VALUES (638, '夹爪2夹爪气缸[29]', 'DB21.715', 1);
INSERT INTO `wcs_alarm_dic` VALUES (639, '夹爪2夹紧输出后检测到气压不足报警', 'DB21.716', 1);
INSERT INTO `wcs_alarm_dic` VALUES (640, '夹爪2夹爪气缸[31]', 'DB21.717', 1);
INSERT INTO `wcs_alarm_dic` VALUES (641, '变距气缸气缸伸出超时报警', 'DB21.720', 1);
INSERT INTO `wcs_alarm_dic` VALUES (642, '面板旋钮未切换成手动状态', 'DB21.721', 1);
INSERT INTO `wcs_alarm_dic` VALUES (643, '急停已按下禁止动作气缸', 'DB21.722', 1);
INSERT INTO `wcs_alarm_dic` VALUES (644, '变距气缸伸出动作条件3不满足报警', 'DB21.723', 1);
INSERT INTO `wcs_alarm_dic` VALUES (645, '变距气缸伸出动作条件4不满足报警', 'DB21.724', 1);
INSERT INTO `wcs_alarm_dic` VALUES (646, '变距气缸伸出动作条件5不满足报警', 'DB21.725', 1);
INSERT INTO `wcs_alarm_dic` VALUES (647, '变距气缸伸出动作条件6不满足报警', 'DB21.726', 1);
INSERT INTO `wcs_alarm_dic` VALUES (648, '变距气缸伸出动作条件7不满足报警', 'DB21.727', 1);
INSERT INTO `wcs_alarm_dic` VALUES (649, '变距气缸伸出动作条件8不满足报警', 'DB21.730', 1);
INSERT INTO `wcs_alarm_dic` VALUES (650, '变距气缸伸出动作条件9不满足报警', 'DB21.731', 1);
INSERT INTO `wcs_alarm_dic` VALUES (651, '变距气缸气缸缩回超时报警', 'DB21.732', 1);
INSERT INTO `wcs_alarm_dic` VALUES (652, '面板旋钮未切换成手动状态', 'DB21.733', 1);
INSERT INTO `wcs_alarm_dic` VALUES (653, '急停已按下禁止动作气缸', 'DB21.734', 1);
INSERT INTO `wcs_alarm_dic` VALUES (654, '变距气缸缩回动作条件3不满足报警', 'DB21.735', 1);
INSERT INTO `wcs_alarm_dic` VALUES (655, '变距气缸缩回动作条件4不满足报警', 'DB21.736', 1);
INSERT INTO `wcs_alarm_dic` VALUES (656, '变距气缸缩回动作条件5不满足报警', 'DB21.737', 1);
INSERT INTO `wcs_alarm_dic` VALUES (657, '变距气缸缩回动作条件6不满足报警', 'DB21.740', 1);
INSERT INTO `wcs_alarm_dic` VALUES (658, '变距气缸缩回动作条件7不满足报警', 'DB21.741', 1);
INSERT INTO `wcs_alarm_dic` VALUES (659, '变距气缸缩回动作条件8不满足报警', 'DB21.742', 1);
INSERT INTO `wcs_alarm_dic` VALUES (660, '变距气缸缩回动作条件9不满足报警', 'DB21.743', 1);
INSERT INTO `wcs_alarm_dic` VALUES (661, '变距气缸伸出缩回传感器同时有信号报警', 'DB21.744', 1);
INSERT INTO `wcs_alarm_dic` VALUES (662, '变距气缸伸出缩回传感器同时无信号报警', 'DB21.745', 1);
INSERT INTO `wcs_alarm_dic` VALUES (663, '变距气缸[22]', 'DB21.746', 1);
INSERT INTO `wcs_alarm_dic` VALUES (664, '变距气缸[23]', 'DB21.747', 1);
INSERT INTO `wcs_alarm_dic` VALUES (665, '变距气缸[24]', 'DB21.750', 1);
INSERT INTO `wcs_alarm_dic` VALUES (666, '变距气缸[25]', 'DB21.751', 1);
INSERT INTO `wcs_alarm_dic` VALUES (667, '变距气缸[26]', 'DB21.752', 1);
INSERT INTO `wcs_alarm_dic` VALUES (668, '变距气缸[27]', 'DB21.753', 1);
INSERT INTO `wcs_alarm_dic` VALUES (669, '变距气缸[28]', 'DB21.754', 1);
INSERT INTO `wcs_alarm_dic` VALUES (670, '变距气缸[29]', 'DB21.755', 1);
INSERT INTO `wcs_alarm_dic` VALUES (671, '变距气缸[30]', 'DB21.756', 1);
INSERT INTO `wcs_alarm_dic` VALUES (672, '变距气缸[31]', 'DB21.757', 1);
INSERT INTO `wcs_alarm_dic` VALUES (673, '扫码气缸伸出超时报警', 'DB21.760', 1);
INSERT INTO `wcs_alarm_dic` VALUES (674, '面板旋钮未切换成手动状态', 'DB21.761', 1);
INSERT INTO `wcs_alarm_dic` VALUES (675, '急停已按下禁止动作气缸', 'DB21.762', 1);
INSERT INTO `wcs_alarm_dic` VALUES (676, '扫码气缸伸出动作条件3不满足报警', 'DB21.763', 1);
INSERT INTO `wcs_alarm_dic` VALUES (677, '扫码气缸伸出动作条件4不满足报警', 'DB21.764', 1);
INSERT INTO `wcs_alarm_dic` VALUES (678, '扫码气缸伸出动作条件5不满足报警', 'DB21.765', 1);
INSERT INTO `wcs_alarm_dic` VALUES (679, '扫码气缸伸出动作条件6不满足报警', 'DB21.766', 1);
INSERT INTO `wcs_alarm_dic` VALUES (680, '扫码气缸伸出动作条件7不满足报警', 'DB21.767', 1);
INSERT INTO `wcs_alarm_dic` VALUES (681, '扫码气缸伸出动作条件8不满足报警', 'DB21.770', 1);
INSERT INTO `wcs_alarm_dic` VALUES (682, '扫码气缸伸出动作条件9不满足报警', 'DB21.771', 1);
INSERT INTO `wcs_alarm_dic` VALUES (683, '扫码气缸缩回超时报警', 'DB21.772', 1);
INSERT INTO `wcs_alarm_dic` VALUES (684, '面板旋钮未切换成手动状态', 'DB21.773', 1);
INSERT INTO `wcs_alarm_dic` VALUES (685, '急停已按下禁止动作气缸', 'DB21.774', 1);
INSERT INTO `wcs_alarm_dic` VALUES (686, '扫码气缸缩回动作条件3不满足报警', 'DB21.775', 1);
INSERT INTO `wcs_alarm_dic` VALUES (687, '扫码气缸缩回动作条件4不满足报警', 'DB21.776', 1);
INSERT INTO `wcs_alarm_dic` VALUES (688, '扫码气缸缩回动作条件5不满足报警', 'DB21.777', 1);
INSERT INTO `wcs_alarm_dic` VALUES (689, '扫码气缸缩回动作条件6不满足报警', 'DB21.780', 1);
INSERT INTO `wcs_alarm_dic` VALUES (690, '扫码气缸缩回动作条件7不满足报警', 'DB21.781', 1);
INSERT INTO `wcs_alarm_dic` VALUES (691, '扫码气缸缩回动作条件8不满足报警', 'DB21.782', 1);
INSERT INTO `wcs_alarm_dic` VALUES (692, '扫码气缸缩回动作条件9不满足报警', 'DB21.783', 1);
INSERT INTO `wcs_alarm_dic` VALUES (693, '扫码气缸伸出缩回传感器同时有信号报警', 'DB21.784', 1);
INSERT INTO `wcs_alarm_dic` VALUES (694, '扫码气缸伸出缩回传感器同时无信号报警', 'DB21.785', 1);
INSERT INTO `wcs_alarm_dic` VALUES (695, '786', 'DB21.786', 1);
INSERT INTO `wcs_alarm_dic` VALUES (696, '787', 'DB21.787', 1);
INSERT INTO `wcs_alarm_dic` VALUES (697, '790', 'DB21.790', 1);
INSERT INTO `wcs_alarm_dic` VALUES (698, '791', 'DB21.791', 1);
INSERT INTO `wcs_alarm_dic` VALUES (699, '792', 'DB21.792', 1);
INSERT INTO `wcs_alarm_dic` VALUES (700, '793', 'DB21.793', 1);
INSERT INTO `wcs_alarm_dic` VALUES (701, '794', 'DB21.794', 1);
INSERT INTO `wcs_alarm_dic` VALUES (702, '795', 'DB21.795', 1);
INSERT INTO `wcs_alarm_dic` VALUES (703, '796', 'DB21.796', 1);
INSERT INTO `wcs_alarm_dic` VALUES (704, '797', 'DB21.797', 1);
INSERT INTO `wcs_alarm_dic` VALUES (705, '气缸5[0]', 'DB21.800', 1);
INSERT INTO `wcs_alarm_dic` VALUES (706, '气缸5[1]', 'DB21.801', 1);
INSERT INTO `wcs_alarm_dic` VALUES (707, '气缸5[2]', 'DB21.802', 1);
INSERT INTO `wcs_alarm_dic` VALUES (708, '气缸5[3]', 'DB21.803', 1);
INSERT INTO `wcs_alarm_dic` VALUES (709, '气缸5[4]', 'DB21.804', 1);
INSERT INTO `wcs_alarm_dic` VALUES (710, '气缸5[5]', 'DB21.805', 1);
INSERT INTO `wcs_alarm_dic` VALUES (711, '气缸5[6]', 'DB21.806', 1);
INSERT INTO `wcs_alarm_dic` VALUES (712, '气缸5[7]', 'DB21.807', 1);
INSERT INTO `wcs_alarm_dic` VALUES (713, '气缸5[8]', 'DB21.810', 1);
INSERT INTO `wcs_alarm_dic` VALUES (714, '气缸5[9]', 'DB21.811', 1);
INSERT INTO `wcs_alarm_dic` VALUES (715, '气缸5[10]', 'DB21.812', 1);
INSERT INTO `wcs_alarm_dic` VALUES (716, '气缸5[11]', 'DB21.813', 1);
INSERT INTO `wcs_alarm_dic` VALUES (717, '气缸5[12]', 'DB21.814', 1);
INSERT INTO `wcs_alarm_dic` VALUES (718, '气缸5[13]', 'DB21.815', 1);
INSERT INTO `wcs_alarm_dic` VALUES (719, '气缸5[14]', 'DB21.816', 1);
INSERT INTO `wcs_alarm_dic` VALUES (720, '气缸5[15]', 'DB21.817', 1);
INSERT INTO `wcs_alarm_dic` VALUES (721, '气缸5[16]', 'DB21.820', 1);
INSERT INTO `wcs_alarm_dic` VALUES (722, '气缸5[17]', 'DB21.821', 1);
INSERT INTO `wcs_alarm_dic` VALUES (723, '气缸5[18]', 'DB21.822', 1);
INSERT INTO `wcs_alarm_dic` VALUES (724, '气缸5[19]', 'DB21.823', 1);
INSERT INTO `wcs_alarm_dic` VALUES (725, '气缸5[20]', 'DB21.824', 1);
INSERT INTO `wcs_alarm_dic` VALUES (726, '气缸5[21]', 'DB21.825', 1);
INSERT INTO `wcs_alarm_dic` VALUES (727, '气缸5[22]', 'DB21.826', 1);
INSERT INTO `wcs_alarm_dic` VALUES (728, '气缸5[23]', 'DB21.827', 1);
INSERT INTO `wcs_alarm_dic` VALUES (729, '气缸5[24]', 'DB21.830', 1);
INSERT INTO `wcs_alarm_dic` VALUES (730, '气缸5[25]', 'DB21.831', 1);
INSERT INTO `wcs_alarm_dic` VALUES (731, '气缸5[26]', 'DB21.832', 1);
INSERT INTO `wcs_alarm_dic` VALUES (732, '气缸5[27]', 'DB21.833', 1);
INSERT INTO `wcs_alarm_dic` VALUES (733, '气缸5[28]', 'DB21.834', 1);
INSERT INTO `wcs_alarm_dic` VALUES (734, '气缸5[29]', 'DB21.835', 1);
INSERT INTO `wcs_alarm_dic` VALUES (735, '气缸5[30]', 'DB21.836', 1);
INSERT INTO `wcs_alarm_dic` VALUES (736, '气缸5[31]', 'DB21.837', 1);
INSERT INTO `wcs_alarm_dic` VALUES (737, '气缸6[0]', 'DB21.840', 1);
INSERT INTO `wcs_alarm_dic` VALUES (738, '气缸6[1]', 'DB21.841', 1);
INSERT INTO `wcs_alarm_dic` VALUES (739, '气缸6[2]', 'DB21.842', 1);
INSERT INTO `wcs_alarm_dic` VALUES (740, '气缸6[3]', 'DB21.843', 1);
INSERT INTO `wcs_alarm_dic` VALUES (741, '气缸6[4]', 'DB21.844', 1);
INSERT INTO `wcs_alarm_dic` VALUES (742, '气缸6[5]', 'DB21.845', 1);
INSERT INTO `wcs_alarm_dic` VALUES (743, '气缸6[6]', 'DB21.846', 1);
INSERT INTO `wcs_alarm_dic` VALUES (744, '气缸6[7]', 'DB21.847', 1);
INSERT INTO `wcs_alarm_dic` VALUES (745, '气缸6[8]', 'DB21.850', 1);
INSERT INTO `wcs_alarm_dic` VALUES (746, '气缸6[9]', 'DB21.851', 1);
INSERT INTO `wcs_alarm_dic` VALUES (747, '气缸6[10]', 'DB21.852', 1);
INSERT INTO `wcs_alarm_dic` VALUES (748, '气缸6[11]', 'DB21.853', 1);
INSERT INTO `wcs_alarm_dic` VALUES (749, '气缸6[12]', 'DB21.854', 1);
INSERT INTO `wcs_alarm_dic` VALUES (750, '气缸6[13]', 'DB21.855', 1);
INSERT INTO `wcs_alarm_dic` VALUES (751, '气缸6[14]', 'DB21.856', 1);
INSERT INTO `wcs_alarm_dic` VALUES (752, '气缸6[15]', 'DB21.857', 1);
INSERT INTO `wcs_alarm_dic` VALUES (753, '气缸6[16]', 'DB21.860', 1);
INSERT INTO `wcs_alarm_dic` VALUES (754, '气缸6[17]', 'DB21.861', 1);
INSERT INTO `wcs_alarm_dic` VALUES (755, '气缸6[18]', 'DB21.862', 1);
INSERT INTO `wcs_alarm_dic` VALUES (756, '气缸6[19]', 'DB21.863', 1);
INSERT INTO `wcs_alarm_dic` VALUES (757, '气缸6[20]', 'DB21.864', 1);
INSERT INTO `wcs_alarm_dic` VALUES (758, '气缸6[21]', 'DB21.865', 1);
INSERT INTO `wcs_alarm_dic` VALUES (759, '气缸6[22]', 'DB21.866', 1);
INSERT INTO `wcs_alarm_dic` VALUES (760, '气缸6[23]', 'DB21.867', 1);
INSERT INTO `wcs_alarm_dic` VALUES (761, '气缸6[24]', 'DB21.870', 1);
INSERT INTO `wcs_alarm_dic` VALUES (762, '气缸6[25]', 'DB21.871', 1);
INSERT INTO `wcs_alarm_dic` VALUES (763, '气缸6[26]', 'DB21.872', 1);
INSERT INTO `wcs_alarm_dic` VALUES (764, '气缸6[27]', 'DB21.873', 1);
INSERT INTO `wcs_alarm_dic` VALUES (765, '气缸6[28]', 'DB21.874', 1);
INSERT INTO `wcs_alarm_dic` VALUES (766, '气缸6[29]', 'DB21.875', 1);
INSERT INTO `wcs_alarm_dic` VALUES (767, '气缸6[30]', 'DB21.876', 1);
INSERT INTO `wcs_alarm_dic` VALUES (768, '气缸6[31]', 'DB21.877', 1);
INSERT INTO `wcs_alarm_dic` VALUES (769, '气缸7[0]', 'DB21.880', 1);
INSERT INTO `wcs_alarm_dic` VALUES (770, '气缸7[1]', 'DB21.881', 1);
INSERT INTO `wcs_alarm_dic` VALUES (771, '气缸7[2]', 'DB21.882', 1);
INSERT INTO `wcs_alarm_dic` VALUES (772, '气缸7[3]', 'DB21.883', 1);
INSERT INTO `wcs_alarm_dic` VALUES (773, '气缸7[4]', 'DB21.884', 1);
INSERT INTO `wcs_alarm_dic` VALUES (774, '气缸7[5]', 'DB21.885', 1);
INSERT INTO `wcs_alarm_dic` VALUES (775, '气缸7[6]', 'DB21.886', 1);
INSERT INTO `wcs_alarm_dic` VALUES (776, '气缸7[7]', 'DB21.887', 1);
INSERT INTO `wcs_alarm_dic` VALUES (777, '气缸7[8]', 'DB21.890', 1);
INSERT INTO `wcs_alarm_dic` VALUES (778, '气缸7[9]', 'DB21.891', 1);
INSERT INTO `wcs_alarm_dic` VALUES (779, '气缸7[10]', 'DB21.892', 1);
INSERT INTO `wcs_alarm_dic` VALUES (780, '气缸7[11]', 'DB21.893', 1);
INSERT INTO `wcs_alarm_dic` VALUES (781, '气缸7[12]', 'DB21.894', 1);
INSERT INTO `wcs_alarm_dic` VALUES (782, '气缸7[13]', 'DB21.895', 1);
INSERT INTO `wcs_alarm_dic` VALUES (783, '气缸7[14]', 'DB21.896', 1);
INSERT INTO `wcs_alarm_dic` VALUES (784, '气缸7[15]', 'DB21.897', 1);
INSERT INTO `wcs_alarm_dic` VALUES (785, '气缸7[16]', 'DB21.900', 1);
INSERT INTO `wcs_alarm_dic` VALUES (786, '气缸7[17]', 'DB21.901', 1);
INSERT INTO `wcs_alarm_dic` VALUES (787, '气缸7[18]', 'DB21.902', 1);
INSERT INTO `wcs_alarm_dic` VALUES (788, '气缸7[19]', 'DB21.903', 1);
INSERT INTO `wcs_alarm_dic` VALUES (789, '气缸7[20]', 'DB21.904', 1);
INSERT INTO `wcs_alarm_dic` VALUES (790, '气缸7[21]', 'DB21.905', 1);
INSERT INTO `wcs_alarm_dic` VALUES (791, '气缸7[22]', 'DB21.906', 1);
INSERT INTO `wcs_alarm_dic` VALUES (792, '气缸7[23]', 'DB21.907', 1);
INSERT INTO `wcs_alarm_dic` VALUES (793, '气缸7[24]', 'DB21.910', 1);
INSERT INTO `wcs_alarm_dic` VALUES (794, '气缸7[25]', 'DB21.911', 1);
INSERT INTO `wcs_alarm_dic` VALUES (795, '气缸7[26]', 'DB21.912', 1);
INSERT INTO `wcs_alarm_dic` VALUES (796, '气缸7[27]', 'DB21.913', 1);
INSERT INTO `wcs_alarm_dic` VALUES (797, '气缸7[28]', 'DB21.914', 1);
INSERT INTO `wcs_alarm_dic` VALUES (798, '气缸7[29]', 'DB21.915', 1);
INSERT INTO `wcs_alarm_dic` VALUES (799, '气缸7[30]', 'DB21.916', 1);
INSERT INTO `wcs_alarm_dic` VALUES (800, '气缸7[31]', 'DB21.917', 1);
INSERT INTO `wcs_alarm_dic` VALUES (801, '气缸8[0]', 'DB21.920', 1);
INSERT INTO `wcs_alarm_dic` VALUES (802, '气缸8[1]', 'DB21.921', 1);
INSERT INTO `wcs_alarm_dic` VALUES (803, '气缸8[2]', 'DB21.922', 1);
INSERT INTO `wcs_alarm_dic` VALUES (804, '气缸8[3]', 'DB21.923', 1);
INSERT INTO `wcs_alarm_dic` VALUES (805, '气缸8[4]', 'DB21.924', 1);
INSERT INTO `wcs_alarm_dic` VALUES (806, '气缸8[5]', 'DB21.925', 1);
INSERT INTO `wcs_alarm_dic` VALUES (807, '气缸8[6]', 'DB21.926', 1);
INSERT INTO `wcs_alarm_dic` VALUES (808, '气缸8[7]', 'DB21.927', 1);
INSERT INTO `wcs_alarm_dic` VALUES (809, '气缸8[8]', 'DB21.930', 1);
INSERT INTO `wcs_alarm_dic` VALUES (810, '气缸8[9]', 'DB21.931', 1);
INSERT INTO `wcs_alarm_dic` VALUES (811, '气缸8[10]', 'DB21.932', 1);
INSERT INTO `wcs_alarm_dic` VALUES (812, '气缸8[11]', 'DB21.933', 1);
INSERT INTO `wcs_alarm_dic` VALUES (813, '气缸8[12]', 'DB21.934', 1);
INSERT INTO `wcs_alarm_dic` VALUES (814, '气缸8[13]', 'DB21.935', 1);
INSERT INTO `wcs_alarm_dic` VALUES (815, '气缸8[14]', 'DB21.936', 1);
INSERT INTO `wcs_alarm_dic` VALUES (816, '气缸8[15]', 'DB21.937', 1);
INSERT INTO `wcs_alarm_dic` VALUES (817, '气缸8[16]', 'DB21.940', 1);
INSERT INTO `wcs_alarm_dic` VALUES (818, '气缸8[17]', 'DB21.941', 1);
INSERT INTO `wcs_alarm_dic` VALUES (819, '气缸8[18]', 'DB21.942', 1);
INSERT INTO `wcs_alarm_dic` VALUES (820, '气缸8[19]', 'DB21.943', 1);
INSERT INTO `wcs_alarm_dic` VALUES (821, '气缸8[20]', 'DB21.944', 1);
INSERT INTO `wcs_alarm_dic` VALUES (822, '气缸8[21]', 'DB21.945', 1);
INSERT INTO `wcs_alarm_dic` VALUES (823, '气缸8[22]', 'DB21.946', 1);
INSERT INTO `wcs_alarm_dic` VALUES (824, '气缸8[23]', 'DB21.947', 1);
INSERT INTO `wcs_alarm_dic` VALUES (825, '气缸8[24]', 'DB21.950', 1);
INSERT INTO `wcs_alarm_dic` VALUES (826, '气缸8[25]', 'DB21.951', 1);
INSERT INTO `wcs_alarm_dic` VALUES (827, '气缸8[26]', 'DB21.952', 1);
INSERT INTO `wcs_alarm_dic` VALUES (828, '气缸8[27]', 'DB21.953', 1);
INSERT INTO `wcs_alarm_dic` VALUES (829, '气缸8[28]', 'DB21.954', 1);
INSERT INTO `wcs_alarm_dic` VALUES (830, '气缸8[29]', 'DB21.955', 1);
INSERT INTO `wcs_alarm_dic` VALUES (831, '气缸8[30]', 'DB21.956', 1);
INSERT INTO `wcs_alarm_dic` VALUES (832, '气缸8[31]', 'DB21.957', 1);
INSERT INTO `wcs_alarm_dic` VALUES (833, '气缸9[0]', 'DB21.960', 1);
INSERT INTO `wcs_alarm_dic` VALUES (834, '气缸9[1]', 'DB21.961', 1);
INSERT INTO `wcs_alarm_dic` VALUES (835, '气缸9[2]', 'DB21.962', 1);
INSERT INTO `wcs_alarm_dic` VALUES (836, '气缸9[3]', 'DB21.963', 1);
INSERT INTO `wcs_alarm_dic` VALUES (837, '气缸9[4]', 'DB21.964', 1);
INSERT INTO `wcs_alarm_dic` VALUES (838, '气缸9[5]', 'DB21.965', 1);
INSERT INTO `wcs_alarm_dic` VALUES (839, '气缸9[6]', 'DB21.966', 1);
INSERT INTO `wcs_alarm_dic` VALUES (840, '气缸9[7]', 'DB21.967', 1);
INSERT INTO `wcs_alarm_dic` VALUES (841, '气缸9[8]', 'DB21.970', 1);
INSERT INTO `wcs_alarm_dic` VALUES (842, '气缸9[9]', 'DB21.971', 1);
INSERT INTO `wcs_alarm_dic` VALUES (843, '气缸9[10]', 'DB21.972', 1);
INSERT INTO `wcs_alarm_dic` VALUES (844, '气缸9[11]', 'DB21.973', 1);
INSERT INTO `wcs_alarm_dic` VALUES (845, '气缸9[12]', 'DB21.974', 1);
INSERT INTO `wcs_alarm_dic` VALUES (846, '气缸9[13]', 'DB21.975', 1);
INSERT INTO `wcs_alarm_dic` VALUES (847, '气缸9[14]', 'DB21.976', 1);
INSERT INTO `wcs_alarm_dic` VALUES (848, '气缸9[15]', 'DB21.977', 1);
INSERT INTO `wcs_alarm_dic` VALUES (849, '气缸9[16]', 'DB21.980', 1);
INSERT INTO `wcs_alarm_dic` VALUES (850, '气缸9[17]', 'DB21.981', 1);
INSERT INTO `wcs_alarm_dic` VALUES (851, '气缸9[18]', 'DB21.982', 1);
INSERT INTO `wcs_alarm_dic` VALUES (852, '气缸9[19]', 'DB21.983', 1);
INSERT INTO `wcs_alarm_dic` VALUES (853, '气缸9[20]', 'DB21.984', 1);
INSERT INTO `wcs_alarm_dic` VALUES (854, '气缸9[21]', 'DB21.985', 1);
INSERT INTO `wcs_alarm_dic` VALUES (855, '气缸9[22]', 'DB21.986', 1);
INSERT INTO `wcs_alarm_dic` VALUES (856, '气缸9[23]', 'DB21.987', 1);
INSERT INTO `wcs_alarm_dic` VALUES (857, '气缸9[24]', 'DB21.990', 1);
INSERT INTO `wcs_alarm_dic` VALUES (858, '气缸9[25]', 'DB21.991', 1);
INSERT INTO `wcs_alarm_dic` VALUES (859, '气缸9[26]', 'DB21.992', 1);
INSERT INTO `wcs_alarm_dic` VALUES (860, '气缸9[27]', 'DB21.993', 1);
INSERT INTO `wcs_alarm_dic` VALUES (861, '气缸9[28]', 'DB21.994', 1);
INSERT INTO `wcs_alarm_dic` VALUES (862, '气缸9[29]', 'DB21.995', 1);
INSERT INTO `wcs_alarm_dic` VALUES (863, '气缸9[30]', 'DB21.996', 1);
INSERT INTO `wcs_alarm_dic` VALUES (864, '气缸9[31]', 'DB21.997', 1);
INSERT INTO `wcs_alarm_dic` VALUES (865, '气缸10[0]', 'DB21.1000', 1);
INSERT INTO `wcs_alarm_dic` VALUES (866, '气缸10[1]', 'DB21.1001', 1);
INSERT INTO `wcs_alarm_dic` VALUES (867, '气缸10[2]', 'DB21.1002', 1);
INSERT INTO `wcs_alarm_dic` VALUES (868, '气缸10[3]', 'DB21.1003', 1);
INSERT INTO `wcs_alarm_dic` VALUES (869, '气缸10[4]', 'DB21.1004', 1);
INSERT INTO `wcs_alarm_dic` VALUES (870, '气缸10[5]', 'DB21.1005', 1);
INSERT INTO `wcs_alarm_dic` VALUES (871, '气缸10[6]', 'DB21.1006', 1);
INSERT INTO `wcs_alarm_dic` VALUES (872, '气缸10[7]', 'DB21.1007', 1);
INSERT INTO `wcs_alarm_dic` VALUES (873, '气缸10[8]', 'DB21.1010', 1);
INSERT INTO `wcs_alarm_dic` VALUES (874, '气缸10[9]', 'DB21.1011', 1);
INSERT INTO `wcs_alarm_dic` VALUES (875, '气缸10[10]', 'DB21.1012', 1);
INSERT INTO `wcs_alarm_dic` VALUES (876, '气缸10[11]', 'DB21.1013', 1);
INSERT INTO `wcs_alarm_dic` VALUES (877, '气缸10[12]', 'DB21.1014', 1);
INSERT INTO `wcs_alarm_dic` VALUES (878, '气缸10[13]', 'DB21.1015', 1);
INSERT INTO `wcs_alarm_dic` VALUES (879, '气缸10[14]', 'DB21.1016', 1);
INSERT INTO `wcs_alarm_dic` VALUES (880, '气缸10[15]', 'DB21.1017', 1);
INSERT INTO `wcs_alarm_dic` VALUES (881, '气缸10[16]', 'DB21.1020', 1);
INSERT INTO `wcs_alarm_dic` VALUES (882, '气缸10[17]', 'DB21.1021', 1);
INSERT INTO `wcs_alarm_dic` VALUES (883, '气缸10[18]', 'DB21.1022', 1);
INSERT INTO `wcs_alarm_dic` VALUES (884, '气缸10[19]', 'DB21.1023', 1);
INSERT INTO `wcs_alarm_dic` VALUES (885, '气缸10[20]', 'DB21.1024', 1);
INSERT INTO `wcs_alarm_dic` VALUES (886, '气缸10[21]', 'DB21.1025', 1);
INSERT INTO `wcs_alarm_dic` VALUES (887, '气缸10[22]', 'DB21.1026', 1);
INSERT INTO `wcs_alarm_dic` VALUES (888, '气缸10[23]', 'DB21.1027', 1);
INSERT INTO `wcs_alarm_dic` VALUES (889, '气缸10[24]', 'DB21.1030', 1);
INSERT INTO `wcs_alarm_dic` VALUES (890, '气缸10[25]', 'DB21.1031', 1);
INSERT INTO `wcs_alarm_dic` VALUES (891, '气缸10[26]', 'DB21.1032', 1);
INSERT INTO `wcs_alarm_dic` VALUES (892, '气缸10[27]', 'DB21.1033', 1);
INSERT INTO `wcs_alarm_dic` VALUES (893, '气缸10[28]', 'DB21.1034', 1);
INSERT INTO `wcs_alarm_dic` VALUES (894, '气缸10[29]', 'DB21.1035', 1);
INSERT INTO `wcs_alarm_dic` VALUES (895, '气缸10[30]', 'DB21.1036', 1);
INSERT INTO `wcs_alarm_dic` VALUES (896, '气缸10[31]', 'DB21.1037', 1);
INSERT INTO `wcs_alarm_dic` VALUES (897, '放料前夹爪1下方检测到电池', 'DB21.1040', 1);
INSERT INTO `wcs_alarm_dic` VALUES (898, '放料前夹爪1未检测到电池报错', 'DB21.1041', 1);
INSERT INTO `wcs_alarm_dic` VALUES (899, '放料前夹爪1夹爪未夹紧', 'DB21.1042', 1);
INSERT INTO `wcs_alarm_dic` VALUES (900, '放料后夹爪1检测到电池报错', 'DB21.1043', 1);
INSERT INTO `wcs_alarm_dic` VALUES (901, '放料后夹爪1夹爪未打开', 'DB21.1044', 1);
INSERT INTO `wcs_alarm_dic` VALUES (902, '放料后夹爪1下方未检测到电池', 'DB21.1045', 1);
INSERT INTO `wcs_alarm_dic` VALUES (903, '1046', 'DB21.1046', 1);
INSERT INTO `wcs_alarm_dic` VALUES (904, '1047', 'DB21.1047', 1);
INSERT INTO `wcs_alarm_dic` VALUES (905, '1050', 'DB21.1050', 1);
INSERT INTO `wcs_alarm_dic` VALUES (906, '1051', 'DB21.1051', 1);
INSERT INTO `wcs_alarm_dic` VALUES (907, '放料前夹爪2下方检测到电池', 'DB21.1052', 1);
INSERT INTO `wcs_alarm_dic` VALUES (908, '放料前夹爪2未检测到电池报错', 'DB21.1053', 1);
INSERT INTO `wcs_alarm_dic` VALUES (909, '放料前夹爪2夹爪未夹紧', 'DB21.1054', 1);
INSERT INTO `wcs_alarm_dic` VALUES (910, '放料后夹爪2检测到电池报错', 'DB21.1055', 1);
INSERT INTO `wcs_alarm_dic` VALUES (911, '放料后夹爪2夹爪未打开', 'DB21.1056', 1);
INSERT INTO `wcs_alarm_dic` VALUES (912, '放料后夹爪2下方未检测到电池', 'DB21.1057', 1);
INSERT INTO `wcs_alarm_dic` VALUES (913, '1060', 'DB21.1060', 1);
INSERT INTO `wcs_alarm_dic` VALUES (914, '1061', 'DB21.1061', 1);
INSERT INTO `wcs_alarm_dic` VALUES (915, '1062', 'DB21.1062', 1);
INSERT INTO `wcs_alarm_dic` VALUES (916, '1063', 'DB21.1063', 1);
INSERT INTO `wcs_alarm_dic` VALUES (917, '1064', 'DB21.1064', 1);
INSERT INTO `wcs_alarm_dic` VALUES (918, '1065', 'DB21.1065', 1);
INSERT INTO `wcs_alarm_dic` VALUES (919, '1066', 'DB21.1066', 1);
INSERT INTO `wcs_alarm_dic` VALUES (920, '1067', 'DB21.1067', 1);
INSERT INTO `wcs_alarm_dic` VALUES (921, '1070', 'DB21.1070', 1);
INSERT INTO `wcs_alarm_dic` VALUES (922, '提示：夹爪1移位请求超时', 'DB21.1071', 1);
INSERT INTO `wcs_alarm_dic` VALUES (923, '提示：夹爪2移位请求超时', 'DB21.1072', 1);
INSERT INTO `wcs_alarm_dic` VALUES (924, '提示：收到定位请求超时', 'DB21.1073', 1);
INSERT INTO `wcs_alarm_dic` VALUES (925, '提示：到达目标上方超时', 'DB21.1074', 1);
INSERT INTO `wcs_alarm_dic` VALUES (926, '提示：到达目标位置超时', 'DB21.1075', 1);
INSERT INTO `wcs_alarm_dic` VALUES (927, '提示：离开完成超时', 'DB21.1076', 1);
INSERT INTO `wcs_alarm_dic` VALUES (928, '提示：位置号返回错误', 'DB21.1077', 1);
INSERT INTO `wcs_alarm_dic` VALUES (929, '放料前夹爪1下方检测到电池', 'DB21.1080', 1);
INSERT INTO `wcs_alarm_dic` VALUES (930, '放料前夹爪1未检测到电池报错', 'DB21.1081', 1);
INSERT INTO `wcs_alarm_dic` VALUES (931, '放料前夹爪1夹爪未夹紧', 'DB21.1082', 1);
INSERT INTO `wcs_alarm_dic` VALUES (932, '放料后夹爪1检测到电池报错', 'DB21.1083', 1);
INSERT INTO `wcs_alarm_dic` VALUES (933, '放料后夹爪1夹爪未打开', 'DB21.1084', 1);
INSERT INTO `wcs_alarm_dic` VALUES (934, '放料后夹爪1下方未检测到电池', 'DB21.1085', 1);
INSERT INTO `wcs_alarm_dic` VALUES (935, '1086', 'DB21.1086', 1);
INSERT INTO `wcs_alarm_dic` VALUES (936, '1087', 'DB21.1087', 1);
INSERT INTO `wcs_alarm_dic` VALUES (937, '1090', 'DB21.1090', 1);
INSERT INTO `wcs_alarm_dic` VALUES (938, '1091', 'DB21.1091', 1);
INSERT INTO `wcs_alarm_dic` VALUES (939, '放料前夹爪2下方检测到电池', 'DB21.1092', 1);
INSERT INTO `wcs_alarm_dic` VALUES (940, '放料前夹爪2未检测到电池报错', 'DB21.1093', 1);
INSERT INTO `wcs_alarm_dic` VALUES (941, '放料前夹爪2夹爪未夹紧', 'DB21.1094', 1);
INSERT INTO `wcs_alarm_dic` VALUES (942, '放料后夹爪2检测到电池报错', 'DB21.1095', 1);
INSERT INTO `wcs_alarm_dic` VALUES (943, '放料后夹爪2夹爪未打开', 'DB21.1096', 1);
INSERT INTO `wcs_alarm_dic` VALUES (944, '放料后夹爪2下方未检测到电池', 'DB21.1097', 1);
INSERT INTO `wcs_alarm_dic` VALUES (945, '1100', 'DB21.1100', 1);
INSERT INTO `wcs_alarm_dic` VALUES (946, '1101', 'DB21.1101', 1);
INSERT INTO `wcs_alarm_dic` VALUES (947, '1102', 'DB21.1102', 1);
INSERT INTO `wcs_alarm_dic` VALUES (948, '1103', 'DB21.1103', 1);
INSERT INTO `wcs_alarm_dic` VALUES (949, '1104', 'DB21.1104', 1);
INSERT INTO `wcs_alarm_dic` VALUES (950, '1105', 'DB21.1105', 1);
INSERT INTO `wcs_alarm_dic` VALUES (951, '1106', 'DB21.1106', 1);
INSERT INTO `wcs_alarm_dic` VALUES (952, '1107', 'DB21.1107', 1);
INSERT INTO `wcs_alarm_dic` VALUES (953, '1110', 'DB21.1110', 1);
INSERT INTO `wcs_alarm_dic` VALUES (954, '提示：夹爪1移位请求超时', 'DB21.1111', 1);
INSERT INTO `wcs_alarm_dic` VALUES (955, '提示：夹爪2移位请求超时', 'DB21.1112', 1);
INSERT INTO `wcs_alarm_dic` VALUES (956, '提示：收到定位请求超时', 'DB21.1113', 1);
INSERT INTO `wcs_alarm_dic` VALUES (957, '提示：到达目标上方超时', 'DB21.1114', 1);
INSERT INTO `wcs_alarm_dic` VALUES (958, '提示：到达目标位置超时', 'DB21.1115', 1);
INSERT INTO `wcs_alarm_dic` VALUES (959, '提示：离开完成超时', 'DB21.1116', 1);
INSERT INTO `wcs_alarm_dic` VALUES (960, '提示：位置号返回错误', 'DB21.1117', 1);
INSERT INTO `wcs_alarm_dic` VALUES (961, '放料前夹爪1下方检测到电池', 'DB21.1120', 1);
INSERT INTO `wcs_alarm_dic` VALUES (962, '放料前夹爪1未检测到电池报错', 'DB21.1121', 1);
INSERT INTO `wcs_alarm_dic` VALUES (963, '放料前夹爪1夹爪未夹紧', 'DB21.1122', 1);
INSERT INTO `wcs_alarm_dic` VALUES (964, '放料后夹爪1检测到电池报错', 'DB21.1123', 1);
INSERT INTO `wcs_alarm_dic` VALUES (965, '放料后夹爪1夹爪未打开', 'DB21.1124', 1);
INSERT INTO `wcs_alarm_dic` VALUES (966, '放料后夹爪1下方未检测到电池', 'DB21.1125', 1);
INSERT INTO `wcs_alarm_dic` VALUES (967, '1126', 'DB21.1126', 1);
INSERT INTO `wcs_alarm_dic` VALUES (968, '1127', 'DB21.1127', 1);
INSERT INTO `wcs_alarm_dic` VALUES (969, '1130', 'DB21.1130', 1);
INSERT INTO `wcs_alarm_dic` VALUES (970, '1131', 'DB21.1131', 1);
INSERT INTO `wcs_alarm_dic` VALUES (971, '放料前夹爪2下方检测到电池', 'DB21.1132', 1);
INSERT INTO `wcs_alarm_dic` VALUES (972, '放料前夹爪2未检测到电池报错', 'DB21.1133', 1);
INSERT INTO `wcs_alarm_dic` VALUES (973, '放料前夹爪2夹爪未夹紧', 'DB21.1134', 1);
INSERT INTO `wcs_alarm_dic` VALUES (974, '放料后夹爪2检测到电池报错', 'DB21.1135', 1);
INSERT INTO `wcs_alarm_dic` VALUES (975, '放料后夹爪2夹爪未打开', 'DB21.1136', 1);
INSERT INTO `wcs_alarm_dic` VALUES (976, '放料后夹爪2下方未检测到电池', 'DB21.1137', 1);
INSERT INTO `wcs_alarm_dic` VALUES (977, '1140', 'DB21.1140', 1);
INSERT INTO `wcs_alarm_dic` VALUES (978, '1141', 'DB21.1141', 1);
INSERT INTO `wcs_alarm_dic` VALUES (979, '1142', 'DB21.1142', 1);
INSERT INTO `wcs_alarm_dic` VALUES (980, '1143', 'DB21.1143', 1);
INSERT INTO `wcs_alarm_dic` VALUES (981, '1144', 'DB21.1144', 1);
INSERT INTO `wcs_alarm_dic` VALUES (982, '1145', 'DB21.1145', 1);
INSERT INTO `wcs_alarm_dic` VALUES (983, '1146', 'DB21.1146', 1);
INSERT INTO `wcs_alarm_dic` VALUES (984, '1147', 'DB21.1147', 1);
INSERT INTO `wcs_alarm_dic` VALUES (985, '1150', 'DB21.1150', 1);
INSERT INTO `wcs_alarm_dic` VALUES (986, '提示：夹爪1移位请求超时', 'DB21.1151', 1);
INSERT INTO `wcs_alarm_dic` VALUES (987, '提示：夹爪2移位请求超时', 'DB21.1152', 1);
INSERT INTO `wcs_alarm_dic` VALUES (988, '提示：收到定位请求超时', 'DB21.1153', 1);
INSERT INTO `wcs_alarm_dic` VALUES (989, '提示：到达目标上方超时', 'DB21.1154', 1);
INSERT INTO `wcs_alarm_dic` VALUES (990, '提示：到达目标位置超时', 'DB21.1155', 1);
INSERT INTO `wcs_alarm_dic` VALUES (991, '提示：离开完成超时', 'DB21.1156', 1);
INSERT INTO `wcs_alarm_dic` VALUES (992, '提示：位置号返回错误', 'DB21.1157', 1);
INSERT INTO `wcs_alarm_dic` VALUES (993, '取料前夹爪1检测到电池报错', 'DB21.1160', 1);
INSERT INTO `wcs_alarm_dic` VALUES (994, '取料前夹爪1夹爪未打开', 'DB21.1161', 1);
INSERT INTO `wcs_alarm_dic` VALUES (995, '取料前夹爪1下方未检测到电池', 'DB21.1162', 1);
INSERT INTO `wcs_alarm_dic` VALUES (996, '取料后夹爪1未检测到电池报错', 'DB21.1163', 1);
INSERT INTO `wcs_alarm_dic` VALUES (997, '取料后夹爪1夹爪未夹紧', 'DB21.1164', 1);
INSERT INTO `wcs_alarm_dic` VALUES (998, '取料后夹爪1下方检测到电池', 'DB21.1165', 1);
INSERT INTO `wcs_alarm_dic` VALUES (999, '夹爪1下降后未检测到电池', 'DB21.1166', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1000, '夹爪1移位请求超时', 'DB21.1167', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1001, '复测位_取[8]', 'DB21.1170', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1002, '复测位_取[9]', 'DB21.1171', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1003, '复测位_取[10]', 'DB21.1172', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1004, '复测位_取[11]', 'DB21.1173', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1005, '复测位_取[12]', 'DB21.1174', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1006, '夹爪1移位请求超时', 'DB21.1175', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1007, '夹爪2移位请求超时', 'DB21.1176', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1008, '取料前夹爪2检测到电池报错', 'DB21.1177', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1009, '取料前夹爪2夹爪未打开', 'DB21.1180', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1010, '取料前夹爪2下方未检测到电池', 'DB21.1181', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1011, '取料后夹爪2未检测到电池报错', 'DB21.1182', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1012, '取料后夹爪2夹爪未夹紧', 'DB21.1183', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1013, '取料后夹爪2下方检测到电池', 'DB21.1184', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1014, '夹爪2下降后未检测到电池', 'DB21.1185', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1015, '夹爪2移位请求超时', 'DB21.1186', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1016, '复测位_取[23]', 'DB21.1187', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1017, '复测位_取[24]', 'DB21.1190', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1018, '复测位_取[25]', 'DB21.1191', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1019, '复测位_取[26]', 'DB21.1192', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1020, '收到定位请求超时', 'DB21.1193', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1021, '到达目标上方超时', 'DB21.1194', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1022, '到达目标位置超时', 'DB21.1195', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1023, '离开完成超时', 'DB21.1196', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1024, '位置号返回错误', 'DB21.1197', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1025, '放料前夹爪1下方检测到电池', 'DB21.1200', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1026, '放料前夹爪1未检测到电池报错', 'DB21.1201', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1027, '放料前夹爪1夹爪未夹紧', 'DB21.1202', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1028, '放料后夹爪1检测到电池报错', 'DB21.1203', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1029, '放料后夹爪1夹爪未打开', 'DB21.1204', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1030, '放料后夹爪1下方未检测到电池', 'DB21.1205', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1031, '复测位_放[6]', 'DB21.1206', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1032, '夹爪1移位请求超时', 'DB21.1207', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1033, '复测位_放[8]', 'DB21.1210', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1034, '复测位_放[9]', 'DB21.1211', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1035, '复测位_放[10]', 'DB21.1212', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1036, '复测位_放[11]', 'DB21.1213', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1037, '复测位_放[12]', 'DB21.1214', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1038, '夹爪1移位请求超时', 'DB21.1215', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1039, '夹爪2移位请求超时', 'DB21.1216', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1040, '放料前夹爪2下方检测到电池', 'DB21.1217', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1041, '放料前夹爪2未检测到电池报错', 'DB21.1220', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1042, '放料前夹爪2夹爪未夹紧', 'DB21.1221', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1043, '放料后夹爪2检测到电池报错', 'DB21.1222', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1044, '放料后夹爪2夹爪未打开', 'DB21.1223', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1045, '放料后夹爪2下方未检测到电池', 'DB21.1224', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1046, '复测位_放[21]', 'DB21.1225', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1047, '夹爪2移位请求超时', 'DB21.1226', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1048, '复测位_放[23]', 'DB21.1227', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1049, '复测位_放[24]', 'DB21.1230', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1050, '复测位_放[25]', 'DB21.1231', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1051, '复测位_放[26]', 'DB21.1232', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1052, '收到定位请求超时', 'DB21.1233', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1053, '到达目标上方超时', 'DB21.1234', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1054, '到达目标位置超时', 'DB21.1235', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1055, '离开完成超时', 'DB21.1236', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1056, '位置号返回错误', 'DB21.1237', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1057, '放料前夹爪1下方检测到电池', 'DB21.1240', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1058, '放料前夹爪1未检测到电池报错', 'DB21.1241', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1059, '放料前夹爪1夹爪未夹紧', 'DB21.1242', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1060, '放料后夹爪1检测到电池报错', 'DB21.1243', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1061, '放料后夹爪1夹爪未打开', 'DB21.1244', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1062, '放料后夹爪1下方未检测到电池', 'DB21.1245', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1063, 'NG拉带[6]', 'DB21.1246', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1064, '夹爪1移位请求超时', 'DB21.1247', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1065, 'NG拉带[8]', 'DB21.1250', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1066, 'NG拉带[9]', 'DB21.1251', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1067, '放料前夹爪2下方检测到电池', 'DB21.1252', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1068, '放料前夹爪2未检测到电池报错', 'DB21.1253', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1069, '放料前夹爪2夹爪未夹紧', 'DB21.1254', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1070, '放料后夹爪2检测到电池报错', 'DB21.1255', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1071, '放料后夹爪2夹爪未打开', 'DB21.1256', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1072, '放料后夹爪2下方未检测到电池', 'DB21.1257', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1073, '1260', 'DB21.1260', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1074, '1261', 'DB21.1261', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1075, '1262', 'DB21.1262', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1076, '1263', 'DB21.1263', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1077, '1264', 'DB21.1264', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1078, '1265', 'DB21.1265', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1079, '1266', 'DB21.1266', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1080, '1267', 'DB21.1267', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1081, '1270', 'DB21.1270', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1082, '提示：夹爪1移位请求超时', 'DB21.1271', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1083, '提示：夹爪2移位请求超时', 'DB21.1272', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1084, '提示：收到定位请求超时', 'DB21.1273', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1085, '提示：到达目标上方超时', 'DB21.1274', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1086, '提示：到达目标位置超时', 'DB21.1275', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1087, '提示：离开完成超时', 'DB21.1276', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1088, '提示：位置号返回错误', 'DB21.1277', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1089, 'E99拉带[0]', 'DB21.1280', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1090, 'E99拉带[1]', 'DB21.1281', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1091, 'E99拉带[2]', 'DB21.1282', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1092, 'E99拉带[3]', 'DB21.1283', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1093, 'E99拉带[4]', 'DB21.1284', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1094, 'E99拉带[5]', 'DB21.1285', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1095, 'E99拉带[6]', 'DB21.1286', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1096, 'E99拉带[7]', 'DB21.1287', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1097, 'E99拉带[8]', 'DB21.1290', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1098, 'E99拉带[9]', 'DB21.1291', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1099, 'E99拉带[10]', 'DB21.1292', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1100, 'E99拉带[11]', 'DB21.1293', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1101, 'E99拉带[12]', 'DB21.1294', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1102, 'E99拉带[13]', 'DB21.1295', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1103, 'E99拉带[14]', 'DB21.1296', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1104, 'E99拉带[15]', 'DB21.1297', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1105, 'E99拉带[16]', 'DB21.1300', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1106, 'E99拉带[17]', 'DB21.1301', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1107, 'E99拉带[18]', 'DB21.1302', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1108, 'E99拉带[19]', 'DB21.1303', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1109, 'E99拉带[20]', 'DB21.1304', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1110, 'E99拉带[21]', 'DB21.1305', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1111, 'E99拉带[22]', 'DB21.1306', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1112, 'E99拉带[23]', 'DB21.1307', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1113, 'E99拉带[24]', 'DB21.1310', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1114, 'E99拉带[25]', 'DB21.1311', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1115, 'E99拉带[26]', 'DB21.1312', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1116, 'E99拉带[27]', 'DB21.1313', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1117, 'E99拉带[28]', 'DB21.1314', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1118, 'E99拉带[29]', 'DB21.1315', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1119, 'E99拉带[30]', 'DB21.1316', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1120, 'E99拉带[31]', 'DB21.1317', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1121, '取料前夹爪1检测到电池报错', 'DB21.1320', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1122, '取料前夹爪1夹爪未打开', 'DB21.1321', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1123, '取料前夹爪1下方未检测到电池', 'DB21.1322', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1124, '取料后夹爪1未检测到电池报错', 'DB21.1323', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1125, '取料后夹爪1夹爪未夹紧', 'DB21.1324', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1126, '取料后夹爪1下方检测到电池', 'DB21.1325', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1127, '夹爪1下降后未检测到电池', 'DB21.1326', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1128, '1327', 'DB21.1327', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1129, '1330', 'DB21.1330', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1130, '1331', 'DB21.1331', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1131, '取料前夹爪2检测到电池报错', 'DB21.1332', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1132, '取料前夹爪2夹爪未打开', 'DB21.1333', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1133, '取料前夹爪2下方未检测到电池', 'DB21.1334', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1134, '取料后夹爪2未检测到电池报错', 'DB21.1335', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1135, '取料后夹爪2夹爪未夹紧', 'DB21.1336', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1136, '取料后夹爪2下方检测到电池', 'DB21.1337', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1137, '夹爪2下降后未检测到电池', 'DB21.1340', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1138, '1341', 'DB21.1341', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1139, '1342', 'DB21.1342', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1140, '1343', 'DB21.1343', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1141, '1344', 'DB21.1344', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1142, '1345', 'DB21.1345', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1143, '1346', 'DB21.1346', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1144, '1347', 'DB21.1347', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1145, '1350', 'DB21.1350', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1146, '提示：夹爪1移位请求超时', 'DB21.1351', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1147, '提示：夹爪2移位请求超时', 'DB21.1352', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1148, '提示：收到定位请求超时', 'DB21.1353', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1149, '提示：到达目标上方超时', 'DB21.1354', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1150, '提示：到达目标位置超时', 'DB21.1355', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1151, '提示：离开完成超时', 'DB21.1356', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1152, '提示：位置号返回错误', 'DB21.1357', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1153, '备用1[0]', 'DB21.1360', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1154, '备用1[1]', 'DB21.1361', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1155, '备用1[2]', 'DB21.1362', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1156, '备用1[3]', 'DB21.1363', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1157, '备用1[4]', 'DB21.1364', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1158, '备用1[5]', 'DB21.1365', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1159, '备用1[6]', 'DB21.1366', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1160, '备用1[7]', 'DB21.1367', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1161, '备用1[8]', 'DB21.1370', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1162, '备用1[9]', 'DB21.1371', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1163, '备用1[10]', 'DB21.1372', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1164, '备用1[11]', 'DB21.1373', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1165, '备用1[12]', 'DB21.1374', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1166, '备用1[13]', 'DB21.1375', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1167, '备用1[14]', 'DB21.1376', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1168, '备用1[15]', 'DB21.1377', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1169, '备用1[16]', 'DB21.1380', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1170, '备用1[17]', 'DB21.1381', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1171, '备用1[18]', 'DB21.1382', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1172, '备用1[19]', 'DB21.1383', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1173, '备用1[20]', 'DB21.1384', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1174, '备用1[21]', 'DB21.1385', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1175, '备用1[22]', 'DB21.1386', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1176, '备用1[23]', 'DB21.1387', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1177, '备用1[24]', 'DB21.1390', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1178, '备用1[25]', 'DB21.1391', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1179, '备用1[26]', 'DB21.1392', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1180, '备用1[27]', 'DB21.1393', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1181, '备用1[28]', 'DB21.1394', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1182, '备用1[29]', 'DB21.1395', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1183, '备用1[30]', 'DB21.1396', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1184, '备用1[31]', 'DB21.1397', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1185, '备用2[0]', 'DB21.1400', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1186, '备用2[1]', 'DB21.1401', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1187, '备用2[2]', 'DB21.1402', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1188, '备用2[3]', 'DB21.1403', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1189, '备用2[4]', 'DB21.1404', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1190, '备用2[5]', 'DB21.1405', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1191, '备用2[6]', 'DB21.1406', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1192, '备用2[7]', 'DB21.1407', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1193, '备用2[8]', 'DB21.1410', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1194, '备用2[9]', 'DB21.1411', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1195, '备用2[10]', 'DB21.1412', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1196, '备用2[11]', 'DB21.1413', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1197, '备用2[12]', 'DB21.1414', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1198, '备用2[13]', 'DB21.1415', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1199, '备用2[14]', 'DB21.1416', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1200, '备用2[15]', 'DB21.1417', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1201, '备用2[16]', 'DB21.1420', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1202, '备用2[17]', 'DB21.1421', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1203, '备用2[18]', 'DB21.1422', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1204, '备用2[19]', 'DB21.1423', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1205, '备用2[20]', 'DB21.1424', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1206, '备用2[21]', 'DB21.1425', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1207, '备用2[22]', 'DB21.1426', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1208, '备用2[23]', 'DB21.1427', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1209, '备用2[24]', 'DB21.1430', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1210, '备用2[25]', 'DB21.1431', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1211, '备用2[26]', 'DB21.1432', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1212, '备用2[27]', 'DB21.1433', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1213, '备用2[28]', 'DB21.1434', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1214, '备用2[29]', 'DB21.1435', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1215, '备用2[30]', 'DB21.1436', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1216, '备用2[31]', 'DB21.1437', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1217, '1901工位拆组盘前物流线反馈托盘电池有无感应器1异常', 'DB21.1440', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1218, '1901工位拆组盘前物流线反馈托盘电池有无感应器2异常', 'DB21.1441', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1219, '1901工位拆组盘前物流线反馈托盘电池有无感应器3异常', 'DB21.1442', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1220, '1901工位机器人拆组盘中物流线断开了拆组请求信号', 'DB21.1443', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1221, '1901工位机器人拆组盘中物流线断开了有无盘信号', 'DB21.1444', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1222, '1901工位机器人拆组盘中物流线断开了顶升到位信号', 'DB21.1445', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1223, '1901工位拆组完成后物流线反馈托盘电池超高感应器异常', 'DB21.1446', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1224, '1901工位拆组完成后物流线反馈托盘电池有无感应器异常', 'DB21.1447', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1225, '1901工位机器人拆组工位记忆有托盘，物流线未给有盘信号', 'DB21.1450', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1226, '1901工位机器人拆组盘中信号异常冲突报警', 'DB21.1451', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1227, '1901工位机器人拆组盘中物流线工位突然报警或人为切到手动模式', 'DB21.1452', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1228, '1453', 'DB21.1453', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1229, '1454', 'DB21.1454', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1230, '1455', 'DB21.1455', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1231, '1456', 'DB21.1456', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1232, '1457', 'DB21.1457', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1233, '提示：1901工位PC扫码超时', 'DB21.1460', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1234, '提示：1901工位PC扫码失败，请到上位机处理', 'DB21.1461', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1235, '提示：1901工位等待物流线托盘就绪给允许拆组盘信号', 'DB21.1462', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1236, '提示：1901工位等待物流线给顶升到位和有无盘信号', 'DB21.1463', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1237, '提示：1901工位PC绑盘超时', 'DB21.1464', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1238, '提示：1901工位等待物流线允许出盘', 'DB21.1465', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1239, '提示：1901工位物流线允许出盘信号未复位', 'DB21.1466', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1240, '提示：1901工位拆组盘物流交互流程初始化条件不足', 'DB21.1467', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1241, '提示：1901工位物流线拆组盘工位不在自动状态或有报警', 'DB21.1470', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1242, '1471', 'DB21.1471', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1243, '1472', 'DB21.1472', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1244, '1473', 'DB21.1473', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1245, '1474', 'DB21.1474', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1246, '1475', 'DB21.1475', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1247, '1476', 'DB21.1476', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1248, '1477', 'DB21.1477', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1249, '1902工位拆组盘前物流线反馈托盘电池有无感应器1异常', 'DB21.1480', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1250, '1902工位拆组盘前物流线反馈托盘电池有无感应器2异常', 'DB21.1481', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1251, '1902工位拆组盘前物流线反馈托盘电池有无感应器3异常', 'DB21.1482', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1252, '1902工位机器人拆组盘中物流线断开了拆组请求信号', 'DB21.1483', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1253, '1902工位机器人拆组盘中物流线断开了有无盘信号', 'DB21.1484', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1254, '1902工位机器人拆组盘中物流线断开了顶升到位信号', 'DB21.1485', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1255, '1902工位拆组完成后物流线反馈托盘电池超高感应器异常', 'DB21.1486', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1256, '1902工位拆组完成后物流线反馈托盘电池有无感应器异常', 'DB21.1487', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1257, '1902工位机器人拆组工位记忆有托盘，物流线未给有盘信号', 'DB21.1490', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1258, '1902工位机器人拆组盘中信号异常冲突报警', 'DB21.1491', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1259, '1902工位机器人拆组盘中物流线工位突然报警或人为切到手动模式', 'DB21.1492', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1260, '1493', 'DB21.1493', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1261, '1494', 'DB21.1494', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1262, '1495', 'DB21.1495', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1263, '1496', 'DB21.1496', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1264, '1497', 'DB21.1497', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1265, '提示：1902工位PC扫码超时', 'DB21.1500', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1266, '提示：1902工位PC扫码失败，请到上位机处理', 'DB21.1501', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1267, '提示：1902工位等待物流线托盘就绪给允许拆组盘信号', 'DB21.1502', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1268, '提示：1902工位等待物流线给顶升到位和有无盘信号', 'DB21.1503', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1269, '提示：1902工位PC绑盘超时', 'DB21.1504', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1270, '提示：1902工位等待物流线允许出盘', 'DB21.1505', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1271, '提示：1902工位物流线允许出盘信号未复位', 'DB21.1506', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1272, '提示：1902工位拆组盘物流交互流程初始化条件不足', 'DB21.1507', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1273, '提示：1902工位物流线拆组盘工位不在自动状态或有报警', 'DB21.1510', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1274, '1511', 'DB21.1511', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1275, '1512', 'DB21.1512', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1276, '1513', 'DB21.1513', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1277, '1514', 'DB21.1514', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1278, '1515', 'DB21.1515', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1279, '1516', 'DB21.1516', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1280, '1517', 'DB21.1517', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1281, '1520', 'DB21.1520', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1282, '1521', 'DB21.1521', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1283, '1522', 'DB21.1522', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1284, '1523', 'DB21.1523', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1285, '1524', 'DB21.1524', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1286, '1525', 'DB21.1525', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1287, '1526', 'DB21.1526', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1288, '1527', 'DB21.1527', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1289, '1530', 'DB21.1530', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1290, '1531', 'DB21.1531', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1291, '1532', 'DB21.1532', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1292, '1533', 'DB21.1533', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1293, '1534', 'DB21.1534', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1294, '1535', 'DB21.1535', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1295, '1536', 'DB21.1536', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1296, '1537', 'DB21.1537', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1297, '1540', 'DB21.1540', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1298, '1541', 'DB21.1541', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1299, '1542', 'DB21.1542', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1300, '1543', 'DB21.1543', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1301, '1544', 'DB21.1544', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1302, '1545', 'DB21.1545', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1303, '1546', 'DB21.1546', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1304, '1547', 'DB21.1547', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1305, '1550', 'DB21.1550', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1306, '1551', 'DB21.1551', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1307, '1552', 'DB21.1552', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1308, '1553', 'DB21.1553', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1309, '1554', 'DB21.1554', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1310, '1555', 'DB21.1555', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1311, '1556', 'DB21.1556', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1312, '1557', 'DB21.1557', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1313, 'A004拉带无安全条件，禁止手动', 'DB21.1560', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1314, 'A004拉带不在手动状态，禁止手动', 'DB21.1561', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1315, 'A004拉带不在手动状态，禁止清除数据', 'DB21.1562', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1316, 'A004拉带入口有电池无感应', 'DB21.1563', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1317, 'A004拉带入口无电池有感应', 'DB21.1564', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1318, 'A004拉带出料防叠传感器未触发', 'DB21.1565', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1319, 'A004拉带入口处无记忆，防叠检测异常', 'DB21.1566', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1320, 'A004拉带出口电池追尾报警', 'DB21.1567', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1321, '1570', 'DB21.1570', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1322, '1571', 'DB21.1571', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1323, 'A004拉带变频器有报警', 'DB21.1572', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1324, 'A004拉带扭矩超限报警', 'DB21.1573', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1325, '1574', 'DB21.1574', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1326, '1575', 'DB21.1575', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1327, '1576', 'DB21.1576', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1328, '1577', 'DB21.1577', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1329, '提示_A004拉带满料请人工取走电池', 'DB21.1580', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1330, '1581', 'DB21.1581', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1331, '1582', 'DB21.1582', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1332, '1583', 'DB21.1583', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1333, '1584', 'DB21.1584', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1334, '1585', 'DB21.1585', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1335, '1586', 'DB21.1586', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1336, '1587', 'DB21.1587', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1337, '1590', 'DB21.1590', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1338, '1591', 'DB21.1591', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1339, '1592', 'DB21.1592', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1340, '1593', 'DB21.1593', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1341, '1594', 'DB21.1594', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1342, '1595', 'DB21.1595', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1343, '1596', 'DB21.1596', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1344, '1597', 'DB21.1597', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1345, '拉带5[0]', 'DB21.1600', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1346, '拉带5[1]', 'DB21.1601', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1347, '拉带5[2]', 'DB21.1602', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1348, '拉带5[3]', 'DB21.1603', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1349, '拉带5[4]', 'DB21.1604', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1350, '拉带5[5]', 'DB21.1605', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1351, '拉带5[6]', 'DB21.1606', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1352, '拉带5[7]', 'DB21.1607', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1353, '拉带5[8]', 'DB21.1610', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1354, '拉带5[9]', 'DB21.1611', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1355, '拉带5[10]', 'DB21.1612', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1356, '拉带5[11]', 'DB21.1613', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1357, '拉带5[12]', 'DB21.1614', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1358, '拉带5[13]', 'DB21.1615', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1359, '拉带5[14]', 'DB21.1616', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1360, '拉带5[15]', 'DB21.1617', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1361, '拉带5[16]', 'DB21.1620', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1362, '拉带5[17]', 'DB21.1621', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1363, '拉带5[18]', 'DB21.1622', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1364, '拉带5[19]', 'DB21.1623', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1365, '拉带5[20]', 'DB21.1624', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1366, '拉带5[21]', 'DB21.1625', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1367, '拉带5[22]', 'DB21.1626', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1368, '拉带5[23]', 'DB21.1627', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1369, '拉带5[24]', 'DB21.1630', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1370, '拉带5[25]', 'DB21.1631', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1371, '拉带5[26]', 'DB21.1632', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1372, '拉带5[27]', 'DB21.1633', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1373, '拉带5[28]', 'DB21.1634', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1374, '拉带5[29]', 'DB21.1635', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1375, '拉带5[30]', 'DB21.1636', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1376, '拉带5[31]', 'DB21.1637', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1377, '拉带6[0]', 'DB21.1640', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1378, '拉带6[1]', 'DB21.1641', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1379, '拉带6[2]', 'DB21.1642', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1380, '拉带6[3]', 'DB21.1643', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1381, '拉带6[4]', 'DB21.1644', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1382, '拉带6[5]', 'DB21.1645', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1383, '拉带6[6]', 'DB21.1646', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1384, '拉带6[7]', 'DB21.1647', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1385, '拉带6[8]', 'DB21.1650', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1386, '拉带6[9]', 'DB21.1651', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1387, '拉带6[10]', 'DB21.1652', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1388, '拉带6[11]', 'DB21.1653', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1389, '拉带6[12]', 'DB21.1654', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1390, '拉带6[13]', 'DB21.1655', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1391, '拉带6[14]', 'DB21.1656', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1392, '拉带6[15]', 'DB21.1657', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1393, '拉带6[16]', 'DB21.1660', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1394, '拉带6[17]', 'DB21.1661', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1395, '拉带6[18]', 'DB21.1662', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1396, '拉带6[19]', 'DB21.1663', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1397, '拉带6[20]', 'DB21.1664', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1398, '拉带6[21]', 'DB21.1665', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1399, '拉带6[22]', 'DB21.1666', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1400, '拉带6[23]', 'DB21.1667', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1401, '拉带6[24]', 'DB21.1670', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1402, '拉带6[25]', 'DB21.1671', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1403, '拉带6[26]', 'DB21.1672', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1404, '拉带6[27]', 'DB21.1673', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1405, '拉带6[28]', 'DB21.1674', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1406, '拉带6[29]', 'DB21.1675', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1407, '拉带6[30]', 'DB21.1676', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1408, '拉带6[31]', 'DB21.1677', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1409, '1680', 'DB21.1680', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1410, 'A001拉带不在手动状态，禁止手动', 'DB21.1681', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1411, 'A001拉带不在手动状态，禁止清除数据', 'DB21.1682', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1412, 'A001拉带当前流程应无电池感应', 'DB21.1683', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1413, 'A001拉带当前流程应有电池感应', 'DB21.1684', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1414, 'A001防追尾传感器未触发报警', 'DB21.1685', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1415, '1686', 'DB21.1686', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1416, 'A001拉带进料超时', 'DB21.1687', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1417, 'A001拉带电池发生了错位或追尾，请人工检查', 'DB21.1690', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1418, '1691', 'DB21.1691', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1419, 'A001拉带变频器有报警', 'DB21.1692', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1420, 'A001拉带扭矩超限报警', 'DB21.1693', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1421, '1694', 'DB21.1694', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1422, '1695', 'DB21.1695', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1423, '1696', 'DB21.1696', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1424, '1697', 'DB21.1697', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1425, '1697', 'DB21.1700', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1426, '提示_A001拉带前站回复完成确认超时', 'DB21.1701', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1427, '1702', 'DB21.1702', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1428, '1703', 'DB21.1703', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1429, '1704', 'DB21.1704', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1430, '1705', 'DB21.1705', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1431, '1706', 'DB21.1706', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1432, '1707', 'DB21.1707', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1433, '1710', 'DB21.1710', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1434, '1711', 'DB21.1711', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1435, '1712', 'DB21.1712', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1436, '1713', 'DB21.1713', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1437, '1714', 'DB21.1714', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1438, '1715', 'DB21.1715', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1439, '1716', 'DB21.1716', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1440, '1717', 'DB21.1717', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1441, '1720', 'DB21.1720', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1442, 'A002拉带不在手动状态，禁止手动', 'DB21.1721', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1443, 'A002拉带不在手动状态，禁止清除数据', 'DB21.1722', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1444, 'A002拉带当前流程应该无电池记忆', 'DB21.1723', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1445, 'A002拉带当前流程应无电池感应', 'DB21.1724', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1446, 'A002拉带当前流程应有电池感应', 'DB21.1725', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1447, 'A002拉带进料时本站和前站都同时检测到', 'DB21.1726', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1448, 'A002拉带进料超时', 'DB21.1727', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1449, 'A002防追尾传感器未触发报警', 'DB21.1730', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1450, 'A002电池发生了错位或追尾，请人工检查', 'DB21.1731', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1451, 'A002拉带变频器有报警', 'DB21.1732', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1452, 'A002拉带扭矩超限报警', 'DB21.1733', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1453, '1734', 'DB21.1734', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1454, '1735', 'DB21.1735', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1455, '1736', 'DB21.1736', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1456, '1737', 'DB21.1737', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1457, '提示_A002拉带前站回复完成确认超时', 'DB21.1740', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1458, '提示_A002拉带上位机回复扫码结果超时', 'DB21.1741', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1459, '1742', 'DB21.1742', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1460, '1743', 'DB21.1743', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1461, '1744', 'DB21.1744', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1462, '1745', 'DB21.1745', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1463, '1746', 'DB21.1746', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1464, '1747', 'DB21.1747', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1465, '1750', 'DB21.1750', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1466, '1751', 'DB21.1751', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1467, '1752', 'DB21.1752', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1468, '1753', 'DB21.1753', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1469, '1754', 'DB21.1754', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1470, '1755', 'DB21.1755', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1471, '1756', 'DB21.1756', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1472, '1757', 'DB21.1757', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1473, 'A003拉带无安全条件，禁止手动', 'DB21.1760', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1474, 'A003拉带不在手动状态，禁止手动', 'DB21.1761', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1475, 'A003拉带不在手动状态，禁止清除数据', 'DB21.1762', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1476, 'A003拉带当前流程应无电池感应', 'DB21.1763', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1477, 'A003拉带当前流程应无电池记忆', 'DB21.1764', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1478, 'A003拉带防追尾传感器未触发报警', 'DB21.1765', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1479, 'A003拉带进料时本站和前站都同时检测到', 'DB21.1766', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1480, 'A003拉带进料超时', 'DB21.1767', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1481, 'A003拉带发生了追尾报警', 'DB21.1770', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1482, 'A003拉带当前流程应有电池感应', 'DB21.1771', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1483, 'A003拉带变频器有报警', 'DB21.1772', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1484, 'A003拉带扭矩超限报警', 'DB21.1773', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1485, '1774', 'DB21.1774', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1486, '1775', 'DB21.1775', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1487, '1776', 'DB21.1776', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1488, '1777', 'DB21.1777', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1489, '提示_A003拉带前站回复完成确认超时', 'DB21.1780', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1490, '提示_A003拉带上位机回复移位请求超时', 'DB21.1781', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1491, '1782', 'DB21.1782', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1492, '1783', 'DB21.1783', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1493, '1784', 'DB21.1784', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1494, '1785', 'DB21.1785', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1495, '1786', 'DB21.1786', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1496, '1787', 'DB21.1787', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1497, '1790', 'DB21.1790', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1498, '1791', 'DB21.1791', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1499, '1792', 'DB21.1792', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1500, '1793', 'DB21.1793', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1501, '1794', 'DB21.1794', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1502, '1795', 'DB21.1795', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1503, '1796', 'DB21.1796', 1);
INSERT INTO `wcs_alarm_dic` VALUES (1504, '1797', 'DB21.1797', 1);

-- ----------------------------
-- Table structure for wcs_alarm_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_alarm_h`;
CREATE TABLE `wcs_alarm_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int NOT NULL,
  `AlarmID` int NULL DEFAULT NULL,
  `AlarmInfo` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SignalDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `DBLocation` int NULL DEFAULT NULL,
  `StartFlag` int NULL DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int NULL DEFAULT NULL,
  `StartTime` datetime NULL DEFAULT NULL,
  `EndTime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 182 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of wcs_alarm_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_clear
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_clear`;
CREATE TABLE `wcs_autoocv_clear`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `MeanValue` float NULL DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_clear
-- ----------------------------
INSERT INTO `wcs_autoocv_clear` VALUES (1, 1, 0, -0.0002, 0, 'OK', '2025-06-30 09:12:02');
INSERT INTO `wcs_autoocv_clear` VALUES (2, 2, 0, -0.0004, 0, 'OK', '2025-06-30 09:12:04');
INSERT INTO `wcs_autoocv_clear` VALUES (3, 3, 0, 0.0001, 0, 'OK', '2025-06-30 09:12:06');
INSERT INTO `wcs_autoocv_clear` VALUES (4, 4, 0, 0, 0, 'OK', '2025-06-30 09:12:09');
INSERT INTO `wcs_autoocv_clear` VALUES (5, 5, 0, 0, 0, 'OK', '2025-06-30 09:12:11');
INSERT INTO `wcs_autoocv_clear` VALUES (6, 6, 0, 0.0001, 0, 'OK', '2025-06-30 09:12:13');
INSERT INTO `wcs_autoocv_clear` VALUES (7, 7, 0, 0, 0, 'OK', '2025-06-30 09:12:15');
INSERT INTO `wcs_autoocv_clear` VALUES (8, 8, 0, 0, 0, 'OK', '2025-06-30 09:12:18');
INSERT INTO `wcs_autoocv_clear` VALUES (9, 9, 0, 0.0001, 0, 'OK', '2025-06-30 09:12:20');
INSERT INTO `wcs_autoocv_clear` VALUES (10, 10, 0, 0, 0, 'OK', '2025-06-30 09:12:22');
INSERT INTO `wcs_autoocv_clear` VALUES (11, 11, 0, 0, 0, 'OK', '2025-06-30 09:12:24');
INSERT INTO `wcs_autoocv_clear` VALUES (12, 12, 0, -0.0002, 0, 'OK', '2025-06-30 09:12:27');
INSERT INTO `wcs_autoocv_clear` VALUES (13, 13, 0, -0.0001, 0, 'OK', '2025-06-30 09:12:29');
INSERT INTO `wcs_autoocv_clear` VALUES (14, 14, 0, -0.0001, 0, 'OK', '2025-06-30 09:12:31');
INSERT INTO `wcs_autoocv_clear` VALUES (15, 15, 0, -0.0001, 0, 'OK', '2025-06-30 09:12:33');
INSERT INTO `wcs_autoocv_clear` VALUES (16, 16, 0, 0.0002, 0, 'OK', '2025-06-30 09:12:36');
INSERT INTO `wcs_autoocv_clear` VALUES (17, 17, 0, 0, 0, 'OK', '2025-06-30 09:12:38');
INSERT INTO `wcs_autoocv_clear` VALUES (18, 18, 0, 0, 0, 'OK', '2025-06-30 09:12:40');
INSERT INTO `wcs_autoocv_clear` VALUES (19, 19, 0, 0, 0, 'OK', '2025-06-30 09:12:42');
INSERT INTO `wcs_autoocv_clear` VALUES (20, 20, 0, -0.0002, 0, 'OK', '2025-06-30 09:12:45');
INSERT INTO `wcs_autoocv_clear` VALUES (21, 21, 0, -0.0003, 0, 'OK', '2025-06-30 09:12:47');
INSERT INTO `wcs_autoocv_clear` VALUES (22, 22, 0, -0.0002, 0, 'OK', '2025-06-30 09:12:49');
INSERT INTO `wcs_autoocv_clear` VALUES (23, 23, 0, -0.0001, 0, 'OK', '2025-06-30 09:12:51');
INSERT INTO `wcs_autoocv_clear` VALUES (24, 24, 0, 0, 0, 'OK', '2025-06-30 09:12:54');
INSERT INTO `wcs_autoocv_clear` VALUES (25, 25, 0, 0, 0, 'OK', '2025-06-30 09:12:56');
INSERT INTO `wcs_autoocv_clear` VALUES (26, 26, 0, 0.0003, 0, 'OK', '2025-06-30 09:12:58');
INSERT INTO `wcs_autoocv_clear` VALUES (27, 27, 0, 0.0002, 0, 'OK', '2025-06-30 09:13:00');
INSERT INTO `wcs_autoocv_clear` VALUES (28, 28, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:03');
INSERT INTO `wcs_autoocv_clear` VALUES (29, 29, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:05');
INSERT INTO `wcs_autoocv_clear` VALUES (30, 30, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:07');
INSERT INTO `wcs_autoocv_clear` VALUES (31, 31, 0, -0.0002, 0, 'OK', '2025-06-30 09:13:09');
INSERT INTO `wcs_autoocv_clear` VALUES (32, 32, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:12');
INSERT INTO `wcs_autoocv_clear` VALUES (33, 33, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:14');
INSERT INTO `wcs_autoocv_clear` VALUES (34, 34, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:17');
INSERT INTO `wcs_autoocv_clear` VALUES (35, 35, 0, 0, 0, 'OK', '2025-06-30 09:13:19');
INSERT INTO `wcs_autoocv_clear` VALUES (36, 36, 0, 0, 0, 'OK', '2025-06-30 09:13:21');
INSERT INTO `wcs_autoocv_clear` VALUES (37, 37, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:24');
INSERT INTO `wcs_autoocv_clear` VALUES (38, 38, 0, 0, 0, 'OK', '2025-06-30 09:13:26');
INSERT INTO `wcs_autoocv_clear` VALUES (39, 39, 0, 0.0002, 0, 'OK', '2025-06-30 09:13:28');
INSERT INTO `wcs_autoocv_clear` VALUES (40, 40, 0, 0.0003, 0, 'OK', '2025-06-30 09:13:31');
INSERT INTO `wcs_autoocv_clear` VALUES (41, 41, 0, -0.0001, 0, 'OK', '2025-06-30 09:13:33');
INSERT INTO `wcs_autoocv_clear` VALUES (42, 42, 0, -0.0002, 0, 'OK', '2025-06-30 09:13:35');
INSERT INTO `wcs_autoocv_clear` VALUES (43, 43, 0, -0.0001, 0, 'OK', '2025-06-30 09:13:38');
INSERT INTO `wcs_autoocv_clear` VALUES (44, 44, 0, -0.0002, 0, 'OK', '2025-06-30 09:13:40');
INSERT INTO `wcs_autoocv_clear` VALUES (45, 45, 0, 0.0001, 0, 'OK', '2025-06-30 09:13:42');
INSERT INTO `wcs_autoocv_clear` VALUES (46, 46, 0, 0.0002, 0, 'OK', '2025-06-30 09:13:45');
INSERT INTO `wcs_autoocv_clear` VALUES (47, 47, 0, 0, 0, 'OK', '2025-06-30 09:13:47');
INSERT INTO `wcs_autoocv_clear` VALUES (48, 48, 0, -0.0001, 0, 'OK', '2025-06-30 09:13:50');

-- ----------------------------
-- Table structure for wcs_autoocv_clear_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_clear_h`;
CREATE TABLE `wcs_autoocv_clear_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `MeanValue` float NULL DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 817 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_clear_h
-- ----------------------------
INSERT INTO `wcs_autoocv_clear_h` VALUES (1, 1, 0.1, 0.0386, -20833300000, 'OK', '2025-06-27 16:11:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (2, 2, 0.1, 0.037, -20833300000, 'OK', '2025-06-27 16:11:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (3, 3, 0.1, 0.0365, -20833300000, 'OK', '2025-06-27 16:11:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (4, 4, 0.1, 0.036, -20833300000, 'OK', '2025-06-27 16:11:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (5, 5, 0.1, 0.0371, -20833300000, 'OK', '2025-06-27 16:11:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (6, 6, 0.1, 0.0331, -20833300000, 'OK', '2025-06-27 16:11:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (7, 7, 0.1, 0.0333, -20833300000, 'OK', '2025-06-27 16:11:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (8, 8, 0.1, 0.0314, -20833300000, 'OK', '2025-06-27 16:11:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (9, 9, 0.1, 0.0305, -20833300000, 'OK', '2025-06-27 16:11:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (10, 10, 0.1, 0.0278, -20833300000, 'OK', '2025-06-27 16:11:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (11, 11, 0.1, 0.0284, -20833300000, 'OK', '2025-06-27 16:11:45');
INSERT INTO `wcs_autoocv_clear_h` VALUES (12, 12, 0.1, 0.0267, -20833300000, 'OK', '2025-06-27 16:11:45');
INSERT INTO `wcs_autoocv_clear_h` VALUES (13, 13, 0.1, 0.0265, -20833300000, 'OK', '2025-06-27 16:11:46');
INSERT INTO `wcs_autoocv_clear_h` VALUES (14, 14, 0.1, 0.0247, -20833300000, 'OK', '2025-06-27 16:11:46');
INSERT INTO `wcs_autoocv_clear_h` VALUES (15, 15, 0.1, 0.0218, -20833300000, 'OK', '2025-06-27 16:11:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (16, 16, 0.1, 0.0238, -20833300000, 'OK', '2025-06-27 16:11:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (17, 17, 0.1, 0.0194, -20833300000, 'OK', '2025-06-27 16:11:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (18, 18, 0.1, 0.0189, -20833300000, 'OK', '2025-06-27 16:11:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (19, 19, 0.1, 0.0154, -20833300000, 'OK', '2025-06-27 16:11:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (20, 20, 0.1, 0.0108, -20833300000, 'OK', '2025-06-27 16:11:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (21, 21, 0.1, 0.0128, -20833300000, 'OK', '2025-06-27 16:11:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (22, 22, 0.1, 0.0099, -20833300000, 'OK', '2025-06-27 16:11:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (23, 23, 0.1, 0.0136, -20833300000, 'OK', '2025-06-27 16:11:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (24, 24, 0.1, 0.0134, -20833300000, 'OK', '2025-06-27 16:11:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (25, 25, 0.1, 0.0131, -20833300000, 'OK', '2025-06-27 16:11:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (26, 26, 0.1, 0.0157, -20833300000, 'OK', '2025-06-27 16:11:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (27, 27, 0.1, -1000000000000, -20833300000, 'OK', '2025-06-27 16:11:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (28, 28, 0.1, 0.0178, -20833300000, 'OK', '2025-06-27 16:11:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (29, 29, 0.1, 0.0201, -20833300000, 'OK', '2025-06-27 16:11:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (30, 30, 0.1, 0.0211, -20833300000, 'OK', '2025-06-27 16:11:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (31, 31, 0.1, 0.027, -20833300000, 'OK', '2025-06-27 16:11:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (32, 32, 0.1, 0.0275, -20833300000, 'OK', '2025-06-27 16:11:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (33, 33, 0.1, 0.0291, -20833300000, 'OK', '2025-06-27 16:11:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (34, 34, 0.1, 0.0316, -20833300000, 'OK', '2025-06-27 16:11:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (35, 35, 0.1, 0.0306, -20833300000, 'OK', '2025-06-27 16:11:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (36, 36, 0.1, 0.0311, -20833300000, 'OK', '2025-06-27 16:11:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (37, 37, 0.1, 0.032, -20833300000, 'OK', '2025-06-27 16:11:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (38, 38, 0.1, 0.0345, -20833300000, 'OK', '2025-06-27 16:11:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (39, 39, 0.1, 0.0345, -20833300000, 'OK', '2025-06-27 16:11:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (40, 40, 0.1, 0.037, -20833300000, 'OK', '2025-06-27 16:11:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (41, 41, 0.1, 0.038, -20833300000, 'OK', '2025-06-27 16:12:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (42, 42, 0.1, 0.0385, -20833300000, 'OK', '2025-06-27 16:12:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (43, 43, 0.1, 0.0434, -20833300000, 'OK', '2025-06-27 16:12:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (44, 44, 0.1, 0.0423, -20833300000, 'OK', '2025-06-27 16:12:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (45, 45, 0.1, 0.0383, -20833300000, 'OK', '2025-06-27 16:12:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (46, 46, 0.1, 0.0362, -20833300000, 'OK', '2025-06-27 16:12:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (47, 47, 0.1, 0.0362, -20833300000, 'OK', '2025-06-27 16:12:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (48, 48, 0.1, 0.0364, -20833300000, 'OK', '2025-06-27 16:12:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (49, 1, 0.1, 0.0023, -20833300000, 'OK', '2025-06-27 16:12:19');
INSERT INTO `wcs_autoocv_clear_h` VALUES (50, 2, 0.1, 0.0005, -20833300000, 'OK', '2025-06-27 16:12:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (51, 3, 0.1, -0.0001, -20833300000, 'OK', '2025-06-27 16:12:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (52, 4, 0.1, -0.0004, -20833300000, 'OK', '2025-06-27 16:12:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (53, 5, 0.1, 0.0006, -20833300000, 'OK', '2025-06-27 16:12:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (54, 6, 0.1, -0.0031, -20833300000, 'OK', '2025-06-27 16:12:22');
INSERT INTO `wcs_autoocv_clear_h` VALUES (55, 7, 0.1, -0.0031, -20833300000, 'OK', '2025-06-27 16:12:22');
INSERT INTO `wcs_autoocv_clear_h` VALUES (56, 8, 0.1, -0.005, -20833300000, 'OK', '2025-06-27 16:12:23');
INSERT INTO `wcs_autoocv_clear_h` VALUES (57, 9, 0.1, -0.0059, -20833300000, 'OK', '2025-06-27 16:12:23');
INSERT INTO `wcs_autoocv_clear_h` VALUES (58, 10, 0.1, -0.0087, -20833300000, 'OK', '2025-06-27 16:12:24');
INSERT INTO `wcs_autoocv_clear_h` VALUES (59, 11, 0.1, -0.008, -20833300000, 'OK', '2025-06-27 16:12:24');
INSERT INTO `wcs_autoocv_clear_h` VALUES (60, 12, 0.1, -0.0096, -20833300000, 'OK', '2025-06-27 16:12:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (61, 13, 0.1, -0.0103, -20833300000, 'OK', '2025-06-27 16:12:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (62, 14, 0.1, -0.0115, -20833300000, 'OK', '2025-06-27 16:12:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (63, 15, 0.1, -0.0147, -20833300000, 'OK', '2025-06-27 16:12:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (64, 16, 0.1, -0.0125, -20833300000, 'OK', '2025-06-27 16:12:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (65, 17, 0.1, -0.0172, -20833300000, 'OK', '2025-06-27 16:12:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (66, 18, 0.1, -0.0176, -20833300000, 'OK', '2025-06-27 16:12:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (67, 19, 0.1, -0.0214, -20833300000, 'OK', '2025-06-27 16:12:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (68, 20, 0.1, -0.0256, -20833300000, 'OK', '2025-06-27 16:12:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (69, 21, 0.1, -0.0238, -20833300000, 'OK', '2025-06-27 16:12:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (70, 22, 0.1, -0.0266, -20833300000, 'OK', '2025-06-27 16:12:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (71, 23, 0.1, -0.023, -20833300000, 'OK', '2025-06-27 16:12:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (72, 24, 0.1, -0.0231, -20833300000, 'OK', '2025-06-27 16:12:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (73, 25, 0.1, -0.0231, -20833300000, 'OK', '2025-06-27 16:12:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (74, 26, 0.1, -0.0206, -20833300000, 'OK', '2025-06-27 16:12:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (75, 27, 0.1, -1000000000000, -20833300000, 'OK', '2025-06-27 16:12:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (76, 28, 0.1, -0.0187, -20833300000, 'OK', '2025-06-27 16:12:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (77, 29, 0.1, -0.0163, -20833300000, 'OK', '2025-06-27 16:12:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (78, 30, 0.1, -0.0153, -20833300000, 'OK', '2025-06-27 16:12:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (79, 31, 0.1, -0.0095, -20833300000, 'OK', '2025-06-27 16:12:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (80, 32, 0.1, -0.0089, -20833300000, 'OK', '2025-06-27 16:12:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (81, 33, 0.1, -0.0072, -20833300000, 'OK', '2025-06-27 16:12:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (82, 34, 0.1, -0.0046, -20833300000, 'OK', '2025-06-27 16:12:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (83, 35, 0.1, -0.0057, -20833300000, 'OK', '2025-06-27 16:12:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (84, 36, 0.1, -0.0053, -20833300000, 'OK', '2025-06-27 16:12:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (85, 37, 0.1, -0.0047, -20833300000, 'OK', '2025-06-27 16:12:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (86, 38, 0.1, -0.0021, -20833300000, 'OK', '2025-06-27 16:12:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (87, 39, 0.1, -0.0018, -20833300000, 'OK', '2025-06-27 16:12:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (88, 40, 0.1, 0.0006, -20833300000, 'OK', '2025-06-27 16:12:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (89, 41, 0.1, 0.0015, -20833300000, 'OK', '2025-06-27 16:12:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (90, 42, 0.1, 0.0019, -20833300000, 'OK', '2025-06-27 16:12:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (91, 43, 0.1, 0.0068, -20833300000, 'OK', '2025-06-27 16:12:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (92, 44, 0.1, 0.0059, -20833300000, 'OK', '2025-06-27 16:12:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (93, 45, 0.1, 0.0016, -20833300000, 'OK', '2025-06-27 16:12:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (94, 46, 0.1, -0.0001, -20833300000, 'OK', '2025-06-27 16:12:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (95, 47, 0.1, -0.0002, -20833300000, 'OK', '2025-06-27 16:12:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (96, 48, 0.1, 0.0001, -20833300000, 'OK', '2025-06-27 16:12:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (97, 1, 0.1, 0.0022, -0.0087, 'OK', '2025-06-27 16:35:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (98, 2, 0.1, 0.0007, -0.0087, 'OK', '2025-06-27 16:35:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (99, 3, 0.1, 0.0002, -0.0087, 'OK', '2025-06-27 16:35:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (100, 4, 0.1, -0.0004, -0.0087, 'OK', '2025-06-27 16:35:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (101, 5, 0.1, 0.0006, -0.0087, 'OK', '2025-06-27 16:35:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (102, 6, 0.1, -0.0032, -0.0087, 'OK', '2025-06-27 16:35:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (103, 7, 0.1, -0.0032, -0.0087, 'OK', '2025-06-27 16:35:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (104, 8, 0.1, -0.0051, -0.0087, 'OK', '2025-06-27 16:35:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (105, 9, 0.1, -0.0058, -0.0087, 'OK', '2025-06-27 16:35:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (106, 10, 0.1, -0.0087, -0.0087, 'OK', '2025-06-27 16:35:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (107, 11, 0.1, -0.0079, -0.0087, 'OK', '2025-06-27 16:35:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (108, 12, 0.1, -0.0096, -0.0087, 'OK', '2025-06-27 16:35:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (109, 13, 0.1, -0.0104, -0.0087, 'OK', '2025-06-27 16:35:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (110, 14, 0.1, -0.0115, -0.0087, 'OK', '2025-06-27 16:35:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (111, 15, 0.1, -0.0145, -0.0087, 'OK', '2025-06-27 16:35:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (112, 16, 0.1, -0.0127, -0.0087, 'OK', '2025-06-27 16:35:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (113, 17, 0.1, -0.0167, -0.0087, 'OK', '2025-06-27 16:36:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (114, 18, 0.1, -0.0178, -0.0087, 'OK', '2025-06-27 16:36:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (115, 19, 0.1, -0.021, -0.0087, 'OK', '2025-06-27 16:36:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (116, 20, 0.1, -0.0256, -0.0087, 'OK', '2025-06-27 16:36:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (117, 21, 0.1, -0.0241, -0.0087, 'OK', '2025-06-27 16:36:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (118, 22, 0.1, -0.0269, -0.0087, 'OK', '2025-06-27 16:36:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (119, 23, 0.1, -0.0231, -0.0087, 'OK', '2025-06-27 16:36:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (120, 24, 0.1, -0.0231, -0.0087, 'OK', '2025-06-27 16:36:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (121, 25, 0.1, -0.0232, -0.0087, 'OK', '2025-06-27 16:36:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (122, 26, 0.1, -0.0205, -0.0087, 'OK', '2025-06-27 16:36:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (123, 27, 0.1, -0.0219, -0.0087, 'OK', '2025-06-27 16:36:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (124, 28, 0.1, -0.0183, -0.0087, 'OK', '2025-06-27 16:36:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (125, 29, 0.1, -0.0165, -0.0087, 'OK', '2025-06-27 16:36:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (126, 30, 0.1, -0.0154, -0.0087, 'OK', '2025-06-27 16:36:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (127, 31, 0.1, -0.0095, -0.0087, 'OK', '2025-06-27 16:36:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (128, 32, 0.1, -0.009, -0.0087, 'OK', '2025-06-27 16:36:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (129, 33, 0.1, -0.0072, -0.0087, 'OK', '2025-06-27 16:36:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (130, 34, 0.1, -0.0048, -0.0087, 'OK', '2025-06-27 16:36:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (131, 35, 0.1, -0.0058, -0.0087, 'OK', '2025-06-27 16:36:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (132, 36, 0.1, -0.0054, -0.0087, 'OK', '2025-06-27 16:36:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (133, 37, 0.1, -0.0048, -0.0087, 'OK', '2025-06-27 16:36:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (134, 38, 0.1, -0.0023, -0.0087, 'OK', '2025-06-27 16:36:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (135, 39, 0.1, -0.0025, -0.0087, 'OK', '2025-06-27 16:36:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (136, 40, 0.1, 0.0005, -0.0087, 'OK', '2025-06-27 16:36:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (137, 41, 0.1, 0.0016, -0.0087, 'OK', '2025-06-27 16:36:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (138, 42, 0.1, 0.0019, -0.0087, 'OK', '2025-06-27 16:36:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (139, 43, 0.1, 0.0067, -0.0087, 'OK', '2025-06-27 16:36:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (140, 44, 0.1, 0.0058, -0.0087, 'OK', '2025-06-27 16:36:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (141, 45, 0.1, 0.0017, -0.0087, 'OK', '2025-06-27 16:36:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (142, 46, 0.1, -0.0005, -0.0087, 'OK', '2025-06-27 16:36:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (143, 47, 0.1, -0.0002, -0.0087, 'OK', '2025-06-27 16:36:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (144, 48, 0.1, -0.0002, -0.0087, 'OK', '2025-06-27 16:36:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (145, 1, 0.1, 0.0109, -0.00011, 'OK', '2025-06-27 17:16:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (146, 2, 0.1, 0.009, -0.00011, 'OK', '2025-06-27 17:16:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (147, 3, 0.1, 0.0088, -0.00011, 'OK', '2025-06-27 17:16:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (148, 4, 0.1, 0.0082, -0.00011, 'OK', '2025-06-27 17:16:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (149, 5, 0.1, 0.0091, -0.00011, 'OK', '2025-06-27 17:16:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (150, 6, 0.1, 0.0054, -0.00011, 'OK', '2025-06-27 17:16:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (151, 7, 0.1, 0.0053, -0.00011, 'OK', '2025-06-27 17:16:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (152, 8, 0.1, 0.0036, -0.00011, 'OK', '2025-06-27 17:16:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (153, 9, 0.1, 0.0026, -0.00011, 'OK', '2025-06-27 17:16:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (154, 10, 0.1, -0.0001, -0.00011, 'OK', '2025-06-27 17:16:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (155, 11, 0.1, 0.0007, -0.00011, 'OK', '2025-06-27 17:16:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (156, 12, 0.1, -0.0011, -0.00011, 'OK', '2025-06-27 17:16:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (157, 13, 0.1, -0.0018, -0.00011, 'OK', '2025-06-27 17:16:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (158, 14, 0.1, -0.0028, -0.00011, 'OK', '2025-06-27 17:16:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (159, 15, 0.1, -0.0059, -0.00011, 'OK', '2025-06-27 17:16:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (160, 16, 0.1, -0.0041, -0.00011, 'OK', '2025-06-27 17:16:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (161, 17, 0.1, -0.0082, -0.00011, 'OK', '2025-06-27 17:16:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (162, 18, 0.1, -0.0092, -0.00011, 'OK', '2025-06-27 17:16:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (163, 19, 0.1, -0.0127, -0.00011, 'OK', '2025-06-27 17:16:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (164, 20, 0.1, -0.0171, -0.00011, 'OK', '2025-06-27 17:16:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (165, 21, 0.1, -0.0151, -0.00011, 'OK', '2025-06-27 17:16:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (166, 22, 0.1, -0.0183, -0.00011, 'OK', '2025-06-27 17:17:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (167, 23, 0.1, -0.0144, -0.00011, 'OK', '2025-06-27 17:17:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (168, 24, 0.1, -0.0145, -0.00011, 'OK', '2025-06-27 17:17:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (169, 25, 0.1, -0.0148, -0.00011, 'OK', '2025-06-27 17:17:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (170, 26, 0.1, -0.0117, -0.00011, 'OK', '2025-06-27 17:17:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (171, 27, 0.1, -0.0135, -0.00011, 'OK', '2025-06-27 17:17:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (172, 28, 0.1, -0.01, -0.00011, 'OK', '2025-06-27 17:17:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (173, 29, 0.1, -0.0081, -0.00011, 'OK', '2025-06-27 17:17:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (174, 30, 0.1, -0.0069, -0.00011, 'OK', '2025-06-27 17:17:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (175, 31, 0.1, -0.0009, -0.00011, 'OK', '2025-06-27 17:17:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (176, 32, 0.1, -0.0002, -0.00011, 'OK', '2025-06-27 17:17:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (177, 33, 0.1, 0.0011, -0.00011, 'OK', '2025-06-27 17:17:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (178, 34, 0.1, 0.0036, -0.00011, 'OK', '2025-06-27 17:17:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (179, 35, 0.1, 0.0027, -0.00011, 'OK', '2025-06-27 17:17:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (180, 36, 0.1, 0.0034, -0.00011, 'OK', '2025-06-27 17:17:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (181, 37, 0.1, 0.0035, -0.00011, 'OK', '2025-06-27 17:17:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (182, 38, 0.1, 0.0063, -0.00011, 'OK', '2025-06-27 17:17:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (183, 39, 0.1, 0.0061, -0.00011, 'OK', '2025-06-27 17:17:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (184, 40, 0.1, 0.0091, -0.00011, 'OK', '2025-06-27 17:17:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (185, 41, 0.1, 0.0102, -0.00011, 'OK', '2025-06-27 17:17:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (186, 42, 0.1, 0.0108, -0.00011, 'OK', '2025-06-27 17:17:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (187, 43, 0.1, 0.0153, -0.00011, 'OK', '2025-06-27 17:17:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (188, 44, 0.1, 0.0145, -0.00011, 'OK', '2025-06-27 17:17:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (189, 45, 0.1, 0.0104, -0.00011, 'OK', '2025-06-27 17:17:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (190, 46, 0.1, 0.0086, -0.00011, 'OK', '2025-06-27 17:17:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (191, 47, 0.1, 0.0083, -0.00011, 'OK', '2025-06-27 17:17:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (192, 48, 0.1, 0.0085, -0.00011, 'OK', '2025-06-27 17:17:13');
INSERT INTO `wcs_autoocv_clear_h` VALUES (193, 1, 0.1, 0.011, 0.00004, 'OK', '2025-06-27 17:17:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (194, 2, 0.1, 0.0092, 0.00004, 'OK', '2025-06-27 17:17:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (195, 3, 0.1, 0.0088, 0.00004, 'OK', '2025-06-27 17:17:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (196, 4, 0.1, 0.0084, 0.00004, 'OK', '2025-06-27 17:17:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (197, 5, 0.1, 0.0093, 0.00004, 'OK', '2025-06-27 17:17:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (198, 6, 0.1, 0.0054, 0.00004, 'OK', '2025-06-27 17:17:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (199, 7, 0.1, 0.0053, 0.00004, 'OK', '2025-06-27 17:17:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (200, 8, 0.1, 0.0038, 0.00004, 'OK', '2025-06-27 17:17:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (201, 9, 0.1, 0.0028, 0.00004, 'OK', '2025-06-27 17:17:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (202, 10, 0.1, 0.0001, 0.00004, 'OK', '2025-06-27 17:17:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (203, 11, 0.1, 0.0009, 0.00004, 'OK', '2025-06-27 17:17:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (204, 12, 0.1, -0.0007, 0.00004, 'OK', '2025-06-27 17:17:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (205, 13, 0.1, -0.0017, 0.00004, 'OK', '2025-06-27 17:17:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (206, 14, 0.1, -0.0027, 0.00004, 'OK', '2025-06-27 17:17:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (207, 15, 0.1, -0.006, 0.00004, 'OK', '2025-06-27 17:17:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (208, 16, 0.1, -0.0038, 0.00004, 'OK', '2025-06-27 17:17:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (209, 17, 0.1, -0.0079, 0.00004, 'OK', '2025-06-27 17:17:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (210, 18, 0.1, -0.0089, 0.00004, 'OK', '2025-06-27 17:17:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (211, 19, 0.1, -0.0123, 0.00004, 'OK', '2025-06-27 17:17:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (212, 20, 0.1, -0.0169, 0.00004, 'OK', '2025-06-27 17:17:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (213, 21, 0.1, -0.015, 0.00004, 'OK', '2025-06-27 17:17:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (214, 22, 0.1, -0.0178, 0.00004, 'OK', '2025-06-27 17:17:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (215, 23, 0.1, -0.0142, 0.00004, 'OK', '2025-06-27 17:17:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (216, 24, 0.1, -0.0146, 0.00004, 'OK', '2025-06-27 17:17:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (217, 25, 0.1, -0.0147, 0.00004, 'OK', '2025-06-27 17:17:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (218, 26, 0.1, -0.0122, 0.00004, 'OK', '2025-06-27 17:17:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (219, 27, 0.1, -0.0134, 0.00004, 'OK', '2025-06-27 17:17:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (220, 28, 0.1, -0.01, 0.00004, 'OK', '2025-06-27 17:17:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (221, 29, 0.1, -0.008, 0.00004, 'OK', '2025-06-27 17:17:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (222, 30, 0.1, -0.0069, 0.00004, 'OK', '2025-06-27 17:17:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (223, 31, 0.1, -0.0008, 0.00004, 'OK', '2025-06-27 17:17:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (224, 32, 0.1, -0.0003, 0.00004, 'OK', '2025-06-27 17:17:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (225, 33, 0.1, 0.0016, 0.00004, 'OK', '2025-06-27 17:17:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (226, 34, 0.1, 0.0038, 0.00004, 'OK', '2025-06-27 17:17:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (227, 35, 0.1, 0.0027, 0.00004, 'OK', '2025-06-27 17:17:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (228, 36, 0.1, 0.0035, 0.00004, 'OK', '2025-06-27 17:17:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (229, 37, 0.1, 0.0036, 0.00004, 'OK', '2025-06-27 17:17:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (230, 38, 0.1, 0.0063, 0.00004, 'OK', '2025-06-27 17:17:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (231, 39, 0.1, 0.0066, 0.00004, 'OK', '2025-06-27 17:17:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (232, 40, 0.1, 0.0093, 0.00004, 'OK', '2025-06-27 17:17:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (233, 41, 0.1, 0.0104, 0.00004, 'OK', '2025-06-27 17:17:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (234, 42, 0.1, 0.011, 0.00004, 'OK', '2025-06-27 17:17:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (235, 43, 0.1, 0.0155, 0.00004, 'OK', '2025-06-27 17:17:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (236, 44, 0.1, 0.0147, 0.00004, 'OK', '2025-06-27 17:17:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (237, 45, 0.1, 0.0107, 0.00004, 'OK', '2025-06-27 17:17:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (238, 46, 0.1, 0.009, 0.00004, 'OK', '2025-06-27 17:17:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (239, 47, 0.1, 0.0085, 0.00004, 'OK', '2025-06-27 17:17:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (240, 48, 0.1, 0.0087, 0.00004, 'OK', '2025-06-27 17:17:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (241, 1, 0.1, 0.0108, -0.00006, 'OK', '2025-06-27 17:17:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (242, 2, 0.1, 0.0092, -0.00006, 'OK', '2025-06-27 17:18:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (243, 3, 0.1, 0.0088, -0.00006, 'OK', '2025-06-27 17:18:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (244, 4, 0.1, 0.0084, -0.00006, 'OK', '2025-06-27 17:18:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (245, 5, 0.1, 0.0091, -0.00006, 'OK', '2025-06-27 17:18:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (246, 6, 0.1, 0.0053, -0.00006, 'OK', '2025-06-27 17:18:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (247, 7, 0.1, 0.0053, -0.00006, 'OK', '2025-06-27 17:18:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (248, 8, 0.1, 0.0036, -0.00006, 'OK', '2025-06-27 17:18:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (249, 9, 0.1, 0.0026, -0.00006, 'OK', '2025-06-27 17:18:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (250, 10, 0.1, 0.0001, -0.00006, 'OK', '2025-06-27 17:18:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (251, 11, 0.1, 0.0009, -0.00006, 'OK', '2025-06-27 17:18:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (252, 12, 0.1, -0.0008, -0.00006, 'OK', '2025-06-27 17:18:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (253, 13, 0.1, -0.0018, -0.00006, 'OK', '2025-06-27 17:18:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (254, 14, 0.1, -0.0028, -0.00006, 'OK', '2025-06-27 17:18:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (255, 15, 0.1, -0.0062, -0.00006, 'OK', '2025-06-27 17:18:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (256, 16, 0.1, -0.004, -0.00006, 'OK', '2025-06-27 17:18:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (257, 17, 0.1, -0.008, -0.00006, 'OK', '2025-06-27 17:18:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (258, 18, 0.1, -0.0092, -0.00006, 'OK', '2025-06-27 17:18:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (259, 19, 0.1, -0.0126, -0.00006, 'OK', '2025-06-27 17:18:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (260, 20, 0.1, -0.0168, -0.00006, 'OK', '2025-06-27 17:18:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (261, 21, 0.1, -0.0151, -0.00006, 'OK', '2025-06-27 17:18:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (262, 22, 0.1, -0.0179, -0.00006, 'OK', '2025-06-27 17:18:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (263, 23, 0.1, -0.0143, -0.00006, 'OK', '2025-06-27 17:18:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (264, 24, 0.1, -0.0145, -0.00006, 'OK', '2025-06-27 17:18:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (265, 25, 0.1, -0.0149, -0.00006, 'OK', '2025-06-27 17:18:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (266, 26, 0.1, -0.0118, -0.00006, 'OK', '2025-06-27 17:18:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (267, 27, 0.1, -0.0135, -0.00006, 'OK', '2025-06-27 17:18:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (268, 28, 0.1, -0.0101, -0.00006, 'OK', '2025-06-27 17:18:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (269, 29, 0.1, -0.0081, -0.00006, 'OK', '2025-06-27 17:18:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (270, 30, 0.1, -0.0069, -0.00006, 'OK', '2025-06-27 17:18:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (271, 31, 0.1, -0.0011, -0.00006, 'OK', '2025-06-27 17:18:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (272, 32, 0.1, -0.0004, -0.00006, 'OK', '2025-06-27 17:18:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (273, 33, 0.1, 0.0012, -0.00006, 'OK', '2025-06-27 17:18:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (274, 34, 0.1, 0.0036, -0.00006, 'OK', '2025-06-27 17:18:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (275, 35, 0.1, 0.0028, -0.00006, 'OK', '2025-06-27 17:18:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (276, 36, 0.1, 0.0034, -0.00006, 'OK', '2025-06-27 17:18:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (277, 37, 0.1, 0.0035, -0.00006, 'OK', '2025-06-27 17:18:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (278, 38, 0.1, 0.0063, -0.00006, 'OK', '2025-06-27 17:18:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (279, 39, 0.1, 0.0065, -0.00006, 'OK', '2025-06-27 17:18:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (280, 40, 0.1, 0.0092, -0.00006, 'OK', '2025-06-27 17:18:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (281, 41, 0.1, 0.0103, -0.00006, 'OK', '2025-06-27 17:18:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (282, 42, 0.1, 0.0107, -0.00006, 'OK', '2025-06-27 17:18:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (283, 43, 0.1, 0.0152, -0.00006, 'OK', '2025-06-27 17:18:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (284, 44, 0.1, 0.0144, -0.00006, 'OK', '2025-06-27 17:18:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (285, 45, 0.1, 0.0106, -0.00006, 'OK', '2025-06-27 17:18:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (286, 46, 0.1, 0.0089, -0.00006, 'OK', '2025-06-27 17:18:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (287, 47, 0.1, 0.0085, -0.00006, 'OK', '2025-06-27 17:18:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (288, 48, 0.1, 0.0085, -0.00006, 'OK', '2025-06-27 17:18:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (289, 1, 0.1, 0.0108, -0.00008, 'OK', '2025-06-27 17:18:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (290, 2, 0.1, 0.0093, -0.00008, 'OK', '2025-06-27 17:18:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (291, 3, 0.1, 0.0088, -0.00008, 'OK', '2025-06-27 17:18:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (292, 4, 0.1, 0.0083, -0.00008, 'OK', '2025-06-27 17:18:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (293, 5, 0.1, 0.0092, -0.00008, 'OK', '2025-06-27 17:18:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (294, 6, 0.1, 0.0053, -0.00008, 'OK', '2025-06-27 17:18:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (295, 7, 0.1, 0.0053, -0.00008, 'OK', '2025-06-27 17:18:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (296, 8, 0.1, 0.0035, -0.00008, 'OK', '2025-06-27 17:18:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (297, 9, 0.1, 0.0028, -0.00008, 'OK', '2025-06-27 17:18:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (298, 10, 0.1, 0, -0.00008, 'OK', '2025-06-27 17:18:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (299, 11, 0.1, 0.0008, -0.00008, 'OK', '2025-06-27 17:18:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (300, 12, 0.1, -0.0008, -0.00008, 'OK', '2025-06-27 17:18:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (301, 13, 0.1, -0.0017, -0.00008, 'OK', '2025-06-27 17:18:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (302, 14, 0.1, -0.0028, -0.00008, 'OK', '2025-06-27 17:18:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (303, 15, 0.1, -0.0061, -0.00008, 'OK', '2025-06-27 17:18:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (304, 16, 0.1, -0.004, -0.00008, 'OK', '2025-06-27 17:18:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (305, 17, 0.1, -0.0079, -0.00008, 'OK', '2025-06-27 17:18:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (306, 18, 0.1, -0.0091, -0.00008, 'OK', '2025-06-27 17:18:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (307, 19, 0.1, -0.0127, -0.00008, 'OK', '2025-06-27 17:18:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (308, 20, 0.1, -0.017, -0.00008, 'OK', '2025-06-27 17:18:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (309, 21, 0.1, -0.015, -0.00008, 'OK', '2025-06-27 17:18:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (310, 22, 0.1, -0.0178, -0.00008, 'OK', '2025-06-27 17:18:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (311, 23, 0.1, -0.0144, -0.00008, 'OK', '2025-06-27 17:18:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (312, 24, 0.1, -0.0146, -0.00008, 'OK', '2025-06-27 17:18:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (313, 25, 0.1, -0.0148, -0.00008, 'OK', '2025-06-27 17:18:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (314, 26, 0.1, -0.0119, -0.00008, 'OK', '2025-06-27 17:18:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (315, 27, 0.1, -0.0136, -0.00008, 'OK', '2025-06-27 17:18:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (316, 28, 0.1, -0.01, -0.00008, 'OK', '2025-06-27 17:18:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (317, 29, 0.1, -0.008, -0.00008, 'OK', '2025-06-27 17:18:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (318, 30, 0.1, -0.0068, -0.00008, 'OK', '2025-06-27 17:18:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (319, 31, 0.1, -0.0012, -0.00008, 'OK', '2025-06-27 17:18:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (320, 32, 0.1, -0.0003, -0.00008, 'OK', '2025-06-27 17:18:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (321, 33, 0.1, 0.0011, -0.00008, 'OK', '2025-06-27 17:18:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (322, 34, 0.1, 0.0036, -0.00008, 'OK', '2025-06-27 17:18:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (323, 35, 0.1, 0.0028, -0.00008, 'OK', '2025-06-27 17:18:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (324, 36, 0.1, 0.0034, -0.00008, 'OK', '2025-06-27 17:18:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (325, 37, 0.1, 0.0036, -0.00008, 'OK', '2025-06-27 17:18:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (326, 38, 0.1, 0.0064, -0.00008, 'OK', '2025-06-27 17:18:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (327, 39, 0.1, 0.0064, -0.00008, 'OK', '2025-06-27 17:18:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (328, 40, 0.1, 0.0092, -0.00008, 'OK', '2025-06-27 17:18:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (329, 41, 0.1, 0.01, -0.00008, 'OK', '2025-06-27 17:18:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (330, 42, 0.1, 0.0108, -0.00008, 'OK', '2025-06-27 17:18:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (331, 43, 0.1, 0.0154, -0.00008, 'OK', '2025-06-27 17:18:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (332, 44, 0.1, 0.0143, -0.00008, 'OK', '2025-06-27 17:18:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (333, 45, 0.1, 0.0104, -0.00008, 'OK', '2025-06-27 17:18:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (334, 46, 0.1, 0.0088, -0.00008, 'OK', '2025-06-27 17:18:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (335, 47, 0.1, 0.0083, -0.00008, 'OK', '2025-06-27 17:18:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (336, 48, 0.1, 0.0083, -0.00008, 'OK', '2025-06-27 17:18:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (337, 1, 0.1, 0.0108, -0.00033, 'OK', '2025-06-27 17:41:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (338, 2, 0.1, 0.009, -0.00033, 'OK', '2025-06-27 17:41:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (339, 3, 0.1, 0.0087, -0.00033, 'OK', '2025-06-27 17:41:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (340, 4, 0.1, 0.0079, -0.00033, 'OK', '2025-06-27 17:41:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (341, 5, 0.1, 0.0089, -0.00033, 'OK', '2025-06-27 17:41:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (342, 6, 0.1, 0.0052, -0.00033, 'OK', '2025-06-27 17:41:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (343, 7, 0.1, 0.0051, -0.00033, 'OK', '2025-06-27 17:41:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (344, 8, 0.1, 0.0035, -0.00033, 'OK', '2025-06-27 17:41:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (345, 9, 0.1, 0.0024, -0.00033, 'OK', '2025-06-27 17:41:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (346, 10, 0.1, -0.0005, -0.00033, 'OK', '2025-06-27 17:41:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (347, 11, 0.1, 0.0005, -0.00033, 'OK', '2025-06-27 17:41:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (348, 12, 0.1, -0.0011, -0.00033, 'OK', '2025-06-27 17:41:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (349, 13, 0.1, -0.0019, -0.00033, 'OK', '2025-06-27 17:41:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (350, 14, 0.1, -0.0031, -0.00033, 'OK', '2025-06-27 17:41:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (351, 15, 0.1, -0.0064, -0.00033, 'OK', '2025-06-27 17:41:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (352, 16, 0.1, -0.0048, -0.00033, 'OK', '2025-06-27 17:41:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (353, 17, 0.1, -0.0093, -0.00033, 'OK', '2025-06-27 17:41:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (354, 18, 0.1, -0.0093, -0.00033, 'OK', '2025-06-27 17:41:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (355, 19, 0.1, -0.013, -0.00033, 'OK', '2025-06-27 17:41:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (356, 20, 0.1, -0.017, -0.00033, 'OK', '2025-06-27 17:41:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (357, 21, 0.1, -0.0154, -0.00033, 'OK', '2025-06-27 17:41:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (358, 22, 0.1, -0.0182, -0.00033, 'OK', '2025-06-27 17:41:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (359, 23, 0.1, -0.0146, -0.00033, 'OK', '2025-06-27 17:41:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (360, 24, 0.1, -0.0147, -0.00033, 'OK', '2025-06-27 17:41:45');
INSERT INTO `wcs_autoocv_clear_h` VALUES (361, 25, 0.1, -0.0149, -0.00033, 'OK', '2025-06-27 17:41:45');
INSERT INTO `wcs_autoocv_clear_h` VALUES (362, 26, 0.1, -0.0122, -0.00033, 'OK', '2025-06-27 17:41:45');
INSERT INTO `wcs_autoocv_clear_h` VALUES (363, 27, 0.1, -0.0135, -0.00033, 'OK', '2025-06-27 17:41:45');
INSERT INTO `wcs_autoocv_clear_h` VALUES (364, 28, 0.1, -0.0102, -0.00033, 'OK', '2025-06-27 17:41:46');
INSERT INTO `wcs_autoocv_clear_h` VALUES (365, 29, 0.1, -0.0079, -0.00033, 'OK', '2025-06-27 17:41:46');
INSERT INTO `wcs_autoocv_clear_h` VALUES (366, 30, 0.1, -0.0071, -0.00033, 'OK', '2025-06-27 17:41:46');
INSERT INTO `wcs_autoocv_clear_h` VALUES (367, 31, 0.1, -0.0013, -0.00033, 'OK', '2025-06-27 17:41:46');
INSERT INTO `wcs_autoocv_clear_h` VALUES (368, 32, 0.1, -0.0005, -0.00033, 'OK', '2025-06-27 17:41:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (369, 33, 0.1, 0.0013, -0.00033, 'OK', '2025-06-27 17:41:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (370, 34, 0.1, 0.0034, -0.00033, 'OK', '2025-06-27 17:41:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (371, 35, 0.1, 0.0025, -0.00033, 'OK', '2025-06-27 17:41:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (372, 36, 0.1, 0.0031, -0.00033, 'OK', '2025-06-27 17:41:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (373, 37, 0.1, 0.0035, -0.00033, 'OK', '2025-06-27 17:41:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (374, 38, 0.1, 0.0062, -0.00033, 'OK', '2025-06-27 17:41:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (375, 39, 0.1, 0.0062, -0.00033, 'OK', '2025-06-27 17:41:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (376, 40, 0.1, 0.0089, -0.00033, 'OK', '2025-06-27 17:41:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (377, 41, 0.1, 0.0098, -0.00033, 'OK', '2025-06-27 17:41:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (378, 42, 0.1, 0.0102, -0.00033, 'OK', '2025-06-27 17:41:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (379, 43, 0.1, 0.0153, -0.00033, 'OK', '2025-06-27 17:41:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (380, 44, 0.1, 0.0142, -0.00033, 'OK', '2025-06-27 17:41:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (381, 45, 0.1, 0.0102, -0.00033, 'OK', '2025-06-27 17:41:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (382, 46, 0.1, 0.0084, -0.00033, 'OK', '2025-06-27 17:41:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (383, 47, 0.1, 0.0079, -0.00033, 'OK', '2025-06-27 17:41:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (384, 48, 0.1, 0.0081, -0.00033, 'OK', '2025-06-27 17:41:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (385, 1, 0.1, 0.0113, 0.00005, 'OK', '2025-06-27 18:27:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (386, 2, 0.1, 0.0096, 0.00005, 'OK', '2025-06-27 18:27:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (387, 3, 0.1, 0.0088, 0.00005, 'OK', '2025-06-27 18:27:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (388, 4, 0.1, 0.0084, 0.00005, 'OK', '2025-06-27 18:27:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (389, 5, 0.1, 0.0093, 0.00005, 'OK', '2025-06-27 18:27:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (390, 6, 0.1, 0.0055, 0.00005, 'OK', '2025-06-27 18:27:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (391, 7, 0.1, 0.0056, 0.00005, 'OK', '2025-06-27 18:27:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (392, 8, 0.1, 0.0038, 0.00005, 'OK', '2025-06-27 18:27:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (393, 9, 0.1, 0.0032, 0.00005, 'OK', '2025-06-27 18:27:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (394, 10, 0.1, 0.0002, 0.00005, 'OK', '2025-06-27 18:27:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (395, 11, 0.1, 0.0008, 0.00005, 'OK', '2025-06-27 18:27:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (396, 12, 0.1, -0.0005, 0.00005, 'OK', '2025-06-27 18:27:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (397, 13, 0.1, -0.0015, 0.00005, 'OK', '2025-06-27 18:27:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (398, 14, 0.1, -0.0029, 0.00005, 'OK', '2025-06-27 18:27:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (399, 15, 0.1, -0.0059, 0.00005, 'OK', '2025-06-27 18:27:13');
INSERT INTO `wcs_autoocv_clear_h` VALUES (400, 16, 0.1, -0.0041, 0.00005, 'OK', '2025-06-27 18:27:13');
INSERT INTO `wcs_autoocv_clear_h` VALUES (401, 17, 0.1, -0.0086, 0.00005, 'OK', '2025-06-27 18:27:13');
INSERT INTO `wcs_autoocv_clear_h` VALUES (402, 18, 0.1, -0.009, 0.00005, 'OK', '2025-06-27 18:27:13');
INSERT INTO `wcs_autoocv_clear_h` VALUES (403, 19, 0.1, -0.0126, 0.00005, 'OK', '2025-06-27 18:27:14');
INSERT INTO `wcs_autoocv_clear_h` VALUES (404, 20, 0.1, -0.0167, 0.00005, 'OK', '2025-06-27 18:27:14');
INSERT INTO `wcs_autoocv_clear_h` VALUES (405, 21, 0.1, -0.0149, 0.00005, 'OK', '2025-06-27 18:27:14');
INSERT INTO `wcs_autoocv_clear_h` VALUES (406, 22, 0.1, -0.018, 0.00005, 'OK', '2025-06-27 18:27:14');
INSERT INTO `wcs_autoocv_clear_h` VALUES (407, 23, 0.1, -0.0141, 0.00005, 'OK', '2025-06-27 18:27:15');
INSERT INTO `wcs_autoocv_clear_h` VALUES (408, 24, 0.1, -0.0143, 0.00005, 'OK', '2025-06-27 18:27:15');
INSERT INTO `wcs_autoocv_clear_h` VALUES (409, 25, 0.1, -0.0145, 0.00005, 'OK', '2025-06-27 18:27:15');
INSERT INTO `wcs_autoocv_clear_h` VALUES (410, 26, 0.1, -0.0125, 0.00005, 'OK', '2025-06-27 18:27:15');
INSERT INTO `wcs_autoocv_clear_h` VALUES (411, 27, 0.1, -0.0131, 0.00005, 'OK', '2025-06-27 18:27:16');
INSERT INTO `wcs_autoocv_clear_h` VALUES (412, 28, 0.1, -0.0099, 0.00005, 'OK', '2025-06-27 18:27:16');
INSERT INTO `wcs_autoocv_clear_h` VALUES (413, 29, 0.1, -0.0077, 0.00005, 'OK', '2025-06-27 18:27:16');
INSERT INTO `wcs_autoocv_clear_h` VALUES (414, 30, 0.1, -0.0068, 0.00005, 'OK', '2025-06-27 18:27:16');
INSERT INTO `wcs_autoocv_clear_h` VALUES (415, 31, 0.1, -0.0008, 0.00005, 'OK', '2025-06-27 18:27:17');
INSERT INTO `wcs_autoocv_clear_h` VALUES (416, 32, 0.1, 0, 0.00005, 'OK', '2025-06-27 18:27:17');
INSERT INTO `wcs_autoocv_clear_h` VALUES (417, 33, 0.1, 0.0018, 0.00005, 'OK', '2025-06-27 18:27:17');
INSERT INTO `wcs_autoocv_clear_h` VALUES (418, 34, 0.1, 0.0039, 0.00005, 'OK', '2025-06-27 18:27:17');
INSERT INTO `wcs_autoocv_clear_h` VALUES (419, 35, 0.1, 0.0028, 0.00005, 'OK', '2025-06-27 18:27:18');
INSERT INTO `wcs_autoocv_clear_h` VALUES (420, 36, 0.1, 0.0033, 0.00005, 'OK', '2025-06-27 18:27:18');
INSERT INTO `wcs_autoocv_clear_h` VALUES (421, 37, 0.1, 0.0034, 0.00005, 'OK', '2025-06-27 18:27:18');
INSERT INTO `wcs_autoocv_clear_h` VALUES (422, 38, 0.1, 0.0065, 0.00005, 'OK', '2025-06-27 18:27:18');
INSERT INTO `wcs_autoocv_clear_h` VALUES (423, 39, 0.1, 0.0065, 0.00005, 'OK', '2025-06-27 18:27:19');
INSERT INTO `wcs_autoocv_clear_h` VALUES (424, 40, 0.1, 0.0093, 0.00005, 'OK', '2025-06-27 18:27:19');
INSERT INTO `wcs_autoocv_clear_h` VALUES (425, 41, 0.1, 0.0102, 0.00005, 'OK', '2025-06-27 18:27:19');
INSERT INTO `wcs_autoocv_clear_h` VALUES (426, 42, 0.1, 0.0106, 0.00005, 'OK', '2025-06-27 18:27:19');
INSERT INTO `wcs_autoocv_clear_h` VALUES (427, 43, 0.1, 0.0156, 0.00005, 'OK', '2025-06-27 18:27:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (428, 44, 0.1, 0.0147, 0.00005, 'OK', '2025-06-27 18:27:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (429, 45, 0.1, 0.0104, 0.00005, 'OK', '2025-06-27 18:27:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (430, 46, 0.1, 0.0086, 0.00005, 'OK', '2025-06-27 18:27:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (431, 47, 0.1, 0.0082, 0.00005, 'OK', '2025-06-27 18:27:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (432, 48, 0.1, 0.0086, 0.00005, 'OK', '2025-06-27 18:27:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (433, 1, 0.1, 0.0128, 0.00029, 'OK', '2025-06-29 09:26:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (434, 2, 0.1, 0.0101, 0.00029, 'OK', '2025-06-29 09:26:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (435, 3, 0.1, 0.0095, 0.00029, 'OK', '2025-06-29 09:26:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (436, 4, 0.1, 0.0087, 0.00029, 'OK', '2025-06-29 09:26:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (437, 5, 0.1, 0.0089, 0.00029, 'OK', '2025-06-29 09:26:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (438, 6, 0.1, 0.0061, 0.00029, 'OK', '2025-06-29 09:26:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (439, 7, 0.1, 0.0058, 0.00029, 'OK', '2025-06-29 09:26:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (440, 8, 0.1, 0.0039, 0.00029, 'OK', '2025-06-29 09:26:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (441, 9, 0.1, 0.0036, 0.00029, 'OK', '2025-06-29 09:26:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (442, 10, 0.1, 0.0006, 0.00029, 'OK', '2025-06-29 09:26:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (443, 11, 0.1, 0.0012, 0.00029, 'OK', '2025-06-29 09:26:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (444, 12, 0.1, -0.0005, 0.00029, 'OK', '2025-06-29 09:26:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (445, 13, 0.1, -0.0006, 0.00029, 'OK', '2025-06-29 09:26:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (446, 14, 0.1, -0.0023, 0.00029, 'OK', '2025-06-29 09:26:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (447, 15, 0.1, -0.0052, 0.00029, 'OK', '2025-06-29 09:26:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (448, 16, 0.1, -0.0038, 0.00029, 'OK', '2025-06-29 09:26:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (449, 17, 0.1, -0.0078, 0.00029, 'OK', '2025-06-29 09:26:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (450, 18, 0.1, -0.0085, 0.00029, 'OK', '2025-06-29 09:26:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (451, 19, 0.1, -0.012, 0.00029, 'OK', '2025-06-29 09:26:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (452, 20, 0.1, -0.0161, 0.00029, 'OK', '2025-06-29 09:26:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (453, 21, 0.1, -0.0144, 0.00029, 'OK', '2025-06-29 09:26:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (454, 22, 0.1, -0.0173, 0.00029, 'OK', '2025-06-29 09:26:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (455, 23, 0.1, -0.0141, 0.00029, 'OK', '2025-06-29 09:26:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (456, 24, 0.1, -0.0144, 0.00029, 'OK', '2025-06-29 09:26:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (457, 25, 0.1, -0.0146, 0.00029, 'OK', '2025-06-29 09:26:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (458, 26, 0.1, -0.0123, 0.00029, 'OK', '2025-06-29 09:26:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (459, 27, 0.1, -0.0134, 0.00029, 'OK', '2025-06-29 09:26:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (460, 28, 0.1, -0.0104, 0.00029, 'OK', '2025-06-29 09:26:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (461, 29, 0.1, -0.0077, 0.00029, 'OK', '2025-06-29 09:26:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (462, 30, 0.1, -0.0067, 0.00029, 'OK', '2025-06-29 09:26:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (463, 31, 0.1, -0.0008, 0.00029, 'OK', '2025-06-29 09:26:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (464, 32, 0.1, -0.0001, 0.00029, 'OK', '2025-06-29 09:26:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (465, 33, 0.1, 0.0018, 0.00029, 'OK', '2025-06-29 09:26:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (466, 34, 0.1, 0.004, 0.00029, 'OK', '2025-06-29 09:26:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (467, 35, 0.1, 0.0027, 0.00029, 'OK', '2025-06-29 09:27:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (468, 36, 0.1, 0.0035, 0.00029, 'OK', '2025-06-29 09:27:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (469, 37, 0.1, 0.0039, 0.00029, 'OK', '2025-06-29 09:27:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (470, 38, 0.1, 0.0067, 0.00029, 'OK', '2025-06-29 09:27:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (471, 39, 0.1, 0.0068, 0.00029, 'OK', '2025-06-29 09:27:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (472, 40, 0.1, 0.0096, 0.00029, 'OK', '2025-06-29 09:27:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (473, 41, 0.1, 0.0105, 0.00029, 'OK', '2025-06-29 09:27:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (474, 42, 0.1, 0.0109, 0.00029, 'OK', '2025-06-29 09:27:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (475, 43, 0.1, 0.0158, 0.00029, 'OK', '2025-06-29 09:27:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (476, 44, 0.1, 0.0148, 0.00029, 'OK', '2025-06-29 09:27:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (477, 45, 0.1, 0.0098, 0.00029, 'OK', '2025-06-29 09:27:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (478, 46, 0.1, 0.0085, 0.00029, 'OK', '2025-06-29 09:27:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (479, 47, 0.1, 0.0078, 0.00029, 'OK', '2025-06-29 09:27:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (480, 48, 0.1, 0.0084, 0.00029, 'OK', '2025-06-29 09:27:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (481, 1, 0.1, 0.012, -0.00034, 'OK', '2025-06-29 09:27:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (482, 2, 0.1, 0.0095, -0.00034, 'OK', '2025-06-29 09:27:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (483, 3, 0.1, 0.009, -0.00034, 'OK', '2025-06-29 09:27:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (484, 4, 0.1, 0.0082, -0.00034, 'OK', '2025-06-29 09:27:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (485, 5, 0.1, 0.0084, -0.00034, 'OK', '2025-06-29 09:27:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (486, 6, 0.1, 0.0055, -0.00034, 'OK', '2025-06-29 09:27:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (487, 7, 0.1, 0.0054, -0.00034, 'OK', '2025-06-29 09:27:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (488, 8, 0.1, 0.0033, -0.00034, 'OK', '2025-06-29 09:27:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (489, 9, 0.1, 0.0029, -0.00034, 'OK', '2025-06-29 09:27:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (490, 10, 0.1, -0.0001, -0.00034, 'OK', '2025-06-29 09:27:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (491, 11, 0.1, 0.0006, -0.00034, 'OK', '2025-06-29 09:27:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (492, 12, 0.1, -0.0011, -0.00034, 'OK', '2025-06-29 09:27:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (493, 13, 0.1, -0.0016, -0.00034, 'OK', '2025-06-29 09:27:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (494, 14, 0.1, -0.003, -0.00034, 'OK', '2025-06-29 09:27:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (495, 15, 0.1, -0.0056, -0.00034, 'OK', '2025-06-29 09:27:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (496, 16, 0.1, -0.0045, -0.00034, 'OK', '2025-06-29 09:27:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (497, 17, 0.1, -0.0087, -0.00034, 'OK', '2025-06-29 09:27:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (498, 18, 0.1, -0.0093, -0.00034, 'OK', '2025-06-29 09:27:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (499, 19, 0.1, -0.0127, -0.00034, 'OK', '2025-06-29 09:27:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (500, 20, 0.1, -0.0167, -0.00034, 'OK', '2025-06-29 09:27:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (501, 21, 0.1, -0.015, -0.00034, 'OK', '2025-06-29 09:27:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (502, 22, 0.1, -0.018, -0.00034, 'OK', '2025-06-29 09:27:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (503, 23, 0.1, -0.0146, -0.00034, 'OK', '2025-06-29 09:27:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (504, 24, 0.1, -0.015, -0.00034, 'OK', '2025-06-29 09:27:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (505, 25, 0.1, -0.0152, -0.00034, 'OK', '2025-06-29 09:27:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (506, 26, 0.1, -0.0129, -0.00034, 'OK', '2025-06-29 09:27:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (507, 27, 0.1, -0.014, -0.00034, 'OK', '2025-06-29 09:27:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (508, 28, 0.1, -0.0108, -0.00034, 'OK', '2025-06-29 09:27:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (509, 29, 0.1, -0.0086, -0.00034, 'OK', '2025-06-29 09:27:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (510, 30, 0.1, -0.0073, -0.00034, 'OK', '2025-06-29 09:27:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (511, 31, 0.1, -0.0015, -0.00034, 'OK', '2025-06-29 09:27:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (512, 32, 0.1, -0.0006, -0.00034, 'OK', '2025-06-29 09:27:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (513, 33, 0.1, 0.0006, -0.00034, 'OK', '2025-06-29 09:27:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (514, 34, 0.1, 0.0035, -0.00034, 'OK', '2025-06-29 09:27:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (515, 35, 0.1, 0.0023, -0.00034, 'OK', '2025-06-29 09:27:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (516, 36, 0.1, 0.0029, -0.00034, 'OK', '2025-06-29 09:27:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (517, 37, 0.1, 0.0031, -0.00034, 'OK', '2025-06-29 09:27:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (518, 38, 0.1, 0.006, -0.00034, 'OK', '2025-06-29 09:27:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (519, 39, 0.1, 0.006, -0.00034, 'OK', '2025-06-29 09:27:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (520, 40, 0.1, 0.0091, -0.00034, 'OK', '2025-06-29 09:27:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (521, 41, 0.1, 0.0099, -0.00034, 'OK', '2025-06-29 09:27:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (522, 42, 0.1, 0.0105, -0.00034, 'OK', '2025-06-29 09:27:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (523, 43, 0.1, 0.0152, -0.00034, 'OK', '2025-06-29 09:27:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (524, 44, 0.1, 0.0144, -0.00034, 'OK', '2025-06-29 09:27:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (525, 45, 0.1, 0.0093, -0.00034, 'OK', '2025-06-29 09:27:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (526, 46, 0.1, 0.0081, -0.00034, 'OK', '2025-06-29 09:27:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (527, 47, 0.1, 0.0071, -0.00034, 'OK', '2025-06-29 09:27:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (528, 48, 0.1, 0.0077, -0.00034, 'OK', '2025-06-29 09:27:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (529, 1, 0.1, 0.0122, -0.00033, 'OK', '2025-06-29 09:30:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (530, 2, 0.1, 0.0094, -0.00033, 'OK', '2025-06-29 09:30:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (531, 3, 0.1, 0.0089, -0.00033, 'OK', '2025-06-29 09:30:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (532, 4, 0.1, 0.0081, -0.00033, 'OK', '2025-06-29 09:30:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (533, 5, 0.1, 0.0083, -0.00033, 'OK', '2025-06-29 09:30:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (534, 6, 0.1, 0.0055, -0.00033, 'OK', '2025-06-29 09:30:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (535, 7, 0.1, 0.0055, -0.00033, 'OK', '2025-06-29 09:30:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (536, 8, 0.1, 0.0033, -0.00033, 'OK', '2025-06-29 09:30:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (537, 9, 0.1, 0.0029, -0.00033, 'OK', '2025-06-29 09:30:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (538, 10, 0.1, 0.0001, -0.00033, 'OK', '2025-06-29 09:30:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (539, 11, 0.1, 0.0006, -0.00033, 'OK', '2025-06-29 09:30:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (540, 12, 0.1, -0.0011, -0.00033, 'OK', '2025-06-29 09:30:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (541, 13, 0.1, -0.0013, -0.00033, 'OK', '2025-06-29 09:30:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (542, 14, 0.1, -0.0029, -0.00033, 'OK', '2025-06-29 09:30:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (543, 15, 0.1, -0.0058, -0.00033, 'OK', '2025-06-29 09:30:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (544, 16, 0.1, -0.0044, -0.00033, 'OK', '2025-06-29 09:30:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (545, 17, 0.1, -0.0087, -0.00033, 'OK', '2025-06-29 09:30:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (546, 18, 0.1, -0.0092, -0.00033, 'OK', '2025-06-29 09:30:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (547, 19, 0.1, -0.0127, -0.00033, 'OK', '2025-06-29 09:30:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (548, 20, 0.1, -0.0167, -0.00033, 'OK', '2025-06-29 09:30:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (549, 21, 0.1, -0.0149, -0.00033, 'OK', '2025-06-29 09:30:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (550, 22, 0.1, -0.018, -0.00033, 'OK', '2025-06-29 09:30:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (551, 23, 0.1, -0.0147, -0.00033, 'OK', '2025-06-29 09:30:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (552, 24, 0.1, -0.015, -0.00033, 'OK', '2025-06-29 09:30:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (553, 25, 0.1, -0.0152, -0.00033, 'OK', '2025-06-29 09:30:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (554, 26, 0.1, -0.013, -0.00033, 'OK', '2025-06-29 09:30:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (555, 27, 0.1, -0.014, -0.00033, 'OK', '2025-06-29 09:30:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (556, 28, 0.1, -0.0111, -0.00033, 'OK', '2025-06-29 09:30:39');
INSERT INTO `wcs_autoocv_clear_h` VALUES (557, 29, 0.1, -0.0084, -0.00033, 'OK', '2025-06-29 09:30:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (558, 30, 0.1, -0.0074, -0.00033, 'OK', '2025-06-29 09:30:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (559, 31, 0.1, -0.0013, -0.00033, 'OK', '2025-06-29 09:30:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (560, 32, 0.1, -0.0007, -0.00033, 'OK', '2025-06-29 09:30:40');
INSERT INTO `wcs_autoocv_clear_h` VALUES (561, 33, 0.1, 0.0011, -0.00033, 'OK', '2025-06-29 09:30:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (562, 34, 0.1, 0.0033, -0.00033, 'OK', '2025-06-29 09:30:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (563, 35, 0.1, 0.0022, -0.00033, 'OK', '2025-06-29 09:30:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (564, 36, 0.1, 0.003, -0.00033, 'OK', '2025-06-29 09:30:41');
INSERT INTO `wcs_autoocv_clear_h` VALUES (565, 37, 0.1, 0.0032, -0.00033, 'OK', '2025-06-29 09:30:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (566, 38, 0.1, 0.0061, -0.00033, 'OK', '2025-06-29 09:30:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (567, 39, 0.1, 0.0062, -0.00033, 'OK', '2025-06-29 09:30:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (568, 40, 0.1, 0.009, -0.00033, 'OK', '2025-06-29 09:30:42');
INSERT INTO `wcs_autoocv_clear_h` VALUES (569, 41, 0.1, 0.0101, -0.00033, 'OK', '2025-06-29 09:30:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (570, 42, 0.1, 0.0103, -0.00033, 'OK', '2025-06-29 09:30:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (571, 43, 0.1, 0.0152, -0.00033, 'OK', '2025-06-29 09:30:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (572, 44, 0.1, 0.0142, -0.00033, 'OK', '2025-06-29 09:30:43');
INSERT INTO `wcs_autoocv_clear_h` VALUES (573, 45, 0.1, 0.0091, -0.00033, 'OK', '2025-06-29 09:30:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (574, 46, 0.1, 0.0078, -0.00033, 'OK', '2025-06-29 09:30:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (575, 47, 0.1, 0.0073, -0.00033, 'OK', '2025-06-29 09:30:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (576, 48, 0.1, 0.0078, -0.00033, 'OK', '2025-06-29 09:30:44');
INSERT INTO `wcs_autoocv_clear_h` VALUES (577, 1, 0.1, 0.0128, 0.00029, 'OK', '2025-06-29 09:31:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (578, 2, 0.1, 0.01, 0.00029, 'OK', '2025-06-29 09:31:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (579, 3, 0.1, 0.0095, 0.00029, 'OK', '2025-06-29 09:31:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (580, 4, 0.1, 0.0088, 0.00029, 'OK', '2025-06-29 09:31:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (581, 5, 0.1, 0.009, 0.00029, 'OK', '2025-06-29 09:31:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (582, 6, 0.1, 0.0061, 0.00029, 'OK', '2025-06-29 09:31:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (583, 7, 0.1, 0.006, 0.00029, 'OK', '2025-06-29 09:31:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (584, 8, 0.1, 0.0039, 0.00029, 'OK', '2025-06-29 09:31:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (585, 9, 0.1, 0.0034, 0.00029, 'OK', '2025-06-29 09:31:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (586, 10, 0.1, 0.0007, 0.00029, 'OK', '2025-06-29 09:31:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (587, 11, 0.1, 0.0012, 0.00029, 'OK', '2025-06-29 09:31:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (588, 12, 0.1, -0.0005, 0.00029, 'OK', '2025-06-29 09:31:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (589, 13, 0.1, -0.0008, 0.00029, 'OK', '2025-06-29 09:31:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (590, 14, 0.1, -0.0023, 0.00029, 'OK', '2025-06-29 09:31:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (591, 15, 0.1, -0.0051, 0.00029, 'OK', '2025-06-29 09:31:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (592, 16, 0.1, -0.0038, 0.00029, 'OK', '2025-06-29 09:31:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (593, 17, 0.1, -0.0078, 0.00029, 'OK', '2025-06-29 09:31:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (594, 18, 0.1, -0.0087, 0.00029, 'OK', '2025-06-29 09:31:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (595, 19, 0.1, -0.0122, 0.00029, 'OK', '2025-06-29 09:31:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (596, 20, 0.1, -0.0161, 0.00029, 'OK', '2025-06-29 09:31:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (597, 21, 0.1, -0.0144, 0.00029, 'OK', '2025-06-29 09:31:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (598, 22, 0.1, -0.0174, 0.00029, 'OK', '2025-06-29 09:31:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (599, 23, 0.1, -0.0142, 0.00029, 'OK', '2025-06-29 09:31:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (600, 24, 0.1, -0.0143, 0.00029, 'OK', '2025-06-29 09:31:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (601, 25, 0.1, -0.0146, 0.00029, 'OK', '2025-06-29 09:31:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (602, 26, 0.1, -0.0124, 0.00029, 'OK', '2025-06-29 09:31:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (603, 27, 0.1, -0.0134, 0.00029, 'OK', '2025-06-29 09:31:06');
INSERT INTO `wcs_autoocv_clear_h` VALUES (604, 28, 0.1, -0.0104, 0.00029, 'OK', '2025-06-29 09:31:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (605, 29, 0.1, -0.0077, 0.00029, 'OK', '2025-06-29 09:31:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (606, 30, 0.1, -0.0067, 0.00029, 'OK', '2025-06-29 09:31:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (607, 31, 0.1, -0.0008, 0.00029, 'OK', '2025-06-29 09:31:07');
INSERT INTO `wcs_autoocv_clear_h` VALUES (608, 32, 0.1, 0, 0.00029, 'OK', '2025-06-29 09:31:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (609, 33, 0.1, 0.0018, 0.00029, 'OK', '2025-06-29 09:31:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (610, 34, 0.1, 0.0039, 0.00029, 'OK', '2025-06-29 09:31:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (611, 35, 0.1, 0.0028, 0.00029, 'OK', '2025-06-29 09:31:08');
INSERT INTO `wcs_autoocv_clear_h` VALUES (612, 36, 0.1, 0.0037, 0.00029, 'OK', '2025-06-29 09:31:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (613, 37, 0.1, 0.0039, 0.00029, 'OK', '2025-06-29 09:31:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (614, 38, 0.1, 0.0067, 0.00029, 'OK', '2025-06-29 09:31:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (615, 39, 0.1, 0.0069, 0.00029, 'OK', '2025-06-29 09:31:09');
INSERT INTO `wcs_autoocv_clear_h` VALUES (616, 40, 0.1, 0.0095, 0.00029, 'OK', '2025-06-29 09:31:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (617, 41, 0.1, 0.0107, 0.00029, 'OK', '2025-06-29 09:31:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (618, 42, 0.1, 0.0111, 0.00029, 'OK', '2025-06-29 09:31:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (619, 43, 0.1, 0.0159, 0.00029, 'OK', '2025-06-29 09:31:10');
INSERT INTO `wcs_autoocv_clear_h` VALUES (620, 44, 0.1, 0.0149, 0.00029, 'OK', '2025-06-29 09:31:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (621, 45, 0.1, 0.0097, 0.00029, 'OK', '2025-06-29 09:31:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (622, 46, 0.1, 0.0083, 0.00029, 'OK', '2025-06-29 09:31:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (623, 47, 0.1, 0.0078, 0.00029, 'OK', '2025-06-29 09:31:11');
INSERT INTO `wcs_autoocv_clear_h` VALUES (624, 48, 0.1, 0.0083, 0.00029, 'OK', '2025-06-29 09:31:12');
INSERT INTO `wcs_autoocv_clear_h` VALUES (625, 1, 0.1, 0.0129, 0.00025, 'OK', '2025-06-29 09:31:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (626, 2, 0.1, 0.0099, 0.00025, 'OK', '2025-06-29 09:31:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (627, 3, 0.1, 0.0094, 0.00025, 'OK', '2025-06-29 09:31:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (628, 4, 0.1, 0.0087, 0.00025, 'OK', '2025-06-29 09:31:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (629, 5, 0.1, 0.0088, 0.00025, 'OK', '2025-06-29 09:31:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (630, 6, 0.1, 0.006, 0.00025, 'OK', '2025-06-29 09:31:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (631, 7, 0.1, 0.0059, 0.00025, 'OK', '2025-06-29 09:31:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (632, 8, 0.1, 0.0038, 0.00025, 'OK', '2025-06-29 09:31:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (633, 9, 0.1, 0.0034, 0.00025, 'OK', '2025-06-29 09:31:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (634, 10, 0.1, 0.0008, 0.00025, 'OK', '2025-06-29 09:31:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (635, 11, 0.1, 0.0012, 0.00025, 'OK', '2025-06-29 09:31:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (636, 12, 0.1, -0.0005, 0.00025, 'OK', '2025-06-29 09:31:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (637, 13, 0.1, -0.0009, 0.00025, 'OK', '2025-06-29 09:31:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (638, 14, 0.1, -0.0023, 0.00025, 'OK', '2025-06-29 09:31:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (639, 15, 0.1, -0.0051, 0.00025, 'OK', '2025-06-29 09:31:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (640, 16, 0.1, -0.0039, 0.00025, 'OK', '2025-06-29 09:31:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (641, 17, 0.1, -0.0079, 0.00025, 'OK', '2025-06-29 09:31:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (642, 18, 0.1, -0.0087, 0.00025, 'OK', '2025-06-29 09:31:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (643, 19, 0.1, -0.012, 0.00025, 'OK', '2025-06-29 09:31:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (644, 20, 0.1, -0.0161, 0.00025, 'OK', '2025-06-29 09:31:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (645, 21, 0.1, -0.0144, 0.00025, 'OK', '2025-06-29 09:31:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (646, 22, 0.1, -0.0175, 0.00025, 'OK', '2025-06-29 09:31:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (647, 23, 0.1, -0.014, 0.00025, 'OK', '2025-06-29 09:31:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (648, 24, 0.1, -0.0144, 0.00025, 'OK', '2025-06-29 09:31:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (649, 25, 0.1, -0.0146, 0.00025, 'OK', '2025-06-29 09:31:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (650, 26, 0.1, -0.0125, 0.00025, 'OK', '2025-06-29 09:31:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (651, 27, 0.1, -0.0135, 0.00025, 'OK', '2025-06-29 09:31:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (652, 28, 0.1, -0.0104, 0.00025, 'OK', '2025-06-29 09:31:33');
INSERT INTO `wcs_autoocv_clear_h` VALUES (653, 29, 0.1, -0.0078, 0.00025, 'OK', '2025-06-29 09:31:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (654, 30, 0.1, -0.0068, 0.00025, 'OK', '2025-06-29 09:31:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (655, 31, 0.1, -0.0008, 0.00025, 'OK', '2025-06-29 09:31:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (656, 32, 0.1, 0.0001, 0.00025, 'OK', '2025-06-29 09:31:34');
INSERT INTO `wcs_autoocv_clear_h` VALUES (657, 33, 0.1, 0.0018, 0.00025, 'OK', '2025-06-29 09:31:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (658, 34, 0.1, 0.0039, 0.00025, 'OK', '2025-06-29 09:31:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (659, 35, 0.1, 0.0028, 0.00025, 'OK', '2025-06-29 09:31:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (660, 36, 0.1, 0.0036, 0.00025, 'OK', '2025-06-29 09:31:35');
INSERT INTO `wcs_autoocv_clear_h` VALUES (661, 37, 0.1, 0.0037, 0.00025, 'OK', '2025-06-29 09:31:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (662, 38, 0.1, 0.0067, 0.00025, 'OK', '2025-06-29 09:31:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (663, 39, 0.1, 0.0068, 0.00025, 'OK', '2025-06-29 09:31:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (664, 40, 0.1, 0.0095, 0.00025, 'OK', '2025-06-29 09:31:36');
INSERT INTO `wcs_autoocv_clear_h` VALUES (665, 41, 0.1, 0.0106, 0.00025, 'OK', '2025-06-29 09:31:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (666, 42, 0.1, 0.0112, 0.00025, 'OK', '2025-06-29 09:31:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (667, 43, 0.1, 0.0159, 0.00025, 'OK', '2025-06-29 09:31:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (668, 44, 0.1, 0.0148, 0.00025, 'OK', '2025-06-29 09:31:37');
INSERT INTO `wcs_autoocv_clear_h` VALUES (669, 45, 0.1, 0.0097, 0.00025, 'OK', '2025-06-29 09:31:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (670, 46, 0.1, 0.0082, 0.00025, 'OK', '2025-06-29 09:31:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (671, 47, 0.1, 0.0077, 0.00025, 'OK', '2025-06-29 09:31:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (672, 48, 0.1, 0.0083, 0.00025, 'OK', '2025-06-29 09:31:38');
INSERT INTO `wcs_autoocv_clear_h` VALUES (673, 1, 0.1, 0.0128, 0.0002, 'OK', '2025-06-29 09:31:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (674, 2, 0.1, 0.0099, 0.0002, 'OK', '2025-06-29 09:31:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (675, 3, 0.1, 0.0094, 0.0002, 'OK', '2025-06-29 09:31:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (676, 4, 0.1, 0.0087, 0.0002, 'OK', '2025-06-29 09:31:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (677, 5, 0.1, 0.0088, 0.0002, 'OK', '2025-06-29 09:31:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (678, 6, 0.1, 0.006, 0.0002, 'OK', '2025-06-29 09:31:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (679, 7, 0.1, 0.0059, 0.0002, 'OK', '2025-06-29 09:31:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (680, 8, 0.1, 0.0038, 0.0002, 'OK', '2025-06-29 09:31:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (681, 9, 0.1, 0.0034, 0.0002, 'OK', '2025-06-29 09:31:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (682, 10, 0.1, 0.0007, 0.0002, 'OK', '2025-06-29 09:31:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (683, 11, 0.1, 0.0012, 0.0002, 'OK', '2025-06-29 09:31:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (684, 12, 0.1, -0.0005, 0.0002, 'OK', '2025-06-29 09:31:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (685, 13, 0.1, -0.0008, 0.0002, 'OK', '2025-06-29 09:31:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (686, 14, 0.1, -0.0023, 0.0002, 'OK', '2025-06-29 09:31:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (687, 15, 0.1, -0.0053, 0.0002, 'OK', '2025-06-29 09:31:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (688, 16, 0.1, -0.004, 0.0002, 'OK', '2025-06-29 09:31:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (689, 17, 0.1, -0.008, 0.0002, 'OK', '2025-06-29 09:31:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (690, 18, 0.1, -0.0088, 0.0002, 'OK', '2025-06-29 09:31:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (691, 19, 0.1, -0.0121, 0.0002, 'OK', '2025-06-29 09:31:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (692, 20, 0.1, -0.0161, 0.0002, 'OK', '2025-06-29 09:31:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (693, 21, 0.1, -0.0143, 0.0002, 'OK', '2025-06-29 09:31:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (694, 22, 0.1, -0.0174, 0.0002, 'OK', '2025-06-29 09:31:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (695, 23, 0.1, -0.0141, 0.0002, 'OK', '2025-06-29 09:31:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (696, 24, 0.1, -0.0144, 0.0002, 'OK', '2025-06-29 09:31:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (697, 25, 0.1, -0.0148, 0.0002, 'OK', '2025-06-29 09:31:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (698, 26, 0.1, -0.0124, 0.0002, 'OK', '2025-06-29 09:31:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (699, 27, 0.1, -0.0136, 0.0002, 'OK', '2025-06-29 09:31:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (700, 28, 0.1, -0.0106, 0.0002, 'OK', '2025-06-29 09:32:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (701, 29, 0.1, -0.0079, 0.0002, 'OK', '2025-06-29 09:32:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (702, 30, 0.1, -0.0069, 0.0002, 'OK', '2025-06-29 09:32:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (703, 31, 0.1, -0.0009, 0.0002, 'OK', '2025-06-29 09:32:00');
INSERT INTO `wcs_autoocv_clear_h` VALUES (704, 32, 0.1, -0.0001, 0.0002, 'OK', '2025-06-29 09:32:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (705, 33, 0.1, 0.0016, 0.0002, 'OK', '2025-06-29 09:32:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (706, 34, 0.1, 0.0039, 0.0002, 'OK', '2025-06-29 09:32:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (707, 35, 0.1, 0.0027, 0.0002, 'OK', '2025-06-29 09:32:01');
INSERT INTO `wcs_autoocv_clear_h` VALUES (708, 36, 0.1, 0.0034, 0.0002, 'OK', '2025-06-29 09:32:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (709, 37, 0.1, 0.0036, 0.0002, 'OK', '2025-06-29 09:32:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (710, 38, 0.1, 0.0067, 0.0002, 'OK', '2025-06-29 09:32:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (711, 39, 0.1, 0.0068, 0.0002, 'OK', '2025-06-29 09:32:02');
INSERT INTO `wcs_autoocv_clear_h` VALUES (712, 40, 0.1, 0.0095, 0.0002, 'OK', '2025-06-29 09:32:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (713, 41, 0.1, 0.0106, 0.0002, 'OK', '2025-06-29 09:32:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (714, 42, 0.1, 0.0111, 0.0002, 'OK', '2025-06-29 09:32:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (715, 43, 0.1, 0.016, 0.0002, 'OK', '2025-06-29 09:32:03');
INSERT INTO `wcs_autoocv_clear_h` VALUES (716, 44, 0.1, 0.0147, 0.0002, 'OK', '2025-06-29 09:32:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (717, 45, 0.1, 0.0096, 0.0002, 'OK', '2025-06-29 09:32:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (718, 46, 0.1, 0.0082, 0.0002, 'OK', '2025-06-29 09:32:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (719, 47, 0.1, 0.0076, 0.0002, 'OK', '2025-06-29 09:32:04');
INSERT INTO `wcs_autoocv_clear_h` VALUES (720, 48, 0.1, 0.0083, 0.0002, 'OK', '2025-06-29 09:32:05');
INSERT INTO `wcs_autoocv_clear_h` VALUES (721, 1, 0.1, 0.0128, 0.00026, 'OK', '2025-06-29 09:32:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (722, 2, 0.1, 0.0099, 0.00026, 'OK', '2025-06-29 09:32:20');
INSERT INTO `wcs_autoocv_clear_h` VALUES (723, 3, 0.1, 0.0095, 0.00026, 'OK', '2025-06-29 09:32:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (724, 4, 0.1, 0.0088, 0.00026, 'OK', '2025-06-29 09:32:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (725, 5, 0.1, 0.0089, 0.00026, 'OK', '2025-06-29 09:32:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (726, 6, 0.1, 0.0061, 0.00026, 'OK', '2025-06-29 09:32:21');
INSERT INTO `wcs_autoocv_clear_h` VALUES (727, 7, 0.1, 0.0059, 0.00026, 'OK', '2025-06-29 09:32:22');
INSERT INTO `wcs_autoocv_clear_h` VALUES (728, 8, 0.1, 0.0038, 0.00026, 'OK', '2025-06-29 09:32:22');
INSERT INTO `wcs_autoocv_clear_h` VALUES (729, 9, 0.1, 0.0034, 0.00026, 'OK', '2025-06-29 09:32:22');
INSERT INTO `wcs_autoocv_clear_h` VALUES (730, 10, 0.1, 0.0006, 0.00026, 'OK', '2025-06-29 09:32:22');
INSERT INTO `wcs_autoocv_clear_h` VALUES (731, 11, 0.1, 0.0013, 0.00026, 'OK', '2025-06-29 09:32:23');
INSERT INTO `wcs_autoocv_clear_h` VALUES (732, 12, 0.1, -0.0005, 0.00026, 'OK', '2025-06-29 09:32:23');
INSERT INTO `wcs_autoocv_clear_h` VALUES (733, 13, 0.1, -0.0008, 0.00026, 'OK', '2025-06-29 09:32:23');
INSERT INTO `wcs_autoocv_clear_h` VALUES (734, 14, 0.1, -0.0023, 0.00026, 'OK', '2025-06-29 09:32:23');
INSERT INTO `wcs_autoocv_clear_h` VALUES (735, 15, 0.1, -0.005, 0.00026, 'OK', '2025-06-29 09:32:24');
INSERT INTO `wcs_autoocv_clear_h` VALUES (736, 16, 0.1, -0.0039, 0.00026, 'OK', '2025-06-29 09:32:24');
INSERT INTO `wcs_autoocv_clear_h` VALUES (737, 17, 0.1, -0.008, 0.00026, 'OK', '2025-06-29 09:32:24');
INSERT INTO `wcs_autoocv_clear_h` VALUES (738, 18, 0.1, -0.0088, 0.00026, 'OK', '2025-06-29 09:32:24');
INSERT INTO `wcs_autoocv_clear_h` VALUES (739, 19, 0.1, -0.012, 0.00026, 'OK', '2025-06-29 09:32:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (740, 20, 0.1, -0.0161, 0.00026, 'OK', '2025-06-29 09:32:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (741, 21, 0.1, -0.0143, 0.00026, 'OK', '2025-06-29 09:32:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (742, 22, 0.1, -0.0174, 0.00026, 'OK', '2025-06-29 09:32:25');
INSERT INTO `wcs_autoocv_clear_h` VALUES (743, 23, 0.1, -0.014, 0.00026, 'OK', '2025-06-29 09:32:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (744, 24, 0.1, -0.0144, 0.00026, 'OK', '2025-06-29 09:32:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (745, 25, 0.1, -0.0147, 0.00026, 'OK', '2025-06-29 09:32:26');
INSERT INTO `wcs_autoocv_clear_h` VALUES (746, 26, 0.1, -0.0125, 0.00026, 'OK', '2025-06-29 09:32:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (747, 27, 0.1, -0.0135, 0.00026, 'OK', '2025-06-29 09:32:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (748, 28, 0.1, -0.0105, 0.00026, 'OK', '2025-06-29 09:32:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (749, 29, 0.1, -0.0078, 0.00026, 'OK', '2025-06-29 09:32:27');
INSERT INTO `wcs_autoocv_clear_h` VALUES (750, 30, 0.1, -0.0068, 0.00026, 'OK', '2025-06-29 09:32:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (751, 31, 0.1, -0.001, 0.00026, 'OK', '2025-06-29 09:32:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (752, 32, 0.1, 0, 0.00026, 'OK', '2025-06-29 09:32:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (753, 33, 0.1, 0.0018, 0.00026, 'OK', '2025-06-29 09:32:28');
INSERT INTO `wcs_autoocv_clear_h` VALUES (754, 34, 0.1, 0.0039, 0.00026, 'OK', '2025-06-29 09:32:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (755, 35, 0.1, 0.0029, 0.00026, 'OK', '2025-06-29 09:32:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (756, 36, 0.1, 0.0035, 0.00026, 'OK', '2025-06-29 09:32:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (757, 37, 0.1, 0.0037, 0.00026, 'OK', '2025-06-29 09:32:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (758, 38, 0.1, 0.0069, 0.00026, 'OK', '2025-06-29 09:32:29');
INSERT INTO `wcs_autoocv_clear_h` VALUES (759, 39, 0.1, 0.0068, 0.00026, 'OK', '2025-06-29 09:32:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (760, 40, 0.1, 0.0095, 0.00026, 'OK', '2025-06-29 09:32:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (761, 41, 0.1, 0.0106, 0.00026, 'OK', '2025-06-29 09:32:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (762, 42, 0.1, 0.0112, 0.00026, 'OK', '2025-06-29 09:32:30');
INSERT INTO `wcs_autoocv_clear_h` VALUES (763, 43, 0.1, 0.016, 0.00026, 'OK', '2025-06-29 09:32:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (764, 44, 0.1, 0.0146, 0.00026, 'OK', '2025-06-29 09:32:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (765, 45, 0.1, 0.0099, 0.00026, 'OK', '2025-06-29 09:32:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (766, 46, 0.1, 0.0085, 0.00026, 'OK', '2025-06-29 09:32:31');
INSERT INTO `wcs_autoocv_clear_h` VALUES (767, 47, 0.1, 0.0078, 0.00026, 'OK', '2025-06-29 09:32:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (768, 48, 0.1, 0.0083, 0.00026, 'OK', '2025-06-29 09:32:32');
INSERT INTO `wcs_autoocv_clear_h` VALUES (769, 1, 0.1, 0.0128, 0.00024, 'OK', '2025-06-29 09:32:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (770, 2, 0.1, 0.0098, 0.00024, 'OK', '2025-06-29 09:32:47');
INSERT INTO `wcs_autoocv_clear_h` VALUES (771, 3, 0.1, 0.0095, 0.00024, 'OK', '2025-06-29 09:32:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (772, 4, 0.1, 0.0087, 0.00024, 'OK', '2025-06-29 09:32:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (773, 5, 0.1, 0.0088, 0.00024, 'OK', '2025-06-29 09:32:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (774, 6, 0.1, 0.006, 0.00024, 'OK', '2025-06-29 09:32:48');
INSERT INTO `wcs_autoocv_clear_h` VALUES (775, 7, 0.1, 0.0059, 0.00024, 'OK', '2025-06-29 09:32:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (776, 8, 0.1, 0.0039, 0.00024, 'OK', '2025-06-29 09:32:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (777, 9, 0.1, 0.0034, 0.00024, 'OK', '2025-06-29 09:32:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (778, 10, 0.1, 0.0007, 0.00024, 'OK', '2025-06-29 09:32:49');
INSERT INTO `wcs_autoocv_clear_h` VALUES (779, 11, 0.1, 0.0011, 0.00024, 'OK', '2025-06-29 09:32:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (780, 12, 0.1, -0.0005, 0.00024, 'OK', '2025-06-29 09:32:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (781, 13, 0.1, -0.0008, 0.00024, 'OK', '2025-06-29 09:32:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (782, 14, 0.1, -0.0024, 0.00024, 'OK', '2025-06-29 09:32:50');
INSERT INTO `wcs_autoocv_clear_h` VALUES (783, 15, 0.1, -0.0052, 0.00024, 'OK', '2025-06-29 09:32:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (784, 16, 0.1, -0.0038, 0.00024, 'OK', '2025-06-29 09:32:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (785, 17, 0.1, -0.0078, 0.00024, 'OK', '2025-06-29 09:32:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (786, 18, 0.1, -0.0088, 0.00024, 'OK', '2025-06-29 09:32:51');
INSERT INTO `wcs_autoocv_clear_h` VALUES (787, 19, 0.1, -0.0121, 0.00024, 'OK', '2025-06-29 09:32:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (788, 20, 0.1, -0.0161, 0.00024, 'OK', '2025-06-29 09:32:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (789, 21, 0.1, -0.0144, 0.00024, 'OK', '2025-06-29 09:32:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (790, 22, 0.1, -0.0174, 0.00024, 'OK', '2025-06-29 09:32:52');
INSERT INTO `wcs_autoocv_clear_h` VALUES (791, 23, 0.1, -0.0141, 0.00024, 'OK', '2025-06-29 09:32:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (792, 24, 0.1, -0.0144, 0.00024, 'OK', '2025-06-29 09:32:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (793, 25, 0.1, -0.0145, 0.00024, 'OK', '2025-06-29 09:32:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (794, 26, 0.1, -0.0125, 0.00024, 'OK', '2025-06-29 09:32:53');
INSERT INTO `wcs_autoocv_clear_h` VALUES (795, 27, 0.1, -0.0136, 0.00024, 'OK', '2025-06-29 09:32:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (796, 28, 0.1, -0.0105, 0.00024, 'OK', '2025-06-29 09:32:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (797, 29, 0.1, -0.0078, 0.00024, 'OK', '2025-06-29 09:32:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (798, 30, 0.1, -0.0069, 0.00024, 'OK', '2025-06-29 09:32:54');
INSERT INTO `wcs_autoocv_clear_h` VALUES (799, 31, 0.1, -0.0008, 0.00024, 'OK', '2025-06-29 09:32:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (800, 32, 0.1, 0, 0.00024, 'OK', '2025-06-29 09:32:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (801, 33, 0.1, 0.0018, 0.00024, 'OK', '2025-06-29 09:32:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (802, 34, 0.1, 0.0039, 0.00024, 'OK', '2025-06-29 09:32:55');
INSERT INTO `wcs_autoocv_clear_h` VALUES (803, 35, 0.1, 0.0028, 0.00024, 'OK', '2025-06-29 09:32:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (804, 36, 0.1, 0.0035, 0.00024, 'OK', '2025-06-29 09:32:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (805, 37, 0.1, 0.0037, 0.00024, 'OK', '2025-06-29 09:32:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (806, 38, 0.1, 0.0068, 0.00024, 'OK', '2025-06-29 09:32:56');
INSERT INTO `wcs_autoocv_clear_h` VALUES (807, 39, 0.1, 0.0067, 0.00024, 'OK', '2025-06-29 09:32:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (808, 40, 0.1, 0.0095, 0.00024, 'OK', '2025-06-29 09:32:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (809, 41, 0.1, 0.0105, 0.00024, 'OK', '2025-06-29 09:32:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (810, 42, 0.1, 0.0112, 0.00024, 'OK', '2025-06-29 09:32:57');
INSERT INTO `wcs_autoocv_clear_h` VALUES (811, 43, 0.1, 0.0161, 0.00024, 'OK', '2025-06-29 09:32:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (812, 44, 0.1, 0.0149, 0.00024, 'OK', '2025-06-29 09:32:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (813, 45, 0.1, 0.0097, 0.00024, 'OK', '2025-06-29 09:32:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (814, 46, 0.1, 0.0083, 0.00024, 'OK', '2025-06-29 09:32:58');
INSERT INTO `wcs_autoocv_clear_h` VALUES (815, 47, 0.1, 0.0078, 0.00024, 'OK', '2025-06-29 09:32:59');
INSERT INTO `wcs_autoocv_clear_h` VALUES (816, 48, 0.1, 0.0083, 0.00024, 'OK', '2025-06-29 09:32:59');

-- ----------------------------
-- Table structure for wcs_autoocv_master
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_master`;
CREATE TABLE `wcs_autoocv_master`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `ErrorSet` float NULL DEFAULT NULL COMMENT '误差',
  `AllowErrorSet` float NULL DEFAULT NULL COMMENT '允许差值',
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `OffSet` float NULL DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_master
-- ----------------------------
INSERT INTO `wcs_autoocv_master` VALUES (1, 1, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (2, 2, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (3, 3, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (4, 4, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (5, 5, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (6, 6, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (7, 7, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (8, 8, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (9, 9, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (10, 10, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (11, 11, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (12, 12, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (13, 13, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (14, 14, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (15, 15, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (16, 16, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (17, 17, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (18, 18, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (19, 19, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (20, 20, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (21, 21, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (22, 22, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (23, 23, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (24, 24, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (25, 25, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (26, 26, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (27, 27, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (28, 28, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (29, 29, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (30, 30, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (31, 31, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (32, 32, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (33, 33, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (34, 34, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (35, 35, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (36, 36, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (37, 37, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (38, 38, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (39, 39, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (40, 40, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (41, 41, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (42, 42, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (43, 43, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (44, 44, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (45, 45, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (46, 46, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (47, 47, NULL, NULL, NULL, 0, NULL, NULL, NULL);
INSERT INTO `wcs_autoocv_master` VALUES (48, 48, NULL, NULL, NULL, 0, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_autoocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_master_h`;
CREATE TABLE `wcs_autoocv_master_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `NormValue` float NULL DEFAULT NULL COMMENT '标准值',
  `TestValue` float NULL DEFAULT NULL COMMENT '测试值',
  `ErrorSet` float NULL DEFAULT NULL COMMENT '误差',
  `AllowErrorSet` float NULL DEFAULT NULL COMMENT '允许差值',
  `Result` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `OffSet` float NULL DEFAULT NULL COMMENT '补偿值',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_master_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_msatest_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_msatest_h`;
CREATE TABLE `wcs_autoocv_msatest_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试结果',
  `Operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_msatest_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_autoocv_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_test`;
CREATE TABLE `wcs_autoocv_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试结果',
  `Operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_test
-- ----------------------------
INSERT INTO `wcs_autoocv_test` VALUES (1, 'ClearCode', 'TestCode20250701134001', 1, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (2, 'ClearCode', 'TestCode20250701134002', 2, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (3, 'ClearCode', 'TestCode20250701134003', 3, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (4, 'ClearCode', 'TestCode20250701134004', 4, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (5, 'ClearCode', 'TestCode20250701134005', 5, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (6, 'ClearCode', 'TestCode20250701134006', 6, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (7, 'ClearCode', 'TestCode20250701134007', 7, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (8, 'ClearCode', 'TestCode20250701134008', 8, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (9, 'ClearCode', 'TestCode20250701134009', 9, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (10, 'ClearCode', 'TestCode20250701134010', 10, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (11, 'ClearCode', 'TestCode20250701134011', 11, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (12, 'ClearCode', 'TestCode20250701134012', 12, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (13, 'ClearCode', 'TestCode20250701134013', 13, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (14, 'ClearCode', 'TestCode20250701134014', 14, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (15, 'ClearCode', 'TestCode20250701134015', 15, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (16, 'ClearCode', 'TestCode20250701134016', 16, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (17, 'ClearCode', 'TestCode20250701134017', 17, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (18, 'ClearCode', 'TestCode20250701134018', 18, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (19, 'ClearCode', 'TestCode20250701134019', 19, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (20, 'ClearCode', 'TestCode20250701134020', 20, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (21, 'ClearCode', 'TestCode20250701134021', 21, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (22, 'ClearCode', 'TestCode20250701134022', 22, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (23, 'ClearCode', 'TestCode20250701134023', 23, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (24, 'ClearCode', 'TestCode20250701134024', 24, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (25, 'ClearCode', 'TestCode20250701134025', 25, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (26, 'ClearCode', 'TestCode20250701134026', 26, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (27, 'ClearCode', 'TestCode20250701134027', 27, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (28, 'ClearCode', 'TestCode20250701134028', 28, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (29, 'ClearCode', 'TestCode20250701134029', 29, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (30, 'ClearCode', 'TestCode20250701134030', 30, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (31, 'ClearCode', 'TestCode20250701134031', 31, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (32, 'ClearCode', 'TestCode20250701134032', 32, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (33, 'ClearCode', 'TestCode20250701134033', 33, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (34, 'ClearCode', 'TestCode20250701134034', 34, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (35, 'ClearCode', 'TestCode20250701134035', 35, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (36, 'ClearCode', 'TestCode20250701134036', 36, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (37, 'ClearCode', 'TestCode20250701134037', 37, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (38, 'ClearCode', 'TestCode20250701134038', 38, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (39, 'ClearCode', 'TestCode20250701134039', 39, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (40, 'ClearCode', 'TestCode20250701134040', 40, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (41, 'ClearCode', 'TestCode20250701134041', 41, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (42, 'ClearCode', 'TestCode20250701134042', 42, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (43, 'ClearCode', 'TestCode20250701134043', 43, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (44, 'ClearCode', 'TestCode20250701134044', 44, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (45, 'ClearCode', 'TestCode20250701134045', 45, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (46, 'ClearCode', 'TestCode20250701134046', 46, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (47, 'ClearCode', 'TestCode20250701134047', 47, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);
INSERT INTO `wcs_autoocv_test` VALUES (48, 'ClearCode', 'TestCode20250701134048', 48, 0, 0, 0, 0, 0, 0, '2025-07-01 13:40:26', '0', NULL);

-- ----------------------------
-- Table structure for wcs_autoocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_autoocv_test_h`;
CREATE TABLE `wcs_autoocv_test_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电池条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `Voltage` float NULL DEFAULT NULL COMMENT '电压',
  `PositivePoleV` float NULL DEFAULT NULL COMMENT '正极壳压',
  `NegativePoleV` float NULL DEFAULT NULL COMMENT '负极壳压',
  `Resistance` float NULL DEFAULT NULL COMMENT '内阻',
  `EnvTemperature` float NULL DEFAULT NULL COMMENT '环境温度',
  `Operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `CellTemperature` float NULL DEFAULT NULL COMMENT '电池温度',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测试结果',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6913 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_autoocv_test_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_batt
-- ----------------------------
DROP TABLE IF EXISTS `wcs_batt`;
CREATE TABLE `wcs_batt`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_batt
-- ----------------------------
INSERT INTO `wcs_batt` VALUES (1, 'TestCode2', 1, '001CEYF0000001EC80100014', '2025-03-18 21:00:46');
INSERT INTO `wcs_batt` VALUES (2, 'TestCode2', 2, '001CEYF0000008F2C0402385', '2025-03-18 21:00:46');
INSERT INTO `wcs_batt` VALUES (3, 'TestCode2', 3, '001CEYF0000008F280402616', '2025-03-18 21:00:18');
INSERT INTO `wcs_batt` VALUES (4, 'TestCode2', 4, ' ', '2025-03-18 21:00:18');
INSERT INTO `wcs_batt` VALUES (5, 'TestCode2', 5, ' ', '2025-03-18 20:59:22');
INSERT INTO `wcs_batt` VALUES (6, 'TestCode2', 6, ' ', '2025-03-18 20:59:22');
INSERT INTO `wcs_batt` VALUES (7, 'TestCode2', 7, ' ', '2025-03-18 20:54:52');
INSERT INTO `wcs_batt` VALUES (8, 'TestCode2', 8, ' ', '2025-03-18 20:54:52');
INSERT INTO `wcs_batt` VALUES (9, 'TestCode2', 9, ' ', '2025-03-18 20:53:57');
INSERT INTO `wcs_batt` VALUES (10, 'TestCode2', 10, ' ', '2025-03-18 20:53:57');
INSERT INTO `wcs_batt` VALUES (11, 'TestCode2', 11, '001CEYF0000008F2C0406708', '2025-03-18 20:48:47');
INSERT INTO `wcs_batt` VALUES (12, 'TestCode2', 12, '001CEYF0000008F280400247', '2025-03-18 20:48:47');
INSERT INTO `wcs_batt` VALUES (13, 'TestCode2', 13, '001CEYF0000008F2F0404914', '2025-03-18 21:23:32');
INSERT INTO `wcs_batt` VALUES (14, 'TestCode2', 14, '001CEYF0000008F260403642', '2025-03-18 21:23:32');
INSERT INTO `wcs_batt` VALUES (15, 'TestCode2', 15, '001CEYF0000008F270404210', '2025-03-18 21:21:32');
INSERT INTO `wcs_batt` VALUES (16, 'TestCode2', 16, '001CEYF0000008F290406857', '2025-03-18 21:21:32');
INSERT INTO `wcs_batt` VALUES (17, 'TestCode2', 17, '001CEYF0000008F2G0404050', '2025-03-18 21:17:18');
INSERT INTO `wcs_batt` VALUES (18, 'TestCode2', 18, '001CEYF0000008F2H0401962', '2025-03-18 21:17:18');
INSERT INTO `wcs_batt` VALUES (19, 'TestCode2', 19, '001CEYF0000008F2D0404488', '2025-03-18 21:08:25');
INSERT INTO `wcs_batt` VALUES (20, 'TestCode2', 20, '001CEYF0000008F2E0401836', '2025-03-18 21:08:25');
INSERT INTO `wcs_batt` VALUES (21, 'TestCode2', 21, '001CEYF0000008F110400154', '2025-03-18 21:07:58');
INSERT INTO `wcs_batt` VALUES (22, 'TestCode2', 22, '001CEYF0000001EC80100034', '2025-03-18 21:07:58');
INSERT INTO `wcs_batt` VALUES (23, 'TestCode2', 23, '001CEYF0000001EC80100012', '2025-03-18 21:07:05');
INSERT INTO `wcs_batt` VALUES (24, 'TestCode2', 24, '001CEYF0000008EC00400025', '2025-03-18 21:07:05');
INSERT INTO `wcs_batt` VALUES (25, 'GQ01L006AB31107', 1, '001CEYF0000008F2F0405224', '2025-03-24 19:05:06');
INSERT INTO `wcs_batt` VALUES (26, 'GQ01L006AB31107', 2, '001CEYF0000008F2H0401046', '2025-03-24 19:05:06');
INSERT INTO `wcs_batt` VALUES (27, 'GQ01L006AB31107', 3, '001CEYF0000008F280401320', '2025-03-24 19:03:50');
INSERT INTO `wcs_batt` VALUES (28, 'GQ01L006AB31107', 4, '001CEYF0000008F2G0403435', '2025-03-24 19:03:50');
INSERT INTO `wcs_batt` VALUES (29, 'GQ01L006AB31107', 5, '001CEYF0000008F2K0400108', '2025-03-24 19:02:34');
INSERT INTO `wcs_batt` VALUES (30, 'GQ01L006AB31107', 6, '001CEYF0000008F2A0407108', '2025-03-24 19:02:35');
INSERT INTO `wcs_batt` VALUES (31, 'GQ01L006AB31107', 7, '001CEYF0000008F3N0500024', '2025-03-24 19:01:17');
INSERT INTO `wcs_batt` VALUES (32, 'GQ01L006AB31107', 8, '001CEYF0000008F3N0500063', '2025-03-24 19:01:18');
INSERT INTO `wcs_batt` VALUES (33, 'GQ01L006AB31107', 9, '001CEYF0000008F260403642', '2025-03-24 18:59:58');
INSERT INTO `wcs_batt` VALUES (34, 'GQ01L006AB31107', 10, '001CEYF0000008F2G0403424', '2025-03-24 18:59:58');
INSERT INTO `wcs_batt` VALUES (35, 'GQ01L006AB31107', 11, '001CEYF0000008F2F0407009', '2025-03-24 18:57:28');
INSERT INTO `wcs_batt` VALUES (36, 'GQ01L006AB31107', 12, '001CEYF0000008F110400154', '2025-03-24 18:57:28');
INSERT INTO `wcs_batt` VALUES (37, 'GQ01L006AB31107', 13, '001CEYF0000008F1C0405638', '2025-03-24 19:30:08');
INSERT INTO `wcs_batt` VALUES (38, 'GQ01L006AB31107', 14, '001CEYF0000008F2C0400874', '2025-03-24 19:30:09');
INSERT INTO `wcs_batt` VALUES (39, 'GQ01L006AB31107', 15, '001CEYF0000008F270406738', '2025-03-24 19:27:13');
INSERT INTO `wcs_batt` VALUES (40, 'GQ01L006AB31107', 16, '001CEYF0000008F1R0407239', '2025-03-24 19:16:10');
INSERT INTO `wcs_batt` VALUES (41, 'GQ01L006AB31107', 17, '001CEYF0000008F1C0407598', '2025-03-24 19:14:56');
INSERT INTO `wcs_batt` VALUES (42, 'GQ01L006AB31107', 18, '001CEYF0000008F2J0404742', '2025-03-24 19:14:56');
INSERT INTO `wcs_batt` VALUES (43, 'GQ01L006AB31107', 19, '001CEYF0000008F2F0404014', '2025-03-24 19:13:41');
INSERT INTO `wcs_batt` VALUES (44, 'GQ01L006AB31107', 20, '001CEYF0000008F1B0405388', '2025-03-24 19:13:41');
INSERT INTO `wcs_batt` VALUES (45, 'GQ01L006AB31107', 21, '001CEYF0000008F290402639', '2025-03-24 19:12:26');
INSERT INTO `wcs_batt` VALUES (46, 'GQ01L006AB31107', 22, '001CEYF0000008ECW0400029', '2025-03-24 19:12:26');
INSERT INTO `wcs_batt` VALUES (47, 'GQ01L006AB31107', 23, '001CEYF0000008F260402698', '2025-03-24 19:06:21');
INSERT INTO `wcs_batt` VALUES (48, 'GQ01L006AB31107', 24, '001CEYF0000008F250405445', '2025-03-24 19:06:21');
INSERT INTO `wcs_batt` VALUES (49, '123', 1, '', '2025-05-24 13:43:21');
INSERT INTO `wcs_batt` VALUES (50, '123', 2, '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES (51, '123', 3, '', '2025-05-24 11:15:36');
INSERT INTO `wcs_batt` VALUES (52, '123', 4, '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES (53, '123', 5, '', '2025-05-24 11:15:43');
INSERT INTO `wcs_batt` VALUES (54, '123', 6, '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES (55, '123', 7, '', '2025-05-24 11:15:49');
INSERT INTO `wcs_batt` VALUES (56, '123', 8, '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES (57, '123', 9, '', '2025-05-24 11:45:25');
INSERT INTO `wcs_batt` VALUES (58, '123', 10, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (59, '123', 11, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (60, '123', 12, '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES (61, '123', 13, '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES (62, '123', 14, '', '2025-05-24 10:58:19');
INSERT INTO `wcs_batt` VALUES (63, '123', 15, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (64, '123', 16, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (65, '123', 17, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (66, '123', 18, '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES (67, '123', 19, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (68, '123', 20, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (69, '123', 21, '', '2025-05-24 10:58:19');
INSERT INTO `wcs_batt` VALUES (70, '123', 22, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (71, '123', 23, '', '2025-05-24 10:27:24');
INSERT INTO `wcs_batt` VALUES (72, '123', 24, '', '2025-05-24 11:00:28');
INSERT INTO `wcs_batt` VALUES (73, 'jshtest', 1, '', '2025-05-24 11:45:34');
INSERT INTO `wcs_batt` VALUES (74, 'jshtest', 2, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (75, 'jshtest', 3, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (76, 'jshtest', 4, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (77, 'jshtest', 5, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (78, 'jshtest', 6, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (79, 'jshtest', 7, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (80, 'jshtest', 8, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (81, 'jshtest', 9, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (82, 'jshtest', 10, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (83, 'jshtest', 11, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (84, 'jshtest', 12, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (85, 'jshtest', 13, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (86, 'jshtest', 14, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (87, 'jshtest', 15, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (88, 'jshtest', 16, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (89, 'jshtest', 17, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (90, 'jshtest', 18, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (91, 'jshtest', 19, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (92, 'jshtest', 20, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (93, 'jshtest', 21, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (94, 'jshtest', 22, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (95, 'jshtest', 23, '', '2025-05-24 11:22:18');
INSERT INTO `wcs_batt` VALUES (96, 'jshtest', 24, '', '2025-05-24 11:22:18');

-- ----------------------------
-- Table structure for wcs_break_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_break_h`;
CREATE TABLE `wcs_break_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_break_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_break_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_break_test`;
CREATE TABLE `wcs_break_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_break_test
-- ----------------------------
INSERT INTO `wcs_break_test` VALUES (1, 1, '', 1, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (2, 1, '', 2, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (3, 1, '', 3, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (4, 1, '', 4, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (5, 1, '', 5, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (6, 1, '', 6, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (7, 1, '', 7, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (8, 1, '', 8, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (9, 1, '', 9, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (10, 1, '', 10, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (11, 1, '', 11, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (12, 1, '', 12, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (13, 1, '', 13, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (14, 1, '', 14, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (15, 1, '', 15, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (16, 1, '', 16, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (17, 1, '', 17, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (18, 1, '', 18, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (19, 1, '', 19, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (20, 1, '', 20, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (21, 1, '', 21, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (22, 1, '', 22, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (23, 1, '', 23, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (24, 1, '', 24, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (25, 1, '', 25, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (26, 1, '', 26, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (27, 1, '', 27, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (28, 1, '', 28, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (29, 1, '', 29, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (30, 1, '', 30, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (31, 1, '', 31, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (32, 1, '', 32, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (33, 1, '', 33, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (34, 1, '', 34, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (35, 1, '', 35, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (36, 1, '', 36, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_break_test` VALUES (37, 2, 'TestCode2', 1, 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (38, 2, 'TestCode2', 2, 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (39, 2, 'TestCode2', 3, 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (40, 2, 'TestCode2', 4, 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (41, 2, 'TestCode2', 5, 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (42, 2, 'TestCode2', 6, 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (43, 2, 'TestCode2', 7, 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (44, 2, 'TestCode2', 8, 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (45, 2, 'TestCode2', 9, 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (46, 2, 'TestCode2', 10, 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (47, 2, 'TestCode2', 11, 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (48, 2, 'TestCode2', 12, 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (49, 2, 'TestCode2', 13, 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (50, 2, 'TestCode2', 14, 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (51, 2, 'TestCode2', 15, 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (52, 2, 'TestCode2', 16, 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (53, 2, 'TestCode2', 17, 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (54, 2, 'TestCode2', 18, 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (55, 2, 'TestCode2', 19, 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (56, 2, 'TestCode2', 20, 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (57, 2, 'TestCode2', 21, 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (58, 2, 'TestCode2', 22, 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (59, 2, '', 23, '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_break_test` VALUES (60, 2, '', 24, '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_break_test` VALUES (61, 2, '', 25, '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_break_test` VALUES (62, 2, '', 26, '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_break_test` VALUES (63, 2, 'TestCode2', 27, 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (64, 2, 'TestCode2', 28, 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (65, 2, 'TestCode2', 29, 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (66, 2, '', 30, '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_break_test` VALUES (67, 2, '', 31, '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_break_test` VALUES (68, 2, 'TestCode2', 32, 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (69, 2, 'TestCode2', 33, 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (70, 2, 'TestCode2', 34, 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (71, 2, 'TestCode2', 35, 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (72, 2, 'TestCode2', 36, 'testcode20250122082136', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_break_test` VALUES (73, 3, '', 1, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (74, 3, '', 2, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (75, 3, '', 3, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (76, 3, '', 4, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (77, 3, '', 5, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (78, 3, '', 6, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (79, 3, '', 7, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (80, 3, '', 8, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (81, 3, '', 9, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (82, 3, '', 10, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (83, 3, '', 11, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (84, 3, '', 12, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (85, 3, '', 13, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (86, 3, '', 14, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (87, 3, '', 15, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (88, 3, '', 16, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (89, 3, '', 17, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (90, 3, '', 18, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (91, 3, '', 19, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (92, 3, '', 20, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (93, 3, '', 21, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (94, 3, '', 22, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (95, 3, '', 23, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (96, 3, '', 24, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (97, 3, '', 25, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (98, 3, '', 26, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (99, 3, '', 27, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (100, 3, '', 28, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (101, 3, '', 29, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (102, 3, '', 30, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (103, 3, '', 31, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (104, 3, '', 32, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (105, 3, '', 33, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (106, 3, '', 34, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (107, 3, '', 35, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_break_test` VALUES (108, 3, '', 36, '', '0', '2025-01-22 08:40:39');

-- ----------------------------
-- Table structure for wcs_capacitybreak_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitybreak_h`;
CREATE TABLE `wcs_capacitybreak_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitybreak_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_capacitybreak_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitybreak_test`;
CREATE TABLE `wcs_capacitybreak_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitybreak_test
-- ----------------------------
INSERT INTO `wcs_capacitybreak_test` VALUES (1, 1, '', 1, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (2, 1, '', 2, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (3, 1, '', 3, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (4, 1, '', 4, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (5, 1, '', 5, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (6, 1, '', 6, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (7, 1, '', 7, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (8, 1, '', 8, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (9, 1, '', 9, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (10, 1, '', 10, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (11, 1, '', 11, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (12, 1, '', 12, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (13, 1, '', 13, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (14, 1, '', 14, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (15, 1, '', 15, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (16, 1, '', 16, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (17, 1, '', 17, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (18, 1, '', 18, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (19, 1, '', 19, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (20, 1, '', 20, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (21, 1, '', 21, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (22, 1, '', 22, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (23, 1, '', 23, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (24, 1, '', 24, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (25, 1, '', 25, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (26, 1, '', 26, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (27, 1, '', 27, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (28, 1, '', 28, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (29, 1, '', 29, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (30, 1, '', 30, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (31, 1, '', 31, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (32, 1, '', 32, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (33, 1, '', 33, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (34, 1, '', 34, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (35, 1, '', 35, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (36, 1, '', 36, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_capacitybreak_test` VALUES (37, 2, 'TestCode2', 1, 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (38, 2, 'TestCode2', 2, 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (39, 2, 'TestCode2', 3, 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (40, 2, 'TestCode2', 4, 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (41, 2, 'TestCode2', 5, 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (42, 2, 'TestCode2', 6, 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (43, 2, 'TestCode2', 7, 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (44, 2, 'TestCode2', 8, 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (45, 2, 'TestCode2', 9, 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (46, 2, 'TestCode2', 10, 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (47, 2, 'TestCode2', 11, 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (48, 2, 'TestCode2', 12, 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (49, 2, 'TestCode2', 13, 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (50, 2, 'TestCode2', 14, 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (51, 2, 'TestCode2', 15, 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (52, 2, 'TestCode2', 16, 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (53, 2, 'TestCode2', 17, 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (54, 2, 'TestCode2', 18, 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (55, 2, 'TestCode2', 19, 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (56, 2, 'TestCode2', 20, 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (57, 2, 'TestCode2', 21, 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (58, 2, 'TestCode2', 22, 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (59, 2, '', 23, '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_capacitybreak_test` VALUES (60, 2, '', 24, '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (61, 2, '', 25, '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_capacitybreak_test` VALUES (62, 2, '', 26, '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_capacitybreak_test` VALUES (63, 2, 'TestCode2', 27, 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (64, 2, 'TestCode2', 28, 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (65, 2, 'TestCode2', 29, 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (66, 2, '', 30, '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_capacitybreak_test` VALUES (67, 2, '', 31, '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_capacitybreak_test` VALUES (68, 2, 'TestCode2', 32, 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (69, 2, 'TestCode2', 33, 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (70, 2, 'TestCode2', 34, 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (71, 2, 'TestCode2', 35, 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (72, 2, 'TestCode2', 36, 'testcode20250122082136', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_capacitybreak_test` VALUES (73, 3, '', 1, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (74, 3, '', 2, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (75, 3, '', 3, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (76, 3, '', 4, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (77, 3, '', 5, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (78, 3, '', 6, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (79, 3, '', 7, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (80, 3, '', 8, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (81, 3, '', 9, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (82, 3, '', 10, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (83, 3, '', 11, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (84, 3, '', 12, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (85, 3, '', 13, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (86, 3, '', 14, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (87, 3, '', 15, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (88, 3, '', 16, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (89, 3, '', 17, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (90, 3, '', 18, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (91, 3, '', 19, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (92, 3, '', 20, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (93, 3, '', 21, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (94, 3, '', 22, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (95, 3, '', 23, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (96, 3, '', 24, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (97, 3, '', 25, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (98, 3, '', 26, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (99, 3, '', 27, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (100, 3, '', 28, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (101, 3, '', 29, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (102, 3, '', 30, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (103, 3, '', 31, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (104, 3, '', 32, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (105, 3, '', 33, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (106, 3, '', 34, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (107, 3, '', 35, '', '0', '2025-01-22 08:40:39');
INSERT INTO `wcs_capacitybreak_test` VALUES (108, 3, '', 36, '', '0', '2025-01-22 08:40:39');

-- ----------------------------
-- Table structure for wcs_capacitystacking_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitystacking_h`;
CREATE TABLE `wcs_capacitystacking_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitystacking_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_capacitystacking_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_capacitystacking_test`;
CREATE TABLE `wcs_capacitystacking_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：组盘、2：组盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_capacitystacking_test
-- ----------------------------
INSERT INTO `wcs_capacitystacking_test` VALUES (1, 1, 'AC010001000124271', 1, '0ALCESJ23KD00DCBPM000131', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (2, 1, 'AC010001000124271', 2, '0ALCESJ23KD00DCBPM000132', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (3, 1, 'AC010001000124271', 3, '0ALCESJ23KD00DC9Y0040235', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (4, 1, 'AC010001000124271', 4, '0ALCESJ23KD00DCBPM000155', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (5, 1, 'AC010001000124271', 5, '0ALCESJ23KD00DCBPM000161', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (6, 1, 'AC010001000124271', 6, '0ALCESJ23KD00DCBPM000015', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (7, 1, 'AC010001000124271', 7, '0ALCESJ23KD00DCBPM000164', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (8, 1, 'AC010001000124271', 8, '0ALCESJ23KD00DCBNM040166', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (9, 1, 'AC010001000124271', 9, '0ALCESJ23KD00DCBPM000152', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (10, 1, 'AC010001000124271', 10, '0ALCESJ23KD00DCBNM040093', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (11, 1, 'AC010001000124271', 11, '0ALCESJ23KD00DCBNM040076', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (12, 1, 'AC010001000124271', 12, '0ALCESJ23KD00DCB1M040232', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (13, 1, 'AC010001000124271', 13, '0ALCESJ23KD00DD1C0040215', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (14, 1, 'AC010001000124271', 14, '0ALCESJ23KD00DCBPM000158', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (15, 1, 'AC010001000124271', 15, '0ALCESJ23KD00DCBPM000061', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (16, 1, 'AC010001000124271', 16, '0ALCESJ23KD00DCCBL040207', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (17, 1, 'AC010001000124271', 17, '0ALCESJ23KD00DCBPM000163', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (18, 1, 'AC010001000124271', 18, '0ALCESJ23KD00DCBPM000141', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (19, 1, 'AC010001000124271', 19, '0ALCESJ23KD00DCAEM040187', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (20, 1, 'AC010001000124271', 20, '0ALCESJ23KD00DCBPM000056', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (21, 1, 'AC010001000124271', 21, '0ALCESJ23KD00DCBPM000148', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (22, 1, 'AC010001000124271', 22, '0ALCESJ23KD00DCBPM000162', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (23, 1, 'AC010001000124271', 23, '0ALCESJ23KD00DCBNM040204', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (24, 1, 'AC010001000124271', 24, '0ALCESJ23KD00DCC3ML40476', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (25, 1, 'AC010001000124271', 25, '0ALCESJ23KD00DCBPM000062', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (26, 1, 'AC010001000124271', 26, '0ALCESJ23KD00DCCBL040208', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (27, 1, 'AC010001000124271', 27, '0ALCESJ23KD00DCBPM000193', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (28, 1, 'AC010001000124271', 28, '0ALCESJ23KD00DCBPM000142', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (29, 1, 'AC010001000124271', 29, '0ALCESJ23KD00DCAEM040188', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (30, 1, 'AC010001000124271', 30, '0ALCESJ23KD00DCBPM000057', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (31, 1, 'AC010001000124271', 31, '0ALCESJ23KD00DCBPM000149', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (32, 1, 'AC010001000124271', 32, '0ALCESJ23KD00DCBPM000165', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (33, 1, 'AC010001000124271', 33, '0ALCESJ23KD00DCBNM040205', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (34, 1, 'AC010001000124271', 34, '0ALCESJ23KD00DCC3ML40477', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (35, 1, 'AC010001000124271', 35, '0ALCESJ23KD00DCBPM000063', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (36, 1, 'AC010001000124271', 36, '0ALCESJ23KD00DCCBL040209', '1', '2024-12-24 11:11:39');
INSERT INTO `wcs_capacitystacking_test` VALUES (37, 2, '', 1, '123', '1', '2024-12-26 13:45:18');
INSERT INTO `wcs_capacitystacking_test` VALUES (38, 2, '', 2, '456', '1', '2024-12-26 13:46:35');
INSERT INTO `wcs_capacitystacking_test` VALUES (39, 2, '', 3, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (40, 2, '', 4, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (41, 2, '', 5, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (42, 2, '', 6, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (43, 2, '', 7, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (44, 2, '', 8, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (45, 2, '', 9, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (46, 2, '', 10, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (47, 2, '', 11, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (48, 2, '', 12, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (49, 2, '', 13, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (50, 2, '', 14, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (51, 2, '', 15, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (52, 2, '', 16, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (53, 2, '', 17, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (54, 2, '', 18, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (55, 2, '', 19, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (56, 2, '', 20, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (57, 2, '', 21, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (58, 2, '', 22, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (59, 2, '', 23, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (60, 2, '', 24, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (61, 2, '', 25, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (62, 2, '', 26, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (63, 2, '', 27, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (64, 2, '', 28, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (65, 2, '', 29, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (66, 2, '', 30, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (67, 2, '', 31, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (68, 2, '', 32, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (69, 2, '', 33, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (70, 2, '', 34, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (71, 2, '', 35, '', '0', '2024-12-24 11:12:01');
INSERT INTO `wcs_capacitystacking_test` VALUES (72, 2, '', 36, '', '0', '2024-12-24 11:12:01');

-- ----------------------------
-- Table structure for wcs_device_config_detail
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_config_detail`;
CREATE TABLE `wcs_device_config_detail`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ConfigType` tinyint NULL DEFAULT NULL,
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ConfigData` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of wcs_device_config_detail
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_device_production_log
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_production_log`;
CREATE TABLE `wcs_device_production_log`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` int NULL DEFAULT NULL,
  `OperationTime` datetime NULL DEFAULT NULL,
  `OperationType` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Count` int NULL DEFAULT NULL,
  `Result` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8797 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_device_production_log
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_device_type
-- ----------------------------
DROP TABLE IF EXISTS `wcs_device_type`;
CREATE TABLE `wcs_device_type`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DeviceID` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '设备ID',
  `DeviceType` int NULL DEFAULT NULL COMMENT '设备类型 1拆2组3OCV',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_device_type
-- ----------------------------
INSERT INTO `wcs_device_type` VALUES (1, '1', 1);
INSERT INTO `wcs_device_type` VALUES (2, '2', 2);
INSERT INTO `wcs_device_type` VALUES (3, '3', 3);
INSERT INTO `wcs_device_type` VALUES (4, '4', 3);

-- ----------------------------
-- Table structure for wcs_dic_alarm
-- ----------------------------
DROP TABLE IF EXISTS `wcs_dic_alarm`;
CREATE TABLE `wcs_dic_alarm`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `AlarmName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SinganlDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `DBLocation` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `StartFlag` int NULL DEFAULT NULL COMMENT '0 无报警 ，1 开始报警，2结束报警',
  `EndFlag` int NULL DEFAULT NULL,
  `StartTime` datetime NULL DEFAULT NULL,
  `EndTime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_dic_alarm
-- ----------------------------
INSERT INTO `wcs_dic_alarm` VALUES (1, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_dic_alarm` VALUES (2, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_dic_alarm` VALUES (3, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_dic_alarm` VALUES (4, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_dic_alarm` VALUES (5, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_fullscan_data
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data`;
CREATE TABLE `wcs_fullscan_data`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UpdateTime` datetime NULL DEFAULT NULL,
  `Result` int NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data
-- ----------------------------
INSERT INTO `wcs_fullscan_data` VALUES (1, 'Testcode001', 1, '0ALCESJ23KD00DCBPMbc5a53', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (2, 'Testcode001', 2, '0ALCESJ23KD00DCBPMfb49f4', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (3, 'Testcode001', 3, '0ALCESJ23KD00DCBPMca6929', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (4, 'Testcode001', 4, '0ALCESJ23KD00DCBPMf975bc', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (5, 'Testcode001', 5, '0ALCESJ23KD00DCBPM7e9202', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (6, 'Testcode001', 6, '0ALCESJ23KD00DCBPM31eee3', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (7, 'Testcode001', 7, '0ALCESJ23KD00DCBPM5117e5', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (8, 'Testcode001', 8, '0ALCESJ23KD00DCBPMd1bfbd', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (9, 'Testcode001', 9, '0ALCESJ23KD00DCBPM0e49f9', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (10, 'Testcode001', 10, '0ALCESJ23KD00DCBPMb49c1e', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (11, 'Testcode001', 11, '0ALCESJ23KD00DCBPMb41b42', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (12, 'Testcode001', 12, '0ALCESJ23KD00DCBPM31367d', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (13, 'Testcode001', 13, '0ALCESJ23KD00DCBPM33caba', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (14, 'Testcode001', 14, '0ALCESJ23KD00DCBPM884fa2', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (15, 'Testcode001', 15, '0ALCESJ23KD00DCBPM88e616', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (16, 'Testcode001', 16, '0ALCESJ23KD00DCBPMa8c732', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (17, 'Testcode001', 17, '0ALCESJ23KD00DCBPM0afee6', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (18, 'Testcode001', 18, '0ALCESJ23KD00DCBPM3c4436', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (19, 'Testcode001', 19, '0ALCESJ23KD00DCBPMa2cd0a', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (20, 'Testcode001', 20, '0ALCESJ23KD00DCBPMc18857', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (21, 'Testcode001', 21, '0ALCESJ23KD00DCBPM0d043c', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (22, 'Testcode001', 22, '0ALCESJ23KD00DCBPMd3eacf', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (23, 'Testcode001', 23, '0ALCESJ23KD00DCBPM57af51', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (24, 'Testcode001', 24, '0ALCESJ23KD00DCBPM10f89f', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (25, 'Testcode001', 25, '0ALCESJ23KD00DCBPMd4f38a', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (26, 'Testcode001', 26, '0ALCESJ23KD00DCBPM30adfc', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (27, 'Testcode001', 27, '0ALCESJ23KD00DCBPMabc838', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (28, 'Testcode001', 28, '0ALCESJ23KD00DCBPM6106e4', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (29, 'Testcode001', 29, '0ALCESJ23KD00DCBPMd55df4', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (30, 'Testcode001', 30, '0ALCESJ23KD00DCBPM0808bc', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (31, 'Testcode001', 31, '0ALCESJ23KD00DCBPMd9219f', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (32, 'Testcode001', 32, '0ALCESJ23KD00DCBPMec3111', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (33, 'Testcode001', 33, '0ALCESJ23KD00DCBPMb65d41', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (34, 'Testcode001', 34, '0ALCESJ23KD00DCBPMb8e70b', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (35, 'Testcode001', 35, '0ALCESJ23KD00DCBPMe4191f', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data` VALUES (36, 'Testcode001', 36, '0ALCESJ23KD00DCBPM7a285d', '', '1900-01-01 00:00:00', 0);

-- ----------------------------
-- Table structure for wcs_fullscan_data_copy1
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data_copy1`;
CREATE TABLE `wcs_fullscan_data_copy1`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UpdateTime` datetime NULL DEFAULT NULL,
  `Result` int NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data_copy1
-- ----------------------------
INSERT INTO `wcs_fullscan_data_copy1` VALUES (1, 'Testcode001', 1, '0ALCESJ23KD00DCBPMbc5a53', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data_copy1` VALUES (2, 'Testcode001', 2, '0ALCESJ23KD00DCBPMfb49f4', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data_copy1` VALUES (3, 'Testcode001', 3, '0ALCESJ23KD00DCBPMca6929', '', '1900-01-01 00:00:00', 0);
INSERT INTO `wcs_fullscan_data_copy1` VALUES (4, 'Testcode001', 4, '0ALCESJ23KD00DCBPMf975bc', '', '1900-01-01 00:00:00', 0);

-- ----------------------------
-- Table structure for wcs_fullscan_data_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data_h`;
CREATE TABLE `wcs_fullscan_data_h`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UpdateTime` datetime NULL DEFAULT NULL,
  `Result` int NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data_h
-- ----------------------------
INSERT INTO `wcs_fullscan_data_h` VALUES (1, '223', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_fullscan_data_h` VALUES (2, '4411', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_fullscan_data_h` VALUES (3, '44', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_fullscan_data_h` VALUES (4, '44', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_fullscan_data_h_copy1
-- ----------------------------
DROP TABLE IF EXISTS `wcs_fullscan_data_h_copy1`;
CREATE TABLE `wcs_fullscan_data_h_copy1`  (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `FullsacnBtCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UpdateTime` datetime NULL DEFAULT NULL,
  `Result` int NULL DEFAULT NULL,
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_fullscan_data_h_copy1
-- ----------------------------
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES (1, '223', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES (2, '4411', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES (3, '44', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_fullscan_data_h_copy1` VALUES (4, '44', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_grade_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_grade_test`;
CREATE TABLE `wcs_grade_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：托盘1、2：托盘2、3：托盘3···）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 145 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_grade_test
-- ----------------------------
INSERT INTO `wcs_grade_test` VALUES (1, 1, ' ', 1, ' ', '0', '2025-01-03 08:54:16');
INSERT INTO `wcs_grade_test` VALUES (2, 1, ' ', 2, ' ', '0', '2025-01-03 08:55:16');
INSERT INTO `wcs_grade_test` VALUES (3, 1, '', 3, '', '0', '2025-01-03 08:56:00');
INSERT INTO `wcs_grade_test` VALUES (4, 1, '', 4, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (5, 1, '', 5, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (6, 1, '', 6, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (7, 1, '', 7, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (8, 1, '', 8, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (9, 1, '', 9, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (10, 1, '', 10, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (11, 1, '', 11, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (12, 1, '', 12, '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES (13, 1, '', 13, '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES (14, 1, '', 14, '', '0', '2025-01-03 09:07:00');
INSERT INTO `wcs_grade_test` VALUES (15, 1, '', 15, '', '0', '2025-01-03 09:08:00');
INSERT INTO `wcs_grade_test` VALUES (16, 1, '', 16, '', '0', '2025-01-03 09:09:00');
INSERT INTO `wcs_grade_test` VALUES (17, 1, '', 17, '', '0', '2025-01-03 09:10:00');
INSERT INTO `wcs_grade_test` VALUES (18, 1, '', 18, '', '0', '2025-01-03 09:11:00');
INSERT INTO `wcs_grade_test` VALUES (19, 1, '', 19, '', '0', '2025-01-03 09:12:00');
INSERT INTO `wcs_grade_test` VALUES (20, 1, '', 20, '', '0', '2025-01-03 09:13:00');
INSERT INTO `wcs_grade_test` VALUES (21, 1, '', 21, '', '0', '2025-01-03 09:14:00');
INSERT INTO `wcs_grade_test` VALUES (22, 1, '', 22, '', '0', '2025-01-03 09:15:00');
INSERT INTO `wcs_grade_test` VALUES (23, 1, '', 23, '', '0', '2025-01-03 09:16:00');
INSERT INTO `wcs_grade_test` VALUES (24, 1, '', 24, '', '0', '2025-01-03 09:17:00');
INSERT INTO `wcs_grade_test` VALUES (25, 1, '', 25, '', '0', '2025-01-03 09:18:00');
INSERT INTO `wcs_grade_test` VALUES (26, 1, '', 26, '', '0', '2025-01-03 09:19:00');
INSERT INTO `wcs_grade_test` VALUES (27, 1, '', 27, '', '0', '2025-01-03 09:20:00');
INSERT INTO `wcs_grade_test` VALUES (28, 1, '', 28, '', '0', '2025-01-03 09:21:00');
INSERT INTO `wcs_grade_test` VALUES (29, 1, '', 29, '', '0', '2025-01-03 09:22:00');
INSERT INTO `wcs_grade_test` VALUES (30, 1, '', 30, '', '0', '2025-01-03 09:23:00');
INSERT INTO `wcs_grade_test` VALUES (31, 1, '', 31, '', '0', '2025-01-03 09:24:00');
INSERT INTO `wcs_grade_test` VALUES (32, 1, '', 32, '', '0', '2025-01-03 09:25:00');
INSERT INTO `wcs_grade_test` VALUES (33, 1, '', 33, '', '0', '2025-01-03 09:26:00');
INSERT INTO `wcs_grade_test` VALUES (34, 1, '', 34, '', '0', '2025-01-03 09:27:00');
INSERT INTO `wcs_grade_test` VALUES (35, 1, '', 35, '', '0', '2025-01-03 09:28:00');
INSERT INTO `wcs_grade_test` VALUES (36, 1, '', 36, '', '0', '2025-01-03 09:29:00');
INSERT INTO `wcs_grade_test` VALUES (37, 2, ' ', 1, ' ', '0', '2025-01-03 08:56:25');
INSERT INTO `wcs_grade_test` VALUES (38, 2, ' ', 2, ' ', '0', '2025-01-03 08:56:36');
INSERT INTO `wcs_grade_test` VALUES (39, 2, '', 3, '', '0', '2025-01-03 08:56:00');
INSERT INTO `wcs_grade_test` VALUES (40, 2, '', 4, '', '0', '2025-01-03 08:56:00');
INSERT INTO `wcs_grade_test` VALUES (41, 2, '', 5, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (42, 2, '', 6, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (43, 2, '', 7, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (44, 2, '', 8, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (45, 2, '', 9, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (46, 2, '', 10, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (47, 2, '', 11, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (48, 2, '', 12, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (49, 2, '', 13, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (50, 2, '', 14, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (51, 2, '', 15, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (52, 2, '', 16, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (53, 2, '', 17, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (54, 2, '', 18, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (55, 2, '', 19, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (56, 2, '', 20, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (57, 2, '', 21, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (58, 2, '', 22, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (59, 2, '', 23, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (60, 2, '', 24, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (61, 2, '', 25, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (62, 2, '', 26, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (63, 2, '', 27, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (64, 2, '', 28, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (65, 2, '', 29, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (66, 2, '', 30, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (67, 2, '', 31, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (68, 2, '', 32, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (69, 2, '', 33, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (70, 2, '', 34, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (71, 2, '', 35, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (72, 2, '', 36, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (73, 3, ' ', 1, ' ', '0', '2025-01-03 08:57:28');
INSERT INTO `wcs_grade_test` VALUES (74, 3, ' ', 2, ' ', '0', '2025-01-03 08:57:40');
INSERT INTO `wcs_grade_test` VALUES (75, 3, '', 3, '', '0', '2025-01-03 08:57:00');
INSERT INTO `wcs_grade_test` VALUES (76, 3, '', 4, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (77, 3, '', 5, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (78, 3, '', 6, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (79, 3, '', 7, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (80, 3, '', 8, '', '0', '2025-01-03 08:58:00');
INSERT INTO `wcs_grade_test` VALUES (81, 3, '', 9, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (82, 3, '', 10, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (83, 3, '', 11, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (84, 3, '', 12, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (85, 3, '', 13, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (86, 3, '', 14, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (87, 3, '', 15, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (88, 3, '', 16, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (89, 3, '', 17, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (90, 3, '', 18, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (91, 3, '', 19, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (92, 3, '', 20, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (93, 3, '', 21, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (94, 3, '', 22, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (95, 3, '', 23, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (96, 3, '', 24, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (97, 3, '', 25, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (98, 3, '', 26, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (99, 3, '', 27, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (100, 3, '', 28, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (101, 3, '', 29, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (102, 3, '', 30, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (103, 3, '', 31, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (104, 3, '', 32, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (105, 3, '', 33, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (106, 3, '', 34, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (107, 3, '', 35, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (108, 3, '', 36, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (109, 4, ' ', 1, ' ', '0', '2025-01-03 08:59:12');
INSERT INTO `wcs_grade_test` VALUES (110, 4, ' ', 2, ' ', '0', '2025-01-03 08:59:25');
INSERT INTO `wcs_grade_test` VALUES (111, 4, '', 3, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (112, 4, '', 4, '', '0', '2025-01-03 08:59:00');
INSERT INTO `wcs_grade_test` VALUES (113, 4, '', 5, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (114, 4, '', 6, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (115, 4, '', 7, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (116, 4, '', 8, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (117, 4, '', 9, '', '0', '2025-01-03 09:00:00');
INSERT INTO `wcs_grade_test` VALUES (118, 4, '', 10, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (119, 4, '', 11, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (120, 4, '', 12, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (121, 4, '', 13, '', '0', '2025-01-03 09:01:00');
INSERT INTO `wcs_grade_test` VALUES (122, 4, '', 14, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (123, 4, '', 15, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (124, 4, '', 16, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (125, 4, '', 17, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (126, 4, '', 18, '', '0', '2025-01-03 09:02:00');
INSERT INTO `wcs_grade_test` VALUES (127, 4, '', 19, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (128, 4, '', 20, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (129, 4, '', 21, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (130, 4, '', 22, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (131, 4, '', 23, '', '0', '2025-01-03 09:03:00');
INSERT INTO `wcs_grade_test` VALUES (132, 4, '', 24, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (133, 4, '', 25, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (134, 4, '', 26, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (135, 4, '', 27, '', '0', '2025-01-03 09:04:00');
INSERT INTO `wcs_grade_test` VALUES (136, 4, '', 28, '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES (137, 4, '', 29, '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES (138, 4, '', 30, '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES (139, 4, '', 31, '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES (140, 4, '', 32, '', '0', '2025-01-03 09:05:00');
INSERT INTO `wcs_grade_test` VALUES (141, 4, '', 33, '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES (142, 4, '', 34, '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES (143, 4, '', 35, '', '0', '2025-01-03 09:06:00');
INSERT INTO `wcs_grade_test` VALUES (144, 4, '', 36, '', '0', '2025-01-03 09:06:00');

-- ----------------------------
-- Table structure for wcs_inflator_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_inflator_test`;
CREATE TABLE `wcs_inflator_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Floor` int NULL DEFAULT NULL COMMENT '层数',
  `TestType` int NULL DEFAULT 1 COMMENT '测试类型 1抽 2充',
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `Operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电芯操作\r\n',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '电芯通道',
  `Column` int NULL DEFAULT NULL COMMENT '列数',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `TestStress` int NULL DEFAULT NULL COMMENT '充/抽气压力值',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Step1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充/抽气阶段',
  `startTime1` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `canonyali1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充气标准压力',
  `qyalizhi1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保压前压力值',
  `yalizhi1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保压压力值',
  `duration1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时长',
  `xieloulv1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Step2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充/抽气阶段',
  `startTime2` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `canonyali2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `qyalizhi2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `yalizhi2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '当前压力值',
  `duration2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时长',
  `xieloulv2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Step3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充/抽气阶段',
  `startTime3` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `canonyali3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `qyalizhi3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `yalizhi3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '当前压力值',
  `duration3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时长',
  `xieloulv3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `NGMessage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'NG原因',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 146 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_inflator_test
-- ----------------------------
INSERT INTO `wcs_inflator_test` VALUES (1, 1, 0, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (2, 1, 0, NULL, NULL, 2, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (3, 1, 0, NULL, NULL, 3, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (4, 1, 0, NULL, NULL, 4, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (5, 1, 0, NULL, NULL, 5, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (6, 1, 0, NULL, NULL, 6, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (7, 1, 0, NULL, NULL, 7, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (8, 1, 0, NULL, NULL, 8, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (9, 1, 0, NULL, NULL, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (10, 1, 0, NULL, NULL, 10, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (11, 1, 0, NULL, NULL, 11, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (12, 1, 0, NULL, NULL, 12, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (13, 1, 0, NULL, NULL, 13, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (14, 1, 0, NULL, NULL, 14, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (15, 1, 0, NULL, NULL, 15, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (16, 1, 0, NULL, NULL, 16, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (17, 1, 0, NULL, NULL, 17, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (18, 1, 0, NULL, NULL, 18, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (19, 1, 0, NULL, NULL, 19, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (20, 1, 0, NULL, NULL, 20, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (21, 1, 0, NULL, NULL, 21, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (22, 1, 0, NULL, NULL, 22, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (23, 1, 0, NULL, NULL, 23, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (24, 1, 0, NULL, NULL, 24, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (25, 1, 0, NULL, NULL, 25, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (26, 1, 0, NULL, NULL, 26, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (27, 1, 0, NULL, NULL, 27, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (28, 1, 0, NULL, NULL, 28, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (29, 1, 0, NULL, NULL, 29, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (30, 1, 0, NULL, NULL, 30, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (31, 1, 0, NULL, NULL, 31, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (32, 1, 0, NULL, NULL, 32, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (33, 1, 0, NULL, NULL, 33, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (34, 1, 0, NULL, NULL, 34, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (35, 1, 0, NULL, NULL, 35, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (36, 1, 0, NULL, NULL, 36, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (37, 2, 0, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (38, 2, 0, NULL, NULL, 2, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (39, 2, 0, NULL, NULL, 3, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (40, 2, 0, NULL, NULL, 4, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (41, 2, 0, NULL, NULL, 5, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (42, 2, 0, NULL, NULL, 6, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (43, 2, 0, NULL, NULL, 7, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (44, 2, 0, NULL, NULL, 8, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (45, 2, 0, NULL, NULL, 9, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (46, 2, 0, NULL, NULL, 10, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (47, 2, 0, NULL, NULL, 11, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (48, 2, 0, NULL, NULL, 12, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (49, 2, 0, NULL, NULL, 13, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (50, 2, 0, NULL, NULL, 14, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (51, 2, 0, NULL, NULL, 15, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (52, 2, 0, NULL, NULL, 16, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (53, 2, 0, NULL, NULL, 17, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (54, 2, 0, NULL, NULL, 18, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (55, 2, 0, NULL, NULL, 19, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (56, 2, 0, NULL, NULL, 20, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (57, 2, 0, NULL, NULL, 21, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (58, 2, 0, NULL, NULL, 22, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (59, 2, 0, NULL, NULL, 23, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (60, 2, 0, NULL, NULL, 24, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (61, 2, 0, NULL, NULL, 25, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (62, 2, 0, NULL, NULL, 26, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (63, 2, 0, NULL, NULL, 27, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (64, 2, 0, NULL, NULL, 28, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (65, 2, 0, NULL, NULL, 29, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (66, 2, 0, NULL, NULL, 30, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (67, 2, 0, NULL, NULL, 31, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (68, 2, 0, NULL, NULL, 32, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (69, 2, 0, NULL, NULL, 33, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (70, 2, 0, NULL, NULL, 34, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (71, 2, 0, NULL, NULL, 35, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test` VALUES (72, 2, 0, NULL, NULL, 36, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_inflator_test_old
-- ----------------------------
DROP TABLE IF EXISTS `wcs_inflator_test_old`;
CREATE TABLE `wcs_inflator_test_old`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Floor` int NULL DEFAULT NULL COMMENT '层数',
  `TestType` int NULL DEFAULT 1 COMMENT '测试类型 1抽 2充',
  `TrayCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `Operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电芯操作',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '电芯通道',
  `Column` int NULL DEFAULT NULL COMMENT '列数',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `TestStress` int NULL DEFAULT NULL COMMENT '充/抽气压力值',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '测试时间',
  `Step1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充/抽气阶段',
  `startTime1` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `canonyali1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充气标准压力',
  `qyalizhi1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保压前压力值',
  `yalizhi1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保压压力值',
  `duration1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时长',
  `xieloulv1` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Step2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充/抽气阶段',
  `startTime2` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `canonyali2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `qyalizhi2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `yalizhi2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '当前压力值',
  `duration2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时长',
  `xieloulv2` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Step3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '充/抽气阶段',
  `startTime3` datetime NULL DEFAULT NULL COMMENT '开始时间',
  `canonyali3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `qyalizhi3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `yalizhi3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '当前压力值',
  `duration3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时长',
  `xieloulv3` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `NGMessage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'NG原因',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1118 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_inflator_test_old
-- ----------------------------
INSERT INTO `wcs_inflator_test_old` VALUES (1, 1, 1, 'TestCode1', NULL, 1, NULL, 'testcode2025032108101', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (2, 1, 1, 'TestCode1', NULL, 2, NULL, 'testcode2025032108102', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (3, 1, 1, 'TestCode1', NULL, 3, NULL, 'testcode2025032108103', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (4, 1, 1, 'TestCode1', NULL, 4, NULL, 'testcode2025032108104', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (5, 1, 1, 'TestCode1', NULL, 5, NULL, 'testcode2025032108105', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (6, 1, 1, 'TestCode1', NULL, 6, NULL, 'testcode2025032108106', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (7, 1, 1, 'TestCode1', NULL, 7, NULL, 'testcode2025032108107', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (8, 1, 1, 'TestCode1', NULL, 8, NULL, 'testcode2025032108108', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (9, 1, 1, 'TestCode1', NULL, 9, NULL, 'testcode2025032108109', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (10, 1, 1, 'TestCode1', NULL, 10, NULL, 'testcode20250321081010', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (11, 1, 1, 'TestCode1', NULL, 11, NULL, 'testcode20250321081011', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (12, 1, 1, 'TestCode1', NULL, 12, NULL, 'testcode20250321081012', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (13, 1, 1, 'TestCode1', NULL, 13, NULL, 'testcode20250321081013', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (14, 1, 1, 'TestCode1', NULL, 14, NULL, 'testcode20250321081014', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (15, 1, 1, 'TestCode1', NULL, 15, NULL, 'testcode20250321081015', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (16, 1, 1, 'TestCode1', NULL, 16, NULL, 'testcode20250321081016', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (17, 1, 1, 'TestCode1', NULL, 17, NULL, 'testcode20250321081017', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (18, 1, 1, 'TestCode1', NULL, 18, NULL, 'testcode20250321081018', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (19, 1, 1, 'TestCode1', NULL, 19, NULL, 'testcode20250321081019', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (20, 1, 1, 'TestCode1', NULL, 20, NULL, 'testcode20250321081020', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (21, 1, 1, 'TestCode1', NULL, 21, NULL, 'testcode20250321081021', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (22, 1, 1, 'TestCode1', NULL, 22, NULL, 'testcode20250321081022', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (23, 1, 1, 'TestCode1', NULL, 23, NULL, 'testcode20250321081023', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (24, 1, 1, 'TestCode1', NULL, 24, NULL, 'testcode20250321081024', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (25, 1, 1, 'TestCode1', NULL, 25, NULL, 'testcode20250321081025', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (26, 1, 1, 'TestCode1', NULL, 26, NULL, 'testcode20250321081026', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (27, 1, 1, 'TestCode1', NULL, 27, NULL, 'testcode20250321081027', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (28, 1, 1, 'TestCode1', NULL, 28, NULL, 'testcode20250321081028', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (29, 1, 1, 'TestCode1', NULL, 29, NULL, 'testcode20250321081029', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (30, 1, 1, 'TestCode1', NULL, 30, NULL, 'testcode20250321081030', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (31, 1, 1, 'TestCode1', NULL, 31, NULL, 'testcode20250321081031', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (32, 1, 1, 'TestCode1', NULL, 32, NULL, 'testcode20250321081032', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (33, 1, 1, 'TestCode1', NULL, 33, NULL, 'testcode20250321081033', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (34, 1, 1, 'TestCode1', NULL, 34, NULL, 'testcode20250321081034', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (35, 1, 1, 'TestCode1', NULL, 35, NULL, 'testcode20250321081035', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (36, 1, 1, 'TestCode1', NULL, 36, NULL, 'testcode20250321081036', 1, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (37, 2, 1, 'tray2', NULL, 1, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (38, 2, 1, 'tray2', NULL, 2, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (39, 2, 1, 'tray2', NULL, 3, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (40, 2, 1, 'tray2', NULL, 4, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (41, 2, 1, 'tray2', NULL, 5, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (42, 2, 1, 'tray2', NULL, 6, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (43, 2, 1, 'tray2', NULL, 7, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (44, 2, 1, 'tray2', NULL, 8, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (45, 2, 1, 'tray2', NULL, 9, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (46, 2, 1, 'tray2', NULL, 10, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (47, 2, 1, 'tray2', NULL, 11, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (48, 2, 1, 'tray2', NULL, 12, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (49, 2, 1, 'tray2', NULL, 13, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (50, 2, 1, 'tray2', NULL, 14, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (51, 2, 1, 'tray2', NULL, 15, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (52, 2, 1, 'tray2', NULL, 16, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (53, 2, 1, 'tray2', NULL, 17, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (54, 2, 1, 'tray2', NULL, 18, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (55, 2, 1, 'tray2', NULL, 19, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (56, 2, 1, 'tray2', NULL, 20, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (57, 2, 1, 'tray2', NULL, 21, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (58, 2, 1, 'tray2', NULL, 22, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (59, 2, 1, 'tray2', NULL, 23, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (60, 2, 1, 'tray2', NULL, 24, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (61, 2, 1, 'tray2', NULL, 25, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (62, 2, 1, 'tray2', NULL, 26, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (63, 2, 1, 'tray2', NULL, 27, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (64, 2, 1, 'tray2', NULL, 28, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (65, 2, 1, 'tray2', NULL, 29, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (66, 2, 1, 'tray2', NULL, 30, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (67, 2, 1, 'tray2', NULL, 31, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (68, 2, 1, 'tray2', NULL, 32, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (69, 2, 1, 'tray2', NULL, 33, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (70, 2, 1, 'tray2', NULL, 34, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (71, 2, 1, 'tray2', NULL, 35, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (72, 2, 1, 'tray2', NULL, 36, NULL, 'sdadaddad', 1, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (146, 1, 1, 'TestCode1', NULL, 1, NULL, 'testcode2025032108101', 1, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (147, 1, 1, 'TestCode1', NULL, 2, NULL, 'testcode2025032108102', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (148, 1, 1, 'TestCode1', NULL, 3, NULL, 'testcode2025032108103', 3, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (149, 1, 1, 'TestCode1', NULL, 4, NULL, 'testcode2025032108104', 4, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (150, 1, 1, 'TestCode1', NULL, 5, NULL, 'testcode2025032108105', 5, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (151, 1, 1, 'TestCode1', NULL, 6, NULL, 'testcode2025032108106', 6, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (152, 1, 1, 'TestCode1', NULL, 7, NULL, 'testcode2025032108107', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (153, 1, 1, 'TestCode1', NULL, 8, NULL, 'testcode2025032108108', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (154, 1, 1, 'TestCode1', NULL, 9, NULL, 'testcode2025032108109', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (155, 1, 1, 'TestCode1', NULL, 10, NULL, 'testcode20250321081010', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (156, 1, 1, 'TestCode1', NULL, 11, NULL, 'testcode20250321081011', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (157, 1, 1, 'TestCode1', NULL, 12, NULL, 'testcode20250321081012', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (158, 1, 1, 'TestCode1', NULL, 13, NULL, 'testcode20250321081013', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (159, 1, 1, 'TestCode1', NULL, 14, NULL, 'testcode20250321081014', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (160, 1, 1, 'TestCode1', NULL, 15, NULL, 'testcode20250321081015', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (161, 1, 1, 'TestCode1', NULL, 16, NULL, 'testcode20250321081016', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (162, 1, 1, 'TestCode1', NULL, 17, NULL, 'testcode20250321081017', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (163, 1, 1, 'TestCode1', NULL, 18, NULL, 'testcode20250321081018', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (164, 1, 1, 'TestCode1', NULL, 19, NULL, 'testcode20250321081019', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (165, 1, 1, 'TestCode1', NULL, 20, NULL, 'testcode20250321081020', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (166, 1, 1, 'TestCode1', NULL, 21, NULL, 'testcode20250321081021', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (167, 1, 1, 'TestCode1', NULL, 22, NULL, 'testcode20250321081022', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (168, 1, 1, 'TestCode1', NULL, 23, NULL, 'testcode20250321081023', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (169, 1, 1, 'TestCode1', NULL, 24, NULL, 'testcode20250321081024', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (170, 1, 1, 'TestCode1', NULL, 25, NULL, 'testcode20250321081025', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (171, 1, 1, 'TestCode1', NULL, 26, NULL, 'testcode20250321081026', 2, '2025-03-21 08:10:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (172, 1, 1, 'TestCode1', NULL, 27, NULL, 'testcode20250321081027', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (173, 1, 1, 'TestCode1', NULL, 28, NULL, 'testcode20250321081028', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (174, 1, 1, 'TestCode1', NULL, 29, NULL, 'testcode20250321081029', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (175, 1, 1, 'TestCode1', NULL, 30, NULL, 'testcode20250321081030', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (176, 1, 1, 'TestCode1', NULL, 31, NULL, 'testcode20250321081031', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (177, 1, 1, 'TestCode1', NULL, 32, NULL, 'testcode20250321081032', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (178, 1, 1, 'TestCode1', NULL, 33, NULL, 'testcode20250321081033', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (179, 1, 1, 'TestCode1', NULL, 34, NULL, 'testcode20250321081034', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (180, 1, 1, 'TestCode1', NULL, 35, NULL, 'testcode20250321081035', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (181, 1, 1, 'TestCode1', NULL, 36, NULL, 'testcode20250321081036', 2, '2025-03-21 08:10:53', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (182, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (183, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (184, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (185, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (186, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (187, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (188, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (189, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (190, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (191, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (192, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (193, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (194, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (195, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (196, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (197, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (198, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (199, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (200, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (201, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (202, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (203, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (204, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (205, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (206, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (207, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (208, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (209, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (210, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (211, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (212, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (213, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (214, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (215, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (216, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (217, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (218, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (219, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (220, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (221, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (222, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (223, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (224, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (225, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (226, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (227, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (228, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (229, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (230, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (231, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (232, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (233, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (234, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (235, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (236, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (237, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (238, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (239, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (240, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (241, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (242, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (243, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (244, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (245, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (246, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (247, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (248, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (249, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (250, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (251, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (252, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (253, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (254, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (255, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (256, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (257, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (258, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (259, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (260, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (261, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (262, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (263, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (264, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (265, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (266, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (267, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (268, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (269, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (270, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (271, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (272, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (273, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (274, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (275, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (276, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (277, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (278, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (279, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (280, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (281, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (282, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (283, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (284, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (285, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (286, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (287, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (288, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (289, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (290, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (291, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (292, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (293, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (294, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (295, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (296, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (297, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (298, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (299, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (300, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (301, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (302, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (303, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (304, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (305, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (306, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (307, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (308, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (309, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (310, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (311, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (312, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (313, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (314, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (315, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (316, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (317, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (318, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (319, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (320, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (321, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (322, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (323, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (324, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (325, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (326, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (327, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (328, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (329, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (330, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (331, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (332, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (333, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (334, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (335, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (336, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (337, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (338, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (339, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (340, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (341, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (342, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (343, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (344, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (345, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (346, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (347, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (348, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (349, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (350, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (351, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (352, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (353, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (354, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (355, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (356, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (357, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (358, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (359, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (360, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (361, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (362, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (363, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (364, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (365, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (366, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (367, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (368, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (369, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (370, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (371, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (372, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (373, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (374, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (375, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (376, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (377, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (378, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (379, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (380, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (381, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (382, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (383, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (384, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (385, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (386, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (387, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (388, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (389, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (390, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (391, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (392, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (393, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (394, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (395, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (396, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (397, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (398, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (399, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (400, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (401, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (402, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (403, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (404, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (405, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (406, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (407, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (408, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (409, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (410, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (411, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (412, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (413, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (414, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (415, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (416, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (417, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (418, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (419, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (420, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (421, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (422, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (423, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (424, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (425, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (426, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (427, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (428, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (429, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (430, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (431, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (432, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (433, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (434, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (435, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (436, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (437, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (438, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (439, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (440, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (441, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (442, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (443, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (444, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (445, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (446, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (447, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (448, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (449, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (450, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (451, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (452, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (453, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (454, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (455, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (456, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (457, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (458, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (459, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (460, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (461, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (462, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (463, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (464, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (465, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (466, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (467, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (468, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (469, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (470, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (471, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (472, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (473, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (474, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (475, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (476, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (477, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (478, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (479, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (480, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (481, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (482, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (483, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (484, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (485, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (486, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (487, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (488, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (489, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (490, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (491, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (492, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (493, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (494, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (495, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (496, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (497, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (498, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (499, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (500, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (501, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (502, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (503, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (504, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (505, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (506, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (507, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (508, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (509, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (510, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (511, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (512, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (513, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (514, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (515, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (516, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (517, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (518, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (519, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (520, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (521, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (522, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (523, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (524, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (525, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (526, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (527, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (528, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (529, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (530, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (531, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (532, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (533, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (534, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (535, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (536, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (537, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (538, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (539, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (540, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (541, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (542, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (543, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (544, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (545, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (546, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (547, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (548, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (549, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (550, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (551, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (552, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (553, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (554, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (555, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (556, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (557, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (558, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (559, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (560, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (561, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (562, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (563, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (564, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (565, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (566, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (567, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (568, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (569, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (570, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (571, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (572, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (573, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (574, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (575, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (576, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (577, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (578, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (579, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (580, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (581, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (582, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (583, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (584, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (585, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (586, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (587, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (588, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (589, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (590, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (591, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (592, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (593, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (594, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (595, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (596, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (597, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (598, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (599, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (600, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (601, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (602, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (603, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (604, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (605, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (606, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (607, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (608, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (609, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (610, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (611, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (612, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (613, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (614, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (615, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (616, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (617, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (618, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (619, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (620, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (621, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (622, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (623, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (624, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (625, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (626, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (627, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (628, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (629, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (630, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (631, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (632, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (633, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (634, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (635, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (636, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (637, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (638, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (639, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (640, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (641, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (642, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (643, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (644, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (645, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (646, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (647, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (648, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (649, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (650, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (651, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (652, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (653, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (654, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (655, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (656, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (657, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (658, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (659, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (660, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (661, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (662, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (663, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (664, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (665, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (666, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (667, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (668, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (669, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (670, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (671, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (672, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (673, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (674, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (675, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (676, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (677, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (678, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (679, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (680, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (681, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (682, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (683, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (684, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (685, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (686, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (687, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (688, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (689, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (690, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (691, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (692, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (693, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (694, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (695, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (696, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (697, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (698, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (699, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (700, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (701, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (702, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (703, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (704, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (705, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (706, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (707, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (708, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (709, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (710, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (711, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (712, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (713, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (714, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (715, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (716, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (717, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (718, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (719, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (720, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (721, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (722, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (723, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (724, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (725, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (726, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (727, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (728, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (729, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (730, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (731, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (732, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (733, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (734, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (735, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (736, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (737, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (738, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (739, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (740, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (741, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (742, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (743, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (744, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (745, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (746, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (747, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (748, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (749, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (750, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (751, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (752, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (753, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (754, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (755, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (756, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (757, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (758, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (759, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (760, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (761, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (762, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (763, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (764, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (765, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (766, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (767, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (768, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (769, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (770, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (771, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (772, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (773, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (774, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (775, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (776, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (777, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (778, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (779, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (780, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (781, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (782, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (783, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (784, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (785, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (786, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (787, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (788, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (789, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (790, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (791, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (792, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (793, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (794, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (795, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (796, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (797, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (798, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (799, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (800, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (801, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (802, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (803, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (804, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (805, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (806, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (807, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (808, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (809, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (810, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (811, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (812, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (813, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (814, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (815, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (816, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (817, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (818, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (819, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (820, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (821, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (822, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (823, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (824, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (825, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (826, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (827, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (828, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (829, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (830, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (831, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (832, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (833, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (834, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (835, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (836, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (837, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (838, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (839, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (840, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (841, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (842, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (843, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (844, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (845, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (846, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (847, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (848, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (849, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (850, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (851, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (852, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (853, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (854, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (855, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (856, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (857, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (858, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (859, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (860, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (861, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (862, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (863, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (864, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (865, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (866, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (867, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (868, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (869, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (870, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (871, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (872, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (873, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (874, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (875, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (876, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (877, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (878, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (879, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (880, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (881, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (882, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (883, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (884, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (885, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (886, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (887, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (888, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (889, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (890, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (891, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (892, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (893, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (894, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (895, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (896, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (897, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (898, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (899, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (900, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (901, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (902, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (903, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (904, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (905, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (906, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (907, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (908, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (909, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (910, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (911, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (912, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (913, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (914, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (915, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (916, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (917, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (918, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (919, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (920, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (921, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (922, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (923, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (924, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (925, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (926, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (927, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (928, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (929, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (930, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (931, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (932, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (933, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (934, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (935, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (936, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (937, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (938, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (939, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (940, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (941, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (942, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (943, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (944, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (945, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (946, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (947, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (948, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (949, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (950, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (951, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (952, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (953, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (954, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (955, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (956, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (957, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (958, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (959, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (960, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (961, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (962, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (963, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (964, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (965, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (966, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (967, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (968, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (969, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (970, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (971, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (972, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (973, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (974, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (975, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (976, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (977, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (978, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (979, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (980, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (981, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (982, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (983, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (984, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (985, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (986, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (987, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (988, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (989, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (990, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (991, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (992, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (993, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (994, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (995, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (996, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (997, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (998, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (999, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1000, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1001, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1002, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1003, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1004, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1005, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1006, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1007, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1008, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1009, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1010, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1011, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1012, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1013, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1014, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1015, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1016, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1017, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1018, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1019, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1020, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1021, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1022, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1023, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1024, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1025, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1026, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1027, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1028, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1029, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1030, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1031, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1032, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1033, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1034, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1035, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1036, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1037, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1038, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1039, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1040, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1041, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1042, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1043, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1044, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1045, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1046, 1, 0, NULL, NULL, 1, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1047, 1, 0, NULL, NULL, 2, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1048, 1, 0, NULL, NULL, 3, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1049, 1, 0, NULL, NULL, 4, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1050, 1, 0, NULL, NULL, 5, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1051, 1, 0, NULL, NULL, 6, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1052, 1, 0, NULL, NULL, 7, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1053, 1, 0, NULL, NULL, 8, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1054, 1, 0, NULL, NULL, 9, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1055, 1, 0, NULL, NULL, 10, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1056, 1, 0, NULL, NULL, 11, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1057, 1, 0, NULL, NULL, 12, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1058, 1, 0, NULL, NULL, 13, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1059, 1, 0, NULL, NULL, 14, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1060, 1, 0, NULL, NULL, 15, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1061, 1, 0, NULL, NULL, 16, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1062, 1, 0, NULL, NULL, 17, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1063, 1, 0, NULL, NULL, 18, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1064, 1, 0, NULL, NULL, 19, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1065, 1, 0, NULL, NULL, 20, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1066, 1, 0, NULL, NULL, 21, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1067, 1, 0, NULL, NULL, 22, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1068, 1, 0, NULL, NULL, 23, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1069, 1, 0, NULL, NULL, 24, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1070, 1, 0, NULL, NULL, 25, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1071, 1, 0, NULL, NULL, 26, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1072, 1, 0, NULL, NULL, 27, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1073, 1, 0, NULL, NULL, 28, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1074, 1, 0, NULL, NULL, 29, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1075, 1, 0, NULL, NULL, 30, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1076, 1, 0, NULL, NULL, 31, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1077, 1, 0, NULL, NULL, 32, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1078, 1, 0, NULL, NULL, 33, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1079, 1, 0, NULL, NULL, 34, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1080, 1, 0, NULL, NULL, 35, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1081, 1, 0, NULL, NULL, 36, NULL, '', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1082, 2, 1, 'tray2', NULL, 1, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1083, 2, 1, 'tray2', NULL, 2, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1084, 2, 1, 'tray2', NULL, 3, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1085, 2, 1, 'tray2', NULL, 4, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1086, 2, 1, 'tray2', NULL, 5, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1087, 2, 1, 'tray2', NULL, 6, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1088, 2, 1, 'tray2', NULL, 7, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1089, 2, 1, 'tray2', NULL, 8, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1090, 2, 1, 'tray2', NULL, 9, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1091, 2, 1, 'tray2', NULL, 10, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1092, 2, 1, 'tray2', NULL, 11, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1093, 2, 1, 'tray2', NULL, 12, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1094, 2, 1, 'tray2', NULL, 13, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1095, 2, 1, 'tray2', NULL, 14, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1096, 2, 1, 'tray2', NULL, 15, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1097, 2, 1, 'tray2', NULL, 16, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1098, 2, 1, 'tray2', NULL, 17, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1099, 2, 1, 'tray2', NULL, 18, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1100, 2, 1, 'tray2', NULL, 19, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1101, 2, 1, 'tray2', NULL, 20, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1102, 2, 1, 'tray2', NULL, 21, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1103, 2, 1, 'tray2', NULL, 22, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1104, 2, 1, 'tray2', NULL, 23, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1105, 2, 1, 'tray2', NULL, 24, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1106, 2, 1, 'tray2', NULL, 25, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1107, 2, 1, 'tray2', NULL, 26, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1108, 2, 1, 'tray2', NULL, 27, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1109, 2, 1, 'tray2', NULL, 28, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1110, 2, 1, 'tray2', NULL, 29, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1111, 2, 1, 'tray2', NULL, 30, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1112, 2, 1, 'tray2', NULL, 31, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1113, 2, 1, 'tray2', NULL, 32, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1114, 2, 1, 'tray2', NULL, 33, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1115, 2, 1, 'tray2', NULL, 34, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1116, 2, 1, 'tray2', NULL, 35, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `wcs_inflator_test_old` VALUES (1117, 2, 1, 'tray2', NULL, 36, NULL, 'sdadaddad', 2, '2025-03-07 13:37:52', '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, '阶段一充气', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_key_value_config
-- ----------------------------
DROP TABLE IF EXISTS `wcs_key_value_config`;
CREATE TABLE `wcs_key_value_config`  (
  `ID` int NULL DEFAULT NULL,
  `DeviceId` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ConfigKey` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ConfigValue` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_key_value_config
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_master
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master`;
CREATE TABLE `wcs_ocv_master`  (
  `ID` int NOT NULL,
  `MasterType` int NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `StandardValue` float NULL DEFAULT NULL,
  `TestValue` float NULL DEFAULT NULL,
  `ErrorSet` float NULL DEFAULT NULL,
  `AcutalError` float NULL DEFAULT NULL,
  `TestReuslt` int NULL DEFAULT NULL,
  `TestTime` datetime NULL DEFAULT NULL,
  `OffSet` float NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_ocv_master
-- ----------------------------
INSERT INTO `wcs_ocv_master` VALUES (1, 1, 0, 0.49857, 0.4997, 0.004, 0.0009, 1, '2024-12-05 14:14:58', -0.0009);
INSERT INTO `wcs_ocv_master` VALUES (2, 2, NULL, 0.49911, NULL, 0.06, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wcs_ocv_master_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_master_h`;
CREATE TABLE `wcs_ocv_master_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `MasterType` int NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `StandardValue` float NULL DEFAULT NULL,
  `TestValue` float NULL DEFAULT NULL,
  `ErrorSet` float NULL DEFAULT NULL,
  `AcutalError` float NULL DEFAULT NULL,
  `TestReuslt` float NULL DEFAULT NULL,
  `TestTime` datetime NULL DEFAULT NULL,
  `OffSet` float NULL DEFAULT NULL,
  `InsertTime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of wcs_ocv_master_h
-- ----------------------------
INSERT INTO `wcs_ocv_master_h` VALUES (1, 0, 0, 0.49857, 0.5, 0.004, 0.0011, 1, NULL, -0.0011, '2024-12-05 11:30:47');
INSERT INTO `wcs_ocv_master_h` VALUES (2, 0, 0, 0.49857, 0.499, 0.004, 0.0001, 1, '2024-12-05 14:11:42', -0.0001, '2024-12-05 14:11:42');
INSERT INTO `wcs_ocv_master_h` VALUES (3, 0, 0, 0.49857, 0.4995, 0.004, 0.0007, 1, '2024-12-05 14:14:27', -0.0007, '2024-12-05 14:14:27');
INSERT INTO `wcs_ocv_master_h` VALUES (4, 0, 0, 0.49857, 0.4981, 0.004, 0.001, 1, '2024-12-05 14:14:30', -0.001, '2024-12-05 14:14:30');
INSERT INTO `wcs_ocv_master_h` VALUES (5, 0, 0, 0.49857, 0.4997, 0.004, 0.0007, 1, '2024-12-05 14:14:34', -0.0007, '2024-12-05 14:14:34');
INSERT INTO `wcs_ocv_master_h` VALUES (6, 0, 0, 0.49857, 0.4995, 0.004, 0.0007, 1, '2024-12-05 14:14:37', -0.0007, '2024-12-05 14:14:37');
INSERT INTO `wcs_ocv_master_h` VALUES (7, 0, 0, 0.49857, 0.4991, 0.004, 0.0004, 1, '2024-12-05 14:14:40', -0.0004, '2024-12-05 14:14:41');
INSERT INTO `wcs_ocv_master_h` VALUES (8, 0, 0, 0.49857, 0.4988, 0.004, 0.001, 1, '2024-12-05 14:14:44', -0.001, '2024-12-05 14:14:44');
INSERT INTO `wcs_ocv_master_h` VALUES (9, 0, 0, 0.49857, 0.4989, 0.004, 0.0007, 1, '2024-12-05 14:14:47', -0.0007, '2024-12-05 14:14:47');
INSERT INTO `wcs_ocv_master_h` VALUES (10, 0, 0, 0.49857, 0.4986, 0.004, 0.002, 1, '2024-12-05 14:14:51', -0.002, '2024-12-05 14:14:51');
INSERT INTO `wcs_ocv_master_h` VALUES (11, 0, 0, 0.49857, 0.4994, 0.004, 0.0012, 1, '2024-12-05 14:14:54', -0.0012, '2024-12-05 14:14:54');
INSERT INTO `wcs_ocv_master_h` VALUES (12, 0, 0, 0.49857, 0.4997, 0.004, 0.0009, 1, '2024-12-05 14:14:58', -0.0009, '2024-12-05 14:14:58');
INSERT INTO `wcs_ocv_master_h` VALUES (13, 0, 0, 0.49857, 0.4986, 0.004, 0.002, 1, '2024-12-06 14:14:51', -0.002, '2024-12-05 14:14:51');
INSERT INTO `wcs_ocv_master_h` VALUES (14, 0, 0, 0.49857, 0.4994, 0.004, 0.0012, 1, '2024-12-07 14:14:54', -0.0012, '2024-12-05 14:14:54');
INSERT INTO `wcs_ocv_master_h` VALUES (15, 0, 0, 0.49857, 0.4997, 0.004, 0.0009, 1, '2024-12-08 14:14:58', -0.0009, '2024-12-05 14:14:58');

-- ----------------------------
-- Table structure for wcs_ocv_meter
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_meter`;
CREATE TABLE `wcs_ocv_meter`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `MeterType` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SignalName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SingalWriteCommand` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `SingalReadCommand` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_ocv_meter
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocv_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test`;
CREATE TABLE `wcs_ocv_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BatteryType` int NULL DEFAULT NULL,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `Voltage` float NULL DEFAULT NULL,
  `PositivePoleV` float NULL DEFAULT NULL,
  `NegativePoleV` float NULL DEFAULT NULL,
  `ShellVoltage` float NULL DEFAULT NULL,
  `Resistance` float NULL DEFAULT NULL,
  `EnvTemperature` float NULL DEFAULT NULL,
  `CellTemperature` float NULL DEFAULT NULL,
  `TestTime` datetime NULL DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test
-- ----------------------------
INSERT INTO `wcs_ocv_test` VALUES (1, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.82, -3290.6, 0, 0.1877, 0, 15, '2024-12-05 15:30:07', '2,5,');

-- ----------------------------
-- Table structure for wcs_ocv_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocv_test_h`;
CREATE TABLE `wcs_ocv_test_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `BatteryType` int NULL DEFAULT NULL,
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ChannelNo` int NULL DEFAULT NULL,
  `Voltage` float NULL DEFAULT NULL,
  `PositivePoleV` float NULL DEFAULT NULL,
  `NegativePoleV` float NULL DEFAULT NULL,
  `ShellVoltage` float NULL DEFAULT NULL,
  `Resistance` float NULL DEFAULT NULL,
  `EnvTemperature` float NULL DEFAULT NULL,
  `CellTemperature` float NULL DEFAULT NULL,
  `TestTime` datetime NULL DEFAULT NULL,
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `InsertTime` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 42 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of wcs_ocv_test_h
-- ----------------------------
INSERT INTO `wcs_ocv_test_h` VALUES (1, 1, '1', '123123', 1, 3.14, 0.01, 0.01, 0.03, 1.5, 30, 30, '2024-12-05 11:27:01', '1', '2024-12-02 11:27:05');
INSERT INTO `wcs_ocv_test_h` VALUES (2, 1, '1', '123123', 1, 3.14, 0.01, 0.01, 0.03, 1.5, 30, 30, '2024-12-01 11:27:01', '1', '2024-12-02 11:27:05');
INSERT INTO `wcs_ocv_test_h` VALUES (3, 2, '2', '22222', 2, 2, 2, 2, 2, 2, 2, 2, '2023-10-10 00:00:00', '2', '2023-10-11 00:00:00');
INSERT INTO `wcs_ocv_test_h` VALUES (4, 0, NULL, 'Test20241205134100000000', 0, 0, 0.85, 0.53, 0, 0.4966, 0, 0, '2024-12-05 13:42:57', '2,5,', '2024-12-05 13:42:57');
INSERT INTO `wcs_ocv_test_h` VALUES (5, 0, NULL, 'Test20241205134100000000', 0, 0, 0.74, 0.56, 0, 0.4963, 0, 0, '2024-12-05 13:43:01', '2,5,', '2024-12-05 13:43:01');
INSERT INTO `wcs_ocv_test_h` VALUES (6, 0, NULL, 'Test20241205134100000000', 0, 0, 0.62, 0.17, 0, 1000000000000, 0, 0, '2024-12-05 13:49:54', '2,5,6,', '2024-12-05 13:49:54');
INSERT INTO `wcs_ocv_test_h` VALUES (7, 0, NULL, 'Test20241205134100000000', 0, 0, -0.76, 0.01, 0, 1000000000000, 0, 0, '2024-12-05 13:49:57', '2,4,5,6,', '2024-12-05 13:49:57');
INSERT INTO `wcs_ocv_test_h` VALUES (8, 0, NULL, 'Test20241205134100000000', 0, -0.01, 1.48, 0.72, 0, 1000000000000, 0, 0, '2024-12-05 13:56:49', '2,5,6,', '2024-12-05 13:56:49');
INSERT INTO `wcs_ocv_test_h` VALUES (9, 0, NULL, 'Test20241205134100000000', 0, 0, -1.44, -1.72, 0, 0.4974, 0, 0, '2024-12-05 14:01:20', '2,4,5,', '2024-12-05 14:01:20');
INSERT INTO `wcs_ocv_test_h` VALUES (10, 0, NULL, 'Test20241205134100000000', 0, 0, 0.1, -0.45, 0, 0.4979, 0, 0, '2024-12-05 14:01:23', '2,5,', '2024-12-05 14:01:23');
INSERT INTO `wcs_ocv_test_h` VALUES (11, 0, NULL, 'Test20241205134100000000', 0, 0, 1.95, 1.07, 0, 0.4982, 0, 0, '2024-12-05 14:01:27', '2,5,', '2024-12-05 14:01:27');
INSERT INTO `wcs_ocv_test_h` VALUES (12, 0, NULL, 'Test20241205134100000000', 0, 0, 0.94, 0.34, 0, 0.498, 0, 0, '2024-12-05 14:01:30', '2,5,', '2024-12-05 14:01:30');
INSERT INTO `wcs_ocv_test_h` VALUES (13, 0, NULL, 'Test20241205134100000000', 0, 0, 0.78, 0.53, 0, 0.4976, 0, 0, '2024-12-05 14:01:34', '2,5,', '2024-12-05 14:01:34');
INSERT INTO `wcs_ocv_test_h` VALUES (14, 0, NULL, 'Test20241205134100000000', 0, 0, 0.01, 0.26, 0, 0.4973, 0, 0, '2024-12-05 14:01:37', '2,5,', '2024-12-05 14:01:37');
INSERT INTO `wcs_ocv_test_h` VALUES (15, 0, NULL, 'Test20241205134100000000', 0, 0, 0.13, 1.47, 0, 0.4979, 0, 0, '2024-12-05 14:01:40', '2,5,', '2024-12-05 14:01:40');
INSERT INTO `wcs_ocv_test_h` VALUES (16, 0, NULL, 'Test20241205134100000000', 0, 0, -0.11, -0.02, 0, 0.4977, 0, 0, '2024-12-05 14:01:44', '2,4,5,', '2024-12-05 14:01:44');
INSERT INTO `wcs_ocv_test_h` VALUES (17, 0, NULL, 'Test20241205134100000000', 0, 0, 1, 1.24, 0, 0.4973, 0, 0, '2024-12-05 14:01:47', '2,5,', '2024-12-05 14:01:47');
INSERT INTO `wcs_ocv_test_h` VALUES (18, 0, NULL, 'Test20241205134100000000', 0, 0, 0.64, 0.22, 0, 0.498, 0, 0, '2024-12-05 14:01:51', '2,5,', '2024-12-05 14:01:51');
INSERT INTO `wcs_ocv_test_h` VALUES (19, 0, NULL, 'Test20241205134100000001', 0, 0, 0.55, 0.18, 0, 1000000000000, 0, 0, '2024-12-05 14:06:18', '2,5,6,', '2024-12-05 14:06:18');
INSERT INTO `wcs_ocv_test_h` VALUES (20, 0, NULL, 'Test20241205134100000001', 0, 0, 1.6, 0.94, 0, 1000000000000, 0, 0, '2024-12-05 14:06:21', '2,5,6,', '2024-12-05 14:06:21');
INSERT INTO `wcs_ocv_test_h` VALUES (21, 0, NULL, 'Test20241205134100000001', 0, 0, 1.03, 0.99, 0, 1000000000000, 0, 0, '2024-12-05 14:06:25', '2,5,6,', '2024-12-05 14:06:25');
INSERT INTO `wcs_ocv_test_h` VALUES (22, 0, NULL, 'Test20241205134100000001', 0, 0, 1.71, 1.32, 0, 1000000000000, 0, 0, '2024-12-05 14:06:28', '2,5,6,', '2024-12-05 14:06:28');
INSERT INTO `wcs_ocv_test_h` VALUES (23, 0, NULL, 'Test20241205134100000001', 0, 0, 1.21, 0.74, 0, 1000000000000, 0, 0, '2024-12-05 14:06:32', '2,5,6,', '2024-12-05 14:06:32');
INSERT INTO `wcs_ocv_test_h` VALUES (24, 0, NULL, 'Test20241205134100000001', 0, 0, 1.1, 1.22, 0, 1000000000000, 0, 0, '2024-12-05 14:06:38', '2,5,6,', '2024-12-05 14:06:38');
INSERT INTO `wcs_ocv_test_h` VALUES (25, 0, NULL, 'Test20241205134100000001', 0, 0, -0.57, 1.18, 0, 1000000000000, 0, 0, '2024-12-05 14:06:42', '2,4,5,6,', '2024-12-05 14:06:42');
INSERT INTO `wcs_ocv_test_h` VALUES (26, 0, NULL, 'Test20241205134100000001', 0, 0, 1.01, 2.27, 0, 1000000000000, 0, 0, '2024-12-05 14:06:45', '2,5,6,', '2024-12-05 14:06:45');
INSERT INTO `wcs_ocv_test_h` VALUES (27, 0, NULL, 'Test20241205134100000001', 0, 0, -0.27, -0.5, 0, 1000000000000, 0, 0, '2024-12-05 14:06:49', '2,4,5,6,', '2024-12-05 14:06:49');
INSERT INTO `wcs_ocv_test_h` VALUES (28, 0, NULL, 'Test20241205134100000001', 0, 0, 2.2, 2.15, 0, 1000000000000, 0, 0, '2024-12-05 14:06:52', '2,5,6,', '2024-12-05 14:06:52');
INSERT INTO `wcs_ocv_test_h` VALUES (29, 2, NULL, 'Test20241205134100000002', 0, -3291.44, -2.34, 0.03, 0, 0.187, 0, 14.8, '2024-12-05 15:26:41', '2,4,5,', '2024-12-05 15:26:41');
INSERT INTO `wcs_ocv_test_h` VALUES (30, 2, NULL, 'Test20241205134100000002', 0, -3291.45, -2.01, 0.03, 0, 0.1871, 0, 14.9, '2024-12-05 15:26:45', '2,4,5,', '2024-12-05 15:26:45');
INSERT INTO `wcs_ocv_test_h` VALUES (31, 2, NULL, 'Test20241205134100000002', 0, -3291.45, -0.46, 0.03, 0, 0.1871, 0, 14.8, '2024-12-05 15:26:48', '2,4,5,', '2024-12-05 15:26:48');
INSERT INTO `wcs_ocv_test_h` VALUES (32, 2, NULL, 'Test20241205134100000003', 0, 3291.45, -0.92, -6, 0, 0.1883, 0, 15, '2024-12-05 15:29:35', '2,4,5,', '2024-12-05 15:29:35');
INSERT INTO `wcs_ocv_test_h` VALUES (33, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.74, -3290.64, 0, 0.1883, 0, 14.9, '2024-12-05 15:29:38', '2,5,', '2024-12-05 15:29:38');
INSERT INTO `wcs_ocv_test_h` VALUES (34, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.48, -3290.69, 0, 0.1881, 0, 14.9, '2024-12-05 15:29:42', '2,5,', '2024-12-05 15:29:42');
INSERT INTO `wcs_ocv_test_h` VALUES (35, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 2.8, -3290.73, 0, 0.1878, 0, 14.8, '2024-12-05 15:29:46', '2,5,', '2024-12-05 15:29:46');
INSERT INTO `wcs_ocv_test_h` VALUES (36, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.72, -3290.7, 0, 0.1871, 0, 14.9, '2024-12-05 15:29:49', '2,5,', '2024-12-05 15:29:49');
INSERT INTO `wcs_ocv_test_h` VALUES (37, 2, NULL, 'Test20241205134100000003', 0, 3291.45, -1.18, -3290.64, 0, 0.1875, 0, 15, '2024-12-05 15:29:53', '2,4,5,', '2024-12-05 15:29:53');
INSERT INTO `wcs_ocv_test_h` VALUES (38, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.81, -3290.62, 0, 0.1874, 0, 15, '2024-12-05 15:29:56', '2,5,', '2024-12-05 15:29:56');
INSERT INTO `wcs_ocv_test_h` VALUES (39, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.81, -3290.61, 0, 0.1875, 0, 15, '2024-12-05 15:30:00', '2,5,', '2024-12-05 15:30:00');
INSERT INTO `wcs_ocv_test_h` VALUES (40, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.83, -3290.59, 0, 0.1878, 0, 14.9, '2024-12-05 15:30:04', '2,5,', '2024-12-05 15:30:04');
INSERT INTO `wcs_ocv_test_h` VALUES (41, 2, NULL, 'Test20241205134100000003', 0, 3291.45, 0.82, -3290.6, 0, 0.1877, 0, 15, '2024-12-05 15:30:07', '2,5,', '2024-12-05 15:30:07');

-- ----------------------------
-- Table structure for wcs_ocvsort_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocvsort_h`;
CREATE TABLE `wcs_ocvsort_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_ocvsort_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_ocvsort_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_ocvsort_test`;
CREATE TABLE `wcs_ocvsort_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：分选盘1、2：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_ocvsort_test
-- ----------------------------
INSERT INTO `wcs_ocvsort_test` VALUES (1, 1, '', 1, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (2, 1, '', 2, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (3, 1, '', 3, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (4, 1, '', 4, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (5, 1, '', 5, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (6, 1, '', 6, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (7, 1, '', 7, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (8, 1, '', 8, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (9, 1, '', 9, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (10, 1, '', 10, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (11, 1, '', 11, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (12, 1, '', 12, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (13, 1, '', 13, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (14, 1, '', 14, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (15, 1, '', 15, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (16, 1, '', 16, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (17, 1, '', 17, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (18, 1, '', 18, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (19, 1, '', 19, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (20, 1, '', 20, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (21, 1, '', 21, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (22, 1, '', 22, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (23, 1, '', 23, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (24, 1, '', 24, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (25, 1, '', 25, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (26, 1, '', 26, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (27, 1, '', 27, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (28, 1, '', 28, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (29, 1, '', 29, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (30, 1, '', 30, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (31, 1, '', 31, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (32, 1, '', 32, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (33, 1, '', 33, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (34, 1, '', 34, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (35, 1, '', 35, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (36, 1, '', 36, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_ocvsort_test` VALUES (37, 2, '', 1, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (38, 2, '', 2, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (39, 2, '', 3, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (40, 2, '', 4, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (41, 2, '', 5, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (42, 2, '', 6, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (43, 2, '', 7, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (44, 2, '', 8, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (45, 2, '', 9, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (46, 2, '', 10, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (47, 2, '', 11, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (48, 2, '', 12, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (49, 2, '', 13, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (50, 2, '', 14, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (51, 2, '', 15, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (52, 2, '', 16, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (53, 2, '', 17, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (54, 2, '', 18, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (55, 2, '', 19, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (56, 2, '', 20, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (57, 2, '', 21, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (58, 2, '', 22, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (59, 2, '', 23, '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_ocvsort_test` VALUES (60, 2, '', 24, '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_ocvsort_test` VALUES (61, 2, '', 25, '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_ocvsort_test` VALUES (62, 2, '', 26, '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_ocvsort_test` VALUES (63, 2, '', 27, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (64, 2, '', 28, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (65, 2, '', 29, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (66, 2, '', 30, '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_ocvsort_test` VALUES (67, 2, '', 31, '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_ocvsort_test` VALUES (68, 2, '', 32, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (69, 2, '', 33, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (70, 2, '', 34, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (71, 2, '', 35, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (72, 2, '', 36, '', '0', '2025-01-22 08:21:45');
INSERT INTO `wcs_ocvsort_test` VALUES (73, 3, '', 37, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (74, 3, '', 38, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (75, 3, '', 39, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (76, 3, '', 40, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (77, 3, '', 41, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (78, 3, '', 42, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (79, 3, '', 43, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (80, 3, '', 44, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (81, 3, '', 45, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (82, 3, '', 46, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (83, 3, '', 47, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (84, 3, '', 48, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (85, 3, '', 49, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (86, 3, '', 50, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (87, 3, '', 51, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (88, 3, '', 52, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (89, 3, '', 53, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (90, 3, '', 54, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (91, 3, '', 55, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (92, 3, '', 56, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (93, 3, '', 57, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (94, 3, '', 58, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (95, 3, '', 59, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (96, 3, '', 60, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (97, 3, '', 61, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (98, 3, '', 62, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (99, 3, '', 63, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (100, 3, '', 64, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (101, 3, '', 65, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (102, 3, '', 66, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (103, 3, '', 67, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (104, 3, '', 68, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (105, 3, '', 69, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (106, 3, '', 70, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (107, 3, '', 71, '', '0', '2025-01-22 08:21:00');
INSERT INTO `wcs_ocvsort_test` VALUES (108, 3, '', 72, '', '0', '2025-01-22 08:21:00');

-- ----------------------------
-- Table structure for wcs_pnnailalrestrict_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_pnnailalrestrict_test`;
CREATE TABLE `wcs_pnnailalrestrict_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 193 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_pnnailalrestrict_test
-- ----------------------------
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (1, 1, '', 1, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (2, 1, '', 2, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (3, 1, '', 3, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (4, 1, '', 4, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (5, 1, '', 5, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (6, 1, '', 6, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (7, 1, '', 7, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (8, 1, '', 8, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (9, 1, '', 9, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (10, 1, '', 10, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (11, 1, '', 11, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (12, 1, '', 12, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (13, 1, '', 13, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (14, 1, '', 14, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (15, 1, '', 15, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (16, 1, '', 16, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (17, 1, '', 17, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (18, 1, '', 18, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (19, 1, '', 19, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (20, 1, '', 20, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (21, 1, '', 21, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (22, 1, '', 22, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (23, 1, '', 23, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (24, 1, '', 24, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (25, 1, '', 25, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (26, 1, '', 26, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (27, 1, '', 27, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (28, 1, '', 28, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (29, 1, '', 29, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (30, 1, '', 30, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (31, 1, '', 31, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (32, 1, '', 32, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (33, 1, '', 33, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (34, 1, '', 34, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (35, 1, '', 35, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (36, 1, '', 36, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (37, 1, '', 37, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (38, 1, '', 38, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (39, 1, '', 39, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (40, 1, '', 40, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (41, 1, '', 41, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (42, 1, '', 42, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (43, 1, '', 43, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (44, 1, '', 44, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (45, 1, '', 45, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (46, 1, '', 46, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (47, 1, '', 47, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (48, 1, '', 48, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (49, 2, '', 1, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (50, 2, '', 2, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (51, 2, '', 3, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (52, 2, '', 4, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (53, 2, '', 5, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (54, 2, '', 6, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (55, 2, '', 7, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (56, 2, '', 8, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (57, 2, '', 9, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (58, 2, '', 10, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (59, 2, '', 11, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (60, 2, '', 12, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (61, 2, '', 13, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (62, 2, '', 14, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (63, 2, '', 15, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (64, 2, '', 16, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (65, 2, '', 17, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (66, 2, '', 18, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (67, 2, '', 19, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (68, 2, '', 20, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (69, 2, '', 21, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (70, 2, '', 22, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (71, 2, '', 23, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (72, 2, '', 24, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (73, 2, '', 25, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (74, 2, '', 26, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (75, 2, '', 27, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (76, 2, '', 28, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (77, 2, '', 29, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (78, 2, '', 30, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (79, 2, '', 31, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (80, 2, '', 32, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (81, 2, '', 33, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (82, 2, '', 34, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (83, 2, '', 35, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (84, 2, '', 36, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (85, 2, '', 37, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (86, 2, '', 38, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (87, 2, '', 39, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (88, 2, '', 40, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (89, 2, '', 41, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (90, 2, '', 42, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (91, 2, '', 43, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (92, 2, '', 44, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (93, 2, '', 45, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (94, 2, '', 46, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (95, 2, '', 47, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (96, 2, '', 48, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (97, 3, '', 1, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (98, 3, '', 2, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (99, 3, '', 3, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (100, 3, '', 4, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (101, 3, '', 5, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (102, 3, '', 6, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (103, 3, '', 7, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (104, 3, '', 8, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (105, 3, '', 9, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (106, 3, '', 10, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (107, 3, '', 11, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (108, 3, '', 12, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (109, 3, '', 13, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (110, 3, '', 14, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (111, 3, '', 15, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (112, 3, '', 16, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (113, 3, '', 17, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (114, 3, '', 18, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (115, 3, '', 19, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (116, 3, '', 20, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (117, 3, '', 21, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (118, 3, '', 22, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (119, 3, '', 23, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (120, 3, '', 24, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (121, 3, '', 25, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (122, 3, '', 26, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (123, 3, '', 27, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (124, 3, '', 28, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (125, 3, '', 29, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (126, 3, '', 30, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (127, 3, '', 31, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (128, 3, '', 32, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (129, 3, '', 33, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (130, 3, '', 34, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (131, 3, '', 35, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (132, 3, '', 36, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (133, 3, '', 37, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (134, 3, '', 38, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (135, 3, '', 39, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (136, 3, '', 40, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (137, 3, '', 41, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (138, 3, '', 42, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (139, 3, '', 43, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (140, 3, '', 44, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (141, 3, '', 45, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (142, 3, '', 46, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (143, 3, '', 47, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (144, 3, '', 48, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (145, 4, '', 1, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (146, 4, '', 2, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (147, 4, '', 3, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (148, 4, '', 4, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (149, 4, '', 5, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (150, 4, '', 6, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (151, 4, '', 7, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (152, 4, '', 8, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (153, 4, '', 9, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (154, 4, '', 10, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (155, 4, '', 11, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (156, 4, '', 12, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (157, 4, '', 13, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (158, 4, '', 14, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (159, 4, '', 15, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (160, 4, '', 16, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (161, 4, '', 17, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (162, 4, '', 18, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (163, 4, '', 19, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (164, 4, '', 20, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (165, 4, '', 21, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (166, 4, '', 22, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (167, 4, '', 23, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (168, 4, '', 24, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (169, 4, '', 25, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (170, 4, '', 26, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (171, 4, '', 27, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (172, 4, '', 28, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (173, 4, '', 29, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (174, 4, '', 30, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (175, 4, '', 31, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (176, 4, '', 32, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (177, 4, '', 33, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (178, 4, '', 34, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (179, 4, '', 35, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (180, 4, '', 36, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (181, 4, '', 37, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (182, 4, '', 38, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (183, 4, '', 39, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (184, 4, '', 40, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (185, 4, '', 41, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (186, 4, '', 42, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (187, 4, '', 43, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (188, 4, '', 44, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (189, 4, '', 45, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (190, 4, '', 46, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (191, 4, '', 47, '', '0', '2025-01-22 08:39:00');
INSERT INTO `wcs_pnnailalrestrict_test` VALUES (192, 4, '', 48, '', '0', '2025-01-22 08:39:00');

-- ----------------------------
-- Table structure for wcs_pnnailalrestrict_test_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_pnnailalrestrict_test_h`;
CREATE TABLE `wcs_pnnailalrestrict_test_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_pnnailalrestrict_test_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_screen_config
-- ----------------------------
DROP TABLE IF EXISTS `wcs_screen_config`;
CREATE TABLE `wcs_screen_config`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `SignalDB` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ControlName` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ControlToolTip` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `ControlType` int NULL DEFAULT NULL,
  `DataType` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 63 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_screen_config
-- ----------------------------
INSERT INTO `wcs_screen_config` VALUES (1, 'V7200', 'PC工位1侧推气缸伸出', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (2, 'V7202', 'PC工位2侧推气缸缩回', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (3, 'V7204', 'PC竖向测试气缸伸出', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (4, 'V7206', 'PC竖向测位气缸缩回', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (5, 'V7208', 'PC旋转气缸工位1去测试位', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (6, 'V7210', 'PC旋转气缸工位2去测试位', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (7, 'V7212', 'PC左右测试气缸伸出', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (8, 'V7214', 'PC左右升降气缸上升', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (9, 'V7216', 'PC左右升降气缸下降', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (10, 'V7218', 'PCB通道1开关', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (11, 'V7220', 'PCB通道2开关', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (12, 'V7300', 'PC手动屏蔽蜂鸣器', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (13, 'V7302', 'PC安全门屏蔽', '', 2, 'short');
INSERT INTO `wcs_screen_config` VALUES (14, 'V8040.0', '急停', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (15, 'V8040.1', '复位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (16, 'V8040.2', '启动', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (17, 'V8040.3', '停止', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (18, 'V8040.4', '手自动', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (19, 'V8040.5', '换型切换', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (20, 'V8040.6', '放料位电池有无检测', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (21, 'V8040.7', '电柜左侧门禁', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (22, 'V8041.0', '电柜右侧门禁', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (23, 'V8041.1', '电柜风扇报警', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (24, 'V8041.2', '光栅信号1', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (25, 'V8041.3', '三联件气压表信号', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (26, 'V8041.4', '安全_急停', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (27, 'V8041.5', '工位1侧推缩回到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (28, 'V8041.6', '工位2侧推缩回到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (29, 'V8041.7', '竖向测试气缸升到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (30, 'V8042.0', '竖向测试气缸降到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (31, 'V8042.1', '旋转气缸 工位1在测试位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (32, 'V8042.2', '旋转气缸 工位2在测试位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (33, 'V8042.3', '左测试气缸伸到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (34, 'V8042.4', '左测试气缸缩到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (35, 'V8042.5', '右测试气缸伸到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (36, 'V8042.6', '右测试气缸缩到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (37, 'V8042.7', '左升降气缸升到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (38, 'V8043.0', '左升降气缸降到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (39, 'V8043.1', '右升降气缸升到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (40, 'V8043.2', '右升降气缸降到位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (41, 'V8140.0', '启动指示灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (42, 'V8140.1', '停止指示灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (43, 'V8140.2', '复位指示灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (44, 'V8140.3', '三色灯红灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (45, 'V8140.4', '三色灯黄灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (46, 'V8140.5', '三色灯绿灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (47, 'V8140.6', '蜂鸣器', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (48, 'V8140.7', '电柜灯', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (49, 'V8141.0', '开PCB板1', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (50, 'V8141.1', '开PCB板2', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (51, 'V8141.2', '工位1侧推气缸伸出', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (52, 'V8141.3', '工位2侧推气缸伸出', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (53, 'V8141.4', '竖向测试气缸伸出', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (54, 'V8141.5', '竖向测试气缸缩回', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (55, 'V8141.6', '旋转气缸 工位1去测试位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (56, 'V8141.7', '旋转气缸 工位2去测试位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (57, 'V8142.0', '左右测试气缸伸出', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (58, 'V8142.1', '左右升降气缸上升', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (59, 'V8142.2', '左右升降气缸下降', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (60, 'V8142.3', '安全继电器复位', '', 1, 'bool');
INSERT INTO `wcs_screen_config` VALUES (61, 'V7002', '探针使用次数清零', NULL, 3, 'short');
INSERT INTO `wcs_screen_config` VALUES (62, 'V7304', '屏蔽光栅', NULL, 2, 'short');

-- ----------------------------
-- Table structure for wcs_sort_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_sort_h`;
CREATE TABLE `wcs_sort_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '解绑时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_sort_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_sort_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_sort_test`;
CREATE TABLE `wcs_sort_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：分选盘1、2：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_sort_test
-- ----------------------------
INSERT INTO `wcs_sort_test` VALUES (1, 1, '', 1, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (2, 1, '', 2, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (3, 1, '', 3, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (4, 1, '', 4, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (5, 1, '', 5, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (6, 1, '', 6, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (7, 1, '', 7, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (8, 1, '', 8, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (9, 1, '', 9, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (10, 1, '', 10, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (11, 1, '', 11, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (12, 1, '', 12, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (13, 1, '', 13, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (14, 1, '', 14, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (15, 1, '', 15, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (16, 1, '', 16, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (17, 1, '', 17, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (18, 1, '', 18, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (19, 1, '', 19, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (20, 1, '', 20, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (21, 1, '', 21, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (22, 1, '', 22, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (23, 1, '', 23, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (24, 1, '', 24, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (25, 1, '', 25, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (26, 1, '', 26, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (27, 1, '', 27, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (28, 1, '', 28, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (29, 1, '', 29, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (30, 1, '', 30, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (31, 1, '', 31, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (32, 1, '', 32, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (33, 1, '', 33, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (34, 1, '', 34, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (35, 1, '', 35, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (36, 1, '', 36, '', '0', '2025-01-22 08:39:47');
INSERT INTO `wcs_sort_test` VALUES (37, 2, 'TestCode2', 1, 'testcode2025012208211', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (38, 2, 'TestCode2', 2, 'testcode2025012208212', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (39, 2, 'TestCode2', 3, 'testcode2025012208213', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (40, 2, 'TestCode2', 4, 'testcode2025012208214', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (41, 2, 'TestCode2', 5, 'testcode2025012208215', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (42, 2, 'TestCode2', 6, 'testcode2025012208216', '1', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (43, 2, 'TestCode2', 7, 'testcode2025012208217', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (44, 2, 'TestCode2', 8, 'testcode2025012208218', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (45, 2, 'TestCode2', 9, 'testcode2025012208219', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (46, 2, 'TestCode2', 10, 'testcode20250122082110', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (47, 2, 'TestCode2', 11, 'testcode20250122082111', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (48, 2, 'TestCode2', 12, 'testcode20250122082112', '2', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (49, 2, 'TestCode2', 13, 'testcode20250122082113', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (50, 2, 'TestCode2', 14, 'testcode20250122082114', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (51, 2, 'TestCode2', 15, 'testcode20250122082115', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (52, 2, 'TestCode2', 16, 'testcode20250122082116', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (53, 2, 'TestCode2', 17, 'testcode20250122082117', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (54, 2, 'TestCode2', 18, 'testcode20250122082118', '3', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (55, 2, 'TestCode2', 19, 'testcode20250122082119', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (56, 2, 'TestCode2', 20, 'testcode20250122082120', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (57, 2, 'TestCode2', 21, 'testcode20250122082121', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (58, 2, 'TestCode2', 22, 'testcode20250122082122', '4', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (59, 2, '', 23, '', '0', '2025-01-22 08:36:29');
INSERT INTO `wcs_sort_test` VALUES (60, 2, '', 24, '', '0', '2025-01-22 08:36:45');
INSERT INTO `wcs_sort_test` VALUES (61, 2, '', 25, '', '0', '2025-01-22 08:32:13');
INSERT INTO `wcs_sort_test` VALUES (62, 2, '', 26, '', '0', '2025-01-22 08:32:25');
INSERT INTO `wcs_sort_test` VALUES (63, 2, 'TestCode2', 27, 'testcode20250122082127', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (64, 2, 'TestCode2', 28, 'testcode20250122082128', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (65, 2, 'TestCode2', 29, 'testcode20250122082129', '5', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (66, 2, '', 30, '', '0', '2025-01-22 08:33:29');
INSERT INTO `wcs_sort_test` VALUES (67, 2, '', 31, '', '0', '2025-01-22 08:33:52');
INSERT INTO `wcs_sort_test` VALUES (68, 2, 'TestCode2', 32, 'testcode20250122082132', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (69, 2, 'TestCode2', 33, 'testcode20250122082133', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (70, 2, 'TestCode2', 34, 'testcode20250122082134', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (71, 2, 'TestCode2', 35, 'testcode20250122082135', '6', '2025-01-22 08:21:45');
INSERT INTO `wcs_sort_test` VALUES (72, 2, 'TestCode2', 36, 'testcode20250122082136', '6', '2025-01-22 08:21:45');

-- ----------------------------
-- Table structure for wcs_stacking_h
-- ----------------------------
DROP TABLE IF EXISTS `wcs_stacking_h`;
CREATE TABLE `wcs_stacking_h`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：拆盘1、2：拆盘2、3：复测盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 358 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_stacking_h
-- ----------------------------

-- ----------------------------
-- Table structure for wcs_stacking_test
-- ----------------------------
DROP TABLE IF EXISTS `wcs_stacking_test`;
CREATE TABLE `wcs_stacking_test`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `TrayType` int NULL DEFAULT NULL COMMENT '托盘类型：（1：组盘、2：组盘）',
  `TrayCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '托盘条码',
  `ChannelNo` int NULL DEFAULT NULL COMMENT '通道号',
  `BatteryCode` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '电芯条码',
  `Result` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '结果',
  `TestTime` datetime NULL DEFAULT NULL COMMENT '绑定时间',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wcs_stacking_test
-- ----------------------------
INSERT INTO `wcs_stacking_test` VALUES (1, 1, 'TestCode1', 1, '001CEYF0000008F430500039', '1', '2025-04-04 19:29:57');
INSERT INTO `wcs_stacking_test` VALUES (2, 1, 'TestCode1', 2, '001CEYF0000008F430500030', '1', '2025-04-04 19:29:57');
INSERT INTO `wcs_stacking_test` VALUES (3, 1, 'TestCode1', 3, '001CEYF0000008F430500033', '1', '2025-04-04 19:27:44');
INSERT INTO `wcs_stacking_test` VALUES (4, 1, 'TestCode1', 4, '001CEYF0000008F430500034', '1', '2025-04-04 19:27:44');
INSERT INTO `wcs_stacking_test` VALUES (5, 1, 'TestCode1', 5, '001CEYF0000008F430500051', '1', '2025-04-04 19:26:14');
INSERT INTO `wcs_stacking_test` VALUES (6, 1, 'TestCode1', 6, '001CEYF0000008F430500013', '1', '2025-04-04 19:26:14');
INSERT INTO `wcs_stacking_test` VALUES (7, 1, 'TestCode1', 7, '001CEYF0000008F420500008', '1', '2025-04-04 19:24:43');
INSERT INTO `wcs_stacking_test` VALUES (8, 1, 'TestCode1', 8, '001CEYF0000008F430500022', '1', '2025-04-04 19:24:43');
INSERT INTO `wcs_stacking_test` VALUES (9, 1, 'TestCode1', 9, '001CEYF0000008F430500042', '1', '2025-04-04 19:23:10');
INSERT INTO `wcs_stacking_test` VALUES (10, 1, 'TestCode1', 10, '001CEYF0000008F430500009', '1', '2025-04-04 19:23:11');
INSERT INTO `wcs_stacking_test` VALUES (11, 1, 'TestCode1', 11, '001CEYF0000008F430500055', '1', '2025-04-04 19:14:34');
INSERT INTO `wcs_stacking_test` VALUES (12, 1, 'TestCode1', 12, '001CEYF0000008F430500035', '1', '2025-04-04 19:14:34');
INSERT INTO `wcs_stacking_test` VALUES (13, 1, 'TestCode1', 13, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (14, 1, 'TestCode1', 14, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (15, 1, 'TestCode1', 15, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (16, 1, 'TestCode1', 16, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (17, 1, 'TestCode1', 17, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (18, 1, 'TestCode1', 18, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (19, 1, 'TestCode1', 19, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (20, 1, 'TestCode1', 20, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (21, 1, 'TestCode1', 21, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (22, 1, 'TestCode1', 22, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (23, 1, 'TestCode1', 23, '001CEYF0000008F420500020', '1', '2025-04-04 19:31:27');
INSERT INTO `wcs_stacking_test` VALUES (24, 1, 'TestCode1', 24, '001CEYF0000008F430500045', '1', '2025-04-04 19:31:27');
INSERT INTO `wcs_stacking_test` VALUES (25, 1, 'TestCode1', 25, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (26, 1, 'TestCode1', 26, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (27, 1, 'TestCode1', 27, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (28, 1, 'TestCode1', 28, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (29, 1, 'TestCode1', 29, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (30, 1, 'TestCode1', 30, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (31, 1, 'TestCode1', 31, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (32, 1, 'TestCode1', 32, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (33, 1, 'TestCode1', 33, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (34, 1, 'TestCode1', 34, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (35, 1, 'TestCode1', 35, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (36, 1, 'TestCode1', 36, '', '0', '2025-04-04 19:03:10');
INSERT INTO `wcs_stacking_test` VALUES (37, 2, 'GQ01L006AB31110', 1, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (38, 2, 'GQ01L006AB31110', 2, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (39, 2, 'GQ01L006AB31110', 3, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (40, 2, 'GQ01L006AB31110', 4, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (41, 2, 'GQ01L006AB31110', 5, '001CEYF0000008F420500034', '1', '2025-04-07 21:11:47');
INSERT INTO `wcs_stacking_test` VALUES (42, 2, 'GQ01L006AB31110', 6, '001CEYF0000008F420500038', '1', '2025-04-07 21:11:47');
INSERT INTO `wcs_stacking_test` VALUES (43, 2, 'GQ01L006AB31110', 7, '001CEYF0000008F420500025', '1', '2025-04-07 21:10:30');
INSERT INTO `wcs_stacking_test` VALUES (44, 2, 'GQ01L006AB31110', 8, '001CEYF0000008F420500018', '1', '2025-04-07 21:10:30');
INSERT INTO `wcs_stacking_test` VALUES (45, 2, 'GQ01L006AB31110', 9, '001CEYF0000008F420500013', '1', '2025-04-07 21:09:12');
INSERT INTO `wcs_stacking_test` VALUES (46, 2, 'GQ01L006AB31110', 10, '001CEYF0000008F420500037', '1', '2025-04-07 21:09:12');
INSERT INTO `wcs_stacking_test` VALUES (47, 2, 'GQ01L006AB31110', 11, '001CEYF0000008F420500021', '1', '2025-04-07 21:07:51');
INSERT INTO `wcs_stacking_test` VALUES (48, 2, 'GQ01L006AB31110', 12, '001CEYF0000008F420500036', '1', '2025-04-07 21:07:53');
INSERT INTO `wcs_stacking_test` VALUES (49, 2, 'GQ01L006AB31110', 13, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (50, 2, 'GQ01L006AB31110', 14, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (51, 2, 'GQ01L006AB31110', 15, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (52, 2, 'GQ01L006AB31110', 16, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (53, 2, 'GQ01L006AB31110', 17, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (54, 2, 'GQ01L006AB31110', 18, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (55, 2, 'GQ01L006AB31110', 19, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (56, 2, 'GQ01L006AB31110', 20, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (57, 2, 'GQ01L006AB31110', 21, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (58, 2, 'GQ01L006AB31110', 22, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (59, 2, 'GQ01L006AB31110', 23, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (60, 2, 'GQ01L006AB31110', 24, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (61, 2, 'GQ01L006AB31110', 25, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (62, 2, 'GQ01L006AB31110', 26, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (63, 2, 'GQ01L006AB31110', 27, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (64, 2, 'GQ01L006AB31110', 28, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (65, 2, 'GQ01L006AB31110', 29, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (66, 2, 'GQ01L006AB31110', 30, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (67, 2, 'GQ01L006AB31110', 31, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (68, 2, 'GQ01L006AB31110', 32, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (69, 2, 'GQ01L006AB31110', 33, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (70, 2, 'GQ01L006AB31110', 34, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (71, 2, 'GQ01L006AB31110', 35, '', '0', '2025-04-07 20:05:26');
INSERT INTO `wcs_stacking_test` VALUES (72, 2, 'GQ01L006AB31110', 36, '', '0', '2025-04-07 20:05:26');

SET FOREIGN_KEY_CHECKS = 1;
