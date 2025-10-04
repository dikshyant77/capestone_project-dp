CREATE TABLE IF NOT EXISTS SALESMAN(
SALESMAN_ID TEXT PRIMARY KEY,
NAME TEXT, 
CITY TEXT, 
COMISSION TEXT
);

INSERT INTO SALESMAN(SALESMAN_ID, NAME, CITY, COMISSION)
VALUES
 ("5001","James Hoog","New York","0.15"),
("5002","Nail Knite","Paris","0.13"),
("5005","Pit Alex","London","0.11"),
("5006","Mc Lyon","Paris","0.14"),
("5007","Paul Adam","Rome","0.13"),
("5003","Lauson Hen","San Jose","0.12");

SELECT * FROM SALESMAN;


CREATE TABLE IF NOT EXISTS CUSTOMER(
CUSTOMER_ID TEXT ,
CUST_NAME TEXT PRIMARY KEY, 
CITY TEXT, 
GRADE TEXT,
SALESMAN_ID TEXT
);

INSERT INTO CUSTOMER(CUSTOMER_ID, CUST_NAME, CITY, GRADE, SALESMAN_ID)
VALUES
("3002","nick rimando","New York","100","5001"),
("3007","brad davis","New York","200","5001"),
("3005","graham zusi","California","200","5002"),
("3008","julian green","London","300","5002"),
("3004","fabian johnson","Paris","300","5006"),
("3009","geoff cameron","Berlin","100","5003"),
("3003","jozy altidor","Moscow","200","5007"),
("3001","brad guzan","London","","5005");

SELECT * FROM CUSTOMER;



CREATE TABLE IF NOT EXISTS Orders(
ord_no TEXT PRIMARY KEY,
purch_amt TEXT,
ord_date TEXT,
customer_id TEXT,
Salesman_id TEXT
);
INSERT INTO Orders(ord_no,purch_amt,ord_date,customer_id,Salesman_id)
VALUES
("70001","150.5","2012-10-05","3005","5002"),
("70009","270.65","2012-09-10","3001","5001"),
("70002","65.26","2012-10-05","3002","5003"),
("70004","110.5","2012-08-17","3009","5007"),
("70007","948.5","2012-09-10","3005","5005"),
("70005","2400.6","2012-07-27","3007","5006");

SELECT * FROM Orders;


SELECT customer.cust_name,
salesman.name, salesman.city
FROM salesman, customer
WHERE salesman.city = customer.city;

SELECT customer.cust_name, salesman.name
FROM customer,salesman
WHERE salesman.salesman_id = customer.salesman_id;

SELECT ord_no, cust_name, orders.customer_id, orders.salesman_id
FROM salesman, customer, orders
WHERE customer.city <> salesman.city
AND orders.customer_id = customer.customer_id
AND orders.salesman_id = salesman.salesman_id;


SELECT orders.ord_no, customer.cust_name
FROM orders, customer
WHERE orders.customer_id = customer.customer_id;


SELECT customer.cust_name AS "Customer",
customer.grade AS "Grade"
FROM orders, salesman, customer
WHERE orders.customer_id = customer.customer_id
AND orders.salesman_id = salesman.salesman_id
AND salesman.city IS NOT NULL
AND customer.grade IS NOT NULL;



SELECT *
FROM customer a,orders b
WHERE a.customer_id=b.customer_id
AND b.ord_date='2012-10-05';