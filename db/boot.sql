/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80044 (8.0.44)
 Source Host           : localhost:3306
 Source Schema         : boot

 Target Server Type    : MySQL
 Target Server Version : 80044 (8.0.44)
 File Encoding         : 65001

 Date: 05/06/2026 10:12:34
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for base_sale_attr
-- ----------------------------
DROP TABLE IF EXISTS `base_sale_attr`;
CREATE TABLE `base_sale_attr`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '属性主键ID',
  `sale_attr_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '属性名称，如颜色、版本',
  `sort` int NULL DEFAULT 0 COMMENT '排序字段，数字越小越靠前',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统基础销售属性表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of base_sale_attr
-- ----------------------------
INSERT INTO `base_sale_attr` VALUES (1, '颜色', 1);
INSERT INTO `base_sale_attr` VALUES (2, '版本', 2);
INSERT INTO `base_sale_attr` VALUES (3, '内存', 3);
INSERT INTO `base_sale_attr` VALUES (4, '存储', 4);
INSERT INTO `base_sale_attr` VALUES (5, '容量', 5);
INSERT INTO `base_sale_attr` VALUES (6, '运存', 6);
INSERT INTO `base_sale_attr` VALUES (7, '套餐', 7);
INSERT INTO `base_sale_attr` VALUES (8, '尺码', 8);

-- ----------------------------
-- Table structure for base_trademark
-- ----------------------------
DROP TABLE IF EXISTS `base_trademark`;
CREATE TABLE `base_trademark`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '品牌主键ID',
  `tm_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '品牌名称',
  `logo_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '品牌LOGO访问URL',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_tm_name`(`tm_name` ASC) USING BTREE COMMENT '品牌名称不允许重复'
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '品牌管理核心表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of base_trademark
-- ----------------------------
INSERT INTO `base_trademark` VALUES (2, '苹果', 'http://localhost:8080/upload/logo/pingguo.png');
INSERT INTO `base_trademark` VALUES (3, '华为', 'http://localhost:8080/upload/logo/huawei.png');
INSERT INTO `base_trademark` VALUES (4, 'OPPO', 'http://localhost:8080/upload/logo/f75a3a86-685e-4483-9ae2-14b1c253b7bf.png');
INSERT INTO `base_trademark` VALUES (5, 'vivo', 'http://localhost:8080/upload/logo/vivo.png');
INSERT INTO `base_trademark` VALUES (6, '荣耀', 'http://localhost:8080/upload/logo/rongyao.png');
INSERT INTO `base_trademark` VALUES (7, '三星', 'http://localhost:8080/upload/logo/sanxing.png');
INSERT INTO `base_trademark` VALUES (8, '一加', 'http://localhost:8080/upload/logo/yijia.png');
INSERT INTO `base_trademark` VALUES (9, '魅族', 'http://localhost:8080/upload/logo/meizu.png');
INSERT INTO `base_trademark` VALUES (10, '红米', 'http://localhost:8080/upload/logo/hongmi.png');
INSERT INTO `base_trademark` VALUES (14, '倍思耳机', '');
INSERT INTO `base_trademark` VALUES (20, '华为手表', 'http://localhost:8080/upload/logo/e0ef8023-4d49-4415-a42b-76b1836ed199.jpg');
INSERT INTO `base_trademark` VALUES (21, '111', 'http://localhost:8080/upload/logo/212cb991-280a-404e-b5fc-8553b8f6216a.jpg');
INSERT INTO `base_trademark` VALUES (22, '米老鼠', 'http://localhost:8080/upload/logo/8ed34202-874e-49ca-b94a-a6f0bac27011.jpg');

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `parent_id` bigint NOT NULL DEFAULT 0 COMMENT '父分类ID',
  `level` tinyint NOT NULL COMMENT '分类层级',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 111 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品三级分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '数码产品', 0, 1);
INSERT INTO `category` VALUES (2, '家用电器', 1, 1);
INSERT INTO `category` VALUES (3, '服饰鞋包', 0, 1);
INSERT INTO `category` VALUES (4, '食品生鲜', 0, 1);
INSERT INTO `category` VALUES (5, '手机', 1, 2);
INSERT INTO `category` VALUES (6, '电脑', 1, 2);
INSERT INTO `category` VALUES (7, '耳机音箱', 0, 2);
INSERT INTO `category` VALUES (8, '冰箱', 2, 2);
INSERT INTO `category` VALUES (9, '洗衣机', 2, 2);
INSERT INTO `category` VALUES (10, '空调', 2, 2);
INSERT INTO `category` VALUES (11, '男装', 3, 2);
INSERT INTO `category` VALUES (12, '女装', 3, 2);
INSERT INTO `category` VALUES (13, '鞋子', 3, 2);
INSERT INTO `category` VALUES (14, '水果', 4, 2);
INSERT INTO `category` VALUES (15, '零食', 4, 2);
INSERT INTO `category` VALUES (16, '肉类', 4, 2);
INSERT INTO `category` VALUES (17, '智能手机', 5, 3);
INSERT INTO `category` VALUES (18, '功能机', 5, 3);
INSERT INTO `category` VALUES (19, '折叠屏手机', 5, 3);
INSERT INTO `category` VALUES (20, '笔记本电脑', 6, 3);
INSERT INTO `category` VALUES (21, '台式电脑', 6, 3);
INSERT INTO `category` VALUES (22, '平板电脑', 6, 3);
INSERT INTO `category` VALUES (23, '单门冰箱', 8, 3);
INSERT INTO `category` VALUES (24, '双门冰箱', 8, 3);
INSERT INTO `category` VALUES (25, '十字门冰箱', 8, 3);
INSERT INTO `category` VALUES (26, '连衣裙', 12, 3);
INSERT INTO `category` VALUES (27, '卫衣', 12, 3);
INSERT INTO `category` VALUES (28, '牛仔裤', 12, 3);
INSERT INTO `category` VALUES (32, '运动户外', 0, 1);
INSERT INTO `category` VALUES (33, '音响', 2, 2);
INSERT INTO `category` VALUES (34, '电视机', 2, 2);
INSERT INTO `category` VALUES (35, '吸尘器', 2, 2);
INSERT INTO `category` VALUES (36, '蔬菜', 4, 2);
INSERT INTO `category` VALUES (37, '跑步装备', 32, 2);
INSERT INTO `category` VALUES (38, '健身器材', 32, 2);
INSERT INTO `category` VALUES (39, '户外用品', 32, 2);
INSERT INTO `category` VALUES (40, '小米', 5, 3);
INSERT INTO `category` VALUES (42, '菠萝', 5, 3);
INSERT INTO `category` VALUES (43, '拯救者', 6, 3);
INSERT INTO `category` VALUES (44, '华为', 6, 3);
INSERT INTO `category` VALUES (45, 'Lenovo', 6, 3);
INSERT INTO `category` VALUES (46, '玫瑰花', 18, 3);
INSERT INTO `category` VALUES (47, '茉莉花', 18, 3);
INSERT INTO `category` VALUES (48, '月季花', 18, 3);
INSERT INTO `category` VALUES (52, '跑鞋', 22, 3);
INSERT INTO `category` VALUES (53, '运动服', 22, 3);
INSERT INTO `category` VALUES (54, '护具', 22, 3);
INSERT INTO `category` VALUES (55, '运动鞋', 13, 3);
INSERT INTO `category` VALUES (56, '休闲鞋', 13, 3);
INSERT INTO `category` VALUES (57, '高跟鞋', 13, 3);
INSERT INTO `category` VALUES (58, '男士T恤', 11, 3);
INSERT INTO `category` VALUES (59, '男士裤子', 11, 3);
INSERT INTO `category` VALUES (60, '男士外套', 11, 3);
INSERT INTO `category` VALUES (61, '男士卫衣', 11, 3);
INSERT INTO `category` VALUES (62, '滚筒洗衣机', 9, 3);
INSERT INTO `category` VALUES (63, '波轮洗衣机', 9, 3);
INSERT INTO `category` VALUES (64, '洗烘一体机', 9, 3);
INSERT INTO `category` VALUES (65, '壁挂式空调', 10, 3);
INSERT INTO `category` VALUES (66, '立式空调', 10, 3);
INSERT INTO `category` VALUES (67, '中央空调', 10, 3);
INSERT INTO `category` VALUES (68, '蓝牙音响', 33, 3);
INSERT INTO `category` VALUES (69, '家庭影院', 33, 3);
INSERT INTO `category` VALUES (70, '桌面音响', 33, 3);
INSERT INTO `category` VALUES (71, '手持吸尘器', 35, 3);
INSERT INTO `category` VALUES (72, '卧式吸尘器', 35, 3);
INSERT INTO `category` VALUES (73, '无线吸尘器', 35, 3);
INSERT INTO `category` VALUES (74, '液晶电视', 34, 3);
INSERT INTO `category` VALUES (75, 'OLED电视', 34, 3);
INSERT INTO `category` VALUES (76, '激光电视', 34, 3);
INSERT INTO `category` VALUES (77, '苹果', 14, 3);
INSERT INTO `category` VALUES (78, '香蕉', 14, 3);
INSERT INTO `category` VALUES (79, '橙子', 14, 3);
INSERT INTO `category` VALUES (80, '草莓', 14, 3);
INSERT INTO `category` VALUES (81, '西瓜', 14, 3);
INSERT INTO `category` VALUES (82, '芒果', 14, 3);
INSERT INTO `category` VALUES (83, '葡萄', 14, 3);
INSERT INTO `category` VALUES (84, '薯片', 15, 3);
INSERT INTO `category` VALUES (85, '巧克力', 15, 3);
INSERT INTO `category` VALUES (86, '饼干', 15, 3);
INSERT INTO `category` VALUES (87, '坚果', 15, 3);
INSERT INTO `category` VALUES (88, '糖果', 15, 3);
INSERT INTO `category` VALUES (89, '猪肉', 16, 3);
INSERT INTO `category` VALUES (90, '牛肉', 16, 3);
INSERT INTO `category` VALUES (91, '羊肉', 16, 3);
INSERT INTO `category` VALUES (92, '鸡肉', 16, 3);
INSERT INTO `category` VALUES (93, '鱼肉', 16, 3);
INSERT INTO `category` VALUES (94, '青菜', 36, 3);
INSERT INTO `category` VALUES (95, '西红柿', 36, 3);
INSERT INTO `category` VALUES (96, '黄瓜', 36, 3);
INSERT INTO `category` VALUES (97, '土豆', 36, 3);
INSERT INTO `category` VALUES (98, '胡萝卜', 36, 3);
INSERT INTO `category` VALUES (99, '跑鞋', 37, 3);
INSERT INTO `category` VALUES (100, '跑步服', 37, 3);
INSERT INTO `category` VALUES (101, '运动手表', 37, 3);
INSERT INTO `category` VALUES (102, '能量胶', 37, 3);
INSERT INTO `category` VALUES (103, '哑铃', 38, 3);
INSERT INTO `category` VALUES (104, '瑜伽垫', 38, 3);
INSERT INTO `category` VALUES (105, '弹力带', 38, 3);
INSERT INTO `category` VALUES (106, '健腹轮', 38, 3);
INSERT INTO `category` VALUES (107, '帐篷', 39, 3);
INSERT INTO `category` VALUES (108, '睡袋', 39, 3);
INSERT INTO `category` VALUES (109, '登山杖', 39, 3);
INSERT INTO `category` VALUES (110, '冲锋衣', 39, 3);

-- ----------------------------
-- Table structure for category_bak
-- ----------------------------
DROP TABLE IF EXISTS `category_bak`;
CREATE TABLE `category_bak`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `parent_id` bigint NOT NULL DEFAULT 0 COMMENT '父分类ID',
  `level` tinyint NOT NULL COMMENT '分类层级',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 55 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品三级分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of category_bak
-- ----------------------------
INSERT INTO `category_bak` VALUES (1, '数码产品', 0, 1);
INSERT INTO `category_bak` VALUES (2, '家用电器', 0, 1);
INSERT INTO `category_bak` VALUES (3, '服饰鞋包', 0, 1);
INSERT INTO `category_bak` VALUES (4, '食品生鲜', 0, 1);
INSERT INTO `category_bak` VALUES (5, '手机', 1, 2);
INSERT INTO `category_bak` VALUES (6, '电脑', 1, 2);
INSERT INTO `category_bak` VALUES (7, '耳机音箱', 1, 2);
INSERT INTO `category_bak` VALUES (8, '冰箱', 2, 2);
INSERT INTO `category_bak` VALUES (9, '洗衣机', 2, 2);
INSERT INTO `category_bak` VALUES (10, '空调', 2, 2);
INSERT INTO `category_bak` VALUES (11, '男装', 3, 2);
INSERT INTO `category_bak` VALUES (12, '女装', 3, 2);
INSERT INTO `category_bak` VALUES (13, '鞋子', 3, 2);
INSERT INTO `category_bak` VALUES (14, '水果', 4, 2);
INSERT INTO `category_bak` VALUES (15, '零食', 4, 2);
INSERT INTO `category_bak` VALUES (16, '肉类', 4, 2);
INSERT INTO `category_bak` VALUES (17, '智能手机', 5, 3);
INSERT INTO `category_bak` VALUES (18, '功能机', 5, 3);
INSERT INTO `category_bak` VALUES (19, '折叠屏手机', 5, 3);
INSERT INTO `category_bak` VALUES (20, '笔记本电脑', 6, 3);
INSERT INTO `category_bak` VALUES (21, '台式电脑', 6, 3);
INSERT INTO `category_bak` VALUES (22, '平板电脑', 6, 3);
INSERT INTO `category_bak` VALUES (23, '单门冰箱', 8, 3);
INSERT INTO `category_bak` VALUES (24, '双门冰箱', 8, 3);
INSERT INTO `category_bak` VALUES (25, '十字门冰箱', 8, 3);
INSERT INTO `category_bak` VALUES (26, '连衣裙', 11, 3);
INSERT INTO `category_bak` VALUES (27, '卫衣', 11, 3);
INSERT INTO `category_bak` VALUES (28, '牛仔裤', 11, 3);
INSERT INTO `category_bak` VALUES (29, '苹果', 13, 3);
INSERT INTO `category_bak` VALUES (30, '香蕉', 13, 3);
INSERT INTO `category_bak` VALUES (31, '橙子', 13, 3);
INSERT INTO `category_bak` VALUES (32, '运动户外', 0, 1);
INSERT INTO `category_bak` VALUES (33, '音响', 2, 2);
INSERT INTO `category_bak` VALUES (34, '电视机', 2, 2);
INSERT INTO `category_bak` VALUES (35, '吸尘器', 2, 2);
INSERT INTO `category_bak` VALUES (36, '蔬菜', 4, 2);
INSERT INTO `category_bak` VALUES (37, '跑步装备', 5, 2);
INSERT INTO `category_bak` VALUES (38, '健身器材', 5, 2);
INSERT INTO `category_bak` VALUES (39, '户外用品', 5, 2);
INSERT INTO `category_bak` VALUES (40, '小米', 5, 3);
INSERT INTO `category_bak` VALUES (41, '苹果', 5, 3);
INSERT INTO `category_bak` VALUES (42, '菠萝', 5, 3);
INSERT INTO `category_bak` VALUES (43, '拯救者', 6, 3);
INSERT INTO `category_bak` VALUES (44, '华为', 6, 3);
INSERT INTO `category_bak` VALUES (45, 'Lenovo', 6, 3);
INSERT INTO `category_bak` VALUES (46, '玫瑰花', 18, 3);
INSERT INTO `category_bak` VALUES (47, '茉莉花', 18, 3);
INSERT INTO `category_bak` VALUES (48, '月季花', 18, 3);
INSERT INTO `category_bak` VALUES (49, '苹果', 13, 3);
INSERT INTO `category_bak` VALUES (50, '香蕉', 13, 3);
INSERT INTO `category_bak` VALUES (51, '橙子', 13, 3);
INSERT INTO `category_bak` VALUES (52, '跑鞋', 22, 3);
INSERT INTO `category_bak` VALUES (53, '运动服', 22, 3);
INSERT INTO `category_bak` VALUES (54, '护具', 22, 3);

-- ----------------------------
-- Table structure for pms_attr
-- ----------------------------
DROP TABLE IF EXISTS `pms_attr`;
CREATE TABLE `pms_attr`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '平台属性ID（对应attr_id）',
  `attr_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '平台属性名称（比如“材质”）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1008 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '平台属性表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_attr
-- ----------------------------
INSERT INTO `pms_attr` VALUES (888, '颜色');
INSERT INTO `pms_attr` VALUES (999, '材质');
INSERT INTO `pms_attr` VALUES (1000, '内存容量');
INSERT INTO `pms_attr` VALUES (1001, '屏幕尺寸');
INSERT INTO `pms_attr` VALUES (1002, '存储容量');
INSERT INTO `pms_attr` VALUES (1003, '电池容量');
INSERT INTO `pms_attr` VALUES (1004, '版本类型');
INSERT INTO `pms_attr` VALUES (1005, '机身材质');
INSERT INTO `pms_attr` VALUES (1006, '操作系统');
INSERT INTO `pms_attr` VALUES (1007, '摄像头像素');

-- ----------------------------
-- Table structure for pms_attr_value
-- ----------------------------
DROP TABLE IF EXISTS `pms_attr_value`;
CREATE TABLE `pms_attr_value`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `attr_id` bigint NOT NULL COMMENT '关联的属性id（对应pms_attr表的id）',
  `value_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '属性值名称（比如白色、黑色）',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品属性值表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_attr_value
-- ----------------------------
INSERT INTO `pms_attr_value` VALUES (1, 1, '属性1值', '2026-02-10 23:17:48', '2026-02-10 23:17:48');
INSERT INTO `pms_attr_value` VALUES (2, 2, '属性2值', '2026-02-10 23:17:48', '2026-02-10 23:17:48');
INSERT INTO `pms_attr_value` VALUES (3, 3, '属性3值', '2026-02-10 23:17:48', '2026-02-10 23:17:48');
INSERT INTO `pms_attr_value` VALUES (4, 4, '属性4值', '2026-02-10 23:17:48', '2026-02-10 23:17:48');
INSERT INTO `pms_attr_value` VALUES (14, 888, '红色', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (15, 888, '蓝色', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (16, 888, '绿色', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (17, 888, '紫色', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (18, 888, '黄色', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (20, 1000, '4GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (21, 1000, '8GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (22, 1000, '12GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (23, 1000, '16GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (24, 1000, '32GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (30, 1001, '5.5英寸', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (31, 1001, '6.1英寸', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (32, 1001, '6.7英寸', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (33, 1001, '7.0英寸', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (34, 1001, '12.9英寸', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (40, 1002, '64GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (41, 1002, '128GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (42, 1002, '256GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (43, 1002, '512GB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (44, 1002, '1TB', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (50, 1003, '3000mAh', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (51, 1003, '4000mAh', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (52, 1003, '5000mAh', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (53, 1003, '6000mAh', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (54, 1003, '8000mAh', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (60, 1004, '标准版', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (61, 1004, 'Pro版', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (62, 1004, 'Max版', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (63, 1004, '青春版', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (64, 1004, '尊享版', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (70, 1005, '玻璃', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (71, 1005, '金属', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (72, 1005, '塑料', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (73, 1005, '陶瓷', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (74, 1005, '素皮', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (80, 1006, 'Android', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (81, 1006, 'iOS', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (82, 1006, '鸿蒙', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (83, 1006, 'Windows', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (84, 1006, 'Linux', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (90, 1007, '1200万', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (91, 1007, '4800万', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (92, 1007, '5000万', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (93, 1007, '6400万', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (94, 1007, '1亿', '2026-02-10 23:14:56', '2026-02-10 23:14:56');
INSERT INTO `pms_attr_value` VALUES (888, 888, '白色', '2026-02-10 23:17:48', '2026-02-10 23:17:48');
INSERT INTO `pms_attr_value` VALUES (999, 999, '金属', '2026-02-10 23:17:48', '2026-02-10 23:17:48');

-- ----------------------------
-- Table structure for pms_base_attr_info
-- ----------------------------
DROP TABLE IF EXISTS `pms_base_attr_info`;
CREATE TABLE `pms_base_attr_info`  (
  `attr_id` bigint NOT NULL AUTO_INCREMENT COMMENT '属性ID',
  `attr_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '属性名称',
  `category3_id` bigint NOT NULL COMMENT '关联三级分类ID',
  `enabled` tinyint NULL DEFAULT 1 COMMENT '是否启用',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`attr_id`) USING BTREE,
  INDEX `category3_id`(`category3_id` ASC) USING BTREE,
  CONSTRAINT `pms_base_attr_info_ibfk_1` FOREIGN KEY (`category3_id`) REFERENCES `category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品基础属性信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_base_attr_info
-- ----------------------------
INSERT INTO `pms_base_attr_info` VALUES (1, '屏幕尺寸', 17, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (2, '运行内存', 17, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (3, '机身存储', 17, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (4, '颜色', 17, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (5, '待机时长', 18, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (6, '键盘类型', 18, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (7, '颜色', 18, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (8, '外屏尺寸', 19, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (9, '内屏尺寸', 19, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (10, '铰链材质', 19, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (11, '颜色', 19, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (12, '系列', 40, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (13, '处理器', 40, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (14, '颜色', 40, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (15, '系列', 41, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (16, '处理器', 41, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (17, '颜色', 41, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (18, '甜度', 42, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (19, '产地', 42, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (20, '重量', 42, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (21, 'CPU型号', 20, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (22, '内存容量', 20, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (23, '硬盘类型', 20, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (24, 'CPU型号', 21, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (25, '主板型号', 21, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (26, '显卡型号', 21, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (27, '屏幕尺寸', 22, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (28, '存储容量', 22, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (29, '支持触控', 22, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (30, '系列', 43, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (31, '显卡', 43, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (32, '系列', 44, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (33, '屏幕刷新率', 44, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (34, '系列', 45, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (35, '接口类型', 45, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (36, '容量', 23, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (37, '能效等级', 23, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (38, '容量', 24, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (39, '能效等级', 24, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (40, '容量', 25, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (41, '能效等级', 25, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (42, '制冷方式', 25, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (43, '尺码', 26, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (44, '面料', 26, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (45, '风格', 26, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (46, '尺码', 27, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (47, '面料', 27, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (48, '版型', 27, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (49, '尺码', 28, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (50, '裤型', 28, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (51, '弹力', 28, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (52, '品种', 29, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (53, '产地', 29, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (54, '重量', 29, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (55, '品种', 30, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (56, '产地', 30, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (57, '成熟度', 30, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (58, '品种', 31, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (59, '产地', 31, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (60, '甜度', 31, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (61, '鞋码', 52, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (62, '鞋面材质', 52, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (63, '功能', 52, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (64, '尺码', 53, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (65, '面料', 53, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (66, '适用季节', 53, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (67, '类型', 54, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (68, '材质', 54, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (69, '适用部位', 54, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (70, '花材', 46, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (71, '颜色', 46, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (72, '花头数', 46, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (73, '花材', 47, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (74, '香型', 47, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (75, '包装', 47, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (76, '花材', 48, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (77, '颜色', 48, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (78, '花期', 48, 1, '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_info` VALUES (88, '菠萝电脑', 20, 1, '2026-01-29 21:02:52', '2026-01-29 21:02:52');
INSERT INTO `pms_base_attr_info` VALUES (89, '系列', 45, 1, '2026-01-30 09:01:05', '2026-01-30 09:01:05');
INSERT INTO `pms_base_attr_info` VALUES (92, 'dmclkdsm', 18, 1, '2026-01-31 00:25:36', '2026-01-31 00:25:36');
INSERT INTO `pms_base_attr_info` VALUES (94, '手机颜色', 1, 1, '2026-01-31 15:19:42', '2026-01-31 15:19:42');

-- ----------------------------
-- Table structure for pms_base_attr_value
-- ----------------------------
DROP TABLE IF EXISTS `pms_base_attr_value`;
CREATE TABLE `pms_base_attr_value`  (
  `attr_value_id` bigint NOT NULL AUTO_INCREMENT COMMENT '属性值ID',
  `attr_id` bigint NOT NULL COMMENT '关联属性ID',
  `value_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '属性值名称',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`attr_value_id`) USING BTREE,
  INDEX `attr_id`(`attr_id` ASC) USING BTREE,
  CONSTRAINT `pms_base_attr_value_ibfk_1` FOREIGN KEY (`attr_id`) REFERENCES `pms_base_attr_info` (`attr_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 227 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品基础属性值表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_base_attr_value
-- ----------------------------
INSERT INTO `pms_base_attr_value` VALUES (1, 1, '6.1英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');
INSERT INTO `pms_base_attr_value` VALUES (2, 1, '6.5英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');
INSERT INTO `pms_base_attr_value` VALUES (3, 1, '6.7英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');
INSERT INTO `pms_base_attr_value` VALUES (4, 2, '8GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (5, 2, '12GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (6, 2, '16GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (7, 3, '128GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (8, 3, '256GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (9, 3, '512GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (10, 4, '黑色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (11, 4, '白色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (12, 4, '蓝色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (13, 5, '7天', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (14, 5, '15天', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (15, 5, '30天', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (16, 6, 'T9键盘', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (17, 6, '全键盘', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (18, 7, '黑色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (19, 7, '金色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (20, 8, '1.9英寸', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (21, 8, '2.1英寸', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (22, 9, '7.6英寸', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (23, 9, '7.8英寸', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (24, 10, '航天级钛合金', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (25, 10, '超韧碳纤维', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (26, 11, '黑色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (27, 11, '紫色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (28, 11, '绿色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (29, 12, '小米14系列', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (30, 12, 'Redmi K70系列', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (31, 13, '骁龙8 Gen3', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (32, 13, '天玑9300', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (33, 14, '黑色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (34, 14, '白色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (35, 15, 'iPhone 15系列', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (36, 15, 'iPhone 14系列', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (37, 16, 'A17 Pro', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (38, 16, 'A16 Bionic', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (39, 17, '黑色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (40, 17, '白色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (41, 17, '紫色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (42, 18, '8分甜', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (43, 18, '9分甜', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (44, 19, '海南', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (45, 19, '云南', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (46, 20, '500g', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (47, 20, '1000g', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (48, 21, 'i5-13400H', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (49, 21, 'i7-13700H', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (50, 21, '锐龙7 7840HS', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (51, 22, '16GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (52, 22, '32GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (53, 23, 'SSD', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (54, 23, 'HDD', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (55, 24, 'i5-13400F', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (56, 24, 'i7-13700F', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (57, 25, 'B760M', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (58, 25, 'Z790', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (59, 26, 'RTX 4060', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (60, 26, 'RTX 4070', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (61, 27, '10.9英寸', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (62, 27, '11英寸', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (63, 28, '64GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (64, 28, '128GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (65, 28, '256GB', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (66, 29, '是', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (67, 29, '否', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (68, 30, '拯救者Y9000P', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (69, 30, '拯救者R9000P', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (70, 31, 'RTX 4060', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (71, 31, 'RTX 4070', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (72, 32, 'MateBook 14', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (73, 32, 'MateBook 16', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (74, 33, '60Hz', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (75, 33, '90Hz', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (76, 33, '120Hz', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (77, 34, '小新Pro系列', '2026-01-30 09:01:31', '2026-01-30 09:01:31');
INSERT INTO `pms_base_attr_value` VALUES (78, 34, 'ThinkPad系列', '2026-01-30 09:01:31', '2026-01-30 09:01:31');
INSERT INTO `pms_base_attr_value` VALUES (79, 35, 'USB-C', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (80, 35, 'HDMI', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (81, 35, 'RJ45', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (82, 36, '100L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (83, 36, '150L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (84, 37, '一级', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (85, 37, '二级', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (86, 38, '200L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (87, 38, '250L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (88, 39, '一级', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (89, 39, '二级', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (90, 40, '400L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (91, 40, '500L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (92, 41, '一级', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (93, 41, '二级', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (94, 42, '风冷', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (95, 42, '直冷', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (96, 43, 'S', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (97, 43, 'M', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (98, 43, 'L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (99, 43, 'XL', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (100, 44, '纯棉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (101, 44, '雪纺', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (102, 44, '涤纶', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (103, 45, '通勤风', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (104, 45, '甜美风', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (105, 45, '休闲风', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (106, 46, 'S', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (107, 46, 'M', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (108, 46, 'L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (109, 47, '纯棉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (110, 47, '加绒', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (111, 48, '宽松', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (112, 48, '修身', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (113, 49, '28', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (114, 49, '30', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (115, 49, '32', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (116, 50, '直筒', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (117, 50, '修身', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (118, 50, '阔腿', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (119, 51, '高弹', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (120, 51, '微弹', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (121, 51, '无弹', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (122, 52, '红富士', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (123, 52, '冰糖心', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (124, 53, '陕西', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (125, 53, '山东', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (126, 54, '500g', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (127, 54, '1000g', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (128, 55, '小米蕉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (129, 55, '芝麻蕉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (130, 56, '广西', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (131, 56, '云南', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (132, 57, '7成熟', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (133, 57, '9成熟', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (134, 58, '赣南脐橙', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (135, 58, '冰糖橙', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (136, 59, '江西', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (137, 59, '湖南', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (138, 60, '8分甜', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (139, 60, '9分甜', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (140, 61, '38', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (141, 61, '39', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (142, 61, '40', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (143, 61, '41', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (144, 62, '网布', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (145, 62, '飞织', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (146, 63, '缓震', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (147, 63, '透气', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (148, 63, '防滑', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (149, 64, 'M', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (150, 64, 'L', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (151, 64, 'XL', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (152, 65, '速干', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (153, 65, '纯棉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (154, 66, '夏季', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (155, 66, '秋季', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (156, 67, '护膝', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (157, 67, '护腕', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (158, 67, '护踝', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (159, 68, '锦纶', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (160, 68, '氨纶', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (161, 69, '膝盖', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (162, 69, '手腕', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (163, 69, '脚踝', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (164, 70, '卡罗拉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (165, 70, '香槟玫瑰', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (166, 71, '红色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (167, 71, '粉色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (168, 71, '白色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (169, 72, '10支', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (170, 72, '20支', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (171, 72, '33支', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (172, 73, '重瓣茉莉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (173, 73, '单瓣茉莉', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (174, 74, '清香型', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (175, 74, '浓香型', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (176, 75, '袋装', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (177, 75, '盒装', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (178, 76, '大花月季', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (179, 76, '微型月季', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (180, 77, '红色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (181, 77, '黄色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (182, 77, '粉色', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (183, 78, '7天', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (184, 78, '15天', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (185, 78, '30天', '2026-01-26 19:59:15', '2026-01-26 19:59:15');
INSERT INTO `pms_base_attr_value` VALUES (186, 1, '6.1英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');
INSERT INTO `pms_base_attr_value` VALUES (187, 1, '6.7英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');
INSERT INTO `pms_base_attr_value` VALUES (188, 1, '5.8英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');
INSERT INTO `pms_base_attr_value` VALUES (189, 2, '8GB', '2026-01-27 19:11:49', '2026-01-27 19:11:49');
INSERT INTO `pms_base_attr_value` VALUES (190, 2, '12GB', '2026-01-27 19:11:49', '2026-01-27 19:11:49');
INSERT INTO `pms_base_attr_value` VALUES (191, 2, '16GB', '2026-01-27 19:11:49', '2026-01-27 19:11:49');
INSERT INTO `pms_base_attr_value` VALUES (192, 4, '星空黑', '2026-01-27 19:12:01', '2026-01-27 19:12:01');
INSERT INTO `pms_base_attr_value` VALUES (193, 4, '雪山白', '2026-01-27 19:12:01', '2026-01-27 19:12:01');
INSERT INTO `pms_base_attr_value` VALUES (194, 4, '深海蓝', '2026-01-27 19:12:01', '2026-01-27 19:12:01');
INSERT INTO `pms_base_attr_value` VALUES (212, 88, '菠萝头', '2026-01-29 21:02:52', '2026-01-29 21:02:52');
INSERT INTO `pms_base_attr_value` VALUES (213, 88, '菠萝', '2026-01-29 21:02:52', '2026-01-29 21:02:52');
INSERT INTO `pms_base_attr_value` VALUES (214, 89, 'ThinkBook', '2026-01-30 09:01:05', '2026-01-30 09:01:05');
INSERT INTO `pms_base_attr_value` VALUES (215, 34, 'ThinkBook', '2026-01-30 09:01:31', '2026-01-30 09:01:31');
INSERT INTO `pms_base_attr_value` VALUES (221, 94, '黑色', '2026-01-31 15:19:42', '2026-01-31 15:19:42');
INSERT INTO `pms_base_attr_value` VALUES (222, 94, '白色', '2026-01-31 15:19:42', '2026-01-31 15:19:42');
INSERT INTO `pms_base_attr_value` VALUES (226, 1, '6.0英寸', '2026-02-05 15:41:01', '2026-02-05 15:41:01');

-- ----------------------------
-- Table structure for pms_sale_attr_value
-- ----------------------------
DROP TABLE IF EXISTS `pms_sale_attr_value`;
CREATE TABLE `pms_sale_attr_value`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `sale_attr_id` bigint NULL DEFAULT NULL COMMENT '关联销售属性ID（可选）',
  `sale_attr_value_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '销售属性值名称（如：标准版、高配版）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1000 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '销售属性值表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_sale_attr_value
-- ----------------------------
INSERT INTO `pms_sale_attr_value` VALUES (1, NULL, '标准版');
INSERT INTO `pms_sale_attr_value` VALUES (2, NULL, '高配版');
INSERT INTO `pms_sale_attr_value` VALUES (3, NULL, '黑色');
INSERT INTO `pms_sale_attr_value` VALUES (888, NULL, '白色');
INSERT INTO `pms_sale_attr_value` VALUES (999, NULL, '金属材质');

-- ----------------------------
-- Table structure for pms_sku_attr_value
-- ----------------------------
DROP TABLE IF EXISTS `pms_sku_attr_value`;
CREATE TABLE `pms_sku_attr_value`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `sku_id` bigint NULL DEFAULT NULL COMMENT 'SKU ID',
  `attr_id` bigint NULL DEFAULT NULL COMMENT '平台属性ID',
  `value_id` bigint NULL DEFAULT NULL COMMENT '属性值ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 80 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SKU平台属性值表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_sku_attr_value
-- ----------------------------
INSERT INTO `pms_sku_attr_value` VALUES (1, 1, 999, 999);
INSERT INTO `pms_sku_attr_value` VALUES (2, 1, 888, 888);
INSERT INTO `pms_sku_attr_value` VALUES (39, 1, 1000, 21);
INSERT INTO `pms_sku_attr_value` VALUES (67, 2, 888, 12);
INSERT INTO `pms_sku_attr_value` VALUES (68, 2, 999, 70);
INSERT INTO `pms_sku_attr_value` VALUES (69, 2, 1001, 32);
INSERT INTO `pms_sku_attr_value` VALUES (70, 13, 1, 1);
INSERT INTO `pms_sku_attr_value` VALUES (71, 13, 2, 191);
INSERT INTO `pms_sku_attr_value` VALUES (72, 13, 3, 9);
INSERT INTO `pms_sku_attr_value` VALUES (73, 13, 4, 11);
INSERT INTO `pms_sku_attr_value` VALUES (74, 14, 1, 2);
INSERT INTO `pms_sku_attr_value` VALUES (75, 14, 2, 191);
INSERT INTO `pms_sku_attr_value` VALUES (76, 14, 3, 8);
INSERT INTO `pms_sku_attr_value` VALUES (77, 15, 1, 1);

-- ----------------------------
-- Table structure for pms_sku_image
-- ----------------------------
DROP TABLE IF EXISTS `pms_sku_image`;
CREATE TABLE `pms_sku_image`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `sku_id` bigint NOT NULL COMMENT '关联SKU ID',
  `img_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片地址',
  `img_sort` int NULL DEFAULT 0 COMMENT '图片排序（数字越小越靠前）',
  `default_img` int NULL DEFAULT 0 COMMENT '是否默认图（0-否，1-是）',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_sku_image_sku_id`(`sku_id` ASC) USING BTREE,
  CONSTRAINT `fk_sku_image_sku_id` FOREIGN KEY (`sku_id`) REFERENCES `pms_sku_info` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SKU图片表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_sku_image
-- ----------------------------
INSERT INTO `pms_sku_image` VALUES (1, 2, 'http://localhost:8080/static/upload/logo/spu/1.pingguo.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (2, 2, 'http://localhost:8080/static/upload/logo/spu/2.pingguo.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (3, 13, 'http://localhost:8080/static/upload/logo/spu/1.huawei.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (4, 13, 'http://localhost:8080/static/upload/logo/spu/2.huawei.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (5, 13, 'http://localhost:8080/static/upload/logo/spu/3.huawei.png', 3, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (6, 14, 'http://localhost:8080/static/upload/logo/spu/1.oppo.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (7, 14, 'http://localhost:8080/static/upload/logo/spu/2.oppo.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (8, 14, 'http://localhost:8080/static/upload/logo/spu/3.oppo.png', 3, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (9, 14, 'http://localhost:8080/static/upload/logo/spu/4.oppo.png', 4, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (10, 14, 'http://localhost:8080/static/upload/logo/spu/5.oppo.png', 5, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (11, 15, 'http://localhost:8080/static/upload/logo/spu/1.hongmi.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (12, 15, 'http://localhost:8080/static/upload/logo/spu/2.hongmi.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (13, 15, 'http://localhost:8080/static/upload/logo/spu/3.hongmi.png', 3, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (14, 16, 'http://localhost:8080/static/upload/logo/spu/1.vivo.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (15, 16, 'http://localhost:8080/static/upload/logo/spu/2.vivo.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (16, 17, 'http://localhost:8080/static/upload/logo/spu/1.rongyao.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (17, 17, 'http://localhost:8080/static/upload/logo/spu/2.rongyao.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (18, 17, 'http://localhost:8080/static/upload/logo/spu/3.rongyao.png', 3, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (19, 18, 'http://localhost:8080/static/upload/logo/spu/1.sanxing.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (20, 18, 'http://localhost:8080/static/upload/logo/spu/2.sanxing.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (21, 18, 'http://localhost:8080/static/upload/logo/spu/3.sanxing.png', 3, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (22, 19, 'http://localhost:8080/static/upload/logo/spu/1.yijia.png', 1, 1, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (23, 19, 'http://localhost:8080/static/upload/logo/spu/2.yijia.png', 2, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (24, 19, 'http://localhost:8080/static/upload/logo/spu/3.yijia.png', 3, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');
INSERT INTO `pms_sku_image` VALUES (25, 19, 'http://localhost:8080/static/upload/logo/spu/4.yijia.png', 4, 0, '2026-02-12 10:40:22', '2026-02-12 10:40:22');

-- ----------------------------
-- Table structure for pms_sku_info
-- ----------------------------
DROP TABLE IF EXISTS `pms_sku_info`;
CREATE TABLE `pms_sku_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'SKU ID',
  `sku_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'SKU名称',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '价格',
  `weight` decimal(10, 2) NULL DEFAULT NULL COMMENT '重量',
  `spu_id` bigint NULL DEFAULT NULL COMMENT '关联的SPU ID',
  `tm_id` bigint NULL DEFAULT NULL COMMENT '品牌ID',
  `category3_id` bigint NULL DEFAULT NULL COMMENT '三级分类ID',
  `sku_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'SKU描述',
  `sku_default_img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '默认图片地址',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `is_sale` tinyint NULL DEFAULT 0 COMMENT '上架状态：1-上架，0-下架',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SKU信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_sku_info
-- ----------------------------
INSERT INTO `pms_sku_info` VALUES (2, '苹果16', 17000.00, 123.00, 1, 2, 17, '苹果16 5G旗舰手机，A18芯片，超视网膜XDR显示屏', 'http://localhost:8080/static/upload/logo/spu/1.pingguo.png', '2026-02-09 13:18:12', 0);
INSERT INTO `pms_sku_info` VALUES (13, '华为p80', 4339.00, 100.00, 2, NULL, 17, '华为P80 鸿蒙OS 4.2，超光变XMAGE影像，双向北斗卫星消息', 'http://localhost:8080/static/upload/logo/spu/1.huawei.png', '2026-02-11 20:21:18', 0);
INSERT INTO `pms_sku_info` VALUES (14, 'oppo', 4339.00, 100.00, 3, NULL, 17, 'OPPO Reno14 Pro 100W超级闪充，天玑9300+芯片，哈苏影像', 'http://localhost:8080/static/upload/logo/spu/1.oppo.png', '2026-02-11 20:22:15', 0);
INSERT INTO `pms_sku_info` VALUES (15, '红米N80', 7999.00, 250.00, 14, 10, 17, '红米N80 骁龙8 Gen3，1.5K直屏，5500mAh大电池，澎湃OS', 'http://localhost:8080/static/upload/logo/spu/1.hongmi.png', '2026-02-11 20:30:21', 0);
INSERT INTO `pms_sku_info` VALUES (16, 'vivo X200', 4299.00, 198.00, 4, NULL, 17, 'vivo X200 蔡司全焦段影像，天玑9400芯片，蓝海电池', 'http://localhost:8080/static/upload/logo/spu/1.vivo.png', '2026-02-12 09:50:25', 0);
INSERT INTO `pms_sku_info` VALUES (17, '荣耀Magic7', 3999.00, 205.00, 5, NULL, 17, '荣耀Magic7 鹰眼相机，骁龙8 Gen3，青海湖电池，MagicOS 9.0', 'http://localhost:8080/static/upload/logo/spu/1.rongyao.png', '2026-02-12 09:50:25', 0);
INSERT INTO `pms_sku_info` VALUES (18, '三星Galaxy S25', 7999.00, 187.00, 6, NULL, 17, '三星Galaxy S25 骁龙8 Gen4，Dynamic AMOLED 2X屏幕，IP68防水', 'http://localhost:8080/static/upload/logo/spu/1.sanxing.png', '2026-02-12 09:50:25', 0);
INSERT INTO `pms_sku_info` VALUES (19, '一加13', 4299.00, 201.00, 7, NULL, 17, '一加13 骁龙8 Gen3，120Hz 2K屏，100W快充，哈苏影像', 'http://localhost:8080/static/upload/logo/spu/1.yijia.png', '2026-02-12 09:50:25', 0);

-- ----------------------------
-- Table structure for pms_sku_sale_attr_value
-- ----------------------------
DROP TABLE IF EXISTS `pms_sku_sale_attr_value`;
CREATE TABLE `pms_sku_sale_attr_value`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `sku_id` bigint NULL DEFAULT NULL COMMENT 'SKU ID',
  `sale_attr_id` bigint NULL DEFAULT NULL COMMENT '销售属性ID',
  `sale_attr_value_id` bigint NULL DEFAULT NULL COMMENT '销售属性值ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SKU销售属性值表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_sku_sale_attr_value
-- ----------------------------
INSERT INTO `pms_sku_sale_attr_value` VALUES (1, 1, 999, 999);
INSERT INTO `pms_sku_sale_attr_value` VALUES (2, 1, 888, 888);
INSERT INTO `pms_sku_sale_attr_value` VALUES (3, 2, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (4, 2, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (5, 2, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (6, 3, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (7, 4, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (8, 6, 1, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (9, 7, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (10, 7, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (11, 7, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (12, 8, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (13, 8, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (14, 8, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (15, 9, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (16, 9, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (17, 9, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (21, 11, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (22, 11, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (23, 11, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (24, 12, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (25, 12, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (26, 12, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (27, 15, NULL, 1);
INSERT INTO `pms_sku_sale_attr_value` VALUES (28, 15, NULL, 2);

-- ----------------------------
-- Table structure for pms_spu_image
-- ----------------------------
DROP TABLE IF EXISTS `pms_spu_image`;
CREATE TABLE `pms_spu_image`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '图片主键ID',
  `spu_id` bigint NOT NULL COMMENT '关联pms_spu_info表的主键ID',
  `img_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片访问地址',
  `is_main` tinyint(1) NULL DEFAULT 0 COMMENT '是否主图 1=是 0=否',
  `sort` int NULL DEFAULT 0 COMMENT '排序号，越小越靠前',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_spu_id`(`spu_id` ASC) USING BTREE COMMENT '为spu_id建索引，提升查询速度'
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SPU商品图片表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_spu_image
-- ----------------------------
INSERT INTO `pms_spu_image` VALUES (1, 3, 'http://localhost:8080/static/upload/logo/spu/oppo_reno13_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (2, 3, 'http://localhost:8080/static/upload/logo/spu/oppo_reno13_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (3, 3, 'http://localhost:8080/static/upload/logo/spu/oppo_reno13_3.png', 0, 3, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (4, 4, 'http://localhost:8080/static/upload/logo/spu/vivo_x200_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (5, 4, 'http://localhost:8080/static/upload/logo/spu/vivo_x200_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (6, 4, 'http://localhost:8080/static/upload/logo/spu/vivo_x200_3.png', 0, 3, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (7, 2, 'http://localhost:8080/static/upload/logo/spu/huawei_mate70_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (8, 2, 'http://localhost:8080/static/upload/logo/spu/huawei_mate70_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (9, 2, 'http://localhost:8080/static/upload/logo/spu/huawei_mate70_3.png', 0, 3, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (10, 8, 'http://localhost:8080/static/upload/logo/spu/xiaomi_15_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (11, 8, 'http://localhost:8080/static/upload/logo/spu/xiaomi_15_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (12, 8, 'http://localhost:8080/static/upload/logo/spu/xiaomi_15_3.png', 0, 3, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (13, 1, 'http://localhost:8080/static/upload/logo/spu/iphone_17_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (14, 1, 'http://localhost:8080/static/upload/logo/spu/iphone_17_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (15, 1, 'http://localhost:8080/static/upload/logo/spu/iphone_17_3.png', 0, 3, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (16, 6, 'http://localhost:8080/static/upload/logo/spu/samsung_s25_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (17, 6, 'http://localhost:8080/static/upload/logo/spu/samsung_s25_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (18, 6, 'http://localhost:8080/static/upload/logo/spu/samsung_s25_3.png', 0, 3, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (19, 5, 'http://localhost:8080/static/upload/logo/spu/honor_magic7_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (20, 5, 'http://localhost:8080/static/upload/logo/spu/honor_magic7_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (21, 7, 'http://localhost:8080/static/upload/logo/spu/oneplus_14_1.png', 1, 1, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (22, 7, 'http://localhost:8080/static/upload/logo/spu/oneplus_14_2.png', 0, 2, '2026-02-03 16:02:20');
INSERT INTO `pms_spu_image` VALUES (23, 7, 'http://localhost:8080/static/upload/logo/spu/oneplus_14_3.png', 0, 3, '2026-02-03 16:02:20');

-- ----------------------------
-- Table structure for pms_spu_info
-- ----------------------------
DROP TABLE IF EXISTS `pms_spu_info`;
CREATE TABLE `pms_spu_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `spuName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'SPU名称',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'SPU描述',
  `tmId` bigint NULL DEFAULT NULL COMMENT '品牌ID',
  `spu_sale_attr_list` json NULL COMMENT 'SPU销售属性列表',
  `spu_image_list` json NULL COMMENT 'SPU图片列表',
  `category3Id` bigint NULL DEFAULT NULL COMMENT '三级分类ID',
  `sort` int NULL DEFAULT 0 COMMENT '排序序号',
  `spuSaleAttrList` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '销售属性列表',
  `spuImageList` json NULL COMMENT '商品图片列表',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'SPU信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pms_spu_info
-- ----------------------------
INSERT INTO `pms_spu_info` VALUES (1, '苹果', '苹果公司（Apple Inc.）是全球知名的高科技企业，主营智能手机、电脑等智能终端产品，iPhone17最好', 2, NULL, NULL, 17, 1, '[{\"saleAttrName\":\"内存\",\"saleAttrValueList\":[\"128GB\"]},{\"saleAttrName\":\"颜色\",\"saleAttrValueList\":[\"星空黑\"]},{\"saleAttrName\":\"处理器\",\"saleAttrValueList\":[\"A17 Pro\"]}]', '[\"http://localhost:8080/static/upload/logo/spu/iphone_17_1.png\", \"http://localhost:8080/static/upload/logo/spu/iphone_17_2.png\", \"http://localhost:8080/static/upload/logo/spu/iphone_17_3.png\", \"blob:http://localhost:5173/f2d23741-5b6c-4105-a023-7c23c8d00c90\"]');
INSERT INTO `pms_spu_info` VALUES (2, '华为', '华为技术有限公司，全球领先的ICT基础设施和智能终端提供商', NULL, NULL, NULL, 17, 2, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"256GB\"]}, {\"saleAttrName\": \"屏幕尺寸\", \"saleAttrValueList\": [\"6.8英寸\"]}, {\"saleAttrName\": \"处理器\", \"saleAttrValueList\": [\"麒麟9000S\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (3, 'OPPO', 'OPPO是全球领先的智能终端制造商，专注于手机、IoT等智能产品研发', NULL, NULL, NULL, 17, 3, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"12GB+256GB\"]}, {\"saleAttrName\": \"快充\", \"saleAttrValueList\": [\"100W超级闪充\"]}, {\"saleAttrName\": \"摄像头\", \"saleAttrValueList\": [\"5000万主摄\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (4, 'vivo', 'vivo专注于智能手机领域，致力于为用户提供极致的影音与拍照体验', NULL, NULL, NULL, 17, 4, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"16GB+512GB\"]}, {\"saleAttrName\": \"电池容量\", \"saleAttrValueList\": [\"6000mAh\"]}, {\"saleAttrName\": \"系统\", \"saleAttrValueList\": [\"OriginOS 4\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (5, '荣耀', '荣耀（HONOR）是全球标志性的科技品牌，主打年轻潮流智能终端产品', NULL, NULL, NULL, 17, 5, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"8GB+256GB\"]}, {\"saleAttrName\": \"刷新率\", \"saleAttrValueList\": [\"120Hz\"]}, {\"saleAttrName\": \"处理器\", \"saleAttrValueList\": [\"骁龙8 Gen3\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (6, '三星', '三星电子是韩国最大的电子工业企业，全球知名的消费电子品牌', NULL, NULL, NULL, 17, 6, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"12GB+512GB\"]}, {\"saleAttrName\": \"屏幕材质\", \"saleAttrValueList\": [\"Dynamic AMOLED 2X\"]}, {\"saleAttrName\": \"防水等级\", \"saleAttrValueList\": [\"IP68\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (7, '一加', '一加（OnePlus）专注高端智能手机市场，主打极简流畅的使用体验', NULL, NULL, NULL, 17, 7, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"16GB+1TB\"]}, {\"saleAttrName\": \"散热\", \"saleAttrValueList\": [\"双VC液冷散热\"]}, {\"saleAttrName\": \"快充\", \"saleAttrValueList\": [\"150W超级快充\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (8, '小米', '小米公司成立于2010年，构建了全球领先的消费级AIoT智能硬件生态', NULL, NULL, NULL, 17, 8, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"12GB+256GB\"]}, {\"saleAttrName\": \"系统\", \"saleAttrValueList\": [\"MIUI 15\"]}, {\"saleAttrName\": \"摄像头\", \"saleAttrValueList\": [\"徕卡三摄\"]}]', NULL);
INSERT INTO `pms_spu_info` VALUES (9, '菠萝', '菠萝手机', 2, NULL, NULL, 17, 0, '[{\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"20TB\"]}]', '[\"blob:http://localhost:5173/2f8bec10-c8f6-41d8-a674-b8fd39ab879a\"]');
INSERT INTO `pms_spu_info` VALUES (10, '菠萝手机', '美国有苹果，中国有菠萝，菠萝手机', 22, NULL, NULL, 17, 0, '[{\"saleAttrName\": \"性能\", \"saleAttrValueList\": [\"火箭之快\"]}, {\"saleAttrName\": \"内存\", \"saleAttrValueList\": [\"20TB\"]}]', '[]');
INSERT INTO `pms_spu_info` VALUES (11, '桃子', '奥成本', 21, NULL, NULL, 17, 0, '[{\"saleAttrName\": \"属性\", \"saleAttrValueList\": [\"性能飞快\"]}]', '[\"blob:http://localhost:5173/487935e4-99d9-44a6-ac61-16256b283357\"]');
INSERT INTO `pms_spu_info` VALUES (14, '红米', '红米手机非常好，嘎嘎好，都去买', 10, NULL, NULL, 17, 0, '[{\"saleAttrName\":\"颜色\",\"saleAttrValueList\":[\"白色\",\"米白\",\"绿色\"]},{\"saleAttrName\":\"版本\",\"saleAttrValueList\":[\"T30版本\",\"T50版本\"]}]', '[{\"id\": 0, \"imgUrl\": \"http://localhost:8080/upload/logo/39ecf43cb34946f192452667d259bf07.png\"}]');

-- ----------------------------
-- Table structure for sys_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_permission`;
CREATE TABLE `sys_permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '权限主键ID',
  `pid` bigint NULL DEFAULT NULL COMMENT '父级权限ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '权限名称（如：用户管理/添加用户）',
  `permission_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '权限编码（如sys:role:list）',
  `to_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '预留字段',
  `type` tinyint NOT NULL DEFAULT 1 COMMENT '权限类型：1-菜单，2-按钮',
  `status` tinyint NULL DEFAULT 1 COMMENT '状态：1=启用 0=禁用',
  `level` tinyint NOT NULL COMMENT '层级：1=一级菜单 2=二级菜单 3=按钮',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `sort` int NULL DEFAULT 0 COMMENT '排序号',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端路由路径',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端组件路径',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '逻辑删除标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 96 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_permission
-- ----------------------------
INSERT INTO `sys_permission` VALUES (1, 0, '全部数据', 'all:data', '', 1, 1, 1, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (2, 1, '权限管理', 'acl:manage', '', 1, 1, 2, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (3, 2, '用户管理', 'acl:user', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (4, 3, '添加用户', 'acl:user:add', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (5, 3, '删除用户', 'acl:user:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (6, 3, '编辑用户', 'acl:user:update', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-06-03 15:18:25', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (7, 3, '分配角色', 'acl:user:assignRole', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (8, 2, '角色管理', 'acl:role', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (9, 8, '分配权限', 'acl:role:assignPerm', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (10, 8, '添加角色', 'acl:role:add', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (11, 8, '修改角色', 'acl:role:update', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (12, 8, '删除角色', 'acl:role:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (13, 2, '菜单管理', 'acl:menu', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (14, 13, '添加', 'acl:menu:add', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (15, 13, '修改', 'acl:menu:update', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (16, 13, '删除', 'acl:menu:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (17, 1, '商品管理', 'product:manage', '', 1, 1, 2, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (18, 17, '品牌管理', 'product:trademark', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (19, 18, '添加按钮', 'product:trademark:add', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (20, 18, '编辑', 'product:trademark:edit', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (21, 18, '删除', 'product:trademark:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (22, 17, '属性管理', 'product:attr', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (23, 22, '添加按钮', 'product:attr:add', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (24, 22, '编辑', 'product:attr:edit', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (25, 22, '删除', 'product:attr:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (26, 17, 'SPU管理', 'product:spu', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (27, 26, '添加SPU按钮', 'product:spu:add', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (28, 26, '添加SKU按钮', 'product:spu:addSku', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (29, 26, '编辑', 'product:spu:edit', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (30, 26, '查看', 'product:spu:view', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (31, 26, '删除', 'product:spu:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (32, 17, 'SKU管理', 'product:sku', '', 1, 1, 3, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (33, 32, '上传', 'product:sku:upload', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (34, 32, '编辑', 'product:sku:edit', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (35, 32, '查看商品详情', 'product:sku:viewDetail', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (36, 32, '删除', 'product:sku:delete', '', 2, 1, 4, '2026-02-27 17:52:08', '2026-02-27 17:52:08', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (37, 1, '订单管理', 'order:manage', '', 1, 1, 2, '2026-02-27 19:53:22', '2026-02-27 19:53:22', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (42, 1, '客户管理', 'customer:manage', '', 1, 1, 2, '2026-02-27 19:53:22', '2026-02-27 19:53:22', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (45, 1, '优惠管理', 'promotion:manage', '', 1, 1, 2, '2026-02-27 19:53:22', '2026-02-27 19:53:22', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (69, 66, '活动规则', 'promotion:activity:rule', '', 2, 1, 4, '2026-02-28 09:45:10', '2026-02-28 09:45:10', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (71, 70, '添加优惠券', 'promotion:coupon:add', '', 2, 1, 4, '2026-02-28 09:45:10', '2026-02-28 09:45:10', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (72, 70, '修改优惠券', 'promotion:coupon:edit', '', 2, 1, 4, '2026-02-28 09:45:10', '2026-02-28 09:45:10', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (73, 70, '活动规则', 'promotion:coupon:rule', '', 2, 1, 4, '2026-02-28 09:45:10', '2026-02-28 09:45:10', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (75, 37, '订单列表', 'order:list', '', 1, 1, 2, '2026-02-28 10:10:49', '2026-02-28 10:10:49', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (76, 75, '查看订单详情', 'order:list:detail', '', 1, 1, 3, '2026-02-28 10:10:49', '2026-02-28 10:10:49', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (77, 76, '退款', 'order:list:detail:refund', '', 2, 1, 4, '2026-02-28 10:10:49', '2026-02-28 10:10:49', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (78, 37, '退款管理', 'order:refund', '', 1, 1, 2, '2026-02-28 10:10:49', '2026-02-28 10:10:49', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (79, 42, '客户列表', 'customer:list', '', 1, 1, 2, '2026-02-28 10:15:35', '2026-02-28 10:15:35', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (80, 79, '锁定客户', 'customer:list:lock', '', 2, 1, 3, '2026-02-28 10:15:35', '2026-02-28 10:15:35', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (81, 45, '优惠活动管理', 'promotion:activity', '', 1, 1, 2, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (82, 81, '添加活动', 'promotion:activity:add', '', 2, 1, 3, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (83, 81, '修改活动', 'promotion:activity:edit', '', 2, 1, 3, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (84, 81, '活动规则', 'promotion:activity:rule', '', 2, 1, 3, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (85, 45, '优惠券管理', 'promotion:coupon', '', 1, 1, 2, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (86, 85, '添加优惠券', 'promotion:coupon:add', '', 2, 1, 3, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (87, 85, '修改优惠券', 'promotion:coupon:edit', '', 2, 1, 3, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (88, 85, '活动规则', 'promotion:coupon:rule', '', 2, 1, 3, '2026-02-28 10:15:52', '2026-02-28 10:15:52', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (89, 0, '测试一级菜单_修改后', 'test:menu:update', '', 1, 1, 1, '2026-03-02 17:28:48', '2026-03-02 17:31:18', 15, '/test', 'test/Test.vue', 0);
INSERT INTO `sys_permission` VALUES (90, 1, '全部', 'API', '', 1, 1, 2, '2026-03-02 18:08:31', '2026-03-02 18:08:31', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (91, 2, '测试管理', 'text1', '', 1, 1, 3, '2026-03-02 18:09:23', '2026-03-02 20:52:15', 0, '', '', 1);
INSERT INTO `sys_permission` VALUES (92, 37, '消息管理', '', '', 1, 1, 3, '2026-03-02 18:13:42', '2026-03-02 18:13:42', 0, '', '', 0);
INSERT INTO `sys_permission` VALUES (93, 1, '消息管理', 'text1', '', 1, 1, 2, '2026-03-02 18:14:14', '2026-03-02 20:19:10', 0, '', '', 1);
INSERT INTO `sys_permission` VALUES (94, 1, '1234', '1234', '', 1, 1, 2, '2026-03-02 18:15:44', '2026-03-02 20:18:36', 0, '', '', 1);
INSERT INTO `sys_permission` VALUES (95, 1, '你好', '你好你好', '', 1, 1, 2, '2026-03-02 18:16:03', '2026-03-02 18:16:03', 0, '', '', 0);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色',
  `role_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除：0-未删除，1-已删除',
  `role_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '角色编码',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '角色描述',
  `status` tinyint(1) NULL DEFAULT 1 COMMENT '状态：0-禁用，1-启用',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', '2026-02-25 15:03:52', '2026-02-26 19:59:31', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (2, '前端开发', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (3, '测试', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (4, '后端开发', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (5, '架构师', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (6, '行政', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (7, '前台', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (8, '财务', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (9, '出纳', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (10, '运营', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (11, '客服', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (12, '管理员', '2026-02-25 15:03:52', '2026-02-25 15:03:52', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (13, '测试管理员1', '2026-02-26 19:58:54', '2026-02-27 11:35:03', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (14, '12345', '2026-02-27 09:42:57', '2026-03-01 12:22:58', 1, '', '', 1);
INSERT INTO `sys_role` VALUES (15, '检测师2', '2026-02-27 10:46:26', '2026-02-27 11:44:20', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (16, '刷新师2', '2026-02-27 10:47:05', '2026-02-27 14:06:55', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (17, '第三方', '2026-02-27 10:51:35', '2026-03-01 15:06:46', 1, '', '', 1);
INSERT INTO `sys_role` VALUES (18, '萨芬', '2026-02-27 10:52:59', '2026-03-03 18:03:21', 1, '', '', 1);
INSERT INTO `sys_role` VALUES (19, '阿达', '2026-02-27 10:53:57', '2026-02-27 10:53:57', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (20, '你就按可以', '2026-02-27 11:11:45', '2026-02-27 11:13:07', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (21, '但是有些地方', '2026-02-27 11:19:18', '2026-06-03 15:17:41', 1, '', '', 1);
INSERT INTO `sys_role` VALUES (22, '你大家看看', '2026-02-27 11:23:19', '2026-02-27 11:23:32', 0, '', '', 1);
INSERT INTO `sys_role` VALUES (23, '念佛爱德华v据当时就', '2026-02-27 11:34:36', '2026-03-01 12:22:36', 1, '', '', 1);

-- ----------------------------
-- Table structure for sys_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_permission`;
CREATE TABLE `sys_role_permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '关联主键ID',
  `role_id` bigint NOT NULL COMMENT '角色ID（关联sys_role.id）',
  `permission_id` bigint NOT NULL COMMENT '权限ID（关联sys_permission.id）',
  `is_deleted` tinyint(1) NULL DEFAULT 0 COMMENT '逻辑删除标识：0-未删除，1-已删除',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_role_perm`(`role_id` ASC, `permission_id` ASC) USING BTREE COMMENT '避免同一角色重复关联同一权限'
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色权限关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_permission
-- ----------------------------
INSERT INTO `sys_role_permission` VALUES (1, 1, 1, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (2, 1, 2, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (3, 1, 3, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (4, 1, 4, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (5, 1, 5, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (6, 1, 6, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (7, 1, 7, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (8, 1, 8, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (9, 1, 9, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (10, 1, 10, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (11, 1, 11, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (12, 1, 12, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (13, 1, 13, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (14, 1, 14, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (15, 1, 15, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (16, 1, 16, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (17, 1, 17, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (18, 1, 18, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (19, 1, 19, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (20, 1, 20, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (21, 1, 21, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (22, 1, 22, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (23, 1, 23, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (24, 1, 24, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (25, 1, 25, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (26, 1, 26, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (27, 1, 27, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (28, 1, 28, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (29, 1, 29, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (30, 1, 30, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (31, 1, 31, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (32, 1, 32, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (33, 1, 33, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (34, 1, 34, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (35, 1, 35, 0, '2026-02-28 22:17:19', '2026-02-28 22:17:19');
INSERT INTO `sys_role_permission` VALUES (36, 15, 32, 0, '2026-02-28 23:12:44', '2026-02-28 23:12:44');
INSERT INTO `sys_role_permission` VALUES (37, 15, 33, 0, '2026-02-28 23:12:44', '2026-02-28 23:12:44');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名（登录账号）',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码（MD5加密）',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '真实姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `role_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '角色名称（多个用逗号分隔）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统管理用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '系统超级管理员', '13800138000', '超级管理员', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (2, 'frontend001', 'e10adc3949ba59abbe56e057f20f883e', '前端-张开发', '13900139001', '前端开发', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (3, 'frontend002', 'e10adc3949ba59abbe56e057f20f883e', '前端-李前端', '13900139002', '测试', '2026-02-12 18:10:26', '2026-02-21 14:51:31');
INSERT INTO `sys_user` VALUES (4, 'backend001', 'e10adc3949ba59abbe56e057f20f883e', '后端-王后端', '13700137001', '后端开发', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (5, 'backend002', 'e10adc3949ba59abbe56e057f20f883e', '后端-赵架构', '13700137002', '后端开发,架构师', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (6, 'reception001', 'e10adc3949ba59abbe56e057f20f883e', '前台-刘小妹', '13600136001', '前台,行政', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (7, 'finance001', 'e10adc3949ba59abbe56e057f20f883e', '财务-陈会计', '13500135001', '财务', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (8, 'finance002', 'e10adc3949ba59abbe56e057f20f883e', '财务-孙出纳', '13500135002', '财务,出纳', '2026-02-12 18:10:26', '2026-02-12 18:10:26');
INSERT INTO `sys_user` VALUES (9, 'operation001', 'e10adc3949ba59abbe56e057f20f883e', '运营-周运营', '13400134001', '行政', '2026-02-12 18:10:26', '2026-02-25 19:10:55');
INSERT INTO `sys_user` VALUES (10, 'service001', 'e10adc3949ba59abbe56e057f20f883e', '客服-吴客服', '13300133001', '前台,管理员', '2026-02-12 18:10:26', '2026-02-25 19:11:04');
INSERT INTO `sys_user` VALUES (22, '你加接口就', '123456', '123456', NULL, '', '2026-03-03 18:03:07', '2026-03-03 18:03:07');

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_role`(`user_id` ASC, `role_id` ASC) USING BTREE,
  INDEX `role_id`(`role_id` ASC) USING BTREE,
  CONSTRAINT `sys_user_role_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `sys_user_role_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (4, 9, 6);
INSERT INTO `sys_user_role` VALUES (5, 10, 7);
INSERT INTO `sys_user_role` VALUES (6, 10, 12);

SET FOREIGN_KEY_CHECKS = 1;
