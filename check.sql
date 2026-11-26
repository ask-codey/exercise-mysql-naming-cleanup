-- check.sql: checks the database your bakery.sql built against Maple Street Bakery's naming standard.
-- Run it after bakery.sql. It only reads; it changes nothing. You don't need to change this file.
--
-- It shows two results:
--   1. Every name that breaks the standard (lowercase snake_case). Done: this list is empty.
--   2. Twenty-three checks, one per name the bakery expects, each PASS or FAIL. Done: every one says PASS.

USE maple_street_bakery;

-- 1. Names that break the standard: a name must start with a lowercase letter and hold only lowercase letters,
--    digits and underscores. This is the check query from "Checking Names in MySQL", extended to keys and indexes.
--    (On Windows, MySQL stores table names in lowercase, so a table named in capitals may pass here;
--    the checks in part 2 still catch it.)
SELECT 'table or view' AS kind, TABLE_NAME AS name
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND NOT REGEXP_LIKE(TABLE_NAME, '^[a-z][a-z0-9_]*$', 'c')
UNION
SELECT 'column', CONCAT(TABLE_NAME, '.', COLUMN_NAME)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND NOT REGEXP_LIKE(COLUMN_NAME, '^[a-z][a-z0-9_]*$', 'c')
UNION
SELECT 'key', CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
  AND CONSTRAINT_TYPE <> 'PRIMARY KEY'
  AND NOT REGEXP_LIKE(CONSTRAINT_NAME, '^[a-z][a-z0-9_]*$', 'c')
UNION
SELECT 'index', INDEX_NAME
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
  AND INDEX_NAME <> 'PRIMARY'
  AND NOT REGEXP_LIKE(INDEX_NAME, '^[a-z][a-z0-9_]*$', 'c')
ORDER BY kind, name;

-- 2. The names the bakery expects, one check each.
SELECT check_number, what, IF(found, 'PASS', 'FAIL') AS result
FROM (
    SELECT 1 AS check_number, 'The table of customers' AS what,
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_TYPE = 'BASE TABLE' AND TABLE_NAME = 'customer') AS found
    UNION ALL SELECT 2, 'The customer table: its key',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'customer_id')
    UNION ALL SELECT 3, 'The customer table: first name',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'first_name')
    UNION ALL SELECT 4, 'The customer table: email',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'email')
    UNION ALL SELECT 5, 'The customer table: last update',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'last_update')
    UNION ALL SELECT 6, 'The table of orders',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_TYPE = 'BASE TABLE' AND TABLE_NAME = 'customer_order')
    UNION ALL SELECT 7, 'The order table: its key',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer_order' AND COLUMN_NAME = 'customer_order_id')
    UNION ALL SELECT 8, 'The order table: the customer who placed it',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer_order' AND COLUMN_NAME = 'customer_id')
    UNION ALL SELECT 9, 'The order table: paid or not',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer_order' AND COLUMN_NAME = 'is_paid')
    UNION ALL SELECT 10, 'The table of order lines',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_TYPE = 'BASE TABLE' AND TABLE_NAME = 'order_line')
    UNION ALL SELECT 11, 'The order line table: its key',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND COLUMN_NAME = 'order_line_id')
    UNION ALL SELECT 12, 'The order line table: the order it belongs to',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND COLUMN_NAME = 'customer_order_id')
    UNION ALL SELECT 13, 'The order line table: product',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND COLUMN_NAME = 'product')
    UNION ALL SELECT 14, 'The order line table: how many',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND COLUMN_NAME = 'quantity')
    UNION ALL SELECT 15, 'The order line table: the price of one',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND COLUMN_NAME = 'unit_price')
    UNION ALL SELECT 16, 'The unique key on the customer email',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer' AND INDEX_NAME = 'uq_customer_email' AND NON_UNIQUE = 0)
    UNION ALL SELECT 17, 'The foreign key from orders to customers',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'customer_order' AND CONSTRAINT_TYPE = 'FOREIGN KEY'
                AND CONSTRAINT_NAME = 'fk_customer_order_customer')
    UNION ALL SELECT 18, 'The foreign key from order lines to orders',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND CONSTRAINT_TYPE = 'FOREIGN KEY'
                AND CONSTRAINT_NAME = 'fk_order_line_customer_order')
    UNION ALL SELECT 19, 'The index on order line products',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'order_line' AND INDEX_NAME = 'idx_order_line_product')
    UNION ALL SELECT 20, 'The view of unpaid orders',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_TYPE = 'VIEW' AND TABLE_NAME = 'unpaid_customer_order')
    UNION ALL SELECT 21, 'The unpaid-orders view: the order''s key',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'unpaid_customer_order' AND COLUMN_NAME = 'customer_order_id')
    UNION ALL SELECT 22, 'The unpaid-orders view: the customer''s key',
        EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND TABLE_NAME = 'unpaid_customer_order' AND COLUMN_NAME = 'customer_id')
    UNION ALL SELECT 23, 'No name breaks the standard (result 1 is empty)',
        NOT EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE()
                AND NOT REGEXP_LIKE(COLUMN_NAME, '^[a-z][a-z0-9_]*$', 'c')
            UNION ALL
            SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = DATABASE()
                AND NOT REGEXP_LIKE(TABLE_NAME, '^[a-z][a-z0-9_]*$', 'c')
            UNION ALL
            SELECT 1 FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_SCHEMA = DATABASE()
                AND CONSTRAINT_TYPE <> 'PRIMARY KEY'
                AND NOT REGEXP_LIKE(CONSTRAINT_NAME, '^[a-z][a-z0-9_]*$', 'c')
            UNION ALL
            SELECT 1 FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = DATABASE()
                AND INDEX_NAME <> 'PRIMARY'
                AND NOT REGEXP_LIKE(INDEX_NAME, '^[a-z][a-z0-9_]*$', 'c'))
) AS checks
ORDER BY check_number;
