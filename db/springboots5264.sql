/*
 Navicat Premium Dump SQL

 Source Server         : dome
 Source Server Type    : MySQL
 Source Server Version : 50744 (5.7.44-log)
 Source Host           : localhost:3306
 Source Schema         : springboots5264

 Target Server Type    : MySQL
 Target Server Version : 50744 (5.7.44-log)
 File Encoding         : 65001

 Date: 06/01/2026 22:45:02
*/
CREATE DATABASE IF NOT EXIST `springboots5264`;
USE `springboots5264`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bumen
-- ----------------------------
DROP TABLE IF EXISTS `bumen`;
CREATE TABLE `bumen`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `bumen` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '部门',
  `bumenjianjie` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '部门简介',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830000674 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '部门' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bumen
-- ----------------------------
INSERT INTO `bumen` VALUES (121, '2026-01-04 14:00:47', '部门1', '部门简介1');
INSERT INTO `bumen` VALUES (122, '2026-01-04 14:00:47', '部门2', '部门简介2');
INSERT INTO `bumen` VALUES (123, '2026-01-04 14:00:47', '部门3', '部门简介3');
INSERT INTO `bumen` VALUES (124, '2026-01-04 14:00:47', '部门4', '部门简介4');
INSERT INTO `bumen` VALUES (125, '2026-01-04 14:00:47', '部门5', '部门简介5');
INSERT INTO `bumen` VALUES (126, '2026-01-04 14:00:47', '部门6', '部门简介6');
INSERT INTO `bumen` VALUES (1649830000673, '2026-01-04 14:06:39', '部门99', '山东分公司的风格');

-- ----------------------------
-- Table structure for caigouxinxi
-- ----------------------------
DROP TABLE IF EXISTS `caigouxinxi`;
CREATE TABLE `caigouxinxi`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `caigoubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '采购编号',
  `gongyingshangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '供应商名称',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `shangpinleibie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品类别',
  `caigoushuliang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '采购数量',
  `dengjishijian` datetime NULL DEFAULT NULL COMMENT '登记时间',
  `caigoubeizhu` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '采购备注',
  `yuangongzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工账号',
  `yuangongxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `caigoubianhao`(`caigoubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830086939 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '采购信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of caigouxinxi
-- ----------------------------
INSERT INTO `caigouxinxi` VALUES (81, '2026-01-04 14:00:47', '1111111111', '供应商名称1', '商品名称1', '商品类别1', '采购数量1', '2026-01-04 14:00:47', '采购备注1', '员工账号1', '员工姓名1', '是', '');
INSERT INTO `caigouxinxi` VALUES (82, '2026-01-04 14:00:47', '2222222222', '供应商名称2', '商品名称2', '商品类别2', '采购数量2', '2026-01-04 14:00:47', '采购备注2', '员工账号2', '员工姓名2', '是', '');
INSERT INTO `caigouxinxi` VALUES (83, '2026-01-04 14:00:47', '3333333333', '供应商名称3', '商品名称3', '商品类别3', '采购数量3', '2026-01-04 14:00:47', '采购备注3', '员工账号3', '员工姓名3', '是', '');
INSERT INTO `caigouxinxi` VALUES (84, '2026-01-04 14:00:47', '4444444444', '供应商名称4', '商品名称4', '商品类别4', '采购数量4', '2026-01-04 14:00:47', '采购备注4', '员工账号4', '员工姓名4', '是', '');
INSERT INTO `caigouxinxi` VALUES (85, '2026-01-04 14:00:47', '5555555555', '供应商名称5', '商品名称5', '商品类别5', '采购数量5', '2026-01-04 14:00:47', '采购备注5', '员工账号5', '员工姓名5', '是', '');
INSERT INTO `caigouxinxi` VALUES (86, '2026-01-04 14:00:47', '6666666666', '供应商名称6', '商品名称6', '商品类别6', '采购数量6', '2026-01-04 14:00:47', '采购备注6', '员工账号6', '员工姓名6', '是', '');
INSERT INTO `caigouxinxi` VALUES (1649830086938, '2026-01-04 14:08:06', '1649830136997', '海龙供应', '电器', '商品类别99', '100', '2026-01-04 14:09:04', '山东分公司的风格', '222', '员工', '是', '的撒阿萨德分');

-- ----------------------------
-- Table structure for cangkuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `cangkuxinxi`;
CREATE TABLE `cangkuxinxi`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cangkuhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库号',
  `cangkumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库名称',
  `cangkuweizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库位置',
  `cangkuleixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库类型',
  `cangkuxiangqing` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '仓库详情',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649829906370 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '仓库信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cangkuxinxi
-- ----------------------------
INSERT INTO `cangkuxinxi` VALUES (51, '2026-01-04 14:00:46', '仓库号1', '仓库名称1', '仓库位置1', '大', '仓库详情1');
INSERT INTO `cangkuxinxi` VALUES (52, '2026-01-04 14:00:46', '仓库号2', '仓库名称2', '仓库位置2', '大', '仓库详情2');
INSERT INTO `cangkuxinxi` VALUES (53, '2026-01-04 14:00:46', '仓库号3', '仓库名称3', '仓库位置3', '大', '仓库详情3');
INSERT INTO `cangkuxinxi` VALUES (54, '2026-01-04 14:00:46', '仓库号4', '仓库名称4', '仓库位置4', '大', '仓库详情4');
INSERT INTO `cangkuxinxi` VALUES (55, '2026-01-04 14:00:46', '仓库号5', '仓库名称5', '仓库位置5', '大', '仓库详情5');
INSERT INTO `cangkuxinxi` VALUES (56, '2026-01-04 14:00:46', '仓库号6', '仓库名称6', '仓库位置6', '大', '仓库详情6');
INSERT INTO `cangkuxinxi` VALUES (1649829906369, '2026-01-04 14:05:05', '14号', '14号仓库', '广州', '中', '<p>的方式股份公司根深蒂固</p>');

-- ----------------------------
-- Table structure for chengyunshang
-- ----------------------------
DROP TABLE IF EXISTS `chengyunshang`;
CREATE TABLE `chengyunshang`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chengyunshangbianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '承运商编号',
  `chengyunshangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '承运商名称',
  `chengyunshangdianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '承运商电话',
  `fuzeren` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `chengyingshangdizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '承应商地址',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `chengyunshangbianhao`(`chengyunshangbianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649829869213 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '承运商' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chengyunshang
-- ----------------------------
INSERT INTO `chengyunshang` VALUES (41, '2026-01-04 14:00:46', '1111111111', '承运商名称1', '13823888881', '负责人1', '承应商地址1');
INSERT INTO `chengyunshang` VALUES (42, '2026-01-04 14:00:46', '2222222222', '承运商名称2', '13823888882', '负责人2', '承应商地址2');
INSERT INTO `chengyunshang` VALUES (43, '2026-01-04 14:00:46', '3333333333', '承运商名称3', '13823888883', '负责人3', '承应商地址3');
INSERT INTO `chengyunshang` VALUES (44, '2026-01-04 14:00:46', '4444444444', '承运商名称4', '13823888884', '负责人4', '承应商地址4');
INSERT INTO `chengyunshang` VALUES (45, '2026-01-04 14:00:46', '5555555555', '承运商名称5', '13823888885', '负责人5', '承应商地址5');
INSERT INTO `chengyunshang` VALUES (46, '2026-01-04 14:00:46', '6666666666', '承运商名称6', '13823888886', '负责人6', '承应商地址6');
INSERT INTO `chengyunshang` VALUES (1649829869212, '2026-01-04 14:04:28', '1649829893708', '千岛供应', '13655555526', '千岛流', '南京');

-- ----------------------------
-- Table structure for chukuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `chukuxinxi`;
CREATE TABLE `chukuxinxi`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chukubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '出库编号',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `chengyunshangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '承运商名称',
  `shangpinleibie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品类别',
  `shuliang` int(11) NULL DEFAULT NULL COMMENT '数量',
  `chukushijian` datetime NULL DEFAULT NULL COMMENT '出库时间',
  `chukubeizhu` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '出库备注',
  `yuangongzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工账号',
  `yuangongxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `chukubianhao`(`chukubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830195756 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '出库信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chukuxinxi
-- ----------------------------
INSERT INTO `chukuxinxi` VALUES (101, '2026-01-04 14:00:47', '1111111111', '商品名称1', '承运商名称1', '商品类别1', 1, '2026-01-04 14:00:47', '出库备注1', '员工账号1', '员工姓名1', '是', '');
INSERT INTO `chukuxinxi` VALUES (102, '2026-01-04 14:00:47', '2222222222', '商品名称2', '承运商名称2', '商品类别2', 2, '2026-01-04 14:00:47', '出库备注2', '员工账号2', '员工姓名2', '是', '');
INSERT INTO `chukuxinxi` VALUES (103, '2026-01-04 14:00:47', '3333333333', '商品名称3', '承运商名称3', '商品类别3', 3, '2026-01-04 14:00:47', '出库备注3', '员工账号3', '员工姓名3', '是', '');
INSERT INTO `chukuxinxi` VALUES (104, '2026-01-04 14:00:47', '4444444444', '商品名称4', '承运商名称4', '商品类别4', 4, '2026-01-04 14:00:47', '出库备注4', '员工账号4', '员工姓名4', '是', '');
INSERT INTO `chukuxinxi` VALUES (105, '2026-01-04 14:00:47', '5555555555', '商品名称5', '承运商名称5', '商品类别5', 5, '2026-01-04 14:00:47', '出库备注5', '员工账号5', '员工姓名5', '是', '');
INSERT INTO `chukuxinxi` VALUES (106, '2026-01-04 14:00:47', '6666666666', '商品名称6', '承运商名称6', '商品类别6', 6, '2026-01-04 14:00:47', '出库备注6', '员工账号6', '员工姓名6', '是', '');
INSERT INTO `chukuxinxi` VALUES (1649830195755, '2026-01-04 14:09:55', '1649830237433', '电器', '千岛供应', '商品类别99', 60, '2022-04-14 00:00:00', '出库信息', '222', '员工', '是', '通过完善公司的');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'upload/picture1.jpg');
INSERT INTO `config` VALUES (2, 'picture2', 'upload/picture2.jpg');
INSERT INTO `config` VALUES (3, 'picture3', 'upload/picture3.jpg');

-- ----------------------------
-- Table structure for gangwei
-- ----------------------------
DROP TABLE IF EXISTS `gangwei`;
CREATE TABLE `gangwei`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gangwei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '岗位',
  `gangweirenshu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '岗位人数',
  `gangweijianjie` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '岗位简介',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830015294 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '岗位' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gangwei
-- ----------------------------
INSERT INTO `gangwei` VALUES (131, '2026-01-04 14:00:48', '岗位1', '岗位人数1', '岗位简介1');
INSERT INTO `gangwei` VALUES (132, '2026-01-04 14:00:48', '岗位2', '岗位人数2', '岗位简介2');
INSERT INTO `gangwei` VALUES (133, '2026-01-04 14:00:48', '岗位3', '岗位人数3', '岗位简介3');
INSERT INTO `gangwei` VALUES (134, '2026-01-04 14:00:48', '岗位4', '岗位人数4', '岗位简介4');
INSERT INTO `gangwei` VALUES (135, '2026-01-04 14:00:48', '岗位5', '岗位人数5', '岗位简介5');
INSERT INTO `gangwei` VALUES (136, '2026-01-04 14:00:48', '岗位6', '岗位人数6', '岗位简介6');
INSERT INTO `gangwei` VALUES (1649830015293, '2026-01-04 14:06:55', '岗位99', '20人', '撒旦发生的分');

-- ----------------------------
-- Table structure for gongyingshang
-- ----------------------------
DROP TABLE IF EXISTS `gongyingshang`;
CREATE TABLE `gongyingshang`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gongyingshangbianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '供应商编号',
  `gongyingshangmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '供应商名称',
  `gongyingshangdianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '供应商电话',
  `gongyingshangdizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '供应商地址',
  `fuzeren` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '负责人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `gongyingshangbianhao`(`gongyingshangbianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649829828672 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '供应商' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gongyingshang
-- ----------------------------
INSERT INTO `gongyingshang` VALUES (31, '2026-01-04 14:00:46', '1111111111', '供应商名称1', '13823888881', '供应商地址1', '负责人1');
INSERT INTO `gongyingshang` VALUES (32, '2026-01-04 14:00:46', '2222222222', '供应商名称2', '13823888882', '供应商地址2', '负责人2');
INSERT INTO `gongyingshang` VALUES (33, '2026-01-04 14:00:46', '3333333333', '供应商名称3', '13823888883', '供应商地址3', '负责人3');
INSERT INTO `gongyingshang` VALUES (34, '2026-01-04 14:00:46', '4444444444', '供应商名称4', '13823888884', '供应商地址4', '负责人4');
INSERT INTO `gongyingshang` VALUES (35, '2026-01-04 14:00:46', '5555555555', '供应商名称5', '13823888885', '供应商地址5', '负责人5');
INSERT INTO `gongyingshang` VALUES (36, '2026-01-04 14:00:46', '6666666666', '供应商名称6', '13823888886', '供应商地址6', '负责人6');
INSERT INTO `gongyingshang` VALUES (1649829828671, '2026-01-04 14:03:48', '1649829864964', '海龙供应', '13655555526', '上海', '海龙');

-- ----------------------------
-- Table structure for kehu
-- ----------------------------
DROP TABLE IF EXISTS `kehu`;
CREATE TABLE `kehu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kehubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户编号',
  `kehuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户姓名',
  `kehutouxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户头像',
  `kehudianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户电话',
  `kehudizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户地址',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `kehubianhao`(`kehubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649829797143 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '客户' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of kehu
-- ----------------------------
INSERT INTO `kehu` VALUES (21, '2026-01-04 14:00:46', '1111111111', '客户姓名1', 'upload/kehu_kehutouxiang1.jpg', '13823888881', '客户地址1');
INSERT INTO `kehu` VALUES (22, '2026-01-04 14:00:46', '2222222222', '客户姓名2', 'upload/kehu_kehutouxiang2.jpg', '13823888882', '客户地址2');
INSERT INTO `kehu` VALUES (23, '2026-01-04 14:00:46', '3333333333', '客户姓名3', 'upload/kehu_kehutouxiang3.jpg', '13823888883', '客户地址3');
INSERT INTO `kehu` VALUES (24, '2026-01-04 14:00:46', '4444444444', '客户姓名4', 'upload/kehu_kehutouxiang4.jpg', '13823888884', '客户地址4');
INSERT INTO `kehu` VALUES (25, '2026-01-04 14:00:46', '5555555555', '客户姓名5', 'upload/kehu_kehutouxiang5.jpg', '13823888885', '客户地址5');
INSERT INTO `kehu` VALUES (26, '2026-01-04 14:00:46', '6666666666', '客户姓名6', 'upload/kehu_kehutouxiang6.jpg', '13823888886', '客户地址6');
INSERT INTO `kehu` VALUES (1649829797142, '2026-01-04 14:03:17', '1649829837604', '张宇', 'upload/1649829784848.jpg', '13655555526', '江苏');

-- ----------------------------
-- Table structure for rukuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `rukuxinxi`;
CREATE TABLE `rukuxinxi`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `rukubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '入库编号',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `shangpinleibie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品类别',
  `rukushijian` datetime NULL DEFAULT NULL COMMENT '入库时间',
  `shuliang` int(11) NULL DEFAULT NULL COMMENT '数量',
  `rukubeizhu` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '入库备注',
  `yuangongzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工账号',
  `yuangongxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `rukubianhao`(`rukubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830157332 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '入库信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of rukuxinxi
-- ----------------------------
INSERT INTO `rukuxinxi` VALUES (91, '2026-01-04 14:00:47', '1111111111', '商品名称1', '商品类别1', '2026-01-04 14:00:47', 1, '入库备注1', '员工账号1', '员工姓名1', '是', '');
INSERT INTO `rukuxinxi` VALUES (92, '2026-01-04 14:00:47', '2222222222', '商品名称2', '商品类别2', '2026-01-04 14:00:47', 2, '入库备注2', '员工账号2', '员工姓名2', '是', '');
INSERT INTO `rukuxinxi` VALUES (93, '2026-01-04 14:00:47', '3333333333', '商品名称3', '商品类别3', '2026-01-04 14:00:47', 3, '入库备注3', '员工账号3', '员工姓名3', '是', '');
INSERT INTO `rukuxinxi` VALUES (94, '2026-01-04 14:00:47', '4444444444', '商品名称4', '商品类别4', '2026-01-04 14:00:47', 4, '入库备注4', '员工账号4', '员工姓名4', '是', '');
INSERT INTO `rukuxinxi` VALUES (95, '2026-01-04 14:00:47', '5555555555', '商品名称5', '商品类别5', '2026-01-04 14:00:47', 5, '入库备注5', '员工账号5', '员工姓名5', '是', '');
INSERT INTO `rukuxinxi` VALUES (96, '2026-01-04 14:00:47', '6666666666', '商品名称6', '商品类别6', '2026-01-04 14:00:47', 6, '入库备注6', '员工账号6', '员工姓名6', '是', '');
INSERT INTO `rukuxinxi` VALUES (1649830157331, '2026-01-04 14:09:16', '1649830208422', '电器', '商品类别99', '2026-01-04 14:10:14', 100, '撒旦法收到', '222', '员工', '是', '啊大神带飞');

-- ----------------------------
-- Table structure for shangpinleibie
-- ----------------------------
DROP TABLE IF EXISTS `shangpinleibie`;
CREATE TABLE `shangpinleibie`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinleibie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品类别',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649829918930 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品类别' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shangpinleibie
-- ----------------------------
INSERT INTO `shangpinleibie` VALUES (61, '2026-01-04 14:00:46', '商品类别1');
INSERT INTO `shangpinleibie` VALUES (62, '2026-01-04 14:00:46', '商品类别2');
INSERT INTO `shangpinleibie` VALUES (63, '2026-01-04 14:00:46', '商品类别3');
INSERT INTO `shangpinleibie` VALUES (64, '2026-01-04 14:00:47', '商品类别4');
INSERT INTO `shangpinleibie` VALUES (65, '2026-01-04 14:00:47', '商品类别5');
INSERT INTO `shangpinleibie` VALUES (66, '2026-01-04 14:00:47', '商品类别6');
INSERT INTO `shangpinleibie` VALUES (1649829918929, '2026-01-04 14:05:18', '商品类别99');

-- ----------------------------
-- Table structure for shangpinxinxi
-- ----------------------------
DROP TABLE IF EXISTS `shangpinxinxi`;
CREATE TABLE `shangpinxinxi`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shangpinbianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品编号',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `shangpinleibie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品类别',
  `shangpintupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品图片',
  `guige` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '规格',
  `pinpai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '品牌',
  `jiage` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '价格',
  `shuliang` int(11) NULL DEFAULT NULL COMMENT '数量',
  `chandi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产地',
  `cangkuhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库号',
  `cangkumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '仓库名称',
  `xiangqing` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '详情',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `shangpinbianhao`(`shangpinbianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649829978913 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '商品信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shangpinxinxi
-- ----------------------------
INSERT INTO `shangpinxinxi` VALUES (71, '2026-01-04 14:00:47', '1111111111', '商品名称1', '商品类别1', 'upload/shangpinxinxi_shangpintupian1.jpg', '规格1', '品牌1', '价格1', 4, '产地1', '仓库号1', '仓库名称1', '<p>详情1</p>');
INSERT INTO `shangpinxinxi` VALUES (72, '2026-01-04 14:00:47', '2222222222', '商品名称2', '商品类别2', 'upload/shangpinxinxi_shangpintupian2.jpg', '规格2', '品牌2', '价格2', 2, '产地2', '仓库号2', '仓库名称2', '详情2');
INSERT INTO `shangpinxinxi` VALUES (73, '2026-01-04 14:00:47', '3333333333', '商品名称3', '商品类别3', 'upload/shangpinxinxi_shangpintupian3.jpg', '规格3', '品牌3', '价格3', 3, '产地3', '仓库号3', '仓库名称3', '详情3');
INSERT INTO `shangpinxinxi` VALUES (74, '2026-01-04 14:00:47', '4444444444', '商品名称4', '商品类别4', 'upload/shangpinxinxi_shangpintupian4.jpg', '规格4', '品牌4', '价格4', 4, '产地4', '仓库号4', '仓库名称4', '详情4');
INSERT INTO `shangpinxinxi` VALUES (75, '2026-01-04 14:00:47', '5555555555', '商品名称5', '商品类别5', 'upload/shangpinxinxi_shangpintupian5.jpg', '规格5', '品牌5', '价格5', 5, '产地5', '仓库号5', '仓库名称5', '详情5');
INSERT INTO `shangpinxinxi` VALUES (76, '2026-01-04 14:00:47', '6666666666', '商品名称6', '商品类别6', 'upload/shangpinxinxi_shangpintupian6.jpg', '规格6', '品牌6', '价格6', 6, '产地6', '仓库号6', '仓库名称6', '详情6');
INSERT INTO `shangpinxinxi` VALUES (1649829978911, '2026-01-04 14:06:18', '1649830009006', '电器', '商品类别99', 'upload/1649829954272.png', '规格', '品牌', '1988', 50, '中山', '14号', '14号仓库', '<p>水电费水电费公司的风格</p>');
INSERT INTO `shangpinxinxi` VALUES (1649829978912, '2026-01-06 18:54:12', '123456789', '手机', '商品类别6', 'upload/1649829954272.png', '规格', '品牌', '19880', 10, '深圳', '仓库号6', '仓库名称6', '备注');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'abo', 'users', '管理员', '7avernjl02v16bmytf6gg2pmcizk3eck', '2026-01-04 14:02:45', '2026-01-06 23:43:26');
INSERT INTO `token` VALUES (2, 1649830033646, '222', 'yuangong', '员工', '3lcm0ahzhxf7akapq0j9owrcxgytdtsd', '2026-01-04 14:07:19', '2026-01-04 15:11:44');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'abo', 'abo', '管理员', '2026-01-04 14:00:48');

-- ----------------------------
-- Table structure for xiaoshoudingdan
-- ----------------------------
DROP TABLE IF EXISTS `xiaoshoudingdan`;
CREATE TABLE `xiaoshoudingdan`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `kehuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户姓名',
  `shangpinmingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `jiage` float NULL DEFAULT NULL COMMENT '价格',
  `dingdanshuliang` int(11) NULL DEFAULT NULL COMMENT '订单数量',
  `dingdanzongjia` float NULL DEFAULT NULL COMMENT '订单总价',
  `dingdanshijian` date NULL DEFAULT NULL COMMENT '订单时间',
  `dingdanxiangqing` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '订单详情',
  `yuangongzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工账号',
  `yuangongxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工姓名',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `dingdanbianhao`(`dingdanbianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830230622 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '销售订单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of xiaoshoudingdan
-- ----------------------------
INSERT INTO `xiaoshoudingdan` VALUES (111, '2026-01-04 14:00:47', '1111111111', '客户姓名1', '商品名称1', 1, 1, 1, '2026-01-04', '订单详情1', '员工账号1', '员工姓名1', '是', '');
INSERT INTO `xiaoshoudingdan` VALUES (112, '2026-01-04 14:00:47', '2222222222', '客户姓名2', '商品名称2', 2, 2, 2, '2026-01-04', '订单详情2', '员工账号2', '员工姓名2', '是', '');
INSERT INTO `xiaoshoudingdan` VALUES (113, '2026-01-04 14:00:47', '3333333333', '客户姓名3', '商品名称3', 3, 3, 3, '2026-01-04', '订单详情3', '员工账号3', '员工姓名3', '是', '');
INSERT INTO `xiaoshoudingdan` VALUES (114, '2026-01-04 14:00:47', '4444444444', '客户姓名4', '商品名称4', 4, 4, 4, '2026-01-04', '订单详情4', '员工账号4', '员工姓名4', '是', '');
INSERT INTO `xiaoshoudingdan` VALUES (115, '2026-01-04 14:00:47', '5555555555', '客户姓名5', '商品名称5', 5, 5, 5, '2026-01-04', '订单详情5', '员工账号5', '员工姓名5', '是', '');
INSERT INTO `xiaoshoudingdan` VALUES (116, '2026-01-04 14:00:47', '6666666666', '客户姓名6', '商品名称6', 6, 6, 6, '2026-01-04', '订单详情6', '员工账号6', '员工姓名6', '是', '');
INSERT INTO `xiaoshoudingdan` VALUES (1649830230621, '2026-01-04 14:10:30', '1649830274268', '张宇', '电器', 1988, 5, 9940, '2026-01-04', '<p>付山东分公司电饭锅电饭锅</p>', '222', '员工', '是', '人防规划算法算法的');

-- ----------------------------
-- Table structure for yingxiaojianyi
-- ----------------------------
DROP TABLE IF EXISTS `yingxiaojianyi`;
CREATE TABLE `yingxiaojianyi`  (
  `id` bigint(20) NOT NULL COMMENT '主键',
  `shangpinbianhao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品编号',
  `shangpinmingcheng` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `xiaoliang` int(11) NULL DEFAULT NULL COMMENT '销量',
  `dangqian_kucun` int(11) NULL DEFAULT NULL COMMENT '当前库存',
  `jianyi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '建议内容',
  `jianyi_leixing` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '建议类型',
  `addtime` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of yingxiaojianyi
-- ----------------------------
INSERT INTO `yingxiaojianyi` VALUES (1767710083936, '1111111111', '商品名称1', 1, 4, '少进:销量极低，库存充足', '少进', '2026-01-06 22:34:43');
INSERT INTO `yingxiaojianyi` VALUES (1767710087021, '2222222222', '商品名称2', 2, 2, '少进:销量极低，库存已覆盖未来30天需求', '少进', '2026-01-06 22:34:46');
INSERT INTO `yingxiaojianyi` VALUES (1767710090794, '3333333333', '商品名称3', 3, 3, '少进:销量极低且库存已覆盖30天需求', '少进', '2026-01-06 22:34:50');
INSERT INTO `yingxiaojianyi` VALUES (1767710093799, '4444444444', '商品名称4', 4, 4, '少进:销量极低，库存已覆盖未来30天需求', '少进', '2026-01-06 22:34:54');
INSERT INTO `yingxiaojianyi` VALUES (1767710097651, '5555555555', '商品名称5', 5, 5, '少进:销量极低，库存充足，存在滞销风险', '少进', '2026-01-06 22:34:57');
INSERT INTO `yingxiaojianyi` VALUES (1767710101467, '6666666666', '商品名称6', 6, 6, '少进:销量较低且库存已覆盖30天需求', '少进', '2026-01-06 22:35:01');
INSERT INTO `yingxiaojianyi` VALUES (1767710106498, '1649830009006', '电器', 5, 50, '少进:销量极低，库存严重过剩。  \n理由：最近30天仅售出5件，月销存比高达10倍（库存50件/月销量5件），按当前销售速度库存可支撑300天，远超合理周转周期，存在积压风险。', '少进', '2026-01-06 22:35:06');
INSERT INTO `yingxiaojianyi` VALUES (1767710110245, '123456789', '手机', 0, 10, '少进:最近30天销量为0件，当前库存10件已形成积压，需优先消化现有库存。', '少进', '2026-01-06 22:35:10');

-- ----------------------------
-- Table structure for yuangong
-- ----------------------------
DROP TABLE IF EXISTS `yuangong`;
CREATE TABLE `yuangong`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuangongzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '员工账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `yuangongxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '员工姓名',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `yuangongdianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '员工电话',
  `touxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `bumen` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '部门',
  `gangwei` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '岗位',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `yuangongzhanghao`(`yuangongzhanghao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1649830033647 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '员工' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of yuangong
-- ----------------------------
INSERT INTO `yuangong` VALUES (11, '2026-01-04 14:00:46', '员工账号1', '123456', '员工姓名1', '男', '13823888881', 'upload/yuangong_touxiang1.jpg', '部门1', '岗位1');
INSERT INTO `yuangong` VALUES (12, '2026-01-04 14:00:46', '员工账号2', '123456', '员工姓名2', '男', '13823888882', 'upload/yuangong_touxiang2.jpg', '部门2', '岗位2');
INSERT INTO `yuangong` VALUES (13, '2026-01-04 14:00:46', '员工账号3', '123456', '员工姓名3', '男', '13823888883', 'upload/yuangong_touxiang3.jpg', '部门3', '岗位3');
INSERT INTO `yuangong` VALUES (14, '2026-01-04 14:00:46', '员工账号4', '123456', '员工姓名4', '男', '13823888884', 'upload/yuangong_touxiang4.jpg', '部门4', '岗位4');
INSERT INTO `yuangong` VALUES (15, '2026-01-04 14:00:46', '员工账号5', '123456', '员工姓名5', '男', '13823888885', 'upload/yuangong_touxiang5.jpg', '部门5', '岗位5');
INSERT INTO `yuangong` VALUES (16, '2026-01-04 14:00:46', '员工账号6', '123456', '员工姓名6', '男', '13823888886', 'upload/yuangong_touxiang6.jpg', '部门6', '岗位6');
INSERT INTO `yuangong` VALUES (1649830033646, '2026-01-04 14:07:13', '222', '222', '员工', '男', '13655555263', 'upload/1649830048429.png', '部门99', '岗位99');

SET FOREIGN_KEY_CHECKS = 1;
