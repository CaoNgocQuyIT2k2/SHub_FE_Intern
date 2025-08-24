/*
 Navicat MySQL Data Transfer

 Source Server         : db_gas_station
 Source Server Type    : MySQL
 Source Server Version : 100432
 Source Host           : localhost:3306
 Source Schema         : db_gas_station

 Target Server Type    : MySQL
 Target Server Version : 100432
 File Encoding         : 65001

 Date: 23/08/2025 23:54:17
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'lit',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp,
  `product_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`product_id`) USING BTREE,
  UNIQUE INDEX `product_name`(`product_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES (1, 'Xăng Ron A95-III', 'lit', '2025-08-23 23:34:51', 'Xăng');
INSERT INTO `products` VALUES (2, 'Xăng E5', 'lit', '2025-08-23 23:34:51', 'Xăng');
INSERT INTO `products` VALUES (3, 'Dầu DO 0,05-II', 'lit', '2025-08-23 23:34:51', 'Dầu');
INSERT INTO `products` VALUES (4, 'Xăng Ron 92-II', 'lit', '2025-08-23 23:46:08', 'Xăng');
INSERT INTO `products` VALUES (5, 'Dầu HO 0,25-S', 'lit', '2025-08-23 23:46:08', 'Dầu');

-- ----------------------------
-- Table structure for pumps
-- ----------------------------
DROP TABLE IF EXISTS `pumps`;
CREATE TABLE `pumps`  (
  `pump_id` int NOT NULL AUTO_INCREMENT,
  `station_id` int NOT NULL,
  `product_id` int NOT NULL,
  `pump_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`pump_id`) USING BTREE,
  UNIQUE INDEX `station_id`(`station_id`, `pump_code`) USING BTREE,
  UNIQUE INDEX `pump_id`(`pump_id`, `station_id`) USING BTREE,
  UNIQUE INDEX `pump_id_2`(`pump_id`, `product_id`) USING BTREE,
  INDEX `product_id`(`product_id`) USING BTREE,
  CONSTRAINT `pumps_ibfk_1` FOREIGN KEY (`station_id`) REFERENCES `stations` (`station_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `pumps_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pumps
-- ----------------------------
INSERT INTO `pumps` VALUES (1, 27, 3, '01');
INSERT INTO `pumps` VALUES (2, 27, 1, '03');
INSERT INTO `pumps` VALUES (3, 27, 1, '05');
INSERT INTO `pumps` VALUES (4, 27, 1, '09');
INSERT INTO `pumps` VALUES (6, 27, 4, '06');
INSERT INTO `pumps` VALUES (7, 27, 5, '07');

-- ----------------------------
-- Table structure for stations
-- ----------------------------
DROP TABLE IF EXISTS `stations`;
CREATE TABLE `stations`  (
  `station_id` int NOT NULL AUTO_INCREMENT,
  `station_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp,
  PRIMARY KEY (`station_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stations
-- ----------------------------
INSERT INTO `stations` VALUES (27, 'Cửa hàng xăng dầu số 27', 'Địa chỉ demo', '2025-08-23 23:32:25');

-- ----------------------------
-- Table structure for transactions
-- ----------------------------
DROP TABLE IF EXISTS `transactions`;
CREATE TABLE `transactions`  (
  `transaction_id` bigint NOT NULL AUTO_INCREMENT,
  `transaction_time` datetime NOT NULL,
  `station_id` int NOT NULL,
  `pump_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity_liters` decimal(10, 2) NOT NULL,
  `unit_price` decimal(12, 2) NOT NULL,
  `payment_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `customer_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14, 2) GENERATED ALWAYS AS (`quantity_liters` * `unit_price`) STORED NULL,
  PRIMARY KEY (`transaction_id`) USING BTREE,
  INDEX `fk_txn_pump_station`(`pump_id`, `station_id`) USING BTREE,
  INDEX `fk_txn_pump_product`(`pump_id`, `product_id`) USING BTREE,
  INDEX `station_id`(`station_id`) USING BTREE,
  INDEX `product_id`(`product_id`) USING BTREE,
  CONSTRAINT `fk_txn_pump_product` FOREIGN KEY (`pump_id`, `product_id`) REFERENCES `pumps` (`pump_id`, `product_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_txn_pump_station` FOREIGN KEY (`pump_id`, `station_id`) REFERENCES `pumps` (`pump_id`, `station_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`station_id`) REFERENCES `stations` (`station_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 119 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of transactions
-- ----------------------------
INSERT INTO `transactions` VALUES (96, '2024-03-21 19:52:06', 27, 3, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (97, '2024-03-21 19:51:00', 27, 3, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (98, '2024-03-21 19:50:52', 27, 4, 1, 2.47, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (99, '2024-03-21 19:50:38', 27, 3, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (100, '2024-03-21 19:50:07', 27, 4, 1, 2.47, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (101, '2024-03-21 19:49:57', 27, 3, 1, 3.29, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (102, '2024-03-21 19:45:50', 27, 4, 1, 2.48, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (103, '2024-03-21 19:43:43', 27, 4, 1, 2.47, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (104, '2024-03-21 19:43:16', 27, 4, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (105, '2024-03-21 19:43:16', 27, 1, 3, 250.00, 21010.00, 'Chờ chuyển khoản', 'KH6990', DEFAULT);
INSERT INTO `transactions` VALUES (106, '2024-03-21 19:42:43', 27, 2, 1, 7.00, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (107, '2024-03-21 19:41:49', 27, 4, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (108, '2024-03-21 19:41:22', 27, 4, 1, 1.89, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (109, '2024-03-21 19:40:14', 27, 4, 1, 2.47, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (110, '2024-03-21 19:40:02', 27, 3, 1, 3.29, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (111, '2024-03-21 19:39:25', 27, 4, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (112, '2024-03-21 19:38:59', 27, 4, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (113, '2024-03-21 19:37:32', 27, 4, 1, 1.23, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (114, '2024-03-21 19:35:48', 27, 4, 1, 2.05, 24280.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (115, '2024-03-21 20:05:15', 27, 6, 4, 5.00, 23000.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (116, '2024-03-21 20:07:45', 27, 6, 4, 10.00, 23000.00, 'Chuyển khoản', 'KH8888', DEFAULT);
INSERT INTO `transactions` VALUES (117, '2024-03-21 20:10:22', 27, 7, 5, 100.00, 20500.00, 'Tiền mặt', 'Khách lẻ', DEFAULT);
INSERT INTO `transactions` VALUES (118, '2024-03-21 20:15:37', 27, 7, 5, 150.00, 20500.00, 'Chuyển khoản', 'KH1234', DEFAULT);

SET FOREIGN_KEY_CHECKS = 1;




/* 1.Lấy tất cả giao dịch của 1 trạm trong khoảng ngày*/
SELECT t.transaction_id, t.transaction_time, 
       s.station_name, p.pump_code, pr.product_name,
       t.quantity_liters, t.unit_price, t.amount
FROM transactions t
JOIN stations s ON t.station_id = s.station_id
JOIN pumps p ON t.pump_id = p.pump_id
JOIN products pr ON t.product_id = pr.product_id
WHERE t.station_id = 27
  AND t.transaction_time BETWEEN '2024-03-21 00:00:00' AND '2024-03-21 23:59:59'
ORDER BY t.transaction_time;


/* 2.Tổng doanh thu theo ngày cho 1 trụ bơm*/
SELECT DATE(t.transaction_time) AS ngay, 
       p.pump_code,
       SUM(t.amount) AS tong_doanh_thu
FROM transactions t
JOIN pumps p ON t.pump_id = p.pump_id
WHERE t.pump_id = 2
GROUP BY DATE(t.transaction_time), p.pump_code
ORDER BY ngay;


/* 3.Tổng doanh thu theo ngày cho 1 trạm*/
SELECT DATE(t.transaction_time) AS ngay,
       s.station_name,
       SUM(t.amount) AS tong_doanh_thu
FROM transactions t
JOIN stations s ON t.station_id = s.station_id
WHERE t.station_id = 27
GROUP BY DATE(t.transaction_time), s.station_name
ORDER BY ngay;



/* 4.Top 3 hàng hoá bán chạy nhất (tính theo số lít) trong 1 tháng tại 1 trạm*/
SELECT pr.product_name,
       SUM(t.quantity_liters) AS tong_so_lit,
       RANK() OVER (ORDER BY SUM(t.quantity_liters) DESC) AS xep_hang
FROM transactions t
JOIN products pr ON t.product_id = pr.product_id
WHERE t.station_id = 27
  AND MONTH(t.transaction_time) = 3
  AND YEAR(t.transaction_time) = 2024
GROUP BY pr.product_name
ORDER BY tong_so_lit DESC
LIMIT 3;
