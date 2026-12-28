USE little_lemon;
SELECT COUNT(*) AS source_lines FROM order_line;
SELECT COUNT(*) AS orders FROM sales_order;
SELECT SUM(sales) AS total_sales, SUM(quantity) AS total_quantity FROM order_line;
SELECT m.cuisine, SUM(l.sales) AS sales FROM order_line l
JOIN menu_selection m ON m.selection_id=l.selection_id
GROUP BY m.cuisine ORDER BY sales DESC;
CALL GetMaxQuantity('2027-01-15 18:00:00','2027-01-15 19:30:00',NULL,@max);
SELECT @max AS largest_free_table;
