-- Run after mysql_query.sql if order placement fails.
-- Adds columns and table required by OrderServiceImpl.

USE `shopping-cart`;

ALTER TABLE orders
  ADD COLUMN shipping_status VARCHAR(50) DEFAULT 'ORDER_PLACED',
  ADD COLUMN tracking_location VARCHAR(100) DEFAULT 'Warehouse',
  ADD COLUMN estimated_delivery DATE NULL,
  ADD COLUMN delivery_partner VARCHAR(100) DEFAULT 'Not Assigned',
  ADD COLUMN tracking_id VARCHAR(50) NULL;

CREATE TABLE IF NOT EXISTS order_tracking (
  id INT AUTO_INCREMENT PRIMARY KEY,
  orderid VARCHAR(45) NOT NULL,
  status_update VARCHAR(50),
  current_location VARCHAR(100),
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
