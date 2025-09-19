CREATE TABLE Customer (
    Customer_id NUMBER PRIMARY KEY,
    customer_Name VARCHAR2(50) NOT NULL,
    customer_Tel VARCHAR2(15)
);


CREATE TABLE Product (
    Product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(50) NOT NULL,
    Price NUMBER(10, 2) CHECK (Price >= 0)
);


CREATE TABLE Orders (
    Customer_id NUMBER NOT NULL,
    Product_id NUMBER NOT NULL,
    quantity NUMBER DEFAULT 1 CHECK (quantity > 0),
    total_amount NUMBER(10, 2) CHECK (total_amount >= 0),
    PRIMARY KEY (Customer_id, Product_id),
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id),
    FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
);


ALTER TABLE Product ADD Category VARCHAR2(20);


ALTER TABLE Orders ADD OrderDate DATE DEFAULT SYSDATE;
