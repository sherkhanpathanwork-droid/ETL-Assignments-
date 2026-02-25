
/*        ASSIGNMENT : Data Quality and Validation in ETL
                      --- THEORY QUESTIONS ---
Question 1 : Define Data Quality in the context of ETL pipelines. Why is it more than just data cleaning?
     - Data Quality refers to the accuracy, completeness, consistency, validity, and reliability of data within an ETL pipeline.
       It ensures data is fit for analysis and decision-making. It is more than data cleaning because it also includes
       validation, standardization, deduplication, and monitoring throughout the pipeline.

Question 2 : Explain why poor data quality leads to misleading dashboards and incorrect decisions.
	 -  Poor data quality introduces errors, missing values, and inconsistencies that distort analysis results. Dashboards built
        on such data show inaccurate KPIs and trends. This can lead to wrong business conclusions and poor strategic decisions.

Question 3 : What is duplicate data? Explain three causes in ETL pipelines.
	 -  Duplicate data occurs when the same record appears multiple times in a dataset. Causes include repeated data loads,
        missing primary keys, and improper joins or merges. System integration issues can also create duplicates.

Question 4 : Differentiate between exact, partial, and fuzzy duplicates.
	 -  Exact duplicates are records that match perfectly across all fields. Partial duplicates share some attributes but
		differ slightly in others. Fuzzy duplicates are similar but not identical (e.g., spelling variations). Identifying these helps
        maintain accurate and clean datasets.

Question 5 : Why should data validation be performed during transformation rather than after loading?
      - Validating during transformation prevents bad data from entering the target system. It reduces downstream errors and reprocessing efforts.
        Early validation improves efficiency and ensures only clean, structured data is loaded.

Question 6 : Explain how business rules help in validating data accuracy. Give an example.
      - Business rules define acceptable data conditions based on domain requirements. They help detect invalid, inconsistent,
        or illogical values. For example, a rule may enforce that transaction amounts must be positive.
        Such rules ensure data aligns with real-world business logic.
*/

-- Use the following sales_transactions dataset for all questions:

create table sales_transactions(
	 Txn_ID int,
     Customer_ID varchar (10),
     Customer_name varchar(50),
     Product_ID varchar (10),
     Quantity int ,
     Txn_Amount int ,
     txn_Date date,
     city varchar(50) );

insert into sales_transactions (txn_id , customer_id , customer_name , product_id, quantity, txn_amount , txn_date , city )
values 
(201, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(202, 'C102', 'Anjali Rao', 'P12', 1, 1500, '2025-12-01', 'Bengaluru'),
(203, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(204, 'C103', 'Suresh Iyer', 'P13', 3, 6000, '2025-12-02', 'Chennai'),
(205, 'C104', 'Neha Singh', 'P14', NULL, 2500, '2025-12-02', 'Delhi'),
(206, 'C105', 'N/A', 'P15', 1, NULL, '2025-12-03', 'Pune'),
(207, 'C106', 'Amit Verma', 'P16', 1, 1800, NULL, 'Pune'),
(208, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai');

select * from sales_transactions ;

/* 
Question 7 : Write an SQL query on Sales_Transactions to list all duplicate keys and their counts using the
business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount )
*/
-- Ans :
select customer_id, product_id ,Txn_date ,
	   Txn_amount ,count(*) as duplicate_count
	from Sales_Transactions 
    group by 
       customer_id,
       product_id,
       txn_date ,
       txn_amount 
	having count(*) > 1;

/*
Question 8 : Enforcing Referential Integrity
Assume the following customers_master table:

| customerId | CustomerName| city     |
---------------------------------------
|C101        | rahul Mehta | Mumbai   |
|C102        | Anjali Rao  | bengaluru|
|C103        | Suresh Iyer | Chennai  |
|C104        |Neha singh   | Dehli    |
---------------------------------------
Identify Sales_Transactions.Customer_ID values that violate referential integrity when joined with
Customers_Master and write a query to detect such violations.
*/
-- Ans :
    select S.Txn_Id ,
           S.customer_name ,
           S.customer_id
	from sales_transactions s
    left join customers_master c
    on s.customerid = c.customerId
    where c.customerid is null ;

