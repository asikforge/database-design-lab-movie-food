-- Food Delivery System (PostgreSQL)
CREATE TYPE customer_status AS ENUM ('Active','Blocked');
CREATE TYPE restaurant_status AS ENUM ('Open','Closed','Suspended');
CREATE TYPE menu_item_status AS ENUM ('Available','Out of Stock');
CREATE TYPE vehicle_type AS ENUM ('Bike','Bicycle','Car');
CREATE TYPE rider_status AS ENUM ('Available','On Delivery','Offline');
CREATE TYPE order_status AS ENUM ('Placed','Preparing','On The Way','Delivered','Cancelled');
CREATE TYPE payment_method AS ENUM ('Cash','Card','Mobile Banking');
CREATE TYPE payment_status AS ENUM ('Pending','Paid','Failed','Refunded');

CREATE TABLE customers (
  customer_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  full_name VARCHAR(150) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(30) NOT NULL UNIQUE,
  delivery_address TEXT NOT NULL,
  account_status customer_status NOT NULL DEFAULT 'Active',
  joined_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE restaurants (
  restaurant_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  restaurant_name VARCHAR(180) NOT NULL,
  city_area VARCHAR(150) NOT NULL,
  cuisine_type VARCHAR(100) NOT NULL,
  average_rating NUMERIC(2,1) NOT NULL DEFAULT 0 CHECK (average_rating BETWEEN 0 AND 5),
  restaurant_status restaurant_status NOT NULL DEFAULT 'Open'
);

CREATE TABLE menu_items (
  menu_item_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  restaurant_id BIGINT NOT NULL REFERENCES restaurants(restaurant_id) ON DELETE RESTRICT,
  item_name VARCHAR(180) NOT NULL,
  category VARCHAR(100) NOT NULL,
  price NUMERIC(10,2) NOT NULL CHECK (price > 0),
  availability_status menu_item_status NOT NULL DEFAULT 'Available',
  UNIQUE (restaurant_id,item_name)
);

CREATE TABLE riders (
  rider_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  rider_name VARCHAR(150) NOT NULL,
  phone VARCHAR(30) NOT NULL UNIQUE,
  vehicle vehicle_type NOT NULL,
  rider_status rider_status NOT NULL DEFAULT 'Available'
);

CREATE TABLE orders (
  order_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
  restaurant_id BIGINT NOT NULL REFERENCES restaurants(restaurant_id) ON DELETE RESTRICT,
  rider_id BIGINT REFERENCES riders(rider_id) ON DELETE SET NULL,
  order_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  delivery_date TIMESTAMPTZ,
  total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
  order_status order_status NOT NULL DEFAULT 'Placed',
  CHECK (delivery_date IS NULL OR delivery_date >= order_date)
);

CREATE TABLE order_items (
  order_item_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
  menu_item_id BIGINT NOT NULL REFERENCES menu_items(menu_item_id) ON DELETE RESTRICT,
  quantity INT NOT NULL CHECK (quantity >= 1),
  unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0),
  UNIQUE (order_id,menu_item_id)
);

CREATE TABLE payments (
  payment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id BIGINT NOT NULL UNIQUE REFERENCES orders(order_id) ON DELETE RESTRICT,
  method payment_method NOT NULL,
  paid_amount NUMERIC(12,2) NOT NULL CHECK (paid_amount >= 0),
  payment_date TIMESTAMPTZ,
  payment_status payment_status NOT NULL DEFAULT 'Pending',
  CHECK ((payment_status = 'Paid' AND payment_date IS NOT NULL)
      OR (payment_status <> 'Paid' AND payment_date IS NULL))
);

CREATE INDEX idx_menu_items_restaurant_id ON menu_items(restaurant_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_restaurant_id ON orders(restaurant_id);
CREATE INDEX idx_orders_rider_id ON orders(rider_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_menu_item_id ON order_items(menu_item_id);
