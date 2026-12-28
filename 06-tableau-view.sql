USE little_lemon_capstone;
CREATE OR REPLACE VIEW TableauOrderAnalysis AS
SELECT l.RowNumber, o.OrderID, o.OrderDate, m.Cuisine, m.MenuName,
       i.CourseName, i.StarterName, i.DesertName,
       l.Quantity, l.Cost, l.Sales, l.Discount, l.DeliveryCost
FROM OrderLines l
JOIN Orders o ON o.OrderID=l.OrderID
JOIN Menus m ON m.MenuID=o.MenuID
JOIN MenuItems i ON i.MenuItemsID=m.MenuItemsID
WHERE o.OrderID <> 'DEMO-ORDER-5';
