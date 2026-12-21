# Food Delivery System

An intermediate-level relational database design exercise.

## Tables
`customers`, `restaurants`, `menu_items`, `riders`, `orders`, `order_items`, and `payments`.

## Relationships
- Customers 1:N Orders.
- Restaurants 1:N Menu_Items and 1:N Orders.
- Riders 1:N Orders (nullable rider assignment).
- Orders 1:N Order_Items.
- Orders M:N Menu_Items through Order_Items.
- Orders 1:0..1 Payments.

## Important design decisions
- `order_items.unit_price` preserves the price charged at order time.
- `UNIQUE (order_id, menu_item_id)` prevents duplicate menu-item rows in one order.
- `payments.order_id UNIQUE` enforces at most one payment per order.
- `orders.rider_id` is nullable until a rider is assigned.

## Files
`requirements.md`, `erd.png`, and `schema.sql`.

## Setup
Create a PostgreSQL database, connect to it, then execute `schema.sql`.
