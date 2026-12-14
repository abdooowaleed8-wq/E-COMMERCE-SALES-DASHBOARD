SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

USE Olist_Ecommerce_Analysis;
GO

SELECT
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY t.name;

USE Olist_Ecommerce_Analysis;
GO

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_customers_dataset'
ORDER BY ORDINAL_POSITION;


SELECT
    COUNT(*) AS TotalRows,
    COUNT(customer_id) AS CustomerID_Count,
    COUNT(customer_unique_id) AS UniqueID_Count,
    COUNT(customer_zip_code_prefix) AS ZipCode_Count,
    COUNT(customer_city) AS City_Count,
    COUNT(customer_state) AS State_Count
FROM olist_customers_dataset;

SELECT
    customer_id,
    COUNT(*) AS DuplicateCount
FROM olist_customers_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1;

USE Olist_Ecommerce_Analysis;
GO

SELECT
    customer_unique_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_customers_dataset
GROUP BY customer_unique_id
HAVING COUNT(*) > 1;


SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT customer_unique_id) AS UniqueCustomers
FROM dbo.olist_customers_dataset;


SELECT
    COUNT(*) AS EmptyCityCount
FROM dbo.olist_customers_dataset
WHERE customer_city IS NULL
   OR LTRIM(RTRIM(customer_city)) = '';

   SELECT
    COUNT(*) AS EmptyStateCount
FROM dbo.olist_customers_dataset
WHERE customer_state IS NULL
   OR LTRIM(RTRIM(customer_state)) = '';

   SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_orders_dataset'
ORDER BY ORDINAL_POSITION;





SELECT
    COUNT(*) AS TotalRows,
    COUNT(order_id) AS OrderID,
    COUNT(customer_id) AS CustomerID,
    COUNT(order_status) AS OrderStatus,
    COUNT(order_purchase_timestamp) AS PurchaseDate,
    COUNT(order_approved_at) AS ApprovedDate,
    COUNT(order_delivered_carrier_date) AS CarrierDate,
    COUNT(order_delivered_customer_date) AS DeliveredDate,
    COUNT(order_estimated_delivery_date) AS EstimatedDate
FROM dbo.olist_orders_dataset;

USE Olist_Ecommerce_Analysis;
GO

SELECT DB_NAME() AS CurrentDatabase;

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%customers%';

SELECT
    customer_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_customers_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    customer_unique_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_customers_dataset
GROUP BY customer_unique_id
HAVING COUNT(*) > 1;

SELECT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state
FROM dbo.olist_customers_dataset
WHERE customer_unique_id = '<customer_unique_id>';

SELECT
    COUNT(*) AS EmptyCityCount
FROM olist_customers_dataset
WHERE LTRIM(RTRIM(customer_city)) = '';

SELECT
    COUNT(*) AS EmptyStateCount
FROM dbo.olist_customers_dataset
WHERE LTRIM(RTRIM(customer_state)) = '';

SELECT
    MIN(customer_zip_code_prefix) AS MinZipCode,
    MAX(customer_zip_code_prefix) AS MaxZipCode
FROM dbo.olist_customers_dataset;

SELECT
    COUNT(*) AS InvalidZipCodeCount
FROM dbo.olist_customers_dataset
WHERE customer_zip_code_prefix < 1000
   OR customer_zip_code_prefix > 99999;

   SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_customers_dataset
GROUP BY
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(*) - COUNT(order_id) AS MissingOrderID,
    COUNT(*) - COUNT(customer_id) AS MissingCustomerID,
    COUNT(*) - COUNT(order_status) AS MissingOrderStatus,
    COUNT(*) - COUNT(order_purchase_timestamp) AS MissingPurchaseDate,
    COUNT(*) - COUNT(order_approved_at) AS MissingApprovedDate,
    COUNT(*) - COUNT(order_delivered_carrier_date) AS MissingCarrierDate,
    COUNT(*) - COUNT(order_delivered_customer_date) AS MissingDeliveredDate,
    COUNT(*) - COUNT(order_estimated_delivery_date) AS MissingEstimatedDate
FROM dbo.olist_orders_dataset;

SELECT
    order_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    order_status,
    COUNT(*) AS TotalOrders
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY TotalOrders DESC;

SELECT
    COUNT(*) AS InvalidDateCount
FROM dbo.olist_orders_dataset
WHERE
    (order_approved_at < order_purchase_timestamp)
    OR (order_delivered_carrier_date < order_approved_at)
    OR (order_delivered_customer_date < order_delivered_carrier_date)
    OR (order_delivered_customer_date < order_purchase_timestamp);

	SELECT
    order_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date
FROM dbo.olist_orders_dataset
WHERE
    (order_approved_at < order_purchase_timestamp)
    OR (order_delivered_carrier_date < order_approved_at)
    OR (order_delivered_customer_date < order_delivered_carrier_date)
    OR (order_delivered_customer_date < order_purchase_timestamp);


	SELECT
    SUM(CASE WHEN order_approved_at < order_purchase_timestamp
        THEN 1 ELSE 0 END) AS ApprovedBeforePurchase,

    SUM(CASE WHEN order_delivered_carrier_date < order_approved_at
        THEN 1 ELSE 0 END) AS CarrierBeforeApproval,

    SUM(CASE WHEN order_delivered_customer_date < order_delivered_carrier_date
        THEN 1 ELSE 0 END) AS DeliveredBeforeCarrier,

    SUM(CASE WHEN order_delivered_customer_date < order_purchase_timestamp
        THEN 1 ELSE 0 END) AS DeliveredBeforePurchase
FROM dbo.olist_orders_dataset;


SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_order_items_dataset'
ORDER BY ORDINAL_POSITION;


SELECT
    COUNT(*) AS TotalRows,
    COUNT(order_id) AS OrderID_Count,
    COUNT(order_item_id) AS ItemID_Count,
    COUNT(product_id) AS ProductID_Count,
    COUNT(seller_id) AS SellerID_Count,
    COUNT(shipping_limit_date) AS ShippingDate_Count,
    COUNT(price) AS Price_Count,
    COUNT(freight_value) AS Freight_Count
FROM dbo.olist_order_items_dataset;

SELECT
    order_id,
    order_item_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_order_items_dataset
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(order_id) AS OrderID_Count,
    COUNT(order_item_id) AS ItemID_Count,
    COUNT(product_id) AS ProductID_Count,
    COUNT(seller_id) AS SellerID_Count,
    COUNT(shipping_limit_date) AS ShippingDate_Count,
    COUNT(price) AS Price_Count,
    COUNT(freight_value) AS Freight_Count
FROM dbo.olist_order_items_dataset;

SELECT
    SUM(CASE WHEN price <= 0 THEN 1 ELSE 0 END) AS InvalidPrice,
    SUM(CASE WHEN freight_value < 0 THEN 1 ELSE 0 END) AS InvalidFreight,
    SUM(CASE WHEN shipping_limit_date IS NULL THEN 1 ELSE 0 END) AS MissingShippingDate
FROM dbo.olist_order_items_dataset;


SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_order_payments_dataset'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(order_id) AS OrderID_Count,
    COUNT(payment_sequential) AS Sequential_Count,
    COUNT(payment_type) AS PaymentType_Count,
    COUNT(payment_installments) AS Installments_Count,
    COUNT(payment_value) AS PaymentValue_Count
FROM dbo.olist_order_payments_dataset;

SELECT
    order_id,
    payment_sequential,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_order_payments_dataset
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

SELECT
    SUM(CASE WHEN payment_value <= 0 THEN 1 ELSE 0 END) AS InvalidPaymentValue,
    SUM(CASE WHEN payment_installments < 1 THEN 1 ELSE 0 END) AS InvalidInstallments
FROM dbo.olist_order_payments_dataset;

SELECT payment_type, COUNT(*) AS TotalPayments
FROM dbo.olist_order_payments_dataset
GROUP BY payment_type
ORDER BY TotalPayments DESC;

SELECT *
FROM dbo.olist_order_payments_dataset
WHERE payment_value <= 0
   OR payment_installments < 1;

   SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_order_reviews_dataset'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(review_id) AS ReviewID_Count,
    COUNT(order_id) AS OrderID_Count,
    COUNT(review_score) AS Score_Count,
    COUNT(review_comment_title) AS Title_Count,
    COUNT(review_comment_message) AS Message_Count,
    COUNT(review_creation_date) AS CreationDate_Count,
    COUNT(review_answer_timestamp) AS AnswerDate_Count
FROM dbo.olist_order_reviews_dataset;

SELECT review_id, COUNT(*) AS DuplicateCount
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1;

SELECT
    MIN(review_score) AS MinScore,
    MAX(review_score) AS MaxScore,
    AVG(CAST(review_score AS FLOAT)) AS AverageScore,
    COUNT(*) AS TotalReviews
FROM dbo.olist_order_reviews_dataset;

SELECT
    COUNT(*) AS TotalDuplicateGroups,
    SUM(DuplicateCount) AS TotalRowsInDuplicateGroups
FROM (
    SELECT review_id, COUNT(*) AS DuplicateCount
    FROM dbo.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
) AS D;

SELECT 
 column_name,
 Data_TyPe,
 Is_Nullable
FROM INFORMATION_SCHEMA.COLUMNS
WHERE Table_name='olist_products_dataset'
ORDER BY Ordinal_Position;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(product_id) AS ProductID,
    COUNT(product_category_name) AS Category,
    COUNT(product_name_lenght) AS NameLength,
    COUNT(product_description_lenght) AS DescriptionLength,
    COUNT(product_photos_qty) AS Photos,
    COUNT(product_weight_g) AS Weight,
    COUNT(product_length_cm) AS Length,
    COUNT(product_height_cm) AS Height,
    COUNT(product_width_cm) AS Width
FROM dbo.olist_products_dataset;

SELECT
    product_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_products_dataset
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT *
FROM dbo.olist_products_dataset
WHERE product_weight_g <= 0
   OR product_length_cm <= 0
   OR product_height_cm <= 0
   OR product_width_cm <= 0;


SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_sellers_dataset'
ORDER BY ORDINAL_POSITION;
  
  SELECT
    COUNT(*) AS TotalRows,
    COUNT(seller_id) AS SellerID,
    COUNT(seller_zip_code_prefix) AS ZipCode,
    COUNT(seller_city) AS City,
    COUNT(seller_state) AS State
FROM dbo.olist_sellers_dataset;


SELECT
    seller_id,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_sellers_dataset
GROUP BY seller_id
HAVING COUNT(*) > 1;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_geolocation_dataset'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(geolocation_zip_code_prefix) AS ZipCode,
    COUNT(geolocation_lat) AS Latitude,
    COUNT(geolocation_lng) AS Longitude,
    COUNT(geolocation_city) AS City,
    COUNT(geolocation_state) AS State
FROM dbo.olist_geolocation_dataset;

SELECT
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS DuplicateCount
FROM dbo.olist_geolocation_dataset
GROUP BY
    geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    geolocation_city,
    geolocation_state
HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS DuplicateGroups,
    SUM(DuplicateCount) AS RowsInDuplicateGroups
FROM (
    SELECT COUNT(*) AS DuplicateCount
    FROM dbo.olist_geolocation_dataset
    GROUP BY
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    HAVING COUNT(*) > 1
) AS D;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'product_category_name_translation'
ORDER BY ORDINAL_POSITION;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(column1) AS Column1_Count,
    COUNT(column2) AS Column2_Count
FROM dbo.product_category_name_translation;


SELECT
    column1,
    COUNT(*) AS DuplicateCount
FROM dbo.product_category_name_translation
GROUP BY column1
HAVING COUNT(*) > 1;

SELECT *
FROM dbo.product_category_name_translation
WHERE TRIM(column1) = ''
   OR TRIM(column2) = '';

-- Create clean schema if it doesn't exist
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'clean'
)
BEGIN
    EXEC('CREATE SCHEMA clean');
END;


SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'clean'
ORDER BY TABLE_NAME;

SELECT
    order_status,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS MissingApproved,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS MissingCarrier,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS MissingDelivered
FROM clean.olist_orders_dataset
GROUP BY order_status
ORDER BY order_status;


SELECT *
FROM clean.olist_orders_dataset
WHERE order_status = 'delivered'
AND (
    order_approved_at IS NULL
    OR order_delivered_carrier_date IS NULL
    OR order_delivered_customer_date IS NULL
);

SELECT COUNT(*) AS InvalidDateOrders
FROM clean.olist_orders_dataset
WHERE
    (order_approved_at < order_purchase_timestamp)
    OR (order_delivered_carrier_date < order_approved_at)
    OR (order_delivered_customer_date < order_delivered_carrier_date);


SELECT
    SUM(CASE WHEN order_approved_at < order_purchase_timestamp THEN 1 ELSE 0 END) AS ApprovedBeforePurchase,

    SUM(CASE WHEN order_delivered_carrier_date < order_approved_at THEN 1 ELSE 0 END) AS CarrierBeforeApproved,

    SUM(CASE WHEN order_delivered_customer_date < order_delivered_carrier_date THEN 1 ELSE 0 END) AS DeliveredBeforeCarrier

FROM clean.olist_orders_dataset;

ALTER TABLE clean.olist_orders_dataset
ADD Date_Issue NVARCHAR(10);

UPDATE clean.olist_orders_dataset
SET Date_Issue =
    CASE
        WHEN order_delivered_carrier_date < order_approved_at
          OR order_delivered_customer_date < order_delivered_carrier_date
        THEN 'Invalid'
        ELSE 'Valid'
    END;

	UPDATE clean.olist_orders_dataset
SET Date_Issue =
    CASE
        WHEN order_delivered_carrier_date < order_approved_at
          OR order_delivered_customer_date < order_delivered_carrier_date
        THEN 'Invalid'
        ELSE 'Valid'
    END;
	SELECT
    Date_Issue,
    COUNT(*) AS TotalOrders
FROM clean.olist_orders_dataset
GROUP BY Date_Issue;

SELECT *
FROM clean.olist_order_payments_dataset
WHERE payment_value <= 0
   OR payment_installments < 1;

   SELECT
    p.order_id,
    p.payment_type,
    p.payment_installments,
    p.payment_value,
    o.order_status
FROM clean.olist_order_payments_dataset p
LEFT JOIN clean.olist_orders_dataset o
    ON p.order_id = o.order_id
WHERE p.payment_value <= 0
   OR p.payment_installments < 1;

   SELECT
    payment_type,
    payment_installments,
    payment_value,
    COUNT(*) AS TotalRecords
FROM clean.olist_order_payments_dataset
WHERE payment_value <= 0
   OR payment_installments < 1
GROUP BY
    payment_type,
    payment_installments,
    payment_value;

	SELECT
    review_id,
    COUNT(*) AS DuplicateCount
FROM clean.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1;

SELECT *
FROM clean.olist_order_reviews_dataset
WHERE review_id IN (
    SELECT review_id
    FROM clean.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
ORDER BY review_id;

SELECT
    COUNT(*) AS DuplicateGroups,
    SUM(DuplicateCount) AS TotalRowsInDuplicateGroups,
    SUM(DuplicateCount - 1) AS ExtraRows
FROM (
    SELECT
        review_id,
        COUNT(*) AS DuplicateCount
    FROM clean.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
) AS Duplicates;

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'olist_order_reviews_dataset';

WITH ReviewDuplicates AS (
    SELECT *,
        COUNT(*) OVER (
            PARTITION BY
                review_id,
                order_id,
                review_score,
                review_comment_title,
                review_comment_message,
                review_creation_date,
                review_answer_timestamp
        ) AS DuplicateCount
    FROM clean.olist_order_reviews_dataset
)
SELECT *
FROM ReviewDuplicates
WHERE DuplicateCount > 1;

SELECT *
FROM clean.olist_order_reviews_dataset
WHERE review_score NOT BETWEEN 1 AND 5;

SELECT *
FROM clean.olist_products_dataset
WHERE product_weight_g <= 0
   OR product_length_cm <= 0
   OR product_height_cm <= 0
   OR product_width_cm <= 0;

   SELECT
    COUNT(*) AS ZeroWeightCount
FROM clean.olist_products_dataset
WHERE product_weight_g = 0;

SELECT
    COUNT(*) AS DuplicateGroups,
    SUM(DuplicateCount) AS TotalRowsInDuplicateGroups,
    SUM(DuplicateCount - 1) AS ExtraRows
FROM (
    SELECT
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state,
        COUNT(*) AS DuplicateCount
    FROM clean.olist_geolocation_dataset
    GROUP BY
        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        geolocation_city,
        geolocation_state
    HAVING COUNT(*) > 1
) AS Duplicates;

SELECT *
FROM clean.olist_geolocation_dataset
WHERE TRY_CONVERT(FLOAT, geolocation_lat) NOT BETWEEN -90 AND 90
   OR TRY_CONVERT(FLOAT, geolocation_lng) NOT BETWEEN -180 AND 180
   OR TRY_CONVERT(FLOAT, geolocation_lat) IS NULL
   OR TRY_CONVERT(FLOAT, geolocation_lng) IS NULL;


   SELECT COUNT(*) AS UnmatchedOrders
FROM clean.olist_orders_dataset o
LEFT JOIN clean.olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


SELECT COUNT(*) AS UnmatchedProducts
FROM clean.olist_order_items_dataset oi
LEFT JOIN clean.olist_products_dataset p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


SELECT COUNT(*) AS UnmatchedSellers
FROM clean.olist_order_items_dataset oi
LEFT JOIN clean.olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;

SELECT COUNT(DISTINCT p.product_category_name) AS UnmatchedCategories
FROM clean.olist_products_dataset p
LEFT JOIN clean.product_category_name_translation t
    ON p.product_category_name = t.column1
WHERE p.product_category_name IS NOT NULL
  AND t.column1 IS NULL;


  SELECT COUNT(*) AS UnmatchedCustomers
FROM clean.olist_customers_dataset c
LEFT JOIN clean.olist_geolocation_dataset g
    ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
WHERE g.geolocation_zip_code_prefix IS NULL;

SELECT DISTINCT c.customer_zip_code_prefix
FROM clean.olist_customers_dataset c
LEFT JOIN clean.olist_geolocation_dataset g
    ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
WHERE g.geolocation_zip_code_prefix IS NULL;


SELECT
    customer_zip_code_prefix,
    COUNT(*) AS CustomerCount
FROM clean.olist_customers_dataset
WHERE customer_zip_code_prefix IN (
    41098, 7412, 2140, 58286, 73093,
    28120, 84623, 49870, 71905, 72583
)
GROUP BY customer_zip_code_prefix
ORDER BY CustomerCount DESC;

SELECT COUNT(DISTINCT g.geolocation_zip_code_prefix) AS UnusedZipCodes
FROM clean.olist_geolocation_dataset g
LEFT JOIN clean.olist_customers_dataset c
    ON g.geolocation_zip_code_prefix = c.customer_zip_code_prefix
WHERE c.customer_zip_code_prefix IS NULL;

SELECT
    'Customers' AS RelatedTable,
    COUNT(DISTINCT g.geolocation_zip_code_prefix) AS UnusedZipCodes
FROM clean.olist_geolocation_dataset g
LEFT JOIN clean.olist_customers_dataset c
    ON g.geolocation_zip_code_prefix = c.customer_zip_code_prefix
WHERE c.customer_zip_code_prefix IS NULL

UNION ALL

SELECT
    'Sellers',
    COUNT(DISTINCT g.geolocation_zip_code_prefix)
FROM clean.olist_geolocation_dataset g
LEFT JOIN clean.olist_sellers_dataset s
    ON g.geolocation_zip_code_prefix = s.seller_zip_code_prefix
WHERE s.seller_zip_code_prefix IS NULL;


SELECT
    t.name AS TableName,
    c.name AS PrimaryKeyColumn
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
JOIN sys.indexes i
    ON t.object_id = i.object_id
JOIN sys.index_columns ic
    ON i.object_id = ic.object_id
    AND i.index_id = ic.index_id
JOIN sys.columns c
    ON ic.object_id = c.object_id
    AND ic.column_id = c.column_id
WHERE s.name = 'clean'
  AND i.is_primary_key = 1
ORDER BY t.name;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(customer_id) AS NonNullIDs,
    COUNT(DISTINCT customer_id) AS UniqueIDs
FROM clean.olist_customers_dataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(order_id) AS NonNullIDs,
    COUNT(DISTINCT order_id) AS UniqueIDs
FROM clean.olist_orders_dataset;


SELECT
    COUNT(*) AS TotalRows,
    COUNT(product_id) AS NonNullIDs,
    COUNT(DISTINCT product_id) AS UniqueIDs
FROM clean.olist_products_dataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(seller_id) AS NonNullIDs,
    COUNT(DISTINCT seller_id) AS UniqueIDs
FROM clean.olist_sellers_dataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT CONCAT(order_id, '-', order_item_id)) AS UniqueKeys
FROM clean.olist_order_items_dataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT CONCAT(order_id, '-', payment_sequential)) AS UniqueKeys
FROM clean.olist_order_payments_dataset;


SELECT
    COUNT(*) AS TotalRows,
    COUNT(review_id) AS NonNullIDs,
    COUNT(DISTINCT review_id) AS UniqueIDs
FROM clean.olist_order_reviews_dataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT CONCAT(review_id, '-', order_id)) AS UniqueKeys
FROM clean.olist_order_reviews_dataset;

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT CONCAT(
        geolocation_zip_code_prefix, '|',
        geolocation_lat, '|',
        geolocation_lng, '|',
        geolocation_city, '|',
        geolocation_state
    )) AS UniqueRows
FROM clean.olist_geolocation_dataset


SELECT
    COUNT(*) AS TotalRows,
    COUNT(column1) AS NonNullValues,
    COUNT(DISTINCT column1) AS UniqueValues
FROM clean.product_category_name_translation;


ALTER TABLE clean.olist_customers_dataset
ADD CONSTRAINT PK_Customers
PRIMARY KEY (customer_id);

ALTER TABLE clean.olist_orders_dataset
ADD CONSTRAINT PK_Orders
PRIMARY KEY (order_id);

ALTER TABLE clean.olist_products_dataset
ADD CONSTRAINT PK_Products
PRIMARY KEY (product_id);

ALTER TABLE clean.olist_sellers_dataset
ADD CONSTRAINT PK_Sellers
PRIMARY KEY (seller_id);

ALTER TABLE clean.product_category_name_translation
ADD CONSTRAINT PK_CategoryTranslation
PRIMARY KEY (column1);

ALTER TABLE clean.olist_order_items_dataset
ADD CONSTRAINT PK_OrderItems
PRIMARY KEY (order_id, order_item_id);

ALTER TABLE clean.olist_order_payments_dataset
ADD CONSTRAINT PK_OrderPayments
PRIMARY KEY (order_id, payment_sequential);

ALTER TABLE clean.olist_order_reviews_dataset
ADD CONSTRAINT PK_OrderReviews
PRIMARY KEY (review_id, order_id);

SELECT
    COUNT(DISTINCT geolocation_zip_code_prefix) AS UniqueZipCodes
FROM clean.olist_geolocation_dataset;

SELECT COUNT(*) AS TotalRows
FROM clean.dim_geolocation;



SELECT COUNT(*) AS NullZipCodes
FROM clean.dim_geolocation
WHERE geolocation_zip_code_prefix IS NULL;

ALTER TABLE clean.dim_geolocation
ALTER COLUMN geolocation_zip_code_prefix INT NOT NULL;

ALTER TABLE clean.dim_geolocation
ADD CONSTRAINT PK_Geolocation
PRIMARY KEY (geolocation_zip_code_prefix);


ALTER TABLE clean.olist_orders_dataset
ADD CONSTRAINT FK_Orders_Customers
FOREIGN KEY (customer_id)
REFERENCES clean.olist_customers_dataset (customer_id);

ALTER TABLE clean.olist_order_items_dataset
ADD CONSTRAINT FK_OrderItems_Orders
FOREIGN KEY (order_id)
REFERENCES clean.olist_orders_dataset (order_id);

ALTER TABLE clean.olist_order_payments_dataset
ADD CONSTRAINT FK_OrderPayments_Orders
FOREIGN KEY (order_id)
REFERENCES clean.olist_orders_dataset (order_id);

ALTER TABLE clean.olist_order_reviews_dataset
ADD CONSTRAINT FK_OrderReviews_Orders
FOREIGN KEY (order_id)
REFERENCES clean.olist_orders_dataset (order_id);

ALTER TABLE clean.olist_order_items_dataset
ADD CONSTRAINT FK_OrderItems_Products
FOREIGN KEY (product_id)
REFERENCES clean.olist_products_dataset (product_id);

ALTER TABLE clean.olist_order_items_dataset
ADD CONSTRAINT FK_OrderItems_Sellers
FOREIGN KEY (seller_id)
REFERENCES clean.olist_sellers_dataset (seller_id);

SELECT COUNT(*) AS UnmatchedCategories
FROM clean.olist_products_dataset P
LEFT JOIN clean.product_category_name_translation T
    ON P.product_category_name = T.column1
WHERE P.product_category_name IS NOT NULL
  AND T.column1 IS NULL;

  SELECT DISTINCT
    P.product_category_name
FROM clean.olist_products_dataset P
LEFT JOIN clean.product_category_name_translation T
    ON P.product_category_name = T.column1
WHERE P.product_category_name IS NOT NULL
  AND T.column1 IS NULL;

  SELECT
    COLUMN_NAME,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'clean'
  AND TABLE_NAME = 'product_category_name_translation'
  AND COLUMN_NAME = 'product_category_name_english';

  SELECT
    COLUMN_NAME,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'clean'
  AND TABLE_NAME = 'product_category_name_translation';

  INSERT INTO clean.product_category_name_translation
    (column1, column2)
VALUES
    ('pc_gamer', NULL),
    ('portateis_cozinha_e_preparadores_de_alimentos', NULL);

	ALTER TABLE clean.olist_products_dataset
ADD CONSTRAINT FK_Products_CategoryTranslation
FOREIGN KEY (product_category_name)
REFERENCES clean.product_category_name_translation (column1);

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'clean'
  AND (
      (TABLE_NAME = 'olist_customers_dataset'
       AND COLUMN_NAME = 'customer_zip_code_prefix')
      OR
      (TABLE_NAME = 'olist_sellers_dataset'
       AND COLUMN_NAME = 'seller_zip_code_prefix')
      OR
      (TABLE_NAME = 'dim_geolocation'
       AND COLUMN_NAME = 'geolocation_zip_code_prefix')
  );


  INSERT INTO clean.dim_geolocation
    (geolocation_zip_code_prefix, latitude, longitude)

SELECT DISTINCT
    X.zip_code,
    NULL,
    NULL
FROM
(
    SELECT customer_zip_code_prefix AS zip_code
    FROM clean.olist_customers_dataset

    UNION

    SELECT TRY_CONVERT(INT, seller_zip_code_prefix)
    FROM clean.olist_sellers_dataset
) X
LEFT JOIN clean.dim_geolocation G
    ON X.zip_code = G.geolocation_zip_code_prefix
WHERE X.zip_code IS NOT NULL
  AND G.geolocation_zip_code_prefix IS NULL;

  ALTER TABLE clean.olist_customers_dataset
ADD CONSTRAINT FK_Customers_Geolocation
FOREIGN KEY (customer_zip_code_prefix)
REFERENCES clean.dim_geolocation (geolocation_zip_code_prefix);

ALTER TABLE clean.olist_sellers_dataset
ADD seller_zip_code_int AS TRY_CONVERT(INT, seller_zip_code_prefix) PERSISTED;

ALTER TABLE clean.olist_sellers_dataset
ADD CONSTRAINT FK_Sellers_Geolocation
FOREIGN KEY (seller_zip_code_int)
REFERENCES clean.dim_geolocation (geolocation_zip_code_prefix);

SELECT
    name,
    type_desc
FROM sys.objects
WHERE name = 'FK_Sellers_Geolocation';

SELECT @@SERVERNAME AS ServerName;