-- ============================================================
-- Retail sample database schema (SQLite compatible)
-- 零售业务示例数据库 Schema
-- Practice: sales, customers, products, stores
-- ============================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id     INTEGER PRIMARY KEY,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    email           TEXT UNIQUE,
    phone           TEXT,
    city            TEXT,
    province        TEXT,
    registration_date DATE NOT NULL,
    gender          TEXT CHECK(gender IN ('M', 'F', 'Other')),
    age_group       TEXT
);

CREATE TABLE IF NOT EXISTS products (
    product_id      INTEGER PRIMARY KEY,
    product_name    TEXT NOT NULL,
    category        TEXT NOT NULL,
    subcategory     TEXT,
    brand           TEXT,
    unit_price      REAL NOT NULL CHECK(unit_price > 0),
    cost            REAL NOT NULL CHECK(cost >= 0),
    stock_quantity  INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS stores (
    store_id        INTEGER PRIMARY KEY,
    store_name      TEXT NOT NULL,
    city            TEXT NOT NULL,
    province        TEXT NOT NULL,
    store_type      TEXT CHECK(store_type IN ('旗舰店', '标准店', '社区店', '线上')),
    open_date       DATE
);

CREATE TABLE IF NOT EXISTS orders (
    order_id        INTEGER PRIMARY KEY,
    customer_id     INTEGER NOT NULL,
    store_id        INTEGER NOT NULL,
    order_date      DATE NOT NULL,
    order_status    TEXT DEFAULT '已完成' CHECK(order_status IN ('已完成', '已取消', '退货')),
    payment_method  TEXT,
    total_amount    REAL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id   INTEGER PRIMARY KEY,
    order_id        INTEGER NOT NULL,
    product_id      INTEGER NOT NULL,
    quantity        INTEGER NOT NULL CHECK(quantity > 0),
    unit_price      REAL NOT NULL,
    discount        REAL DEFAULT 0,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_date ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_orders_store ON orders(store_id);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON order_items(product_id);
CREATE INDEX IF NOT EXISTS idx_customers_city ON customers(city);
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category);

SELECT 'Schema created successfully.' AS message;
