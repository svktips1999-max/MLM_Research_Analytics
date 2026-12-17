CREATE DATABASE MLM_Research;

USE MLM_Research;

USE MLM_Research;

CREATE TABLE Companies (company_id INT PRIMARY KEY AUTO_INCREMENT,
company_name VARCHAR(150)NOT NULL,business_type VARCHAR(100),
headquaters VARCHAR(150),website VARCHAR(255));

SHOW TABLES;


INSERT INTO Companies (company_name,business_type,headquaters)
VALUES
('Sanjiwani Sure Life','Direct Selling','Nagpur'),
('Asclepius Wellness','Direct Selling','India'),
('Mi Lifestyle Marketing','Direct Selling','India'),
('Dhanwantari Distributers','Direct Selling','India'),
('Netsurf Network','Direct Selling','Pune'),
('OK Life Care','Direct Selling','Pune'),
('Vestige Marketing','Direct Selling','India'),
('Modicare','Direct Selling','India'),
('Amway India','Direct Selling','India'),
('Herbalife Nutrition','Direct Selling','India'),
('Oriflame','Direct Selling','India'),
('Avon','Direct Selling','India'),
('RCM Business','Direct Selling','India');


SELECT*FROM Companies;


CREATE TABLE Company_Financials (financial_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,financial_year VARCHAR(10),
annual_revenue DECIMAL(18,2),net_profit DECIMAL(18,2),
currency VARCHAR(10) DEFAULT 'INR',
revenue_source VARCHAR(255),verification_status VARCHAR(30),
FOREIGN KEY(company_id)
REFERENCES Companies(company_id),
UNIQUE (company_id,financial_year));


DESCRIBE Company_Financials;

USE MLM_Research;

CREATE TABLE Products(product_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,product_category VARCHAR(100),
quantity DECIMAL(10,2),unit VARCHAR(20),product_description TEXT,
FOREIGN KEY (company_id)REFERENCES Companies(company_id));

DESCRIBE Products;

CREATE TABLE Product_Prices(price_id INT PRIMARY KEY AUTO_INCREMENT,
product_id INT NOT NULL,price_type VARCHAR(50)NOT NULL,
price_amount DECIMAL(12,2),effective_date DATE,source VARCHAR(255),
verification_status VARCHAR(30),FOREIGN KEY(product_id)
REFERENCES Products(product_id));

DESCRIBE Product_Prices;

CREATE TABLE Market_Comparables(comparable_id INT PRIMARY KEY AUTO_INCREMENT,
product_id INT NOT NULL,
market_brand VARCHAR(150),
market_product_name VARCHAR(150),
quantity DECIMAL(10,2),
unit VARCHAR(20),
market_price DECIMAL(12,2),
comparison_date DATE,
source VARCHAR(255),
verification_status VARCHAR(30),
FOREIGN KEY (product_id)
REFERENCES Products(product_id));


DESCRIBE Market_Comparables;


CREATE TABLE Distributors(distributor_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,
distributor_code VARCHAR(50),
joining_date DATE,
distributor_status VARCHAR(30),
FOREIGN KEY(company_id)
REFERENCES Companies(company_id),
UNIQUE (company_id,distributor_code));

DESCRIBE Companies;

SHOW TABLES;

DESCRIBE Distributors;

CREATE TABLE Network_Relationships(relationship_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,distributor_id INT NOT NULL,
sponsor_id INT,
 effective_from DATE,
 effective_to DATE,
 FOREIGN KEY(company_id)
 REFERENCES Companies(company_id),
 FOREIGN KEY (sponsor_id)
 REFERENCES Distributors(distributor_id),
 UNIQUE(company_id,distributor_id));

CREATE TABLE Commission_Rules(rule_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,commission_rate DECIMAL(8,2),
commission_basis VARCHAR(255),
verification_status VARCHAR(30),
FOREIGN KEY(company_id)
REFERENCES Companies(company_id));

DESCRIBE Commission_Rules;

CREATE TABLE Sales(sale_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,
product_id INT NOT NULL,
distributor_id INT,
order_date DATE,
quantity_sold INT,
unit_selling_pricee DECIMAL(12,2),
discount_amount DECIMAL(15,2),
total_sales DECIMAL(15,2),
order_status VARCHAR(30),
source VARCHAR(255),
verification_status VARCHAR(30),
FOREIGN KEY (company_id)
REFERENCES companies(company_id),
FOREIGN KEY(product_id)
REFERENCES products(product_id),
FOREIGN KEY(distributor_id)
REFERENCES
 distributors(distributor_id));
 
DESCRIBE Sales;

CREATE TABLE Commission_Payments(
payment_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT NOT NULL,
distributor_id INT NOT NULL,
sale_id INT,
commission_type VARCHAR(100),
COMMISSION_AMOUNT decimal(12,2),
payment_date DATE,
financial_year VARCHAR(10),
source VARCHAR(255),
verification_status VARCHAR(30),
FOREIGN KEY (company_id)
REFERENCES Companies(company_id),
FOREIGN KEY (distributor_id)
REFERENCES Distributors(distributor_id),
FOREIGN KEY(sale_id)
REFERENCES Sales(sale_id));


DESCRIBE Commission_Payments;

CREATE TABLE Sources(source_id INT PRIMARY KEY AUTO_INCREMENT,
company_id INT,source_type VARCHAR(100),
source_title VARCHAR(255),
source_url VARCHAR(500),
publication_date DATE,
access_date DATE,
verification_status VARCHAR(30),
notes TEXT,
FOREIGN KEY(company_id)
REFERENCES Companies(company_id));


DESCRIBE Sources;

USE MLM_Research;
SHOW TABLES;


SELECT COUNT(*) AS Total_Companies
FROM Companies;
SELECT*FROM Copmanies;


SELECT COUNT(*) AS Total_Companies
FROM Companies;


INSERT INTO sources
(company_id,source_type,source_title,source_url,access_date,
verification_status)
SELECT company_id,
'Official Website'
'Sanjiwani Sure Life Official Website',
'https://www.sanjiwanisurelife.com/','2026-12-08','Primary Source'
FROM Companies
WHERE company_name='Sanjiwani Sure Life';


DESCRIBE Sources;


SELECT company_id,company_name
FROM Companies;

SELECT company_id,company_name
FROM Companies
ORDER BY company_id;

SELECT company_id,company_name
FROM Companies;

USE MLM_Research;
DESCRIBE Sources;

INSERT INTO Sources
(company_id,
source_type,
source_title,
source_url,
publication_date,
access_date,
verification_status,
notes)
VALUES
(1,'Official Website','Sanjiwani Sure Life Official Website',
'https://www.sanjiwanisurelife.com/',
NULL,
CURDATE(),
'Pending Verification',
'Official website references for research');

SELECT*FROM Sources;

SELECT company_id,company_name
FROM Companies
WHERE company_id=1;

INSERT INTO company_financials(company_id,financial_year,
annual_revenue,
net_profit,
currency,
revenue_source,
verification_status)
VALUES
(1,'2024-25',7217000,173000,'INR','The Company Check-FY2025',
'Pending Verification');

SELECT*FROM company_financials;

SELECT company_id,company_name
FROM Companies
WHERE company_name LIKE '%Asclepius%';

INSERT INTO company_financials
(company_id,financial_year,
annual_revenue,
net_profit,currency,revenue_source,
verification_status)
VALUES
(2,'2024-25',9190072000,NULL,'INR',
'Official AWPL Financial Statement FY 2024-25',
'Verified Revenue;Profit Pending');

ALTER TABLE company_financials
MODIFY verification_status VARCHAR(100);

SELECT*FROM company_financials;

SELECT company_id,company_name
FROM Companies
WHERE company_id=3;

INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(3,'2024-25',10700700000,NULL,'INR',
'The Company Checj-FY2025','Pending');


SELECT*FROM company_financials
WHERE company_id=3;

INSERT INTO company_financials
(company_id,
financial_year,
annual_revenue,
net_profit,
currency,
revenue_source,
verification_status)
VALUES
(4,'2023-24',830300000,NULL,'INR','The Company Check FY 2024','Pending');

SELECT*FROM company_financials WHERE company_id=4;

INSERT INTO company_financials (company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(5,'2024-25',1377600000,NULL,'INR','The Comapany Check-Netsurf Communications FY 2025',
'Revenue Pending Verification');


SELECT*FROM company_financials WHERE company_id=5;

SELECT company_id,financial_year,COUNT(*)AS Total_Records
FROM company_financials
GROUP BY company_id,financial_year
ORDER BY company_id;

SELECT COUNT(*) AS Total_Rows
FROM company_financials;

SELECT company_id,financial_year,
annual_revenue
FROM company_financials
ORDER BY company_id;

SELECT*FROM company_financials
WHERE company_id=6;


SELECT COUNT(*)AS Total_records
FROM company_financials
WHERE company_id=6;

SELECT*FROM companies
WHERE company_id=6;

INSERT INTO Sources(company_id,source_type,source_title,source_url,
publication_date,access_date,verification_status,notes)
VALUES
(6,'Official Website','OK Life Care Official Website',
'https://www.oklifecare.com/',
NULL,
CURDATE(),
'Verified',
'Official company website and direct selling information');

SELECT source_id,company_id,source_title,verification_status
FROM Sources
WHERE company_id=6;

SELECT source_id,company_id,source_title,verification_status
FROM Sources 
WHERE company_id=6;

SELECT*FROM company_financials
WHERE company_id=7;

SELECT COUNT(*)AS Total_Records
FROM company_financials
WHERE company_id=7;

SELECT*FROM companies
WHERE company_id=7;


INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(7,'2024-25',11536400000,NULL,'INR','The Company Cheack-FY 2025',
'Revenue Pending Verification');

SELECT*FROM company_financials
WHERE company_id=8;

INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(8,'2024-25',8970600000,NULL,'INR','The Company Check-FY2025',
'Revenue Pending Verification');


INSERT INTO company_financials 
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,
verification_status)
VALUES
(9,'2024-25',11481600000,-742500000,'INR','Tofler Financial Filling FY 2025-PIT Report',
'Pending Official Verification');

INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(10,'2024-25',83023000000,10458000000,'INR','The Company Check/Tofler FY 2025',
'Pending Official Verification');

INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(11,'2024-25',4347000000,-306000000,'INR','Tofler FY2025-Oriflame India','Pending Official Verification');


INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(12,'2024-25',698400000,66300000,'INR','Avon Beauty Products India Private Limited-FY2025',
'Pending Official Verification');


INSERT INTO company_financials
(company_id,financial_year,annual_revenue,net_profit,currency,revenue_source,verification_status)
VALUES
(13,'2024-25',20037800000,719000000,'INR','RCM Consumer Products Annual Report 2024-25',
'Audited Entity; Brand Scope Pending');

SELECT 
c.company_id,
c.company_name,
f.financial_year,
f.annual_revenue,
f.net_profit,
f.verification_status
FROM companies c 
LEFT JOIN company_financials f
ON c.company_id =f.company_id
ORDER BY c.company_id;


DESCRIBE products;

SELECT COUNT(*) AS Total_Products
FROM products
WHERE company_id=1;

SELECT*FROM products LIMIT 5;

INSERT INTO products
(company_id,product_name,product_category,quantity,unit,product_description)
VALUES
(1,'Mahananda Dant Manjan','Oral Care',NULL,NULL,'Official website listed product'),
(1,'Aloe Vera Face Wash','Personal Care',NULL,NULL,'Official website listed product'),
(1,'Aloe Vera Neem Tulsi Herbal Soap','Personal Care',NULL,NULL,'Official website listed product'),
(1,'Amla Candy','Food Product',NULL,NULL,'Official website listed product'),
(1,'Neem Tulsi Face Pack','Personal Care',NULL,NULL,'Official website listed product'),
(1,'Pailom Syrup','Health product',NULL,NULL,'Official website listed product'),
(1,'Diabovera Juice','Juice',NULL,NULL,'Official website listed product'),
(1,'Amla tulsi Juice','Juice',NULL,NULL,'Official website listed product'),
(1,'Green sip','Herbal Tea',NULL,NULL,'Official website listed product'),
(1,'Aloe Vera Shampoo','Hair Care',NULL,NULL,'Official website listed product');

ALTER TABLE products ADD COLUMN product_name VARCHAR(200) 
AFTER company_id;


SELECT COUNT(*)AS Total_Products
FROM products
WHERE company_id=1;


INSERT INTO products 
(company_id,product_name,product_category,quantity,unit,product_description)
VALUES
(2,'HAIRDOC OIL','Hair Care',NULL,NULL,'Official product listing'),
(2,'SHIITAKE SHAKE(RABDI FALOODA)','Food Product',NULL,NULL,'Official product listing'),
(2,'BATHVEDA NEEM TULSI BAR','Personal Care',NULL,NULL,'Official product listing'),
(2,'EXE PANCH TULSI OIL','Herbal',NULL,NULL,'Official product listing'),
(2,'DENTODOC CREAM','Oral Care',NULL,NULL,'Official product listing'),
(2,'MY DAILY CHOICE','Wellness',NULL,NULL,'Official product listing'),
(2,'LIVODOC RAS','WELLNESS',NULL,NULL,'Official product listing'),
(2,'IMMUNDOC RAS','Wellness',NULL,NULL,'Official product listing'),
(2,'THUNDERBLAST RAS','Wellnes',NULL,NULL,'Official product listing'),
(2,'JEEVEDA RICE BRAN OIL','Food Product',1,'Litre','Official product listing');


SELECT COUNT(*) AS Total_Products
FROM products
WHERE company_id=2;

SELECT COUNT(*)AS Total_products
FROM PRODUCTS
WHERE company_id=3;

INSERT INTO products
(company_id,product_name,product_category,quantity,unit,product_description)
VALUES
(3,'9E5 Health Drink','Nutrition',NULL,NULL,'Official price list'),
(3,'Diabalife','Health Care',NULL,NULL,'Official price list'),
(3,'Herbal Roll on Inhaler','Personal Care',NULL,NULL,'Official price list'),
(3,'Herbal Tooth Paste','Oral Care',150,'GMS','Offical price list'),
(3,'Kashmir kawa green Tea','Food an Beverages',NULL,NULL,'Official price list'),
(3,'Kavach Prash','Health Care',NULL,NULL,'Official price list'),
(3,'Maha Bringraj Hair Oil','hear care',200,'ML','Official price list'),
(3,'Masala Kawan Green Tea','food and Beverages',NULL,NULL,'Official price list'),
(3,'Nutrilife 750','Nutrition',750,'GMS','Official price list'),
(3,'Spirulina Gold','Nutrition',60,'Capsules','Official price list');



INSERT INTO products
(company_id,product_name,product_category,quantity,unit,product_description)
VALUES
(4,'ImmuRich','Ayurvedic Medicine',75,'Capsules','Official price list'),
(4,'Ditoxifie','Ayurvedic Medicine',90,'Capsules','Official price list'),
(4,'Grinrich','Ayurvedic medicine',75,'Capsules','Official price list'),
(4,'Orac-99k Turmaric lozenges','Ayurvedic medicine',100,'Tablets','Official price list'),
(4,'Pilerelief Powder','Ayurvedic Medicinne',20,'Sachets','Official price list'),
(4,'Nuravarich','Ayurvedic medicine',90,'Capsule','official price list'),
(4,'TG Care toothpaste','Body and Bath',150,'GM','Official price list'),
(4,'Neem turmeric Face Wash','Body and Bath',150,'Gm','Officially price list'),
(4,'Rose honey face wash','Body and bath',50,'ML','Officially price list'),
(4,'Orthorich oil','Ayurvedic medicine',75,'ml','Officially price list');


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(5, 'Herbal Dental Paste Pack Of 2', 'Oral Care', 125, 'GMS', 'Official Netsurf online shop'),
(5, 'Klearkof Cough Remedy', 'Health Care', 100, 'MLT', 'Official Netsurf online shop'),
(5, 'Klear-Cdt Acidity Remedy', 'Health Care', 100, 'MLT', 'Official Netsurf online shop'),
(5, 'Fruity Glitter Gloss Raspberry', 'Cosmetics', 1, 'NOS', 'Official Netsurf online shop'),
(5, 'Fruity Glitter Gloss Strawberry', 'Cosmetics', 1, 'NOS', 'Official Netsurf online shop'),
(5, 'Hydraboost Cleansing Foam', 'Personal Care', 150, 'MLT', 'Official Netsurf online shop'),
(5, 'UV Shield Sunscreen SPF 30 PA+++', 'Personal Care', 100, 'GMS', 'Official Netsurf online shop'),
(5, 'Moisturising Day Cream', 'Personal Care', 50, 'GMS', 'Official Netsurf online shop'),
(5, 'Anti-Pollution Face Wash', 'Personal Care', 100, 'GMS', 'Official Netsurf online shop'),
(5, 'Nutriliver', 'Health Care', 30, 'NOS', 'Official Netsurf online shop');

SELECT COUNT(*)AS Total_Products
FROM products 
WHERE company_id=5;

INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(6, 'Noni Natural Juice', 'Juice', 1, 'Litre', 'Official online shop listing'),
(6, 'OK I-Care', 'Health Care', NULL, NULL, 'Official online shop listing'),
(6, 'OK Detox', 'Health Care', NULL, NULL, 'Official online shop listing'),
(6, 'Count Up', 'Health Care', NULL, NULL, 'Official online shop listing'),
(6, 'Pro Health', 'Health Care', NULL, NULL, 'Official online shop listing'),
(6, 'Aloe Vera Juice', 'Juice', 1, 'Litre', 'Official online shop listing'),
(6, 'Women Power', 'Health Care', 200, 'ML', 'Official product listing'),
(6, 'Cough Fighter', 'Health Care', NULL, NULL, 'Official product listing'),
(6, 'Pain Relief Cream', 'Personal Care', NULL, NULL, 'Official product listing'),
(6, 'NM5 Tablets', 'Health Care', NULL, NULL, 'Official product listing');


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(7, 'Vestige Flax Oil', 'Health Care', 90, 'Capsules', 'Official Vestige catalogue'),
(7, 'Vestige Calcium', 'Health Care', 100, 'Tablets', 'Official Vestige catalogue'),
(7, 'Vestige Noni', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Aloe Vera', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Spirulina', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Amla', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Assure Soap', 'Personal Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Assure Hair Oil', 'Personal Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Skin Formula 9 Hydrating Sunscreen Serum', 'Skin Care', 50, 'ML', 'Official Vestige catalogue'),
(7, 'Assure Anti-Hairfall Bounce Restore Shampoo', 'Hair Care', NULL, NULL, 'Official Vestige catalogue');


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(7, 'Vestige Flax Oil', 'Health Care', 90, 'Capsules', 'Official Vestige catalogue'),
(7, 'Vestige Calcium', 'Health Care', 100, 'Tablets', 'Official Vestige catalogue'),
(7, 'Vestige Noni', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Aloe Vera', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Spirulina', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Amla', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Assure Soap', 'Personal Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Assure Hair Oil', 'Personal Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Skin Formula 9 Hydrating Sunscreen Serum', 'Skin Care', 50, 'ML', 'Official Vestige catalogue'),
(7, 'Assure Anti-Hairfall Bounce Restore Shampoo', 'Hair Care', NULL, NULL, 'Official Vestige catalogue');



INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(7, 'Vestige Flax Oil', 'Health Care', 90, 'Capsules', 'Official Vestige catalogue'),
(7, 'Vestige Calcium', 'Health Care', 100, 'Tablets', 'Official Vestige catalogue'),
(7, 'Vestige Noni', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Aloe Vera', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Spirulina', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Vestige Amla', 'Health Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Assure Soap', 'Personal Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Assure Hair Oil', 'Personal Care', NULL, NULL, 'Official Vestige catalogue'),
(7, 'Skin Formula 9 Hydrating Sunscreen Serum', 'Skin Care', 50, 'ML', 'Official Vestige catalogue'),
(7, 'Assure Anti-Hairfall Bounce Restore Shampoo', 'Hair Care', NULL, NULL, 'Official Vestige catalogue');


SELECT COUNT(*)AS Total_Products
FROM products 
WHERE company_id=7;


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(8, 'Active Rice Bran Oil', 'Food & Beverage', 1, 'Litre', 'Listed on official Modicare website'),
(8, 'Gel Toothpaste', 'Personal Care', 100, 'Gram', 'Listed on official Modicare website'),
(8, 'Shampoo With Arnica & Tea Tree', 'Personal Care', 100, 'ML', 'Listed on official Modicare website'),
(8, 'Popular Detergent Powder', 'Home Care', 1, 'KG', 'Listed on official Modicare website'),
(8, 'Fluoride Toothpaste', 'Personal Care', 100, 'Gram', 'Listed on official Modicare website'),
(8, 'Men Oil Clear Face Wash', 'Personal Care', 50, 'Gram', 'Listed on official Modicare website'),
(8, 'D Tox', 'Health & Wellness', 60, 'Unit', 'Listed on official Modicare website'),
(8, 'Amrit Shakti', 'Health & Wellness', 100, 'Unit', 'Listed on official Modicare website'),
(8, 'Powerful Liquid Toilet Cleaner', 'Home Care', 750, 'ML', 'Listed on official Modicare website'),
(8, 'White Pearl Soap', 'Personal Care', NULL, NULL, 'Listed on official Modicare website');

SELECT COUNT(*)AS Total_Products
FROM products 
WHERE company_id=8;


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(9, 'DYNAMITE Deodorant Matrix', 'Personal Care', 150, 'ML', 'Listed on Amway India website'),
(9, 'SATINIQUE Hairfall Control Shampoo', 'Personal Care', 250, 'ML', 'Listed on Amway India website'),
(9, 'Glister Multi-Action Toothpaste', 'Personal Care', 200, 'Gram', 'Listed on Amway India website'),
(9, 'Persona Deodorizing Family Talc', 'Personal Care', 350, 'Gram', 'Listed on Amway India website'),
(9, 'DYNAMITE Shaving Foam', 'Personal Care', 200, 'ML', 'Listed on Amway India website'),
(9, 'DYNAMITE Foaming Face Wash', 'Personal Care', 150, 'ML', 'Listed on Amway India website'),
(9, 'Pursue Disinfectant Cleaner', 'Home Care', 500, 'ML', 'Listed on Amway India website'),
(9, 'SA8 Liquid Concentrated Laundry Detergent', 'Home Care', 1, 'Litre', 'Listed on Amway India website'),
(9, 'Dish Drops Concentrated Dishwashing Liquid', 'Home Care', 200, 'ML', 'Listed on Amway India website'),
(9, 'ARTISTRY Skin Nutrition Renewing Softening Toner', 'Beauty', 200, 'ML', 'Listed on Amway India website');
SELECT COUNT(*)AS Total_Products
FROM products 
WHERE company_id=9;

INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(10, 'Formula 1 Nutritional Shake Mix', 'Nutrition', 500, 'Gram', 'Vanilla flavour; official website listing'),
(10, 'Vritilife Facial Toner', 'Skin Care', 100, 'ML', 'Official website listing'),
(10, 'Vritilife Moisturizer', 'Skin Care', 100, 'ML', 'Official website listing'),
(10, 'Vritilife Facial Serum', 'Skin Care', 30, 'ML', 'Official website listing'),
(10, 'Vritilife Facial Cleanser', 'Skin Care', 100, 'ML', 'Official website listing'),
(10, 'Sleep Enhance', 'Nutrition', NULL, NULL, 'Official website listing'),
(10, 'Cell-U-Loss', 'Supplements', 90, 'Tablets', 'Official website listing'),
(10, 'Herbal Control', 'Supplements', 90, 'Tablets', 'Official website listing'),
(10, 'Formula 2 Multivitamin Mineral & Herbal Tablets Plus', 'Supplements', 90, 'Tablets', 'Official website listing'),
(10, 'Herbalife24 Rebuild Strength', 'Sports Nutrition', 10, 'Sachets', 'Official website listing');

INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(11, 'Diamond Cellular Brightening Anti-Ageing Cream', 'Skin Care', NULL, NULL, 'Official Oriflame India listing'),
(11, 'Tender Care Mango Multi-purpose Balm', 'Skin Care', 10.5, 'ML', 'Official Oriflame India listing'),
(11, 'Opt Optimals Foaming Gel Cleanser', 'Skin Care', 150, 'ML', 'Official Oriflame India listing'),
(11, 'Novage+ Multi-Active Anti-Ageing Night Cream Rich', 'Skin Care', 50, 'ML', 'Official Oriflame India listing'),
(11, 'Pure Skin SOS Blemish Gel', 'Skin Care', 6, 'ML', 'Official Oriflame India listing'),
(11, 'Sun Zone UV Protector Face and Exposed Areas SPF 50 High', 'Sun Care', 50, 'ML', 'Official Oriflame India listing'),
(11, 'OnColour Cream Lipstick Punch Pink', 'Makeup', 2.5, 'Gram', 'Official Oriflame India listing'),
(11, 'Optifresh All in One Toothbrush Medium', 'Personal Care', NULL, NULL, 'Official Oriflame India listing'),
(11, 'Love Nature Nourishing Hair Oil Coconut Oil', 'Hair Care', 100, 'ML', 'Official Oriflame India listing'),
(11, 'Shampoo For Oily Hair with Organic Lemon & Mint', 'Hair Care', 250, 'ML', 'Official Oriflame India listing');


SELECT COUNT(*)AS Total_Products
FROM products 
WHERE company_id=11;


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(12, 'Avon Anew Reversalist Night Cream', 'Skin Care', NULL, NULL, 'Official Avon India listing'),
(12, 'Avon Anew Radiance Maximising Serum Vitamin C', 'Skin Care', NULL, NULL, 'Official Avon India listing'),
(12, 'SKIN Glow Vit C + Papaya Extract Gel Cleanser', 'Skin Care', NULL, NULL, 'Official Avon India listing'),
(12, 'Avon Anew Reversalist Plump & Smooth Day Cream SPF 20', 'Skin Care', 50, 'ML', 'Official Avon India listing'),
(12, 'Avon Little Black Dress Lace EDP', 'Fragrance', NULL, NULL, 'Official Avon India listing'),
(12, 'Avon Little Black Dress Party Body Spray', 'Fragrance', NULL, NULL, 'Official Avon India listing'),
(12, 'Avon Imari Seduction Skin Softener', 'Skin Care', NULL, NULL, 'Official Avon India listing'),
(12, 'Imari Seduction Roll-On Deo', 'Personal Care', 40, 'ML', 'Official Avon India listing'),
(12, 'Avon Papaya Smooth Glow Face Cleanser', 'Skin Care', NULL, NULL, 'Official Avon India listing'),
(12, 'Avon Advance Techniques Absolute Nourishment Shampoo', 'Hair Care', NULL, NULL, 'Official Avon India listing');


INSERT INTO products
(company_id, product_name, product_category, quantity, unit, product_description)
VALUES
(13, 'Nysa Foot Cream', 'Personal Care', 50, 'Gram', 'Official RCM website listing'),
(13, 'Nutricharge Kesar Pista Prodiet', 'Nutrition', 200, 'Gram', 'Official RCM website listing'),
(13, 'Nysa Soflene Petroleum Jelly', 'Personal Care', 25, 'ML', 'Official RCM website listing'),
(13, 'Swechha Popular Strong Tea', 'Food & Grocery', 500, 'Gram', 'Official RCM website listing'),
(13, 'Health Guard Rice Bran Oil', 'Food & Grocery', 15, 'Litre', 'Official RCM website listing'),
(13, 'KeySoul Hair Care Serum', 'Personal Care', 30, 'ML', 'Official RCM website listing'),
(13, 'Nysa Aloe Hydration Multi Purpose Cream', 'Personal Care', 80, 'Gram', 'Official RCM website listing'),
(13, 'Health Guard Gamma Oryzanol Capsules', 'Health Care', 60, 'Capsules', 'Official RCM website listing'),
(13, 'Trikara Madhu Sanyam Ras', 'Health Care', 1, 'Litre', 'Official RCM website listing'),
(13, 'Swechha Gharana Rice', 'Food & Grocery', 5, 'KG', 'Official RCM website listing');

SELECT 
c.company_id,
c.company_name,
COUNT(p.product_id)AS Total_products
FROM companies c
LEFT JOIN products p
ON c.company_id=p.company_id
GROUP BY
c.company_id,
c.company_name
ORDER BY c.company_id;

SELECT
product_name,
COUNT(*)AS Copies
FROM products
WHERE company_id=5
GROUP BY product_name
ORDER BY Copies DESC;

SELECT*FROM products
WHERE company_id=5
ORDER BY product_name,product_id;

CREATE TABLE products_backup AS 
SELECT*FROM products;


SELECT COUNT(*) AS Backup_Count
FROM products_backup
WHERE company_id=5;


DELETE p1
FROM products p1
JOIN products p2
ON p1.product_name=p2.product_name
AND p1.product_id=p2.company_id
AND p1.product_id>p2.product_id
WHERE p1.company_id=5;

SELECT COUNT(*)AS Total_Products
FROM products
WHERE company_id=5;

SELECT 
product_id,company_id,product_name
FROM products
WHERE company_id=5
ORDER BY product_id;


SELECT@@autocommit;

SELECT
product_name,
COUNT(*)AS Copies,
GROUP_CONCAT(product_id)AS
Product_IDs
FROM products
WHERE company_id=5
GROUP BY product_name
HAVING COUNT(*)>1;

SELECT product_id,company_id,
product_name
FROM products
WHERE company_id=5
AND product_id BETWEEN 70 AND 79
ORDER BY product_id;

DELETE FROM products
WHERE company_id=5
AND product_id BETWEEN 70 AND 79;

SELECT COUNT(*) AS Total_Products
FROM products
WHERE company_id=5;

SELECT product_name,COUNT(*)AS Copies
FROM products
WHERE company_id=4
GROUP BY product_name
HAVING COUNT(*)>1;

SELECT 
product_name,COUNT(*)AS Copies,GROUP_CONCAT(product_id)AS
product_IDs
FROM products
WHERE company_id=4
GROUP BY product_name
ORDER BY product_name;

SELECT COUNT(*) AS Backup_Count
FROM products_backup
WHERE company_id=4;

SELECT product_id,product_name
FROM products
WHERE company_id=4
AND product_id BETWEEN 40 AND 48
ORDER BY product_id;

DELETE FROM products
WHERE company_id=4
AND product_id BETWEEN 40 AND 48;

SELECT COUNT(*) AS Total_products
FROM products
WHERE company_id=4;

SELECT
c.company_name,
COUNT(p.product_id)AS Total_Products
FROM companies c
LEFT JOIN products p
ON c.company_id=p.company_id
GROUP BY c.company_id,c.company_name
ORDER BY c.company_id;


SELECT COUNT(*) AS Total_Prices
FROM product_prices;

SELECT product_id,product_name
FROM products
WHERE company_id=1
ORDER BY product_id;

INSERT INTO product_prices 
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(1,'Seller Listing',32.00,'2026-12-08',
'TradeIndia','Pending verificartion','Everest Ayurvedalay','Pending verification');
    
    SELECT*FROM product_prices;

DESCRIBE product_prices;

SELECT 
	price_id,
    product_id,
    price_type,
    price_amount,
    effective_date,
    source,verification_status
    FROM product_prices;


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status) 
VALUES
(1,'Sellar Listing',32.00,'2026-12-08','TradeIndia','Pending Verification');


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(9,'Seller Listing',235.00,'2026-12-08','Everest Ayurvedalay','Pending verification');

SELECT*FROM product_prices;

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(2,'Sellar Listing',90.00,'2026-12-09','IndiaMart','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(5,'Sellar Listing',350.00,'2026-12-09','IndiaMart','Pending verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(6,'Sellar Listing',40.00,'2026-12-09','IndiaMART','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(10,'Sellar Listing',270.00,'2026-12-09','IndiaMART','Pending Verificatin');
 
INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES 
(3,'Sellar Listing',130.00,'2026-12-09','IndiaMART','Pending Verification');


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(4,'Sellar Listing',135.00,'2026-12-09','IndiaMART','Pending Verification');

SELECT 
   p.product_id,
   p.product_name,
   pp.price_amount,
   pp.price_type,
   pp.source
FROM products p
LEFT JOIN product_prices pp
ON p.product_id=pp.product_id
WHERE p.company_id=1
ORDER BY p.product_id;

SELECT COUNT(*) AS total_prices
FROM product_prices;

SELECT product_id,price_amount,source,verification_status
FROM product_prices 
ORDER BY product_id;

DELETE FROM product_prices
WHERE product_id=5
AND price_amount=350.00;

SELECT product_id,price_amount
FROM product_prices
ORDER BY product_id;

SELECT product_id,product_name
FROM products
WHERE company_id=2
ORDER BY product_id;

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(11,'Company MRP',229.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(11,'Distributer Price',204.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(12,'Company MRP',678.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(12,'Distributer Price',503.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(13,'Company MRP',216.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(13,'Distributer Price',165.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(14,'Company MRP',404.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(14,'Distributer Price',349.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(15,'Company MRP',232.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(15,'Distributer Price',206.00,'2026-12-09','Asclepius Official Website','Pending Verification');



INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(16,'Company MRP',4385.00,'2026-12-09','Asclepius Official Website','Pending Verification');


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(16,'Distributer Price',3288.00,'2026-12-09','Asclepius Official Website','Pending Verification');



INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(17,'Company MRP',1494.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(17,'Distributer Price',1289.00,'2026-12-09','Asclepius Official Website','Pending Verification');



INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(18,'Company MRP',2073.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(18,'Distributer Price',1789.00,'2026-12-09','Asclepius Official Website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(19,'Company MRP',2248.00,'2026-12-09','Asclepius Official Website','Pending Verification');


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(19,'Distributer Price',1939.00,'2026-12-09','Asclepius Official Website','Pending Verification');



INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(20,'Company MRP',399.00,'2026-12-09','Asclepius Official Website','Pending Verification');


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(20,'Distributer Price',285.00,'2026-12-09','Asclepius Official Website','Pending Verification');



SELECT
    p.product_id,
    p.product_name,
    pp.price_type,
    pp.price_amount,
    pp.source
FROM products p
JOIN product_prices pp
ON p.product_id=pp.product_id
WHERE p.company_id
ORDER BY p.product_id,pp.price_type;


SELECT
product_id,
price_type,
COUNT(*)AS total
FROM product_prices
WHERE product_id BETWEEN 11 AND 20
GROUP BY product_id, price_type
HAVING COUNT(*)>1;


SELECT*
FROM product_prices
WHERE product_id IN (12,13,15,18)
ORDER BY product_id,price_type,price_id;

SELECT*
FROM product_prices
WHERE price_id IN (13,15,19,20,24,26,31);

SELECT*
FROM product_prices
WHERE product_id between 11 AND 20 
ORDER BY product_id,price_id;

SELECT 
product_id,
price_type,
COUNT(*) AS total,
GROUP_CONCAT(price_id ORDER BY price_id) AS price_ids,
GROUP_CONCAT(price_amount ORDER BY price_id)AS amounts
FROM product_prices
WHERE product_id BETWEEN 11 AND 20
GROUP BY product_id,price_type
HAVING COUNT(*)>1
ORDER BY product_id,price_type;


SELECT*
FROM product_prices
WHERE price_id IN (20,22,24,28,29,31)
ORDER BY product_id,price_id;

DELETE FROM product_prices
WHERE price_id IN (24,31);

SELECT*
FROM product_prices
WHERE price_id IN (11,13,12,15,16,18)
ORDER BY product_id,price_id;

DELETE FROM product_prices
WHERE price_id IN (13,15,18);

SELECT product_id,price_type,
COUNT(*)AS total,
GROUP_CONCAT(price_id)AS price_ids
FROM product_prices
GROUP BY product_id,price_type
HAVING COUNT(*)>1;

DELETE FROM product_prices
WHERE price_id IN(20,22,28,29);

SELECT*
FROM product_prices
ORDER BY product_id,price_id;

SELECT 
p.product_id,
p.product_name,
pp.price_type,
pp.price_amount,
pp.source,
pp.verification_status
FROM products p
LEFT JOIN product_prices pp
ON p.product_id=pp.product_id
WHERE p.company_id IN (1,2)
ORDER BY p.company_id,p.product_id,
pp.price_type;

SELECT 
p.product_id,
p.product_name
FROM products p
LEFT JOIN product_prices pp
ON p.product_id=pp.product_id
WHERE p.company_id IN(1,2)
AND pp.price_id IS NULL;


UPDATE products
SET product_description=CONCAT(COALESCE(product_description, ''),
' | Online price not available')
WHERE product_id IN(5,7,8);

SELECT*FROM companies

SELECT product_id, product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=3
ORDER BY product_id;


INSERT INTO product_prices
(product_id, price_type, price_amount, effective_date, source, verification_status)
VALUES
(21, 'Company MRP', 3815, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(21, 'Distributor Price', 3180, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(22, 'Company MRP', 2578, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(22, 'Distributor Price', 2150, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(23, 'Company MRP', 180, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(23, 'Distributor Price', 134, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(24, 'Company MRP', 172, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(24, 'Distributor Price', 132, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(25, 'Company MRP', 371, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(25, 'Distributor Price', 295, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(26, 'Company MRP', 1335, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(26, 'Distributor Price', 955, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(27, 'Company MRP', 430, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(27, 'Distributor Price', 335, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(28, 'Company MRP', 209, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(28, 'Distributor Price', 165, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(29, 'Company MRP', 2349, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(29, 'Distributor Price', 1950, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(30, 'Company MRP', 1468, CURRENT_DATE, 'Online price list 2025', 'Pending Verification'),
(30, 'Distributor Price', 1210, CURRENT_DATE, 'Online price list 2025', 'Pending Verification');

SELECT company_id,company_name
FROM companies
WHERE company_id=4;


SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=4
ORDER BY product_id;


INSERT INTO product_prices
(product_id, price_type, price_amount, effective_date, source, verification_status)
VALUES
(31, 'Company MRP', 1100, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(31, 'Distributor Price', 850, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(32, 'Company MRP', 1100, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(32, 'Distributor Price', 850, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(33, 'Company MRP', 900, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(33, 'Distributor Price', 750, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(34, 'Company MRP', 2000, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(34, 'Distributor Price', 1400, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(35, 'Company MRP', 750, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(35, 'Distributor Price', 650, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(36, 'Company MRP', 1499, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(36, 'Distributor Price', 1200, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(37, 'Company MRP', 150, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(37, 'Distributor Price', 90, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(38, 'Company MRP', 149, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(38, 'Distributor Price', 120, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(39, 'Company MRP', 149, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(39, 'Distributor Price', 120, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(49, 'Company MRP', 349, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification'),
(49, 'Distributor Price', 250, CURRENT_DATE, 'Dhanwantari Price List 2025', 'Pending Verification');


SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=6
ORDER BY product_id;;

SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=5
ORDER BY product_id;

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(50,'Sellar Listing Price',280,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(51,'Sellar Listing Price',225,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(52,'Sellar Listing Price',225,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(53,'Sellar Listing Price',175,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(54,'Sellar Listing Price',175,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(55,'Sellar Listing Price',299,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(56,'Sellar Listing Price',399,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(57,'Sellar Listing Price',299,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(58,'Sellar Listing Price',250,CURRENT_DATE,'Netsurf Online Listing','Pending Verification'),
(59,'Sellar Listing Price',450,CURRENT_DATE,'Netsurf Online Listing','Pending Verification');


SELECT company_id,company_name
FROM companies
WHERE company_id=6;

SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=6
ORDER BY product_id;


UPDATE products
SET product_name='Brain Fuel',
quantity=30,
unit='Capsules',
product_description='Brain Fuel-30 Capsules'
WHERE product_id=69
AND company_id=6;

SELECT product_id,product_name,
quantity,unit
FROM products
WHERE product_id=69;

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(60,'Sellar Listing Price',999,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(61,'Sellar Listing Price',145,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(62,'Sellar Listing Price',495,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(63,'Sellar Listing Price',370,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(64,'Sellar Listing Price',500,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(65,'Sellar Listing Price',900,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(66,'Sellar Listing Price',320,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(67,'Sellar Listing Price',60,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(68,'Sellar Listing Price',140,CURRENT_DATE,'OK Life Care Online','Pending Verification'),
(69,'Sellar Listing Price',2300,CURRENT_DATE,'OK Life Care Online','Pending Verification');


SELECT 
   p.product_id,
   p.product_name,
   pp.price_amount,
   pp.price_type,
   pp.source
FROM products p
LEFT JOIN product_prices pp
ON p.product_id=pp.product_id
WHERE p.company_id=6
ORDER BY p.product_id;

USE MLM_Research;

SELECT c.company_name AS Company,
p.product_id,
p.product_name AS Product,

MAX(CASE
        WHEN pp.price_type IN('Company MRP','MRP')
THEN pp.price_amount END)AS MRP,
MAX(CASE WHEN pp.price_type IN ('Distributor Price','DP')
THEN pp.price_amount;



SELECT 
   p.product_id,
   p.product_name,
   pp.price_amount,
   pp.price_type,
   pp.source
FROM products p
LEFT JOIN product_prices pp
ON p.product_id=pp.product_id
WHERE p.company_id=7
ORDER BY p.product_id;



INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(80,'Comapny MRP',873,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(80,'Distributor price',582,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(81,'Comapny MRP',388,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(82,'Comapny MRP',801,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(82,'Distributor price',560.50,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(83,'Comapny MRP',442,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(83,'Distributor Price',309.75,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(84,'Comapny MRP',595,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(84,'Distributor Price',416.85,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(85,'Comapny MRP',285,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(85,'Distributor  MRP',199.50,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(87,'Comapny MRP',283,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(87,'Distributor MRP',198.45,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(88,'Comapny MRP',1650,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(88,'Distributor price',1155.22,CURRENT_DATE,'Vestige Price list','Pending Verification'),
(89,'Comapny MRP',289,CURRENT_DATE,'Vestige Price list','Pending Verification');

SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=8
ORDER BY product_id;

SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=8
ORDER BY product_id;

SELECT company_id,company_name
FROM companies
WHERE company_id=8;



INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(90,'Comapny MRP',210,CURRENT_DATE,'Modicare Price','Pending Verification'),
(90,'Distributor price',179,CURRENT_DATE,'Modicare Price','Pending Verification'),
(91,'Comapny MRP',115,CURRENT_DATE,'Modicare Price','Pending Verification'),
(91,'Distributor price',97,CURRENT_DATE,'Modicare Price','Pending Verification'),
(92,'Comapny MRP',176,CURRENT_DATE,'Modicare Price','Pending Verification'),
(92,'Distributor MRP',160,CURRENT_DATE,'Modicare Price','Pending Verification'),
(93,'Comapny MRP',176,CURRENT_DATE,'Modicare Price','Pending Verification'),
(93,'Distributor MRP',160,CURRENT_DATE,'Modicare Price','Pending Verification'),
(95,'Comapny MRP',147,CURRENT_DATE,'Modicare Price','Pending Verification'),
(95,'Distributor MRP',125,CURRENT_DATE,'Modicare Price','Pending Verification'),
(96,'Comapny MRP',615,CURRENT_DATE,'Modicare Price','Pending Verification'),
(97,'Comapny MRP',515,CURRENT_DATE,'Modicare Price','Pending Verification'),
(98,'Comapny MRP',184,CURRENT_DATE,'Modicare Price','Pending Verification'),
(98,'Distributor MRP',160,CURRENT_DATE,'Modicare Price','Pending Verification');

SELECT company_id,company_name
FROM companies
WHERE company_id=10;


SELECT product_id,product_name,
product_category,
quantity,unit
FROM products
WHERE company_id=13
ORDER BY product_id;

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(100,'Comapny MRP',299,CURRENT_DATE,'Amway official website','Pending Verification'),
(101,'Comapny MRP',475,CURRENT_DATE,'Amway official website','Pending Verification'),
(102,'Comapny MRP',310,CURRENT_DATE,'Amway official website','Pending Verification'),
(103,'Comapny MRP',239,CURRENT_DATE,'Amway official website','Pending Verification'),
(104,'Comapny MRP',309,CURRENT_DATE,'Amway official website','Pending Verification'),
(105,'Comapny MRP',312,CURRENT_DATE,'Amway official website','Pending Verification'),
(106,'Comapny MRP',2424,CURRENT_DATE,'Amway official website','Pending Verification'),
(107,'Comapny MRP',1029,CURRENT_DATE,'Amway official website','Pending Verification'),
(108,'Comapny MRP',750,CURRENT_DATE,'Amway official website','Pending Verification'),
(109,'Comapny MRP',2895,CURRENT_DATE,'Amway official website','Pending Verification');


INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(110,'Comapny MRP',3227,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(111,'Comapny MRP',1322,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(112,'Comapny MRP',1473,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(113,'Comapny MRP',3022,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(114,'Comapny MRP',1165,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(115,'Comapny MRP',1697,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(116,'Comapny MRP',1705,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(117,'Comapny MRP',3433,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(118,'Comapny MRP',2004,CURRENT_DATE,'herbalife india official website','Pending Verification'),
(119,'Comapny MRP',2616,CURRENT_DATE,'herbalife india official website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(120,'Comapny MRP',3199,CURRENT_DATE,'Oriflame website','Pending Verification'),
(121,'Comapny MRP',495,CURRENT_DATE,'Oriflame website','Pending Verification'),
(122,'Comapny MRP',879,CURRENT_DATE,'Oriflame website','Pending Verification'),
(123,'Comapny MRP',3200,CURRENT_DATE,'Oriflame website','Pending Verification'),
(124,'Comapny MRP',449,CURRENT_DATE,'Oriflame website','Pending Verification'),
(125,'Comapny MRP',949,CURRENT_DATE,'Oriflame website','Pending Verification'),
(126,'Comapny MRP',259,CURRENT_DATE,'Oriflame website','Pending Verification'),
(127,'Comapny MRP',129,CURRENT_DATE,'Oriflame website','Pending Verification'),
(128,'Comapny MRP',279,CURRENT_DATE,'Oriflame website','Pending Verification');

INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(129,'Comapny MRP',559,CURRENT_DATE,'Oriflame website','Pending Verification');







INSERT INTO product_prices
(product_id,price_type,price_amount,effective_date,source,verification_status)
VALUES
(130,'Comapny MRP',2299,CURRENT_DATE,'Avon','Pending Verification'),
(131,'Comapny MRP',1699,CURRENT_DATE,'Avon','Pending Verification'),
(134,'Comapny MRP',2299,CURRENT_DATE,'Avon','Pending Verification'),
(135,'Comapny MRP',449,CURRENT_DATE,'Avon','Pending Verification'),
(136,'Comapny MRP',699,CURRENT_DATE,'Avon','Pending Verification'),
(137,'Comapny MRP',499,CURRENT_DATE,'Avon','Pending Verification'),
(138,'Comapny MRP',399,CURRENT_DATE,'Avon','Pending Verification');


INSERT INTO product_prices
(Product_id, Price_type, Price_amount, Effective_date, Source, Verification_status)
VALUES
(140, 'Company MRP', 99, CURDATE(), 'RCM Official Website', 'Pending'),
(141, 'Company MRP', 960, CURDATE(), 'RCM Official Website', 'Pending'),
(142, 'Company MRP', 65, CURDATE(), 'RCM Official Website', 'Pending'),
(143, 'Company MRP', 275, CURDATE(), 'RCM Official Website', 'Pending'),
(144, 'Company MRP', 3994, CURDATE(), 'RCM Official Website', 'Pending'),
(145, 'Company MRP', 649, CURDATE(), 'RCM Official Website', 'Pending'),
(146, 'Company MRP', 120, CURDATE(), 'RCM Official Website', 'Pending'),
(147, 'Company MRP', 810, CURDATE(), 'RCM Official Website', 'Pending'),
(148, 'Company MRP', 498, CURDATE(), 'RCM Official Website', 'Pending'),
(149, 'Company MRP', 500, CURDATE(), 'RCM Official Website', 'Pending');

SELECT Product_id, Price_amount
FROM product_prices
WHERE Product_id BETWEEN 140 AND 149
AND Price_type = 'Company MRP'
ORDER BY Product_id;

SELECT
    p.Company_id,
    COUNT(DISTINCT p.Product_id) AS Total_Products,
    COUNT(pp.Price_id) AS Total_Price_Entries,
    SUM(CASE
        WHEN pp.Price_type = 'Company MRP' THEN 1
        ELSE 0
    END) AS Company_MRP_Entries,
    SUM(CASE
        WHEN pp.Price_type = 'Distributor Price' THEN 1
        ELSE 0
    END) AS Distributor_Entries
FROM products p
LEFT JOIN product_prices pp
    ON p.Product_id = pp.Product_id
GROUP BY p.Company_id
ORDER BY p.Company_id;


SELECT 
c.company_id,
c.Company_name,
COUNT(DISTINCT p.Product_id)AS Total_Products,
COUNT(DISTINCT pp.Price_id)AS price_Entries
FROM  companies c
LEFT JOIN products p 
ON c.Company_id=p.Company_id
LEFT JOIN product_prices pp
ON p.Product_id=pp.Product_id
GROUP BY c.Company_id,c.Company_name
ORDER BY c.Company_id;


SELECT 
Price_type,
COUNT(*) AS Total_Entries
FROM product_prices
GROUP BY price_type;

UPDATE product_prices
SET Price_type = 'Seller Listing Price'
WHERE Price_type IN (
'Sellar listing',
'Seller listing',
'Selllar listing price'
);

UPDATE product_prices
SET Price_type = 'Company MRP'
WHERE Price_type = 'company mrp';

UPDATE product_prices
SET Price_type = 'Distributor Price'
WHERE Price_type = 'Distributer price';

UPDATE product_prices
SET Price_type = 'Distributor MRP'
WHERE Price_type IN (
'Distributer mrp',
'Distribuyer mrp'
);

SELECT Price_type,COUNT(*)AS Total
FROM product_prices
GROUP BY price_type;


SELECT 
Price_type,
LENGTH(Price_type)AS Text_Length,
HEX(Price_type)AS Exact_Value,
COUNT(*)AS Total
FROM product_prices
GROUP BY Price_type;

UPDATE product_prices
SET Price_type = 'Seller Listing Price'
WHERE Price_type IN (
'Sellar listing',
'Seller listing',
'Selllar listing price'
);

UPDATE product_prices
SET Price_type = 'Company MRP'
WHERE Price_type = 'company mrp';

UPDATE product_prices
SET Price_type = 'Distributor Price'
WHERE Price_type = 'Distributer price';

UPDATE product_prices
SET Price_type = 'Distributor MRP'
WHERE Price_type IN (
'Distributer mrp',
'Distribuyer mrp'
);

UPDATE product_prices
SET Price_type =
CASE
    WHEN LOWER(TRIM(Price_type))
         IN ('seller listing price', 'sellar listing price',
             'selllar listing price')
    THEN 'Seller Listing Price'

    WHEN LOWER(TRIM(Price_type)) = 'company mrp'
    THEN 'Company MRP'

    WHEN LOWER(TRIM(Price_type)) = 'distributor price'
    THEN 'Distributor Price'

    WHEN LOWER(TRIM(Price_type)) = 'distributor mrp'
    THEN 'Distributor MRP'

    ELSE TRIM(Price_type)
END;
SELECT Price_type, COUNT(*) AS Total
FROM product_prices
GROUP BY Price_type;


UPDATE product_prices
SET Price_type=
CASE
WHEN LOWER(TRIM(Price_type))
IN ('comapny mrp','compny MRP')
THEN 'Company MRP'
WHEN LOWER(TRIM(Price_type))
='distributor mrp''Distributor Price'
THEN 'Distributor MRP'
ELSE TRIM(Price_type)
END;


SELECT Price_type,COUNT(*)AS Total FROM product_prices
GROUP BY Price_type;


SELECT 
Price_type,
LENGTH(Price_type) AS Length,
HEX(Price_type) AS Exact_Value,
COUNT(*) AS Total
FROM product_prices
WHERE Price_type LIKE '%Distributor%MRP%'
GROUP BY Price_type;


UPDATE product_prices
SET Price_type='Distributor MRP'
WHERE TRIM(Price_type)='Distributor MRP';

UPDATE product_prices
SET price_type='Distributor MRP'
WHERE REPLACE(TRIM(Price_type),' ',  ' ')
='DistributorMRP';


SELECT DISTINCT
Price_type,
LENGTH(Price_type),
HEX(Price_type)
FROM product_prices
WHERE Price_type LIKE '%MRP%';

SELECT DISTINCT Price_type,
Length(Price_type)
FROM product_prices
ORDER BY Price_type;


SELECT
Price_type,
LENGTH(Price_type),
HEX(Price_type),
COUNT(*) AS Total
FROM product_prices
GROUP BY Price_type;

SELECT DISTINCT 
Price_type,
HEX(Price_type)
FROM product_prices
WHERE Price_type LIKE '%Distributor%';

SELECT HEX(Price_type),COUNT(*)AS Total
FROM product_prices
WHERE HEX(Price_type) IN ('Distributor MRP', '4469737472696275746F7220204D5250',
'Distributor MRP', '4469737472696275746F72204D5250')
GROUP BY HEX(Price_type);

UPDATE product_prices
SET Price_type='Distributer MRP'
WHERE HEX(Price_type) IN ('4469737472696275746F7220204D5250','4469737472696275746F72204D5250');

SELECT Price_type,COUNT(*) AS Total
FROM product_prices
GROUP BY Price_type;


SELECT 
c.Company_id,
c.Company_name,
COUNT(pp.Price_id)AS
Total_price_Records
FROM companies c
LEFT JOIN products p
ON c.Company_id=p.Company_id
LEFT JOIN product_prices pp
ON p.Product_id=pp.Product_id
GROUP BY c.Company_id,c.Company_name
ORDER BY c.Company_id;


SELECT
c.Company_name,
p.Product_id,
p.Product_description,
MAX(CASE WHEN pp.Price_type='Company MRP' THEN pp.Price_amount
END) AS Company_MRP,
MAX(CASE
       WHEN pp.Price_type='Distributor Price'
       THEN pp.Price_amount END)AS Distributor_Price,
       MAX(CASE
	   WHEN pp.Price_type='Company MRP'
       THEN pp.Price_amount END)
       -
       MAX(CASE
       WHEN pp.Price_type='Distributor Price'
       THEN pp.price_amount END)AS Price_Difference
       FROM companies c 
       JOIN products p
       ON c.Company_id=p.Company_id
       JOIN products p
       ON c.Company_id=p.Company_id
       JOIN product_prices pp
       ON p.Product_id=p.Product_id
       GROUP BY
       c.Company_name,
       p.Product_id,
       p.Product_description
       HAVING Company_MRP IS NOT NULL
       AND Distributor_Price IS NOT NULL
       ORDER BY Price_Difference DESC;
       
SELECT Product_id,COUNT(*) AS total
FROM sales
GROUP BY Product_id
HAVING COUNT(*)>1;

SELECT Distributor_id,COUNT(*)AS total 
FROM network_relationships
GROUP BY Distributor_id
HAVING COUNT(*)>1;

SELECT COUNT(*) AS Total_Products,
COUNT(DISTINCT Product_id)AS 
Unique_Products
FROM products;
