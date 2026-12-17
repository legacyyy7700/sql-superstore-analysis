# Superstore Sales Analysis with SQL

Tools: SQLite, DB Browser for SQLite  

Dataset: Superstore Dataset by Vivek Chowdhury (Kaggle)

## Steps
- Imported 9,994 rows and cleaned the data (0 missing values, 1 duplicate removed)
- Analyzed sales and profit by sub-category and discount level

## Key findings
- 3 sub-categories lose money: Tables (-$17,725), Bookcases (-$3,473), Supplies (-$1,189)
- Profit is positive up to 20% discount and negative from 30% onwards
- Tables earn $13,276 with no discount; its losses come from discounts of 30% and above
- Discount is not the only cause: Supplies lose money with only 8% average discount

## Files
- requetes.sql: all queries with comments
- Sample - Superstore.csv: source data
