Create Table orders (
    order_id INT,
    user_id INT,
    product_id INT,
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    order_date DATE,
    payment_method VARCHAR(20)
  );
  
INSERT INTO orders (order_id, user_id, product_id, category, price, quantity, order_date, payment_method) VALUES
(1, 101, 5001, 'Electronics', 25000, 1, '2023-01-05', 'Card'),
(2, 102, 5002, 'Clothing', 4000, 2, '2023-01-07', 'Cash'),
(3, 103, 5003, 'Books', 1200, 3, '2023-01-10', 'Card'),
(4, 101, 5004, 'Clothing', 3000, 1, '2023-02-02', 'Card'),
(5, 104, 5005, 'Electronics', 18000, 1, '2023-02-15', 'Cash'),
(6, 105, 5006, 'Groceries', 500, 10, '2023-03-01', 'Card'),
(7, 102, 5007, 'Books', 2000, 1, '2023-03-12', 'Card'),
(8, 106, 5008, 'Electronics', 45000, 1, '2023-03-20', 'Card'),
(9, 107, 5009, 'Clothing', 2500, 4, '2023-04-02', 'Cash'),
(10, 103, 5010, 'Groceries', 700, 5, '2023-04-10', 'Card'),
(11, 108, 5011, 'Electronics', 32000, 2, '2023-04-15', 'Card'),
(12, 109, 5012, 'Books', 1500, 2, '2023-04-20', 'Cash'),
(13, 110, 5013, 'Clothing', 5000, 1, '2023-05-01', 'Card'),
(14, 101, 5014, 'Groceries', 800, 8, '2023-05-07', 'Cash'),
(15, 111, 5015, 'Electronics', 22000, 1, '2023-05-15', 'Card'),
(16, 112, 5016, 'Clothing', 3500, 3, '2023-05-21', 'Card'),
(17, 113, 5017, 'Books', 1000, 5, '2023-06-01', 'Cash'),
(18, 114, 5018, 'Electronics', 40000, 1, '2023-06-05', 'Card'),
(19, 115, 5019, 'Clothing', 2700, 6, '2023-06-10', 'Cash'),
(20, 102, 5020, 'Groceries', 600, 12, '2023-06-15', 'Card'),
(21, 116, 5021, 'Electronics', 15000, 1, '2023-06-20', 'Card'),
(22, 117, 5022, 'Books', 2200, 2, '2023-07-01', 'Cash'),
(23, 118, 5023, 'Clothing', 4800, 2, '2023-07-04', 'Card'),
(24, 119, 5024, 'Groceries', 900, 6, '2023-07-08', 'Card'),
(25, 120, 5025, 'Electronics', 37000, 1, '2023-07-12', 'Cash'),
(26, 121, 5026, 'Clothing', 5200, 1, '2023-07-20', 'Card'),
(27, 122, 5027, 'Books', 1800, 3, '2023-07-28', 'Card'),
(28, 123, 5028, 'Electronics', 28000, 1, '2023-08-01', 'Cash'),
(29, 124, 5029, 'Clothing', 4500, 4, '2023-08-06', 'Card'),
(30, 125, 5030, 'Groceries', 750, 7, '2023-08-10', 'Card'),
(31, 126, 5031, 'Electronics', 50000, 1, '2023-08-15', 'Card'),
(32, 127, 5032, 'Clothing', 3100, 5, '2023-08-22', 'Cash'),
(33, 128, 5033, 'Books', 1700, 2, '2023-09-01', 'Card'),
(34, 129, 5034, 'Electronics', 23000, 1, '2023-09-05', 'Card'),
(35, 130, 5035, 'Clothing', 4200, 2, '2023-09-10', 'Cash'),
(36, 131, 5036, 'Groceries', 650, 15, '2023-09-18', 'Card'),
(37, 132, 5037, 'Books', 1400, 4, '2023-09-25', 'Card'),
(38, 133, 5038, 'Electronics', 34000, 2, '2023-10-01', 'Cash'),
(39, 134, 5039, 'Clothing', 2800, 3, '2023-10-07', 'Card'),
(40, 135, 5040, 'Groceries', 550, 20, '2023-10-15', 'Card'),
(41, 136, 5041, 'Electronics', 41000, 1, '2023-10-20', 'Card'),
(42, 137, 5042, 'Books', 2000, 2, '2023-10-25', 'Cash'),
(43, 138, 5043, 'Clothing', 3900, 2, '2023-11-01', 'Card'),
(44, 139, 5044, 'Electronics', 27000, 1, '2023-11-05', 'Cash'),
(45, 140, 5045, 'Groceries', 700, 10, '2023-11-10', 'Card'),
(46, 141, 5046, 'Clothing', 4600, 2, '2023-11-15', 'Card'),
(47, 142, 5047, 'Books', 1600, 3, '2023-11-20', 'Card'),
(48, 143, 5048, 'Electronics', 39000, 1, '2023-11-25', 'Card'),
(49, 144, 5049, 'Clothing', 2500, 6, '2023-12-01', 'Cash'),
(50, 145, 5050, 'Groceries', 800, 12, '2023-12-05', 'Card');


#Ամենաշատ վաճառված ապրանքները
SELECT category, SUM(quantity) AS total_sold
From orders 
GROUP BY category
ORDER BY total_sold DESC
LIMIT 10; 

#Ամենաշատ եկամուտ բերող category ին
SELECT category ,SUM(price * quantity) AS total_revenue
FROM orders
Group by category
order by total_revenue DESC;

# Ամսական եկամուտ
select date_format(order_date, '%Y- %m') AS month,
      SUM(price * quantity) as revenue
From orders
group by month
order by month;      

#Top 10 հաճախորդ ըստ ծախսերի
SELECT user_id, SUM(price * quantity) AS total_spent
From orders
group by user_id
order by total_spent Desc
Limit 10 ;




