# NaijaMart Inventory Database

A basic MySQL inventory database for NaijaMart. The project creates a `products` table, loads sample Nigerian-market products, and demonstrates common inventory queries and changes.

## Requirements

- MySQL 8.0.16 or later (for enforced `CHECK` constraints)
- A MySQL client, such as the `mysql` command-line client

## Set up and run

From the project directory, run the SQL script with your MySQL account:

```sh
mysql -u your_username -p < naijamart_inventory.sql
```

Enter your password when prompted. The script creates and selects the `naijamart_db` database.

> **Warning:** Running the script drops and recreates the `products` table, inserts sample rows, then performs example updates and deletes. Do not run it against a table containing data you need to keep.

## Database structure

The `products` table contains:

| Column | Type | Constraints |
|---|---|---|
| `id` | `INT` | Primary key, auto-increment |
| `name` | `VARCHAR(100)` | Required, unique |
| `description` | `TEXT` | Required |
| `category` | `VARCHAR(100)` | Required |
| `price` | `DECIMAL(10,2)` | Required, non-negative |
| `quantity` | `INT` | Required, defaults to `0`, non-negative |
| `created_at` | `TIMESTAMP` | Required, defaults to the current timestamp |

## Examples included

The SQL script demonstrates:

- Inserting 12 sample products
- Selecting all products or chosen columns, and filtering by category, price, and stock
- Sorting products and limiting results
- Updating product prices, quantities, and categories
- Deleting a product by ID and checking the remaining records

All SQL examples are in [`naijamart_inventory.sql`](naijamart_inventory.sql). The original task description is in [`mysql_task.md`](mysql_task.md).
