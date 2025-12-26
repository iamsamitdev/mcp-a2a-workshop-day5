-- สร้างฐานข้อมูล
CREATE DATABASE IF NOT EXISTS seafoodstoredb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE seafoodstoredb;

SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1. Group: Auth
-- ----------------------------
DROP TABLE IF EXISTS `auth_users`;
CREATE TABLE `auth_users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(50) NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username_unique` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- 2. Group: HR
-- ----------------------------
DROP TABLE IF EXISTS `hr_employees`;
CREATE TABLE `hr_employees` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `position` VARCHAR(100) DEFAULT NULL,
  `email` VARCHAR(100) DEFAULT NULL,
  `phone` VARCHAR(50) DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- 3. Group: Store (Categories & Suppliers first due to dependencies)
-- ----------------------------
DROP TABLE IF EXISTS `store_categories`;
CREATE TABLE `store_categories` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `store_suppliers`;
CREATE TABLE `store_suppliers` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `contact_info` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `store_products`;
CREATE TABLE `store_products` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `description` TEXT,
  `price` DECIMAL(10,2) NOT NULL,
  `category_id` INT DEFAULT NULL,
  `supplier_id` INT DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_store_products_category` (`category_id`),
  KEY `fk_store_products_supplier` (`supplier_id`),
  CONSTRAINT `fk_store_products_category` FOREIGN KEY (`category_id`) REFERENCES `store_categories` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_store_products_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `store_suppliers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- 4. Group: Inventory
-- ----------------------------
DROP TABLE IF EXISTS `inventory_stocks`;
CREATE TABLE `inventory_stocks` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `product_id` INT DEFAULT NULL,
  `quantity` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_inventory_stocks_product` (`product_id`),
  CONSTRAINT `fk_inventory_stocks_product` FOREIGN KEY (`product_id`) REFERENCES `store_products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `inventory_stock_movements`;
CREATE TABLE `inventory_stock_movements` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `product_id` INT DEFAULT NULL,
  `movement_date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `change_quantity` INT NOT NULL,
  `note` TEXT,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_inventory_movements_product` (`product_id`),
  CONSTRAINT `fk_inventory_movements_product` FOREIGN KEY (`product_id`) REFERENCES `store_products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- 5. Group: Sales
-- ----------------------------
DROP TABLE IF EXISTS `sales_customers`;
CREATE TABLE `sales_customers` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `email` VARCHAR(100) DEFAULT NULL,
  `phone` VARCHAR(50) DEFAULT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `sales_orders`;
CREATE TABLE `sales_orders` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT DEFAULT NULL,
  `order_date` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `total_amount` DECIMAL(12,2) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_sales_orders_customer` (`customer_id`),
  CONSTRAINT `fk_sales_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `sales_customers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `sales_order_items`;
CREATE TABLE `sales_order_items` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `order_id` INT DEFAULT NULL,
  `product_id` INT DEFAULT NULL,
  `quantity` INT NOT NULL,
  `unit_price` DECIMAL(10,2) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_sales_items_order` (`order_id`),
  KEY `fk_sales_items_product` (`product_id`),
  CONSTRAINT `fk_sales_items_order` FOREIGN KEY (`order_id`) REFERENCES `sales_orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_sales_items_product` FOREIGN KEY (`product_id`) REFERENCES `store_products` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- ----------------------------
-- INSERT DATA
-- ----------------------------

-- hr_employees
INSERT INTO `hr_employees` (`id`, `name`, `position`, `email`, `phone`, `created_at`, `updated_at`) VALUES
(1, 'Alice Morgan', 'Manager', 'alice@example.com', '123111111', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(2, 'Bob Taylor', 'Cashier', 'bob@example.com', '223222222', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(3, 'Charlie Brown', 'Stock Keeper', 'charlie@example.com', '323333333', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(4, 'David Green', 'Sales Rep', 'david@example.com', '423444444', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(5, 'Eva White', 'Accountant', 'eva@example.com', '523555555', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(6, 'Frank Black', 'Delivery', 'frank@example.com', '623666666', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(7, 'Grace Lee', 'Customer Support', 'grace@example.com', '723777777', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(8, 'Hank Hill', 'Warehouse Manager', 'hank@example.com', '823888888', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(9, 'Isabel Cruz', 'Logistics', 'isabel@example.com', '923999999', '2025-04-21 00:55:20', '2025-04-21 00:55:20'),
(10, 'Jackie Chan', 'Security', 'jackie@example.com', '1010101010', '2025-04-21 00:55:20', '2025-04-21 00:55:20');

-- store_categories
INSERT INTO `store_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Fish', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(2, 'Shellfish', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(3, 'Crustaceans', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(4, 'Mollusks', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(5, 'Seaweed', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(6, 'Squid/Octopus', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(7, 'Processed', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(8, 'Frozen', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(9, 'Freshwater', '2025-04-21 00:54:45', '2025-04-21 00:54:45'),
(10, 'Other', '2025-04-21 00:54:45', '2025-04-21 00:54:45');

-- store_suppliers
INSERT INTO `store_suppliers` (`id`, `name`, `contact_info`, `created_at`, `updated_at`) VALUES
(1, 'Ocean Fresh Co.', 'oceanfresh@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(2, 'Marine Traders Ltd.', 'marine@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(3, 'Deep Sea Foods', 'deepsea@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(4, 'Global Seafood', 'global@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(5, 'Coastal Catchers', 'coastal@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(6, 'Bluewater Supplies', 'bluewater@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(7, 'Aqua Harvesters', 'aqua@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(8, 'Northern Fish Inc.', 'northern@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(9, 'Seaside Partners', 'seaside@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08'),
(10, 'Pacific Seafoods', 'pacific@example.com', '2025-04-21 00:55:08', '2025-04-21 00:55:08');

-- store_products
INSERT INTO `store_products` (`id`, `name`, `description`, `price`, `category_id`, `supplier_id`, `created_at`, `updated_at`) VALUES
(1, 'Salmon Fillet', 'Fresh Atlantic salmon fillet', 250.00, 1, 1, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(2, 'Tuna Steak', 'High-quality tuna steak', 300.00, 1, 2, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(3, 'Shrimp (Large)', 'Large-sized shrimp', 180.00, 3, 3, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(4, 'Blue Crab', 'Fresh blue crab', 220.00, 3, 4, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(5, 'Squid Rings', 'Cleaned squid rings', 150.00, 6, 5, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(6, 'Mussels', 'Fresh mussels', 90.00, 2, 6, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(7, 'Dried Seaweed', 'Premium seaweed sheets', 50.00, 5, 7, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(8, 'Frozen Scallops', 'Frozen scallops (500g)', 200.00, 8, 8, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(9, 'Tilapia Fillet', 'Freshwater tilapia fillet', 120.00, 9, 9, '2025-04-21 00:55:10', '2025-04-21 00:55:10'),
(10, 'Canned Tuna', 'Canned tuna in brine', 80.00, 7, 10, '2025-04-21 00:55:10', '2025-04-21 00:55:10');

-- inventory_stocks
INSERT INTO `inventory_stocks` (`id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 50, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(2, 2, 40, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(3, 3, 100, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(4, 4, 70, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(5, 5, 60, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(6, 6, 80, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(7, 7, 150, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(8, 8, 30, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(9, 9, 90, '2025-04-21 00:55:12', '2025-04-21 00:55:12'),
(10, 10, 120, '2025-04-21 00:55:12', '2025-04-21 00:55:12');

-- inventory_stock_movements
INSERT INTO `inventory_stock_movements` (`id`, `product_id`, `movement_date`, `change_quantity`, `note`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-04-21 00:55:13', 50, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(2, 2, '2025-04-21 00:55:13', 40, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(3, 3, '2025-04-21 00:55:13', 100, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(4, 4, '2025-04-21 00:55:13', 70, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(5, 5, '2025-04-21 00:55:13', 60, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(6, 6, '2025-04-21 00:55:13', 80, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(7, 7, '2025-04-21 00:55:13', 150, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(8, 8, '2025-04-21 00:55:13', 30, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(9, 9, '2025-04-21 00:55:13', 90, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13'),
(10, 10, '2025-04-21 00:55:13', 120, 'Initial stock', '2025-04-21 00:55:13', '2025-04-21 00:55:13');

-- sales_customers
INSERT INTO `sales_customers` (`id`, `name`, `email`, `phone`, `created_at`, `updated_at`) VALUES
(1, 'John Doe', 'john@example.com', '123456789', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(2, 'Jane Smith', 'jane@example.com', '987654321', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(3, 'Mark Lee', 'mark@example.com', '1122334455', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(4, 'Sara Kim', 'sara@example.com', '2233445566', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(5, 'Tom Hanks', 'tom@example.com', '3344556677', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(6, 'Lisa Ray', 'lisa@example.com', '4455667788', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(7, 'Peter Wong', 'peter@example.com', '5566778899', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(8, 'Emily Clark', 'emily@example.com', '6677889900', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(9, 'Chris Evans', 'chris@example.com', '7788990011', '2025-04-21 00:55:15', '2025-04-21 00:55:15'),
(10, 'Anna Belle', 'anna@example.com', '8899001122', '2025-04-21 00:55:15', '2025-04-21 00:55:15');

-- sales_orders
INSERT INTO `sales_orders` (`id`, `customer_id`, `order_date`, `total_amount`, `created_at`, `updated_at`) VALUES
(1, 1, '2025-04-21 00:55:17', 750.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(2, 2, '2025-04-21 00:55:17', 450.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(3, 3, '2025-04-21 00:55:17', 1200.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(4, 4, '2025-04-21 00:55:17', 300.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(5, 5, '2025-04-21 00:55:17', 680.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(6, 6, '2025-04-21 00:55:17', 900.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(7, 7, '2025-04-21 00:55:17', 450.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(8, 8, '2025-04-21 00:55:17', 520.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(9, 9, '2025-04-21 00:55:17', 810.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17'),
(10, 10, '2025-04-21 00:55:17', 1100.00, '2025-04-21 00:55:17', '2025-04-21 00:55:17');

-- sales_order_items
INSERT INTO `sales_order_items` (`id`, `order_id`, `product_id`, `quantity`, `unit_price`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, 250.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(2, 1, 3, 1, 180.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(3, 2, 5, 3, 150.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(4, 3, 2, 2, 300.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(5, 3, 4, 1, 220.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(6, 4, 7, 4, 50.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(7, 5, 8, 2, 200.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(8, 6, 3, 5, 180.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(9, 7, 10, 6, 80.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18'),
(10, 8, 9, 4, 120.00, '2025-04-21 00:55:18', '2025-04-21 00:55:18');

SET FOREIGN_KEY_CHECKS = 1;