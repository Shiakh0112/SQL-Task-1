# E-Commerce Database Assignment

## Overview
A complete SQL database system for managing an e-commerce platform with customers, orders, products, and order items.

## Database Structure

### Tables
- **customers**: Customer information (id, name, email, address)
- **orders**: Order records (id, customer_id, order_date, total_amount)
- **products**: Product catalog (id, name, price, description, discount)
- **order_items**: Normalized order details (id, order_id, product_id, quantity, price)

## Setup Instructions

1. Open MySQL command line or MySQL Workbench
2. Run the SQL file:
   ```bash
   mysql -u root -p < ecommerce.sql
   ```
   Or execute the file directly in your MySQL client

## Queries Included

1. **Customers with recent orders**: Find customers who ordered in last 30 days
2. **Customer spending**: Total amount spent by each customer
3. **Update product price**: Change Product C price to 45.00
4. **Add discount column**: Alter products table structure
5. **Top products**: Get 3 highest-priced products
6. **Product customers**: Find customers who ordered Product A
7. **Order details**: Join orders with customer information
8. **High-value orders**: Orders with total > 150.00
9. **Database normalization**: Create order_items table for proper structure
10. **Average order value**: Calculate average of all orders

## Sample Data
- 5 customers
- 5 products
- 7 orders
- 12 order items

## How to Use
Execute the entire `ecommerce.sql` file to create the database, tables, insert data, and run all queries automatically.
