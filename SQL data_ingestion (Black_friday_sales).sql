SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Black Friday Data.csv'
INTO TABLE black_friday_data
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(User_ID, Product_ID, Gender, Age, Occupation, City_Category, Stay_In_Current_City_Years, 
 Marital_Status, Product_Category_1, @pc2, @pc3, Purchase)
SET 
  Product_Category_2 = NULLIF(@pc2, ''),
  Product_Category_3 = NULLIF(@pc3, '');
  SELECT COUNT(*) AS total_rows FROM black_friday_data;
  SELECT * FROM black_friday_data LIMIT 10;
  SELECT COUNT(*) AS null_category_2 FROM black_friday_data WHERE Product_Category_2 IS NULL;
SELECT COUNT(*) AS null_category_3 FROM black_friday_data WHERE Product_Category_3 IS NULL;
SELECT COUNT(DISTINCT User_ID) AS unique_customers FROM black_friday_data;
SELECT COUNT(DISTINCT Product_ID) AS unique_products FROM black_friday_data;