/*
 Navicat Premium Data Transfer

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 80026
 Source Host           : localhost:3306
 Source Schema         : youtell

 Target Server Type    : MySQL
 Target Server Version : 80026
 File Encoding         : 65001

 Date: 31/07/2025 17:22:30
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for tb_admins
-- ----------------------------
DROP TABLE IF EXISTS `tb_admins`;
CREATE TABLE `tb_admins`  (
  `aid` int(0) NOT NULL AUTO_INCREMENT,
  `account` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `password` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`aid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_child
-- ----------------------------
DROP TABLE IF EXISTS `tb_child`;
CREATE TABLE `tb_child`  (
  `cid` int(0) NOT NULL AUTO_INCREMENT,
  `cname` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `csex` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `cage` int(0) NULL DEFAULT NULL,
  `cparnt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ctel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `flag` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`cid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_childpay
-- ----------------------------
DROP TABLE IF EXISTS `tb_childpay`;
CREATE TABLE `tb_childpay`  (
  `cpid` int(0) NOT NULL AUTO_INCREMENT,
  `cpstart` date NULL DEFAULT NULL,
  `cpend` date NULL DEFAULT NULL,
  `cpway` int(0) NULL DEFAULT NULL,
  `cmoney` float NULL DEFAULT NULL,
  `cid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`cpid`) USING BTREE,
  INDEX `cid`(`cid`) USING BTREE,
  CONSTRAINT `tb_childpay_ibfk_1` FOREIGN KEY (`cid`) REFERENCES `tb_child` (`cid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_childsign
-- ----------------------------
DROP TABLE IF EXISTS `tb_childsign`;
CREATE TABLE `tb_childsign`  (
  `sgid` int(0) NOT NULL AUTO_INCREMENT,
  `sdate` date NULL DEFAULT NULL,
  `cid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`sgid`) USING BTREE,
  INDEX `cid`(`cid`) USING BTREE,
  CONSTRAINT `tb_childsign_ibfk_1` FOREIGN KEY (`cid`) REFERENCES `tb_child` (`cid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 63 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_gsal
-- ----------------------------
DROP TABLE IF EXISTS `tb_gsal`;
CREATE TABLE `tb_gsal`  (
  `sid` int(0) NOT NULL AUTO_INCREMENT,
  `base_sal` float NULL DEFAULT NULL,
  `subsidy` float NULL DEFAULT NULL,
  `edu` float NULL DEFAULT NULL,
  `full_time` float NULL DEFAULT NULL,
  `phone` float NULL DEFAULT NULL,
  `health` float NULL DEFAULT NULL,
  `safe` float NULL DEFAULT NULL,
  `class_hour` float NULL DEFAULT NULL,
  `parent` float NULL DEFAULT NULL,
  `num` float NULL DEFAULT NULL,
  `year` float NULL DEFAULT NULL,
  `comm` float NULL DEFAULT NULL,
  `post_sal` float NULL DEFAULT NULL,
  `month` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`sid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 43 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_post
-- ----------------------------
DROP TABLE IF EXISTS `tb_post`;
CREATE TABLE `tb_post`  (
  `pid` int(0) NOT NULL AUTO_INCREMENT,
  `pname` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `post_sal` float NULL DEFAULT NULL,
  PRIMARY KEY (`pid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_teachers
-- ----------------------------
DROP TABLE IF EXISTS `tb_teachers`;
CREATE TABLE `tb_teachers`  (
  `tid` int(0) NOT NULL AUTO_INCREMENT,
  `tname` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tsex` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `timg` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `tage` int(0) NULL DEFAULT NULL,
  `tyear` int(0) NULL DEFAULT NULL,
  `tspec` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tschool` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tintr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `ttype` int(0) NULL DEFAULT NULL,
  `tphone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `flag` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`tid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_teachersign
-- ----------------------------
DROP TABLE IF EXISTS `tb_teachersign`;
CREATE TABLE `tb_teachersign`  (
  `sgid` int(0) NOT NULL AUTO_INCREMENT,
  `sdate` date NULL DEFAULT NULL,
  `tid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`sgid`) USING BTREE,
  INDEX `tid`(`tid`) USING BTREE,
  CONSTRAINT `tb_teachersign_ibfk_1` FOREIGN KEY (`tid`) REFERENCES `tb_teachers` (`tid`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 66 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for tb_ysal
-- ----------------------------
DROP TABLE IF EXISTS `tb_ysal`;
CREATE TABLE `tb_ysal`  (
  `sid` int(0) NOT NULL AUTO_INCREMENT,
  `base_sal` float NULL DEFAULT NULL,
  `subsidy` float NULL DEFAULT NULL,
  `class_size` float NULL DEFAULT NULL,
  `health` float NULL DEFAULT NULL,
  `year` float NULL DEFAULT NULL,
  `edu` float NULL DEFAULT NULL,
  `merits_sal1` float NULL DEFAULT NULL,
  `merits_sal2` float NULL DEFAULT NULL,
  `merits_sal3` float NULL DEFAULT NULL,
  `merits_sal4` float NULL DEFAULT NULL,
  `merits_sal5` float NULL DEFAULT NULL,
  `full_time` int(0) NULL DEFAULT NULL,
  `safe` float NULL DEFAULT NULL,
  `class_hour` float NULL DEFAULT NULL,
  `newstu` float NULL DEFAULT NULL,
  `for_leave` float NULL DEFAULT NULL,
  `other` float NULL DEFAULT NULL,
  `class_out` float NULL DEFAULT NULL,
  `add_class` float NULL DEFAULT NULL,
  `class_num` int(0) NULL DEFAULT NULL,
  `class_reg` int(0) NULL DEFAULT NULL,
  `sign_num` int(0) NULL DEFAULT NULL,
  `month` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `tid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`sid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
