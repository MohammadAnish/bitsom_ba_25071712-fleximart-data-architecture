# Database Schema Documentation

## 1. Entity-Relationship Description

### ENTITY: customers
**Purpose:** Stores customer information for all registered users of FlexiMart

**Attributes:**
- `customer_id` (INT, Primary Key, Auto-increment): Unique identifier for each customer
- `first_name` (VARCHAR(50), NOT NULL): Customer's first name
- `last_name` (VARCHAR(50), NOT NULL): Customer's last name
- `email` (VARCHAR(100), UNIQUE, NOT NULL): Customer's email address (used for login and communication)
- `phone` (VARCHAR(20)): Customer's contact phone number
- `city` (VARCHAR(50)): Customer's city of residence
- `registration_date` (DATE): Date when customer registered on the platform

**Relationships:**
- One customer can place MANY orders (1:M relationship with orders table)

---

### ENTITY: products
**Purpose:** Stores product catalog information including pricing and inventory

**Attributes:**
- `product_id` (INT, Primary Key, Auto-increment): Unique identifier for each product
- `product_name` (VARCHAR(100), NOT NULL): Name of the product
- `category` (VARCHAR(50), NOT NULL): Product category (e.g., Electronics, Fashion)
- `price` (DECIMAL(10,2), NOT NULL): Current selling price of the product
- `stock_quantity` (INT, DEFAULT 0): Available inventory count

**Relationships:**
- One product can appear in MANY order items (1:M relationship with order_items table)

---

### ENTITY: orders
**Purpose:** Stores order header information including customer, date, and total amount

**Attributes:**
- `order_id` (INT, Primary Key, Auto-increment): Unique identifier for each order
- `customer_id` (INT, NOT NULL, Foreign Key): References the customer who placed the order
- `order_date` (DATE, NOT NULL): Date when the order was placed
- `total_amount` (DECIMAL(10,2), NOT NULL): Total amount of the entire order
- `status` (VARCHAR(20), DEFAULT 'Pending'): Current status of the order (Pending, Completed, Cancelled)

**Relationships:**
- Each order belongs to ONE customer (M:1 relationship with customers table)
- One order can contain MANY order items (1:M relationship with order_items table)

---

### ENTITY: order_items
**Purpose:** Stores line-item details for each product in an order

**Attributes:**
- `order_item_id` (INT, Primary Key, Auto-increment): Unique identifier for each order line item
- `order_id` (INT, NOT NULL, Foreign Key): References the order this item belongs to
- `product_id` (INT, NOT NULL, Foreign Key): References the product being ordered
- `quantity` (INT, NOT NULL): Number of units ordered
- `unit_price` (DECIMAL(10,2), NOT NULL): Price per unit at the time of order
- `subtotal` (DECIMAL(10,2), NOT NULL): Total for this line item (quantity × unit_price)

**Relationships:**
- Each order item belongs to ONE order (M:1 relationship with orders table)
- Each order item references ONE product (M:1 relationship with products table)

---

## 2. Normalization Explanation

This database design follows Third Normal Form (3NF) principles, ensuring data integrity and eliminating redundancy.

**First Normal Form (1NF) Compliance:**
The design satisfies 1NF as all tables have atomic values (no repeating groups or arrays). Each attribute contains only single, indivisible values. For example, customer names are split into first_name and last_name, and order information is not stored as comma-separated values.

**Second Normal Form (2NF) Compliance:**
The design satisfies 2NF as all non-key attributes are fully functionally dependent on the entire primary key. In the order_items table, attributes like quantity, unit_price, and subtotal depend on the complete primary key (order_item_id), not just part of it. There are no partial dependencies.

**Third Normal Form (3NF) Compliance:**
The design satisfies 3NF as there are no transitive dependencies. No non-key attribute depends on another non-key attribute. For example:
- Customer information (name, email, city) is stored only in the customers table
- Product information (name, category, price) is stored only in the products table
- Order items reference customer_id and product_id through foreign keys rather than duplicating customer names or product names

**Functional Dependencies:**
- customers: customer_id → first_name, last_name, email, phone, city, registration_date
- products: product_id → product_name, category, price, stock_quantity
- orders: order_id → customer_id, order_date, total_amount, status
- order_items: order_item_id → order_id, product_id, quantity, unit_price, subtotal

**Anomaly Prevention:**

*Update Anomaly Avoided:* If a customer changes their email address, we only update one row in the customers table. Without normalization, we would need to update every order record containing that customer's information.

*Insert Anomaly Avoided:* We can add a new product to the products table without requiring an order to exist. In a denormalized design, we couldn't add a product until someone ordered it.

*Delete Anomaly Avoided:* If we delete an order, the customer information remains in the customers table. In a denormalized design, deleting the last order for a customer might inadvertently delete all customer information.

---

## 3. Sample Data Representation

### Sample Customers Table

| customer_id | first_name | last_name | email | phone | city | registration_date |
|-------------|------------|-----------|-------|-------|------|-------------------|
| 1 | Rahul | Sharma | rahul.sharma@gmail.com | +91-9876543210 | Bangalore | 2023-01-15 |
| 2 | Priya | Patel | priya.patel@yahoo.com | +91-9988776655 | Mumbai | 2023-02-20 |
| 3 | Amit | Kumar | amit.kumar@gmail.com | +91-9765432109 | Delhi | 2023-03-10 |

### Sample Products Table

| product_id | product_name | category | price | stock_quantity |
|------------|--------------|----------|-------|----------------|
| 1 | Samsung Galaxy S21 | Electronics | 45999.00 | 150 |
| 2 | Nike Running Shoes | Fashion | 3499.00 | 80 |
| 3 | Sony Headphones | Electronics | 1999.00 | 200 |

### Sample Orders Table

| order_id | customer_id | order_date | total_amount | status |
|----------|-------------|------------|--------------|---------|
| 1 | 1 | 2024-01-15 | 45999.00 | Completed |
| 2 | 2 | 2024-01-16 | 5998.00 | Completed |
| 3 | 3 | 2024-01-15 | 52999.00 | Completed |

### Sample Order Items Table

| order_item_id | order_id | product_id | quantity | unit_price | subtotal |
|---------------|----------|------------|----------|------------|----------|
| 1 | 1 | 1 | 1 | 45999.00 | 45999.00 |
| 2 | 2 | 2 | 2 | 2999.00 | 5998.00 |
| 3 | 3 | 1 | 1 | 52999.00 | 52999.00 |