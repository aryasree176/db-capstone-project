USE little_lemon_capstone;
-- Synthetic fixtures for the rubric. The supplied order file has maximum quantity 3.
INSERT INTO Customers VALUES ('99','Test customer','','');
INSERT INTO RestaurantTables VALUES (1,2),(2,4),(3,6),(99,4);
INSERT INTO Orders VALUES ('DEMO-ORDER-5',1,'99',0.00,'2022-12-10');
INSERT INTO OrderLines VALUES (21001,'DEMO-ORDER-5',5,0,0,0,0);
