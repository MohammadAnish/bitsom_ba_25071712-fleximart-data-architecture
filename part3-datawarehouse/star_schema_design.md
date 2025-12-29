# Star Schema Design Documentation

## Section 1: Schema Overview

### FACT TABLE: fact_sales
**Grain:** One row per product per order line item  
**Business Process:** Sales transactions

**Measures (Numeric Facts):**
- `quantity_sold`: Number of units sold in this transaction
- `unit_price`: Price per unit at the time of sale
- `discount_amount`: Discount applied to this line item
- `total_amount`: Final amount for this line item (quantity × unit_price - discount)

**Foreign Keys:**
- `date_key` → dim_date (When the sale occurred)
- `product_key` → dim_product (Which product was sold)
- `customer_key` → dim_customer (Who purchased the product)

---

### DIMENSION TABLE: dim_date
**Purpose:** Date dimension for time-based analysis  
**Type:** Conformed dimension (can be shared across multiple fact tables)

**Attributes:**
- `date_key` (PK): Surrogate key in integer format YYYYMMDD (e.g., 20240115)
- `full_date`: Actual date value (2024-01-15)
- `day_of_week`: Name of the day (Monday, Tuesday, etc.)
- `day_of_month`: Day number in the month (1-31)
- `month`: Month number (1-12)
- `month_name`: Name of the month (January, February, etc.)
- `quarter`: Quarter designation (Q1, Q2, Q3, Q4)
- `year`: Four-digit year (2024)
- `is_weekend`: Boolean flag indicating if the day is Saturday or Sunday

**Analysis Support:** Enables drill-down from year → quarter → month → day

---

### DIMENSION TABLE: dim_product
**Purpose:** Product dimension for product-level analysis  
**Type:** Slowly Changing Dimension Type 1 (overwrites old values)

**Attributes:**
- `product_key` (PK): Surrogate key (auto-incrementing integer)
- `product_id`: Natural key from source system (e.g., P001)
- `product_name`: Name of the product
- `category`: Product category (Electronics, Fashion, etc.)
- `subcategory`: More specific product classification
- `unit_price`: Current base price of the product

**Analysis Support:** Enables product hierarchy analysis (Category → Subcategory → Product)

---

### DIMENSION TABLE: dim_customer
**Purpose:** Customer dimension for customer segmentation and analysis  
**Type:** Slowly Changing Dimension Type 1

**Attributes:**
- `customer_key` (PK): Surrogate key (auto-incrementing integer)
- `customer_id`: Natural key from source system (e.g., C001)
- `customer_name`: Full name of the customer
- `city`: Customer's city
- `state`: Customer's state
- `customer_segment`: Business classification (High Value, Medium Value, Low Value)

**Analysis Support:** Enables geographic analysis (State → City) and customer segmentation analysis

---

## Section 2: Design Decisions

### Granularity Choice
The star schema uses transaction line-item level as the grain, meaning each row in fact_sales represents one product in one order. This granularity was chosen because it provides the most detailed level of analysis while maintaining reasonable table size. It allows us to analyze individual product performance, customer purchasing patterns, and detailed sales trends. A higher-level granularity (such as order-level) would lose product-specific details, while a lower-level granularity is not meaningful in this business context.

### Surrogate Keys vs Natural Keys
The design uses surrogate keys (auto-incrementing integers) as primary keys in all dimension tables instead of natural keys (like customer_id, product_id). This decision provides several benefits: surrogate keys are smaller and more efficient for joins, they provide consistency across the data warehouse, they handle source system changes gracefully (if a source system changes its ID format, the warehouse is unaffected), and they simplify handling of slowly changing dimensions. Natural keys are still retained in dimension tables for lookup and integration purposes, but they are not used as primary keys.

### Support for Drill-Down and Roll-Up
This star schema design inherently supports OLAP operations. Drill-down is supported through dimensional hierarchies: the date dimension allows drilling from Year → Quarter → Month → Day, the product dimension enables drilling from Category → Subcategory → Product, and the customer dimension supports geographic drilling from State → City. Roll-up operations work in reverse, aggregating detailed data to higher levels. The additive nature of the numeric measures (quantity_sold, total_amount) makes these aggregations mathematically valid and meaningful for business analysis.

---

## Section 3: Sample Data Flow

### Example Transaction Flow

**Source Transaction (from OLTP system):**
```
Order ID: 101
Customer: John Doe (C005)
Product: Samsung Galaxy S21 (P001)
Quantity: 2
Unit Price: ₹50,000
Order Date: 2024-01-15
Total: ₹100,000
```

**Transformed into Data Warehouse:**

**fact_sales:**
```
{
  sale_key: 1,
  date_key: 20240115,
  product_key: 5,
  customer_key: 12,
  quantity_sold: 2,
  unit_price: 50000.00,
  discount_amount: 0.00,
  total_amount: 100000.00
}
```

**dim_date (referenced by date_key: 20240115):**
```
{
  date_key: 20240115,
  full_date: '2024-01-15',
  day_of_week: 'Monday',
  day_of_month: 15,
  month: 1,
  month_name: 'January',
  quarter: 'Q1',
  year: 2024,
  is_weekend: false
}
```

**dim_product (referenced by product_key: 5):**
```
{
  product_key: 5,
  product_id: 'P001',
  product_name: 'Samsung Galaxy S21',
  category: 'Electronics',
  subcategory: 'Smartphones',
  unit_price: 50000.00
}
```

**dim_customer (referenced by customer_key: 12):**
```
{
  customer_key: 12,
  customer_id: 'C005',
  customer_name: 'John Doe',
  city: 'Mumbai',
  state: 'Maharashtra',
  customer_segment: 'High Value'
}
```

### Benefits of This Structure
This dimensional model allows analysts to easily query: "Show me total sales by product category for Q1 2024" or "What is the average transaction value for High Value customers in Mumbai?" The star schema's denormalized structure eliminates complex joins and provides fast query performance for analytical workloads.