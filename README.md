# Exercise: Clean Up the Bakery's Names (MySQL)

Exercise code for the lesson **Exercise: Clean Up the Bakery's Names (MySQL)** in MySQL Standards: Naming Conventions on [ask-codey.com](https://www.ask-codey.com).

Maple Street Bakery's order database works, but its names were written in a hurry: capitals, a reserved word, a hyphen, prefixes and abbreviations. You'll rename every table, column, key, index and view in `bakery.sql` to the bakery's naming standard, and `check.sql` tells you when every name is right.

## Before you start

You need a MySQL server you can sign in to, with a login that can create a database, and a way to run a `.sql` file: **MySQL Workbench**, or the **mysql** command-line client. Running `bakery.sql` deletes and rebuilds only the `maple_street_bakery` database.

## What's here

- `bakery.sql`: builds the bakery's database: three tables, their keys, one index, one view and a few rows. Every name in it breaks the standard. For you to finish.
- `check.sql`: reads the database `bakery.sql` built and checks every name. Ready to use; you don't need to change it.

## The standard

Every name in the finished `bakery.sql` follows these rules, from the course's lessons:

1. **Lowercase snake_case:** lowercase letters, digits and `_` only, starting with a letter. No name needs backticks.
2. **Tables are singular, with no prefix** such as `tbl_`. A table of orders is `customer_order`, because ORDER is a reserved word.
3. **A table's key is the table's name plus `_id`.** A column that points to another table's key has that key's name.
4. **Whole words, no abbreviations.**
5. **A true-or-false column starts with `is_`.**
6. **Keys and indexes:** a foreign key is `fk_`, the table, then the table it points to; a unique key is `uq_`, the table, then the column; an index is `idx_`, the table, then the column.
7. **A view** is named for what makes its rows special, then the table they come from.

Here is every name to change, with the words to build its new name from:

| In `bakery.sql` now | What it is | Its words |
|---|---|---|
| `Customers` | The table of customers | customer |
| `CustID` (in `Customers`) | The customer table's key | (rule 3) |
| `FirstName` | The customer's first name | first name |
| `` `E-mail` `` | The customer's email address | email (one word) |
| `LastUpdate` | When the row last changed | last update |
| `` `Order` `` | The table of orders | customer order |
| `OrderID` (in `` `Order` ``) | The order table's key | (rule 3) |
| `CustID` (in `` `Order` ``) | The customer who placed the order | (rule 3) |
| `Paid` | Whether the order is paid | paid (rule 5) |
| `tbl_OrderLines` | The table of order lines | order line |
| `LineID` | The order line table's key | (rule 3) |
| `OrderID` (in `tbl_OrderLines`) | The order the line belongs to | (rule 3) |
| `Product` | The product | product |
| `Qty` | How many | quantity |
| `UnitPrice` | The price of one | unit price |
| `CustomerEmailIndex` | The unique key on the customer email | (rule 6) |
| `FK1` | The foreign key from orders to customers | (rule 6) |
| `FK2` | The foreign key from order lines to orders | (rule 6) |
| `ix1` | The index on order line products | (rule 6) |
| `vw_Unpaid` | The view of orders that aren't paid | unpaid, customer order (rule 7) |

Every place a name is used changes with it: the `REFERENCES` lines, the view's query, the `INSERT` column lists and the last `SELECT`.

## Run it

**In MySQL Workbench:** connect to your server, choose **File > Open SQL Script**, open `bakery.sql`, and click the lightning bolt (**Execute**). Then open `check.sql` the same way and execute it.

**With the mysql client** (in PowerShell or Command Prompt, from this folder), with your own login name in place of `your_login`. It asks for your password:

```text
mysql -u your_login -p -e "source bakery.sql"
mysql -u your_login -p -e "source check.sql"
```

## Check your work

`check.sql` shows two results:

1. **Every name that breaks the standard.** Done: this list is empty.
2. **Twenty-three checks**, one for each name the bakery expects, each `PASS` or `FAIL`. Done: every one says `PASS`.

At first every check says `FAIL`: that's expected. Each name you fix turns its check to `PASS`. Run `bakery.sql` again after every change, then `check.sql`.

If `bakery.sql` reports an error, a name is probably still used somewhere with its old spelling: the error names the table or column MySQL couldn't find.

## Tips

- Rename one table at a time, with all of its columns, keys and every place it's used, then run both scripts.
- Your editor's Find (Ctrl+F) shows every place an old name appears.
- Read each new key and index name aloud: `fk_order_line_customer_order` reads as *a foreign key from order line to customer order*.

## Hand it in

When it works, push your solution to a public repo of your own on GitHub, then paste that repo's address into **Submit your exercise** on the lesson page at [ask-codey.com](https://www.ask-codey.com). That's what completes the lesson. The lesson page shows the Git commands, step by step.
