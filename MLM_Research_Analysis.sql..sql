SELECT*FROM companies LIMIT 5;
SELECT*FROM products LIMIT 5;
SELECT*FROM product_prices LIMIT 5;

SELECT
    comp.Company_name,
    prod.Product_id,
    prod.Product_description,
    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END) AS Company_MRP,
    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Distributor_Price
FROM companies AS comp
JOIN products AS prod
    ON comp.Company_id = prod.Company_id
JOIN product_prices AS prices
    ON prod.Product_id = prices.Product_id
GROUP BY
    comp.Company_name,
    prod.Product_id,
    prod.Product_description
ORDER BY prod.Product_id;

SELECT
    comp.Company_name,
    prod.Product_id,
    prod.Product_description,

    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END) AS Company_MRP,

    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Distributor_Price,

    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END)
    -
    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Price_Difference

FROM companies AS comp
JOIN products AS prod
    ON comp.Company_id = prod.Company_id
JOIN product_prices AS prices
    ON prod.Product_id = prices.Product_id

GROUP BY
    comp.Company_name,
    prod.Product_id,
    prod.Product_description

HAVING Company_MRP IS NOT NULL
   AND Distributor_Price IS NOT NULL

ORDER BY Price_Difference DESC;

SELECT
    comp.Company_name,
    prod.Product_id,
    prod.Product_description,
    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END) AS Company_MRP,
    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Distributor_Price,
    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END)
    -
    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Price_Difference
FROM companies AS comp
JOIN products AS prod
    ON comp.Company_id = prod.Company_id
JOIN product_prices AS prices
    ON prod.Product_id = prices.Product_id
GROUP BY
    comp.Company_name,
    prod.Product_id,
    prod.Product_description
HAVING Company_MRP IS NOT NULL
   AND Distributor_Price IS NOT NULL
ORDER BY Price_Difference DESC
LIMIT 10;

SELECT
    comp.Company_name,
    prod.Product_id,
    prod.Product_description,

    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END) AS Company_MRP,

    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Distributor_Price,

    ROUND(
        (
            MAX(CASE WHEN prices.Price_type = 'Company MRP'
                THEN prices.Price_amount END)
            -
            MAX(CASE WHEN prices.Price_type = 'Distributor Price'
                THEN prices.Price_amount END)
        )
        /
        MAX(CASE WHEN prices.Price_type = 'Company MRP'
            THEN prices.Price_amount END) * 100,
        2
    ) AS Difference_Percentage

FROM companies AS comp
JOIN products AS prod
    ON comp.Company_id = prod.Company_id
JOIN product_prices AS prices
    ON prod.Product_id = prices.Product_id

GROUP BY
    comp.Company_name,
    prod.Product_id,
    prod.Product_description

HAVING Company_MRP IS NOT NULL
   AND Distributor_Price IS NOT NULL
   AND Company_MRP > 0

ORDER BY Difference_Percentage DESC;


SELECT
    comp.Company_name,
    prod.Product_id,
    prod.Product_description,

    MAX(CASE WHEN prices.Price_type = 'Company MRP'
        THEN prices.Price_amount END) AS Company_MRP,

    MAX(CASE WHEN prices.Price_type = 'Distributor Price'
        THEN prices.Price_amount END) AS Distributor_Price,

    ROUND(
        (
            MAX(CASE WHEN prices.Price_type = 'Company MRP'
                THEN prices.Price_amount END)
            -
            MAX(CASE WHEN prices.Price_type = 'Distributor Price'
                THEN prices.Price_amount END)
        )
        / MAX(CASE WHEN prices.Price_type = 'Company MRP'
            THEN prices.Price_amount END) * 100,
        2
    ) AS Difference_Percentage

FROM companies AS comp
JOIN products AS prod
    ON comp.Company_id = prod.Company_id
JOIN product_prices AS prices
    ON prod.Product_id = prices.Product_id

GROUP BY
    comp.Company_name,
    prod.Product_id,
    prod.Product_description

HAVING Company_MRP IS NOT NULL
   AND Distributor_Price IS NOT NULL
   AND Company_MRP > 0

ORDER BY Difference_Percentage DESC
LIMIT 10;

SELECT
    comp.Company_name,

    COUNT(DISTINCT prod.Product_id) AS Total_Products,

    ROUND(AVG(
        (
            MAX_MRP.Company_MRP -
            MAX_DIST.Distributor_Price
        ) / MAX_MRP.Company_MRP * 100
    ), 2) AS Average_Difference_Percentage

FROM companies AS comp

JOIN products AS prod
    ON comp.Company_id = prod.Company_id

JOIN (
    SELECT
        Product_id,
        MAX(Price_amount) AS Company_MRP
    FROM product_prices
    WHERE Price_type = 'Company MRP'
    GROUP BY Product_id
) AS MAX_MRP
    ON prod.Product_id = MAX_MRP.Product_id

JOIN (
    SELECT
        Product_id,
        MAX(Price_amount) AS Distributor_Price
    FROM product_prices
    WHERE Price_type = 'Distributor Price'
    GROUP BY Product_id
) AS MAX_DIST
    ON prod.Product_id = MAX_DIST.Product_id

WHERE MAX_MRP.Company_MRP > 0

GROUP BY comp.Company_id, comp.Company_name

ORDER BY Average_Difference_Percentage DESC;

SELECT
    comp.Company_name,
    COUNT(DISTINCT prod.Product_id) AS Total_Products,
    ROUND(AVG(
        (mrp.Company_MRP - dp.Distributor_Price)
        / mrp.Company_MRP * 100
    ), 2) AS Average_Difference_Percentage
FROM companies comp
JOIN products prod
    ON comp.Company_id = prod.Company_id
JOIN (
    SELECT Product_id, MAX(Price_amount) AS Company_MRP
    FROM product_prices
    WHERE Price_type = 'Company MRP'
    GROUP BY Product_id
) mrp ON prod.Product_id = mrp.Product_id
JOIN (
    SELECT Product_id, MAX(Price_amount) AS Distributor_Price
    FROM product_prices
    WHERE Price_type = 'Distributor Price'
    GROUP BY Product_id
) dp ON prod.Product_id = dp.Product_id
WHERE mrp.Company_MRP > 0
GROUP BY comp.Company_id, comp.Company_name
ORDER BY Average_Difference_Percentage DESC;

SELECT
    c.Company_name,
    COUNT(DISTINCT p.Product_id) AS Total_Products,
    COUNT(DISTINCT CASE
        WHEN pp.Price_type = 'Company MRP'
        THEN p.Product_id END) AS MRP_Count,
    COUNT(DISTINCT CASE
        WHEN pp.Price_type = 'Distributor Price'
        THEN p.Product_id END) AS Distributor_Count
FROM companies c
LEFT JOIN products p
    ON c.Company_id = p.Company_id
LEFT JOIN product_prices pp
    ON p.Product_id = pp.Product_id
GROUP BY c.Company_id, c.Company_name
ORDER BY c.Company_id;

SELECT
    c.Company_name,
    COUNT(*) AS Products_With_Both_Prices
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
JOIN (
    SELECT
        Product_id
    FROM product_prices
    GROUP BY Product_id
    HAVING SUM(Price_type = 'Company MRP') > 0
       AND SUM(Price_type = 'Distributor Price') > 0
) x
    ON p.Product_id = x.Product_id
GROUP BY c.Company_id, c.Company_name
ORDER BY Products_With_Both_Prices DESC;

SELECT
    c.Company_name,
    p.Product_id,
    p.Product_description,
    mrp.Company_MRP,
    seller.Seller_Price,

    ROUND(
        (mrp.Company_MRP - seller.Seller_Price),
        2
    ) AS Price_Difference,

    ROUND(
        (mrp.Company_MRP - seller.Seller_Price)
        / mrp.Company_MRP * 100,
        2
    ) AS Difference_Percentage

FROM companies c

JOIN products p
    ON c.Company_id = p.Company_id

JOIN (
    SELECT Product_id,
           MAX(Price_amount) AS Company_MRP
    FROM product_prices
    WHERE Price_type = 'Company MRP'
    GROUP BY Product_id
) mrp
    ON p.Product_id = mrp.Product_id

JOIN (
    SELECT Product_id,
           MIN(Price_amount) AS Seller_Price
    FROM product_prices
    WHERE Price_type = 'Seller Listing Price'
    GROUP BY Product_id
) seller
    ON p.Product_id = seller.Product_id

WHERE mrp.Company_MRP > 0

ORDER BY Difference_Percentage DESC;


SELECT
Price_type,
COUNT(DISTINCT Product_id) AS
Total_Products
FROM product_prices
GROUP BY Price_type;

SELECT
    a.Product_id,
    a.Price_amount AS Company_MRP,
    b.Price_amount AS Seller_Price
FROM product_prices a
JOIN product_prices b
    ON a.Product_id = b.Product_id
WHERE a.Price_type = 'Company MRP'
  AND b.Price_type = 'Seller Listing Price';
  
  
  SELECT
    c.Company_name,
    COUNT(DISTINCT p.Product_id) AS Seller_Listing_Products
FROM companies c
JOIN products p ON c.Company_id = p.Company_id
JOIN product_prices pp ON p.Product_id = pp.Product_id
WHERE pp.Price_type = 'Seller Listing Price'
GROUP BY c.Company_id, c.Company_name
ORDER BY c.Company_id;
  
  
  SELECT
    c.Company_name,
    COUNT(DISTINCT p.Product_id) AS Distributor_Price_Products
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
JOIN product_prices pp
    ON p.Product_id = pp.Product_id
WHERE pp.Price_type = 'Distributor Price'
AND c.Company_name IN (
    'Sanjiwani Sure Life',
    'Netsurf Network',
    'OK Life Care'
)
GROUP BY c.Company_id, c.Company_name
ORDER BY c.Company_id;

SELECT
    c.Company_name,
    COUNT(pp.Price_id) AS Total_Records,
    MIN(pp.Price_amount) AS Lowest_Price,
    MAX(pp.Price_amount) AS Highest_Price,
    ROUND(AVG(pp.Price_amount), 2) AS Average_Price
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
JOIN product_prices pp
    ON p.Product_id = pp.Product_id
WHERE pp.Price_type = 'Seller Listing Price'
GROUP BY c.Company_id, c.Company_name
ORDER BY c.Company_id;


SELECT 
c.Company_name,
COUNT(DISTINCT p.Product_id)AS 
Company_MRP_Products
FROM companies c
JOIN products p
ON c.Company_id=p.Company_id
JOIN product_prices pp
ON p.Product_id=pp.Product_id
WHERE pp.Price_type='Company MRP'
AND c.Company_name IN('Sanjivani Sure Life',
'Netsurf Network','OK Life Care')
GROUP BY c.Company_id,c.Company_name
ORDER BY c.Company_id;



SELECT
c.Company_name,
p.Product_id,
p.Product_description,
pp.Price_amount  AS 
Seller_Listing_Price
FROM companies c
JOIN products p
ON c.Company_id=p.Company_id
JOIN product_prices pp
ON p.Product_id=pp.Product_id
WHERE pp.Price_type='Seller Listing Price'
ORDER BY c.Company_id,p.Product_id;

SELECT
c.Company_name,
p.Product_description,
pp.Price_amount AS Seller_Price
FROM companies c
JOIN products p
ON c.Company_id=p.Company_id
JOIN product_prices pp
ON p.Product_id=pp.Product_id
WHERE pp.Price_type='Seller Listing Price'
ORDER BY pp.Price_amount DESC LIMIT 5;


SELECT *
FROM products
WHERE Company_id=6;


SELECT
c.Company_name,
p.Product_name,
pp.Price_amount AS Seller_Price
FROM companies c
JOIN products p
ON c.Company_id=p.Company_id
JOIN product_prices pp
ON p.Product_id=pp.Product_id
WHERE pp.Price_type='Seller Listing Price'
ORDER BY pp.Price_amount DESC LIMIT 5;


SELECT 
c.Company_name,
p.Product_name,
pp.Price_amount AS Seller_Price
FROM companies c
JOIN products p
ON c.Company_id=p.Company_id
JOIN product_prices pp
ON p.Product_id=pp.Product_id
WHERE pp.Price_type='Seller Listing Pricee'
ORDER BY pp.Price_amount ASC LIMIT 5;

SELECT 
Price_type,
COUNT(*) AS Total_Records
FROM product_prices
GROUP BY Price_type;


SELECT*
FROM product_prices
WHERE Price_type='Seller Listing Price'
LIMIT 5;

SELECT
Product_id,
Price_amount
FROM product_prices
WHERE Price_type='Seller listing Price'
ORDER BY Price_amount ASC 
LIMIT 5;

SELECT
Product_id,
Product_name,
Company_id
FROM products
WHERE Product_id IN (1,6,67,2,3);

SELECT
    c.Company_name,
    p.Product_name,
    pp.Price_amount AS Seller_Price,
    CASE
        WHEN pp.Price_amount = (
            SELECT MAX(pp2.Price_amount)
            FROM products p2
            JOIN product_prices pp2
                ON p2.Product_id = pp2.Product_id
            WHERE p2.Company_id = c.Company_id
              AND pp2.Price_type = 'Seller Listing Price'
        ) THEN 'Highest'
        WHEN pp.Price_amount = (
            SELECT MIN(pp3.Price_amount)
            FROM products p3
            JOIN product_prices pp3
                ON p3.Product_id = pp3.Product_id
            WHERE p3.Company_id = c.Company_id
              AND pp3.Price_type = 'Seller Listing Price'
        ) THEN 'Lowest'
    END AS Price_Category
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
JOIN product_prices pp
    ON p.Product_id = pp.Product_id
WHERE pp.Price_type = 'Seller Listing Price'
  AND (
      pp.Price_amount = (
          SELECT MAX(pp2.Price_amount)
          FROM products p2
          JOIN product_prices pp2
              ON p2.Product_id = pp2.Product_id
          WHERE p2.Company_id = c.Company_id
            AND pp2.Price_type = 'Seller Listing Price'
      )
      OR pp.Price_amount = (
          SELECT MIN(pp3.Price_amount)
          FROM products p3
          JOIN product_prices pp3
              ON p3.Product_id = pp3.Product_id
          WHERE p3.Company_id = c.Company_id
            AND pp3.Price_type = 'Seller Listing Price'
      )
  )
ORDER BY c.Company_id, pp.Price_amount;

SELECT
    c.Company_name,
    COUNT(pp.Price_id) AS Total_Products,
    SUM(pp.Price_amount) AS Total_Price,
    ROUND(AVG(pp.Price_amount), 2) AS Average_Price
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
JOIN product_prices pp
    ON p.Product_id = pp.Product_id
WHERE pp.Price_type = 'Seller Listing Price'
GROUP BY c.Company_id, c.Company_name
ORDER BY Average_Price DESC;

SELECT
    c.Company_name,
    COUNT(DISTINCT p.Product_id) AS Total_Products,
    COUNT(DISTINCT pp.Product_id) AS Products_With_Seller_Price,
    COUNT(DISTINCT p.Product_id)
      - COUNT(DISTINCT pp.Product_id) AS Missing_Price_Products
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
LEFT JOIN product_prices pp
    ON p.Product_id = pp.Product_id
    AND pp.Price_type = 'Seller Listing Price'
WHERE c.Company_id IN (1, 5, 6)
GROUP BY c.Company_id, c.Company_name
ORDER BY c.Company_id;

SELECT
    c.Company_name,
    COUNT(DISTINCT p.Product_id) AS Total_Products,
    COUNT(DISTINCT pp.Product_id) AS Products_With_Price,
    ROUND(AVG(pp.Price_amount), 2) AS Average_Seller_Price,
    MIN(pp.Price_amount) AS Lowest_Seller_Price,
    MAX(pp.Price_amount) AS Highest_Seller_Price
FROM companies c
JOIN products p
    ON c.Company_id = p.Company_id
LEFT JOIN product_prices pp
    ON p.Product_id = pp.Product_id
    AND pp.Price_type = 'Seller Listing Price'
GROUP BY c.Company_id, c.Company_name
ORDER BY c.Company_id;


SELECT 
p.Product_id,
p.Product_name,
MAX(CASE
WHEN pp.Price_type='Company MRP'
THEN pp.Price_amount END)AS Company_MRP,
MAX(CASE
WHEN pp.Price_type='Distributor Price'
THEN pp.Price_amount END)AS Distributor_Price,

MAX(CASE 
WHEN pp.Price_type='Company MRP'
THEN pp.Price_amount END)
- 
MAX(CASE
WHEN pp.Price_type='Distributor Price'
THEN pp.Price_amount END)AS Price_Difference
FROM products p
JOIN product_prices pp
ON p.Product_id=pp.Product_id

GROUP BY p.Product_id,p.Product_name;


SELECT
Product_id,Price_type,
COUNT(*)AS Total_Records
FROM  product_prices
GROUP BY Product_id,Price_type
HAVING COUNT(*)>1;

SELECT
c.Company_name,
AVG(pp.Price_amount)AS Average_Price
FROM companies c
JOIN products p
ON c.Company_id=p.company_id
JOIN product_prices pp
ON p.Product_id=pp.Product_id
WHERE pp.Price_type='Company MRP'
GROUP BY c.Company_id,c.Company_name
ORDER BY Average_Price DESC;

SELECT c.Company_name
FROM companies c
LEFT JOIN products p
ON c.Company_id=p.Company_id
LEFT JOIN product_prices pp
ON p.Product_id = pp.Product_id
AND pp.Price_type ='Company MRP'
WHERE  pp.Price_id IS NULL;

SELECT
c.Company_name,
COUNT(DISTINCT  p.Product_id)AS 
total_products,
COUNT(DISTINCT pp.Product_id)AS
Products_With_Company_MRP
FROM companies c
LEFT JOIN products p
ON c.Company_id=p.Company_id
LEFT JOIN product_prices pp
ON p.Product_id=pp.Product_id
AND pp.Price_type ='Company MRP'
GROUP BY c.Company_id,c.Company_name
ORDER BY c.Company_id;

CREATE TABLE 
company_compensation_analysis(
Compensation_id INT AUTO_INCREMENT PRIMARY KEY,
Company_id INT NOT NULL,
Compensation_type VARCHAR(100),
Rate_value DECIMAL(10,4) NULL,
Rate_unit VARCHAR(50),
Applicable_on VARCHAR(150),
Qualification VARCHAR(255),
Recruitment_only VARCHAR(20),
Effective_data DATE,
Source_URL TEXT,
Verification_status VARCHAR(30)
DEFAULT 'Pending',
Notes TEXT,
FOREIGN KEY(Company_id)
REFERENCES companies(Company_id));

SELECT Company_id,Company_name
FROM companies
ORDER BY Company_id;

INSERT INTO company_compensation_analysis
(Company_id,Compensation_type,Rate_value,Rate_unit,Applicable_on,Qualification,Recruitment_only,Verification_status,Notes)
VALUES
(1,'First Generation Royalty',4,'INR per Point','First Generation Sales',
'As per company business plan','No','Pending','Official plan verification required'),
(1,'Second Generation Royalty',2,'INR per Point','Second Generation Sales',
'As per company business plan','No','Pending','Official plan verification required'),
(1,'Third Generation Royalty',1,'INR per Point','Third Generation Sales',
'As per company business plan','No','Pending','Official plan verification required');

INSERT INTO company_compensation_analysis
(Company_id,Compensation_type,Rate_value,
Rate_unit,Applicable_on,Qualification,Recruitment_only,Verification_status,Notes)
VALUES
(2,'Bronze Rank Commission',9.866667,'Percentage','Sales Commission Pool','Broze Rank','No','Pending',
'Official plan verification required'),
(2,'Silver Rank Commission',10.266670,'Percentage','Sales Commission Pool','Silver Rank','No','Pending',
'Official plan verification required'),
(2,'Topaz Rank Commission',20.666670,'Percentage','Sales Commission Pool','Topaz Rank','No','Pending',
'Official plan verification required');

ALTER TABLE company_compensation_analysis
MODIFY Rate_value DECIMAL(12,6) NULL;


SELECT*FROM company_compensation_analysis
WHERE Company_id=2;

INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes, Source_URL)
VALUES
(3, 'Retail Profit', NULL,
 NULL, 'Personal Product Sales',
 'Product must be sold to customer',
 'No', 'Verified',
 'Profit from retail selling',
 'https://www.milifestylemarketing.com/faq.aspx'),

(3, 'Individual Sales Bonus', NULL,
 NULL, 'Personal Sales Volume',
 'Based on individual sales volume',
 'No', 'Verified',
 'Exact rate not specified in FAQ',
 'https://www.milifestylemarketing.com/faq.aspx'),

(3, 'Growth Incentives', NULL,
 NULL, 'Team Product Sales',
 'Based on team sales volume',
 'No', 'Verified',
 'Exact rate not specified in FAQ',
 'https://www.milifestylemarketing.com/faq.aspx');
SELECT*FROM company_compensation_analysis
WHERE Company_id=4;

INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(4, 'Personal Sales Commission', NULL,
 NULL, 'Personal Product Sales',
 'As per company plan', 'No', 'Pending',
 'Exact percentage requires verification'),

(4, 'Team Sales Commission', NULL,
 NULL, 'Team Product Sales',
 'As per company plan', 'No', 'Pending',
 'Exact percentage requires verification'),

(4, 'Recruitment Bonus', NULL,
 NULL, 'New Distributor Recruitment',
 'Not payable for recruitment alone', 'No', 'Pending',
 'Verify with official company policy');


SELECT*FROM company_compensation_analysis
WHERE Company_id=5;


INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(5, 'Retail Profit', NULL,
 NULL, 'Personal Product Sales',
 'As per company plan', 'No', 'Pending',
 'Retail profit; exact rate requires verification'),

(5, 'Team Sales Commission', NULL,
 NULL, 'Team Sales Volume',
 'As per company plan', 'No', 'Pending',
 'Team sales incentives; exact rate requires verification'),

(5, 'Training Incentive', NULL,
 NULL, 'Training Activities',
 'As per company plan', 'No', 'Pending',
 'Eligibility and amount require verification');
 
 
 SELECT*FROM company_compensation_analysis
WHERE Company_id=6;
 
 
 
 INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(6, 'Performance Bonus', 3,
 'Percentage', 'Sales Volume',
 '1 to 2500 BV', 'No', 'Pending',
 'August 2022 plan; current validity to verify'),

(6, 'Performance Bonus', 4,
 'Percentage', 'Sales Volume',
 '2501 to 4999 BV', 'No', 'Pending',
 'August 2022 plan; current validity to verify'),

(6, 'Performance Bonus', 6,
 'Percentage', 'Sales Volume',
 '5000 BV and above', 'No', 'Pending',
 'August 2022 plan; current validity to verify');
 
 SELECT*FROM company_compensation_analysis
WHERE Company_id=7;
 
 
 INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(7, 'Performance Bonus', 5,
 'Percentage', 'Personal and Group PV',
 'Distributor', 'No', 'Pending',
 'Plan version and current validity to verify'),

(7, 'Performance Bonus', 8,
 'Percentage', 'Personal and Group PV',
 'Senior Distributor', 'No', 'Pending',
 'Plan version and current validity to verify'),

(7, 'Performance Bonus', 12,
 'Percentage', 'Personal and Group PV',
 'Assistant Bronze Director', 'No', 'Pending',
 'Plan version and current validity to verify'),

(7, 'Performance Bonus', 16,
 'Percentage', 'Personal and Group PV',
 'Bronze Director', 'No', 'Pending',
 'Plan version and current validity to verify');
 
 
SELECT*FROM company_compensation_analysis
WHERE Company_id=8;

INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(8, 'Retail Profit', 20,
 'Percentage', 'Product retail sales',
 'Retail sale', 'No', 'Pending',
 'Previously reported retail margin; current plan verification required'),

(8, 'Performance Bonus', NULL,
 'Percentage', 'Personal and Group Sales',
 'Based on sales performance', 'No', 'Pending',
 'Exact current percentage and eligibility require official plan verification'),

(8, 'Power of 4 Bonus', 5,
 'Percentage', 'Eligible group sales pool',
 'Power of 4 qualification', 'No', 'Pending',
 'Previously reported figure; current plan verification required');
 
 
SELECT*FROM company_compensation_analysis
WHERE Company_id=9;
 
 
 INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(9, 'Performance Bonus', 3, 'Percentage', 'Personal and Group PV',
 '200 PV', 'No', 'Pending', 'PV slab; plan version verification required'),

(9, 'Performance Bonus', 6, 'Percentage', 'Personal and Group PV',
 '600 PV', 'No', 'Pending', 'PV slab; plan version verification required'),

(9, 'Performance Bonus', 9, 'Percentage', 'Personal and Group PV',
 '1200 PV', 'No', 'Pending', 'PV slab; plan version verification required'),

(9, 'Performance Bonus', 12, 'Percentage', 'Personal and Group PV',
 '2400 PV', 'No', 'Pending', 'PV slab; plan version verification required'),

(9, 'Performance Bonus', 15, 'Percentage', 'Personal and Group PV',
 '4000 PV', 'No', 'Pending', 'PV slab; plan version verification required'),

(9, 'Performance Bonus', 18, 'Percentage', 'Personal and Group PV',
 '7000 PV', 'No', 'Pending', 'PV slab; plan version verification required'),

(9, 'Performance Bonus', 21, 'Percentage', 'Personal and Group PV',
 '10000 PV', 'No', 'Pending', 'PV slab; plan version verification required');
 
 
 SELECT*FROM company_compensation_analysis
WHERE Company_id=10;


INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(10, 'Distributor Discount', 25, 'Percentage',
 'Product purchase', 'Initial level', 'No', 'Pending',
 'Previously reported discount level; current plan verification required'),

(10, 'Distributor Discount', 35, 'Percentage',
 'Product purchase', 'Higher level', 'No', 'Pending',
 'Previously reported discount level; current plan verification required'),

(10, 'Distributor Discount', 42, 'Percentage',
 'Product purchase', 'Higher level', 'No', 'Pending',
 'Previously reported discount level; current plan verification required'),

(10, 'Distributor Discount', 50, 'Percentage',
 'Product purchase', 'Supervisor level', 'No', 'Pending',
 'Previously reported discount level; current plan verification required'),

(10, 'Volume Rebate', 1, 'Percentage',
 'Eligible sales volume', 'Based on qualification', 'No', 'Pending',
 'Previously reported range; exact current terms require verification'),

(10, 'Volume Rebate', 5, 'Percentage',
 'Eligible sales volume', 'Higher qualification', 'No', 'Pending',
 'Previously reported range; exact current terms require verification');


INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(11, 'Performance Bonus', 3, 'Percentage',
 'Personal and Group Sales', 'Entry level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required'),

(11, 'Performance Bonus', 6, 'Percentage',
 'Personal and Group Sales', 'Higher level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required'),

(11, 'Performance Bonus', 9, 'Percentage',
 'Personal and Group Sales', 'Higher level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required'),

(11, 'Performance Bonus', 12, 'Percentage',
 'Personal and Group Sales', 'Higher level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required'),

(11, 'Performance Bonus', 15, 'Percentage',
 'Personal and Group Sales', 'Higher level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required'),

(11, 'Performance Bonus', 18, 'Percentage',
 'Personal and Group Sales', 'Higher level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required'),

(11, 'Performance Bonus', 22, 'Percentage',
 'Personal and Group Sales', 'Top level', 'No', 'Pending',
 'Previously reported plan figure; current India plan verification required');
 
  SELECT*FROM company_compensation_analysis
WHERE Company_id=12;
 
 INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(12, 'Sales Incentive', NULL,
 'Percentage', 'Product sales',
 'Nayi Udaan plan', 'No', 'Pending',
 'Exact incentive rate and current plan terms require official verification');
 
 
  SELECT*FROM company_compensation_analysis
WHERE Company_id=13;
 
 
 INSERT INTO company_compensation_analysis
(Company_id, Compensation_type, Rate_value,
 Rate_unit, Applicable_on, Qualification,
 Recruitment_only, Verification_status, Notes)
VALUES
(13, 'Royalty Bonus', NULL, 'Percentage',
 'Own and Group Purchase Volume', 'Eligible Associate Buyer',
 'No', 'Pending', 'Exact rate requires official plan verification'),

(13, 'Technical Bonus', NULL, 'Percentage',
 'Group Purchase Volume', 'As per plan qualification',
 'No', 'Pending', 'Exact rate requires official plan verification'),

(13, 'Vital Growth Bonus', NULL, 'Percentage',
 'Eligible Purchase Volume', 'As per plan qualification',
 'No', 'Pending', 'Exact rate requires official plan verification'),

(13, 'Consistency Reward', NULL, 'Amount',
 'Purchase Volume', 'Minimum PV qualification',
 'No', 'Pending', 'Reward amount and current eligibility require verification');
 
 
 SELECT
 Company_id,
 COUNT(*)AS Total_Records
 FROM company_compensation_analysis
 GROUP BY Company_id
 ORDER BY Company_id;
 


SELECT
c.Company_name,
COUNT(*)AS Pending_Records
FROM company_compensation_analysis a
JOIN companies c
ON a.Company_id=c.Company_id
WHERE a.Verification_status='Pending'
GROUP BY c.Company_name;

USE mlm_reaserch;

SELECT
    c.Company_name,
    p.Product_id,
    p.Product_name,

    MAX(CASE
        WHEN pp.Price_type = 'Company MRP'
        THEN pp.Price_amount
    END) AS Company_MRP,

    MAX(CASE
        WHEN pp.Price_type = 'Distributor Price'
        THEN pp.Price_amount
    END) AS Distributor_Price,

    MAX(CASE
        WHEN pp.Price_type = 'Company MRP'
        THEN pp.Price_amount
    END)
    -
    MAX(CASE
        WHEN pp.Price_type = 'Distributor Price'
        THEN pp.Price_amount
    END) AS Price_Difference

FROM products p

JOIN companies c
    ON p.Company_id = c.Company_id

LEFT JOIN product_prices pp
    ON p.Product_id = pp.Product_id

GROUP BY
    c.Company_name,
    p.Product_id,
    p.Product_name

ORDER BY
    c.Company_name,
    p.Product_id;


