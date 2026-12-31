Database Design

Database: PostgreSQL

1. users

Stores all registered users of the application, including customers, restaurant owners and delivery riders.

Column	Type	Notes
id	SERIAL	Primary key
name	VARCHAR(100)	User's full name, NOT NULL
email	VARCHAR(255)	Unique email, NOT NULL
phone	VARCHAR(20)	Unique phone number
password_hash	VARCHAR(255)	Hashed password, NOT NULL
role	VARCHAR(20)	CUSTOMER, OWNER or RIDER, NOT NULL
created_at	TIMESTAMPTZ	Account creation , DEFAULT CURRENT_TIMESTAMPTZ
updated_at	TIMESTAMPTZ	Last update time

Primary Key: id

Foreign Keys: None

Important: Passwords must never be stored in plain text. Store a secure password hash using Argon2id or bcrypt.

2. restaurants

Stores restaurant information. Each restaurant is managed by a registered restaurant owner.

Column	Type	Notes
id	SERIAL	Primary key
owner_id	INTEGER	Foreign key referencing users(id), NOT NULL
name	VARCHAR(150)	Restaurant name, NOT NULL
description	TEXT	Restaurant description
address	TEXT	Restaurant address, NOT NULL
latitude    NUMERIC(9,6)
longitude     NUMERIC(9,6)
phone	VARCHAR(20)	Restaurant contact number
is_active	BOOLEAN	Restaurant availability, DEFAULT TRUE
created_at	TIMESTAMPTZ	Creation time, DEFAULT CURRENT_TIMESTAMPTZ
updated_at	TIMESTAMPTZ	Last update time

Primary Key: id

Foreign Keys:

owner_id REFERENCES users(id)
3. menu_items

Stores food items offered by restaurants.

Column	Type	Notes
id	SERIAL	Primary key
restaurant_id	INTEGER	Foreign key referencing restaurants(id), NOT NULL
name	VARCHAR(150)	Food item name, NOT NULL
description	TEXT	Food description
price	NUMERIC(10,2)	Current item price, NOT NULL,CHECK (PRICE>=0)
is_available	BOOLEAN	Item availability, DEFAULT TRUE
created_at	TIMESTAMPTZ	Creation time, DEFAULT CURRENT_TIMESTAMPTZ
updated_at	TIMESTAMPTZ	Last update time

Primary Key: id

Foreign Keys:

restaurant_id REFERENCES restaurants(id)
4. orders

Stores customer orders and their overall information.

Column	Type	Notes
id	SERIAL	Primary key
customer_id	INTEGER	Foreign key referencing users(id), NOT NULL
restaurant_id	INTEGER	Foreign key referencing restaurants(id), NOT NULL
rider_id	INTEGER	Foreign key referencing users(id), NULL until assigned
total_amount	NUMERIC(10,2)	Final order total, NOT NULL
delivery_address	TEXT	Delivery address snapshot, NOT NULL
delivery_latitude      NUMERIC(9,6)
delivery_longitude      NUMERIC(9,6)
status	VARCHAR(30)	PENDING, CONFIRMED, PREPARING, OUT_FOR_DELIVERY, DELIVERED or CANCELLED, NOT NULL DEFAULT'PENDING'
created_at	TIMESTAMPTZ	Order creation time, DEFAULT CURRENT_TIMESTAMPTZ
updated_at	TIMESTAMPTZ	Last update time

Primary Key: id

Foreign Keys:

customer_id REFERENCES users(id)
restaurant_id REFERENCES restaurants(id)
rider_id REFERENCES users(id)
5. order_items

Connects orders and menu items.

An order can contain multiple menu items, and a menu item can appear in multiple orders.

This table resolves the many-to-many relationship between orders and menu_items.

Column	Type	Notes
id	SERIAL	Primary key
order_id	INTEGER	Foreign key referencing orders(id), NOT NULL
menu_item_id	INTEGER	Foreign key referencing menu_items(id), NOT NULL
item_name	VARCHAR(150)	Food name snapshot at purchase time, NOT NULL
quantity	INTEGER	Number of items ordered, NOT NULL,CHECK(quantity>0)
unit_price	NUMERIC(10,2)	Price per item at purchase time, NOT NULL
subtotal	NUMERIC(10,2)	Quantity multiplied by unit_price, NOT NULL

Primary Key: id

Foreign Keys:

order_id REFERENCES orders(id)
menu_item_id REFERENCES menu_items(id)

Important: unit_price and item_name are snapshots. They preserve the original purchase information even if the restaurant changes its menu later.
UNIQUE(order_id,menu_item_id)

Database Relationships
One user can own multiple restaurants (if permitted by the application).
One restaurant can have multiple menu items.
One customer can place multiple orders.
One restaurant can receive multiple orders.
One rider can deliver multiple orders.
One order can contain multiple order_items.
One menu_item can appear in multiple order_items.
Important Design Decisions
User roles distinguish customers, owners and riders.
Passwords are stored as secure hashes, never plain text.
Foreign keys maintain relationships between tables.
order_items resolves the many-to-many relationship between orders and menu_items.
Historical item names and prices are preserved using snapshots.
Monetary values use NUMERIC rather than FLOAT to avoid floating-point precision problems.
Database constraints should enforce valid roles, positive quantities and non-negative prices.

## Indexes
- orders(customer_id)
- orders(restaurant_id)
- orders(rider_id)
- menu_items(restaurant_id)


////////////////////////////////////////////////////////////////////////////
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'public';


[{
  "table_name": "users"
}, {
  "table_name": "restaurants"
}, {
  "table_name": "menu_items"
}, {
  "table_name": "orders"
}, {
  "table_name": "order_items"
}]
