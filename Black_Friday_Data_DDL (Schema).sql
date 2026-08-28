CREATE database IF NOT EXISTS black_friday_analysis;
USE black_friday_analysis;
CREATE TABLE black_friday_data (
    User_ID BIGINT NOT NULL,
    Product_ID VARCHAR(20) NOT NULL,
    Gender CHAR(1),
    Age VARCHAR(10),
    Occupation TINYINT,
    City_Category CHAR(1),
    Stay_In_Current_City_Years VARCHAR(5),
    Marital_Status TINYINT,
    Product_Category_1 TINYINT,
    Product_Category_2 TINYINT,
    Product_Category_3 TINYINT,
    Purchase INT NOT NULL,
    PRIMARY KEY (User_ID, Product_ID),
    CONSTRAINT chk_purchase_positive CHECK (Purchase > 0)
);
CREATE VIEW customer_info AS
SELECT DISTINCT User_ID, Gender, Age, Occupation, City_Category, Stay_In_Current_City_Years, Marital_Status
FROM black_friday_data;
CREATE VIEW product_info AS
SELECT DISTINCT Product_ID, Product_Category_1, Product_Category_2, Product_Category_3
FROM black_friday_data;
CREATE VIEW transaction_data AS
SELECT User_ID, Product_ID, Purchase
FROM black_friday_data;
DESCRIBE black_friday_data;
