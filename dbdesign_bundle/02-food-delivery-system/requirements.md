# Food Delivery System — Requirements

## Overview
Intermediate-level relational database design for a food delivery platform.

## Required tables
- **Customers:** ID (PK), full name, unique email/phone, delivery address, Active/Blocked status, joined date.
- **Restaurants:** ID (PK), name, city/area, cuisine type, rating (0–5), Open/Closed/Suspended status.
- **Menu_Items:** ID (PK), restaurant FK, item name, category, price > 0, Available/Out of Stock status.
- **Riders:** ID (PK), name, unique phone, vehicle type (Bike/Bicycle/Car), Available/On Delivery/Offline status.
- **Orders:** ID (PK), customer FK, restaurant FK, nullable rider FK, order/delivery timestamps, total amount, order status.
- **Order_Items:** ID (PK), order FK, menu item FK, quantity >= 1, unit price at order time.
- **Payments:** ID (PK), unique order FK, method, amount, nullable payment date, payment status.

## Relationships
- Customer 1:N Orders.
- Restaurant 1:N Menu_Items and 1:N Orders.
- Rider 1:N Orders; rider assignment is optional (NULL).
- Order 1:N Order_Items.
- Orders and Menu_Items are M:N through Order_Items.
- Order 1:0..1 Payment.

## Business rules
Unique customer/rider phone; rating between 0 and 5; unique (order_id, menu_item_id); payment.order_id unique; store historical unit price in Order_Items; enforce valid status values.
