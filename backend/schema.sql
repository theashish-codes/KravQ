CREATE TABLE users (
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE NOT NULL,
    phone       VARCHAR(15) UNIQUE NOT NULL,
    password_hash  VARCHAR(255) NOT NULL,
    role            VARCHAR(20) NOT NULL
                    CHECK (role IN ('CUSTOMER', 'OWNER','RIDER')),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE restaurants (
    id      SERIAL PRIMARY KEY,
    owner_id    INTEGER REFERENCES users(id) NOT NULL,
    name        VARCHAR(150) NOT NULL, 
    description VARCHAR(500),
    address     VARCHAR(255) NOT NULL,
    latitude    DECIMAL(9,6) NOT NULL,
    longitude   DECIMAL(9,6) NOT NULL,
    phone       VARCHAR(15) UNIQUE NOT NULL,
    is_active    BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP    
);

CREATE TABLE menu_items (
    id        SERIAL PRIMARY KEY,
    restaurant_id   INTEGER REFERENCES restaurants(id) NOT NULL,
    name        VARCHAR(150) NOT NULL,
    description VARCHAR(500),
    price       NUMERIC (10, 2) NOT NULL 
                CHECK (price >= 0),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    id        SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES users(id) NOT NULL,
    restaurant_id INTEGER REFERENCES restaurants(id) NOT NULL,
    rider_id INTEGER REFERENCES users(id),
    total_amount NUMERIC (10, 2) NOT NULL 
                CHECK (total_amount >= 0),
    delivery_address VARCHAR(255) NOT NULL,
    delivery_latitude DECIMAL(9,6) NOT NULL,
    delivery_longitude DECIMAL(9,6) NOT NULL,

    status      VARCHAR(20) NOT NULL DEFAULT 'PENDING'
                CHECK (status IN ('PENDING', 'CONFIRMED', 'PREPARING', 'OUT_FOR_DELIVERY', 'DELIVERED', 'CANCELLED')),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE order_items (
    id        SERIAL PRIMARY KEY,
    order_id  INTEGER REFERENCES orders(id) NOT NULL,
    menu_item_id INTEGER REFERENCES menu_items(id) NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    quantity  INTEGER NOT NULL 
                CHECK (quantity > 0),
    unit_price     NUMERIC (10, 2) NOT NULL 
                CHECK (unit_price >= 0),
    subtotal       NUMERIC (10, 2) NOT NULL 
                CHECK (subtotal >= 0),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, menu_item_id)
);

CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_restaurant ON orders(restaurant_id);
CREATE INDEX idx_orders_rider ON orders(rider_id);
CREATE INDEX idx_menu_items_restaurant ON menu_items(restaurant_id);