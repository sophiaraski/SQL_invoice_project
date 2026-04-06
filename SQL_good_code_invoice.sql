CREATE SCHEMA project;
USE project;


CREATE TABLE CUSTOMER (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE
);
    
CREATE TABLE SUPPLIER (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(50),
    contact_info VARCHAR(250) UNIQUE
);

CREATE TABLE PRODUCT (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    market_price DECIMAL(10, 2),
    category VARCHAR(100),
    subcategory VARCHAR(100),
    stock_available INT CHECK (stock_available >= 0)
);

CREATE TABLE PRODUCT_LOG (
	action_type VARCHAR(100),
    action_date VARCHAR(50),
    product_id INT,
    product_name_before VARCHAR(100),
    product_name_now VARCHAR(100),
    old_price DECIMAL(10, 2),
    new_price DECIMAL(10, 2),
    old_category VARCHAR(100),
    new_category VARCHAR(100),
    old_subcategory VARCHAR(100),
    new_subcategory VARCHAR(100),
    stock_availble_before INT CHECK (stock_availble_before >= 0),
    stock_available_at_the_time INT CHECK (stock_available_at_the_time >= 0),
    FOREIGN KEY (product_id) REFERENCES PRODUCT(product_id) 
);

CREATE TABLE SUPPLIES (
    supplier_id INT,
    product_id INT,
    supply_price DECIMAL(10, 2),
    delivery_period INT,
    supply_quantity INT CHECK (supply_quantity >= 0),
    FOREIGN KEY (supplier_id) REFERENCES SUPPLIER(supplier_id),
    FOREIGN KEY (product_id) REFERENCES PRODUCT(product_id)
);

CREATE TABLE PAYMENT (
    payment_id INT PRIMARY KEY,
    method_name VARCHAR(100),
    account_details VARCHAR(250),
    payment_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id) ON DELETE SET NULL
);

CREATE TABLE REVIEW (
    customer_id INT,
    product_id INT,
    review_number INT UNIQUE,
    rating INT CHECK (rating >= 0 AND rating <= 5),
    review_comment TEXT,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id) ON DELETE SET NULL,
    FOREIGN KEY (product_id) REFERENCES PRODUCT(product_id)
);

CREATE TABLE DELIVERY (
    delivery_id INT PRIMARY KEY,
    delivery_date DATE,
    address VARCHAR(350),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE ORDERS (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    payment_id INT,
    delivery_id INT,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMER(customer_id) ON DELETE SET NULL,
    FOREIGN KEY (payment_id) REFERENCES PAYMENT(payment_id),
    FOREIGN KEY (delivery_id) REFERENCES DELIVERY(delivery_id)
);

CREATE TABLE ORDER_ITEM (
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    FOREIGN KEY (order_id) REFERENCES ORDERS(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES PRODUCT(product_id)
);



# CUSTOMER TABLE (DONE)
INSERT INTO Customer (customer_id, first_name, last_name, email)
VALUES
(1, 'Maribelle', 'Silverston', 'msilverston0@ifeng.com'),
(2, 'Burgess', 'Durtnell', 'bdurtnell1@wordpress.org'),
(3, 'Paulette', 'Fisher', 'pfisher2@ox.ac.uk'),
(4, 'Corette', 'Milnthorpe', 'cmilnthorpe3@hp.com'),
(5, 'Franni', 'Brennen', 'fbrennen4@joomla.org'),
(6, 'Amabel', 'Le Claire', 'aleclaire5@quantcast.com'),
(7, 'Hestia', 'Gerding', 'hgerding6@home.pl'),
(8, 'Sanderson', 'Isaacson', 'sisaacson7@examiner.com'),
(9, 'Wilhelmine', 'Wooder', 'wwooder8@wordpress.com'),
(10, 'Martelle', 'Aharoni', 'maharoni9@harvard.edu'),
(11, 'Pembroke', 'Sewall', 'psewalla@live.com'),
(12, 'Myrle', 'Brasseur', 'mbrasseurb@squarespace.com'),
(13, 'Zorina', 'Garretts', 'zgarrettsc@paginegialle.it'),
(14, 'Ruby', 'Woolsey', 'rwoolseyd@a8.net'),
(15, 'Tarah', 'Kibble', 'tkibblee@smh.com.au'),
(16, 'Novelia', 'Janssen', 'njanssenf@goo.gl'),
(17, 'Kristal', 'Dawtry', 'kdawtryg@moonfruit.com'),
(18, 'Jessi', 'Dy', 'jdyh@springer.com'),
(19, 'Heindrick', 'Bollini', 'hbollinii@bloglines.com'),
(20, 'Edgardo', 'Muttock', 'emuttockj@theatlantic.com'),
(21, 'Gun', 'Portal', 'gportalk@mail.ru'),
(22, 'Monty', 'Osgarby', 'mosgarbyl@amazon.co.jp'),
(23, 'Saul', 'McCoveney', 'smccoveneym@ocn.ne.jp'),
(24, 'Wylma', 'Tregale', 'wtregalen@fastcompany.com'),
(25, 'Frasco', 'Crowest', 'fcrowesto@so-net.ne.jp'),
(26, 'Donaugh', 'Blint', 'dblintp@bloomberg.com'),
(27, 'Roley', 'Roset', 'rrosetq@microsoft.com'),
(28, 'Bambie', 'Ponting', 'bpontingr@ebay.com'),
(29, 'Vita', 'Cardwell', 'vcardwells@ftc.gov'),
(30, 'Carissa', 'Marvel', 'cmarvelt@altervista.org'),
(31, 'Ron', 'Weasley', 'rweasley@microsoft.com'),
(32, 'Bambie', 'Marshal', 'bmarshal@ebay.com'),
(33, 'Vita', 'Ciran', 'vcir@gmail.com'),
(34, 'Martina', 'Marvel', 'mmarvelt@altervista.org'),
(35, 'Lucie', 'Ponting', 'lpontingr@gmail.com'),
(36, 'Veronica', 'Cardwell', 'vcardwells@lol.com');


# SUPPLIER TABLE (DONE)
INSERT INTO Supplier (supplier_id, supplier_name, contact_info)
VALUES
(1, 'Yadel', 'ejory0@mtv.com'),
(2, 'Realmix', 'ccruddas1@google.com.au'),
(3, 'Aibox', 'mbevis2@msu.edu'),
(4, 'Topicware', 'apascall3@blinklist.com'),
(5, 'Aimbo', 'rgladwish4@wordpress.org'),
(6, 'Kwinu', 'jdoppler5@edublogs.org'),
(7, 'Devify', 'ebrandreth6@vimeo.com'),
(8, 'Fiveclub', 'ccadwallader7@people.com.cn'),
(9, 'Yata', 'lgrayer8@buzzfeed.com'),
(10, 'Viva', 'jhaseldine9@istockphoto.com'),
(11, 'Livetube', 'mbadlanda@dmoz.org'),
(12, 'Realcube', 'sriemeb@shutterfly.com'),
(13, 'Thoughtbridge', 'tchurchardc@fc2.com'),
(14, 'Devpulse', 'kscholesd@soup.io'),
(15, 'Gigazoom', 'eweighelle@networkadvertising.org'),
(16, 'Divavu', 'jcassf@house.gov'),
(17, 'Rhyzio', 'nfanshaweg@freewebs.com'),
(18, 'Skyba', 'emckoyh@va.gov'),
(19, 'Dabshots', 'dborlandi@businessinsider.com'),
(20, 'Livetube', 'wdearnlyj@w3.org'),
(21, 'Quinu', 'bcartmellk@reddit.com'),
(22, 'Trilith', 'rfolanl@zimbio.com'),
(23, 'Rhycero', 'hcolbertsonm@bloglines.com'),
(24, 'Innotype', 'lhulattn@cocolog-nifty.com'),
(25, 'Skyndu', 'ltraillo@yahoo.com'),
(26, 'Edgewire', 'mconnettp@constantcontact.com'),
(27, 'Katz', 'vhoneyghanq@umich.edu'),
(28, 'Pixope', 'avandenhoffr@w3.org'),
(29, 'Quire', 'doculligans@nature.com'),
(30, 'Tazz', 'okernant@furl.net');



# PRODUCT TABLE (DONE)
INSERT INTO Product (product_id, product_name, market_price, category, subcategory, stock_available)
VALUES
(1, 'red velvet dress', 34.5, 'dress', 'evening dress', 645),
(2, 'denim jacket', 59.99, 'jacket', 'casual jacket', 234),
(3, 'white t-shirt', 19.99, 'top', 'basic top', 1234),
(4, 'black jeans', 34.99, 'bottom', 'jeans', 567),
(5, 'floral skirt', 49.99, 'skirt', 'casual skirt', 456),
(6, 'striped blouse', 29.99, 'top', 'blouse', 890),
(7, 'black sneakers', 79.99, 'shoes', 'sneakers', 345),
(8, 'leather handbag', 149.99, 'accessories', 'handbag', 234),
(9, 'gold necklace', 99.99, 'accessories', 'jewelry', 1234),
(10, 'blue sunglasses', 29.99, 'accessories', 'sunglasses', 567),
(11, 'gray hoodie', 49.99, 'sweatshirt', 'hoodie', 456),
(12, 'yoga leggings', 34.99, 'activewear', 'leggings', 890),
(13, 'running shoes', 69.99, 'shoes', 'running shoes', 345),
(14, 'laptop backpack', 89.99, 'accessories', 'backpack', 234),
(15, 'silver watch', 129.99, 'accessories', 'watch', 1234),
(16, 'straw hat', 19.99, 'accessories', 'hat', 567),
(17, 'cream sweater', 59.99, 'sweatshirt', 'sweater', 456),
(18, 'cargo pants', 44.99, 'bottom', 'cargo pants', 890),
(19, 'ankle boots', 99.99, 'shoes', 'boots', 345),
(20, 'travel scarf', 29.99, 'accessories', 'scarf', 234),
(21, 'statement earrings', 39.99, 'accessories', 'jewelry', 1234),
(22, 'cat-eye sunglasses', 49.99, 'accessories', 'sunglasses', 567),
(23, 'denim shorts', 24.99, 'bottom', 'shorts', 456),
(24, 'sports bra', 34.99, 'activewear', 'sports bra', 890),
(25, 'tennis shoes', 59.99, 'shoes', 'tennis shoes', 345),
(26, 'messenger bag', 69.99, 'accessories', 'bag', 234),
(27, 'gold bracelet', 89.99, 'accessories', 'jewelry', 1234),
(28, 'beanie', 19.99, 'accessories', 'hat', 567),
(29, 'plaid shirt', 49.99, 'top', 'shirt', 456),
(30, 'chino pants', 39.99, 'bottom', 'chino pants', 890);


# SUPPLIES TABLE (DONE)
INSERT INTO Supplies (supplier_id, product_id, supply_price, delivery_period, supply_quantity)
VALUES
(1, 1, 10.00, 4, 60),
(11, 2, 20.30, 4, 161),
(15, 15, 16.89, 2, 66),
(25, 12, 20.40, 4, 234),
(30, 30, 26.65, 2, 175),
(28, 1, 24.70, 5, 153),
(27, 8, 22.17, 8, 120),
(24, 27, 24.99, 4, 68),
(26, 28, 28.84, 3, 135),
(30, 7, 10.62, 5, 82),
(8, 2, 20.03, 7, 187),
(23, 4, 19.76, 4, 240),
(12, 10, 13.61, 4, 87),
(8, 16, 16.87, 3, 187),
(13, 30, 18.05, 4, 242),
(1, 18, 22.23, 2, 63),
(7, 26, 29.30, 5, 137),
(30, 22, 28.05, 2, 89),
(26, 7, 22.89, 6, 248),
(15, 19, 33.97, 2, 153),
(1, 18, 7.52, 6, 73),
(9, 15, 17.38, 2, 171),
(6, 14, 27.92, 2, 151),
(18, 2, 25.88, 6, 146),
(10, 17, 23.98, 8, 234),
(2, 2, 23.75, 7, 85),
(11, 19, 5.45, 5, 173),
(4, 6, 11.78, 4, 201),
(20, 30, 12.21, 3, 65),
(10, 24, 15.77, 8, 151);
 

# PAYMENT TABLE (DONE)
INSERT INTO Payment (payment_id, method_name, account_details, payment_date, customer_id)
VALUES
(1, 'Credit Card', 'XXXX-XXXX-XXXX-2991', '2022-07-04', 29),
(2, 'Gift Card', 'XXXX-XXXX-XXXX-3189', '2023-10-02', 7),
(3, 'Credit Card', 'XXXX-XXXX-XXXX-3355', '2023-07-22', 9),
(4, 'Credit Card', 'XXXX-XXXX-XXXX-3836', '2022-09-18', 16),
(5, 'Debit Card', 'XXXX-XXXX-XXXX-5506', '2023-09-04', 12),
(6, 'Debit Card', 'XXXX-XXXX-XXXX-4878', '2021-11-27', 18),
(7, 'PayPal', 'XXXX-XXXX-XXXX-2766', '2022-09-17', 10),
(8, 'Bank Transfer', 'XXXX-XXXX-XXXX-7669', '2022-02-05', 29),
(9, 'Gift Card', 'XXXX-XXXX-XXXX-1992', '2023-03-07', 10),
(10, 'Credit Card', 'XXXX-XXXX-XXXX-3150', '2023-02-18', 16),
(11, 'Credit Card', 'XXXX-XXXX-XXXX-2054', '2021-11-24', 14),
(12, 'Bank Transfer', 'XXXX-XXXX-XXXX-7100', '2021-11-05', 13),
(13, 'Gift Card', 'XXXX-XXXX-XXXX-2849', '2022-06-15', 15),
(14, 'Debit Card', 'XXXX-XXXX-XXXX-4836', '2023-10-02', 25),
(15, 'PayPal', 'XXXX-XXXX-XXXX-1662', '2023-03-02', 28),
(16, 'PayPal', 'XXXX-XXXX-XXXX-4771', '2023-08-20', 25),
(17, 'Debit Card', 'XXXX-XXXX-XXXX-2675', '2023-01-28', 12),
(18, 'Gift Card', 'XXXX-XXXX-XXXX-4614', '2022-07-09', 14),
(19, 'PayPal', 'XXXX-XXXX-XXXX-5708', '2023-10-24', 5),
(20, 'Bank Transfer', 'XXXX-XXXX-XXXX-9636', '2022-05-19', 30),
(21, 'Credit Card', 'XXXX-XXXX-XXXX-7121', '2023-01-10', 13),
(22, 'Credit Card', 'XXXX-XXXX-XXXX-5080', '2023-03-17', 20),
(23, 'Gift Card', 'XXXX-XXXX-XXXX-3631', '2021-10-20', 14),
(24, 'Gift Card', 'XXXX-XXXX-XXXX-5957', '2021-10-05', 9),
(25, 'Gift Card', 'XXXX-XXXX-XXXX-8312', '2023-08-17', 21),
(26, 'Credit Card', 'XXXX-XXXX-XXXX-6610', '2022-09-04', 18),
(27, 'Debit Card', 'XXXX-XXXX-XXXX-6975', '2023-01-12', 7),
(28, 'Credit Card', 'XXXX-XXXX-XXXX-5520', '2023-06-06', 7),
(29, 'Bank Transfer', 'XXXX-XXXX-XXXX-6351', '2023-01-09', 12),
(30, 'PayPal', 'XXXX-XXXX-XXXX-8037', '2022-06-11', 27);



# DELIVERY TABLE 
INSERT INTO Delivery (delivery_id, delivery_date, address, city, country)
VALUES
(1, '2022-07-08', '8735 West Hill', 'Wąpielsk', 'Poland'),
(2, '2022-11-14', '3 Carpenter Trail', 'Verona', 'Italy'),
(3, '2023-04-16', '2102 Waxwing Trail', 'Xamba', 'China'),
(4, '2023-10-21', '358 South Pass', 'Pittsburgh', 'United States'),
(5, '2022-05-08', '7519 Dahle Circle', 'Abelheira', 'Portugal'),
(6, '2023-08-21', '6 Scoville Place', 'Charopó', 'Greece'),
(7, '2022-12-06', '95 Susan Road', 'Youssoufia', 'Morocco'),
(8, '2023-03-09', '944 Pankratz Hill', 'Amiens', 'France'),
(9, '2023-06-30', '23279 Pleasure Point', 'Wangqingtuo', 'China'),
(10, '2022-07-02', '89 Southridge Road', 'Poznan', 'Poland'),
(11, '2023-06-08', '40 Coleman Terrace', 'Wangqingtuo', 'China'),
(12, '2023-03-22', '21544 Waxwing Lane', 'Shreveport', 'United States'),
(13, '2023-07-25', '325 La Follette Parkway', 'Trzebnica', 'Poland'),
(14, '2022-02-02', '9340 Park Meadow Crossing', 'Wangqingtuo', 'China'),
(15, '2023-05-11', '71857 Starling Road', 'Poznan', 'Poland'),
(16, '2023-03-26', '48 Elmside Way', 'Студеничани', 'Macedonia'),
(17, '2022-12-13', '445 Crest Line Alley', 'Naberezhnyye Chelny', 'Russia'),
(18, '2021-10-24', '84685 Dakota Drive', 'Sapernoye', 'Russia'),
(19, '2022-09-01', '7 Pankratz Pass', 'Mapiri', 'Bolivia'),
(20, '2023-10-19', '6 Lunder Lane', 'Hubynykha', 'Ukraine'),
(21, '2022-12-20', '398 Merchant Avenue', 'Finiq', 'Albania'),
(22, '2022-07-10', '8 Bobwhite Road', 'Pittsburgh', 'United States'),
(23, '2021-10-23', '196 Eagle Crest Trail', 'Xiaohe', 'China'),
(24, '2021-12-19', '875 Briar Crest Circle', 'Washington', 'United States'),
(25, '2021-10-10', '5 Fallview Way', 'Slobodka', 'Russia'),
(26, '2023-06-30', '5 Fallview Way', 'Slobodka', 'Russia');



# ORDERS TABLE
INSERT INTO Orders (order_id, customer_id, order_date, total_amount, payment_id, delivery_id)
VALUES
(1, 13, '2022-01-19', 149.65, 17, 2),
(2, 7, '2022-06-21', 33.92, 21, 26),
(3, 25, '2023-08-15', 473.38, 7, 6),
(4, 14, '2023-09-13', 17.48, 20, 7),
(5, 23, '2021-12-12', 329.29, 25, 24),
(6, 17, '2022-08-19', 382.47, 18, 22),
(7, 27, '2023-09-09', 450.60, 28, 17),
(8, 20, '2021-11-27', 485.40, 1, 1),
(9, 17, '2023-05-07', 281.37, 22, 12),
(10, 5, '2022-04-29', 336.31, 21, 5),
(11, 3, '2021-12-10', 474.06, 5, 24),
(12, 18, '2023-05-11', 343.27, 17, 15),
(13, 11, '2022-12-05', 56.50, 7, 3),
(14, 22, '2021-10-17', 73.47, 8, 19),
(15, 2, '2022-07-12', 472.06, 27, 20),
(16, 24, '2022-05-03', 325.97, 2, 23),
(17, 9, '2023-09-03', 169.02, 11, 13),
(18, 23, '2022-08-27', 244.50, 4, 11),
(19, 25, '2022-06-05', 191.34, 6, 18),
(20, 4, '2023-05-11', 25.29, 23, 15),
(21, 21, '2023-08-10', 28.54, 6, 6),
(22, 1, '2023-06-14', 340.81, 9, 8),
(23, 21, '2021-10-19', 233.27, 8, 16),
(24, 20, '2023-02-18', 402.14, 6, 4),
(25, 27, '2023-07-31', 225.82, 18, 19),
(26, 1, '2023-08-10', 143.64, 19, 25),
(27, 5, '2023-10-25', 65.15, 9, 10),
(28, 20, '2023-06-06', 401.54, 22, 9),
(29, 5, '2022-07-31', 298.59, 25, 21),
(30, 7, '2023-06-06', 269.50, 26, 9);


DELIMITER //
CREATE TRIGGER update_total_amount
AFTER INSERT ON ORDER_ITEM
FOR EACH ROW
BEGIN
    DECLARE _order_id INT;
    DECLARE _total_amount DECIMAL(10, 2);
    
    -- Get the order_id of the inserted order_item
    SET _order_id = NEW.order_id;
    
    -- Calculate the total amount for the order
    SELECT SUM(quantity * market_price)
    INTO _total_amount
    FROM ORDER_ITEM oi
    JOIN PRODUCT p ON oi.product_id = p.product_id
    WHERE oi.order_id = _order_id;
    
    -- Update the total_amount in the ORDERS table
    UPDATE ORDERS
    SET total_amount = _total_amount
    WHERE order_id = _order_id;
END;
//
DELIMITER ;



# ORDER_ITEM TABLE
INSERT INTO Order_Item (order_id, product_id, quantity)
VALUES
(5, 11, 3),
(17, 5, 4),
(29, 8, 4),
(27, 22, 3),
(15, 27, 2),
(19, 14, 3),
(12, 28, 3),
(20, 27, 4),
(22, 15, 3),
(21, 14, 5),
(14, 29, 3),
(27, 30, 2),
(6, 21, 1),
(13, 27, 4),
(19, 19, 3),
(30, 21, 5),
(19, 2, 4),
(30, 28, 3),
(13, 17, 2),
(29, 1, 1),
(24, 12, 2),
(2, 4, 3),
(27, 19, 1),
(30, 24, 4),
(25, 11, 1),
(29, 27, 2),
(26, 19, 3),
(6, 7, 2),
(9, 26, 4),
(1, 17, 4);


# REVIEW TABLE
INSERT INTO Review (customer_id, product_id, review_number, rating, review_comment)
VALUES
(1, 5, 1, 4, 'Love the vibrant colors!'),
(2, 15, 2, 5, 'It fits perfectly and looks amazing.'),
(3, 10, 3, 3, 'Decent quality, but the size was a bit off.'),
(4, 20, 4, 2, 'Material feels cheap for the price.'),
(5, 25, 5, 5, 'Absolutely stunning!'),
(6, 3, 6, 4, 'Great, but delivery took longer than expected.'),
(7, 7, 7, 1, 'Not satisfied, the product looks different from the pictures.'),
(8, 18, 8, 3, 'Average quality, nothing special.'),
(9, 12, 9, 5, 'Very comfortable and stylish!'),
(10, 30, 10, 4, 'Perfect this time of the year!'),
(11, 2, 11, 2, 'Disappointed with the color variation.'),
(12, 8, 12, 4, 'Good value for the price.'),
(13, 21, 13, 1, 'Lost so much quality after a single use.'),
(14, 17, 14, 5, 'It is fashionable and durable.'),
(15, 6, 15, 3, 'Not bad, but I expected better quality fabric.'),
(16, 9, 16, 4, 'The pattern is amazing!'),
(17, 13, 17, 2, 'The size is small.'),
(18, 4, 18, 5, 'Impressed with the quick delivery and product quality.'),
(19, 19, 19, 3, 'The material is good, but the fit is weird.'),
(1, 11, 20, 4, 'Really like the design, but it is expensive.'),
(21, 14, 21, 5, 'Got lots of compliments on this!'),
(28, 26, 22, 1, 'Poor quality control.'),
(29, 23, 23, 4, 'Elegant and modern.'),
(30, 28, 24, 5, 'Best purchase I have ever made!'),
(31, 14, 25, 4, 'Extra!'),
(32, 1, 26, 1, 'Extremely bad :(.'),
(33, 16, 27, 5, 'SUPER!'),
(27, 22, 28, 2, '2/5.'),
(25, 13, 29, 4, 'Nice!'),
(26, 27, 30, 3, 'Not nice.'),
(27, 30, 31, 4, '4/5!!.'),
(28, 26, 32, 4, 'Good product for the children.'),
(29, 23,33, 3, 'Cool.'),
(30, 18, 34, 3, 'Would not recommend.');





#TRIGGER

DELIMITER //
CREATE TRIGGER after_order_item_insert
AFTER INSERT ON ORDER_ITEM
FOR EACH ROW
BEGIN
    DECLARE _product_id INT;
    DECLARE _quantity INT;

    -- Assuming order_id is a foreign key in the Order_Item table
    -- You may need to adjust this condition based on your actual schema
    IF NEW.order_id IS NOT NULL THEN
        UPDATE PRODUCT
        SET stock_available = stock_available - NEW.quantity
        WHERE product_id = NEW.product_id;
    END IF;
END //
DELIMITER ;

select * from PRODUCT;

# a customer placed an order for 2 pairs of black jeans
INSERT INTO Order_Item (order_id, product_id, quantity)
VALUES
(30, 4, 2);

select * from PRODUCT;




# LOG TRIGGER  
#drop trigger after_product_insert;
    
# LOG TRIGGER INSERT
DELIMITER //
CREATE TRIGGER after_product_insert
AFTER INSERT
ON Product 
FOR EACH ROW
BEGIN
    INSERT INTO PRODUCT_LOG (action_type, action_date, product_id, product_name_before, product_name_now, old_price, new_price, old_category, new_category, old_subcategory, new_subcategory,stock_availble_before, stock_available_at_the_time)
    VALUES ( 'INSERT', NOW(), NEW.product_id, NULL, NEW.product_name, NULL, NEW.market_price, NULL, NEW.category, NULL, NEW.subcategory, NULL, NEW.stock_available);
END //
DELIMITER ;


INSERT INTO PRODUCT (product_id, product_name, market_price, category, subcategory, stock_available)
VALUES (31, 'green funny socks', 30, 'socks', 'funny socks', 14);

select * from PRODUCT_LOG;

# LOG TRIGGER UPDATE
DELIMITER //
CREATE TRIGGER after_product_update
AFTER UPDATE
ON Product 
FOR EACH ROW
BEGIN
    INSERT INTO PRODUCT_LOG (action_type, action_date,product_id, product_name_before, product_name_now, old_price, new_price, old_category, new_category, old_subcategory, new_subcategory, stock_availble_before, stock_available_at_the_time)
    VALUES ( 'UPDATE', NOW(),  NEW.product_id, OLD.product_name, NEW.product_name, OLD.market_price, NEW.market_price, OLD.category, NEW.category, OLD.subcategory, NEW.subcategory, OLD.stock_available, NEW.stock_available);
END //
DELIMITER ;

# somebody made a mistake! these are actually red elegant socks! their stock available is higher as well 
UPDATE Product
SET
    product_name = 'red elegant socks',
    market_price = 35,
    subcategory = 'elegant socks',
    stock_available = 39
WHERE
    product_id = 31;

select * from PRODUCT_LOG;
   
# we got a new delivery of floral skirts, the stock is getttting bigger by 400 units
UPDATE Product
SET
    stock_available = 856
WHERE
    product_id = 5;
    
select * from PRODUCT_LOG;    
    
    
    
    
    

#QUERIES

#QUERY 1
SELECT CONCAT(c.first_name, ' ', c.last_name) AS CustomerName, 
       o.order_date AS OrderDate, 
       p.product_name AS ProductName
FROM CUSTOMER c
JOIN ORDERS o ON c.customer_id = o.customer_id
JOIN ORDER_ITEM oi ON o.order_id = oi.order_id
JOIN PRODUCT p ON oi.product_id = p.product_id
WHERE o.order_date BETWEEN '2022-01-19' AND '2023-09-13';

#QUERY 2
SELECT
p.product_id,
p.product_name,
SUM(oi.quantity) AS total_quantity_ordered,
ROUND(AVG(r.rating), 1) AS average_rating
FROM
PRODUCT p
JOIN
ORDER_ITEM oi ON p.product_id = oi.product_id
JOIN
REVIEW r ON p.product_id = r.product_id
GROUP BY
p.product_id, p.product_name
ORDER BY
total_quantity_ordered DESC,
average_rating DESC
LIMIT 3;

#QUERY 3
SELECT
    CONCAT('2021-10-01', 
        ' – ',
        '2023-10-31'
    ) AS PeriodOfSales,
    ROUND(SUM(total_amount), 2) AS TotalSales,
    ROUND(SUM(total_amount) / (DATEDIFF(MAX(order_date), MIN(order_date)) / 365.25), 2) AS YearlyAverage,
    ROUND(SUM(total_amount) / (DATEDIFF(MAX(order_date), MIN(order_date)) / 30.44), 2) AS MonthlyAverage
FROM
    ORDERS
WHERE
    order_date BETWEEN '2021-10-01' AND '2023-10-31';
    
    
#QUERY 4
SELECT
    country,
    city,
    COUNT(order_id) AS total_number_of_orders,
    SUM(total_amount) AS total_sales,
	COUNT(DISTINCT ORDERS.delivery_id) AS total_number_of_deliveries
FROM
    ORDERS
    JOIN DELIVERY ON ORDERS.delivery_id = DELIVERY.delivery_id
GROUP BY
    country, city
ORDER BY
    country ASC, city ASC;


#QUERY 5
SELECT DISTINCT
    D.country,
    D.city,
    D.address
FROM
    PRODUCT P
JOIN
    ORDER_ITEM OI ON P.product_id = OI.product_id
JOIN
    ORDERS O ON OI.order_id = O.order_id
JOIN
    DELIVERY D ON O.delivery_id = D.delivery_id
JOIN
    REVIEW R ON P.product_id = R.product_id
WHERE
    R.rating IS NOT NULL
ORDER BY
    country ASC, city ASC;
    




#INVOICE

CREATE VIEW INVOICE_HEAD_VIEW AS
SELECT
    o.order_id AS invoice_number,
    o.order_date AS date_of_issue,
    CONCAT(c.first_name, ' ', c.last_name) AS billed_to,
    CONCAT(d.address, ', ', d.city, ', ', d.country) AS delivery_address,
    'NOVA IMS, Universidade NOVA de Lisboa, Campus de Campolide, 1070-312 Lisboa, Portugal' AS company_details,
	o.total_amount AS subtotal,
	(o.total_amount * 0.00) AS discount, 
    (o.total_amount * 0.23) AS tax, 
    o.total_amount + (o.total_amount * 0.23) AS grand_total
FROM
    ORDERS o
JOIN CUSTOMER c ON o.customer_id = c.customer_id
JOIN DELIVERY d ON o.delivery_id = d.delivery_id
ORDER BY invoice_number; 

CREATE VIEW INVOICE_DETAILS_VIEW AS
SELECT
    o.order_id AS invoice_number,
    p.product_name AS item_name,
    p.market_price AS unit_cost,
    oi.quantity,
    (oi.quantity * p.market_price) AS total_amount_per_item
FROM
    ORDERS o
JOIN ORDER_ITEM oi ON o.order_id = oi.order_id
JOIN PRODUCT p ON oi.product_id = p.product_id
ORDER BY invoice_number;


SELECT * FROM INVOICE_HEAD_VIEW;

SELECT * FROM INVOICE_DETAILS_VIEW;


