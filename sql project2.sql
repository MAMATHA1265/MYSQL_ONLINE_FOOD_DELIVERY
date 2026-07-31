CREATE DATABASE bank_database;
USE bank_database;
CREATE TABLE bank_transactions
(
transaction_id INT PRIMARY KEY AUTO_INCREMENT,

transaction_date DATE,

customer_id INT,

customer_name VARCHAR(50),

gender VARCHAR(10),

age INT,

city VARCHAR(40),

state VARCHAR(40),

branch_name VARCHAR(50),

account_number VARCHAR(20),

account_type VARCHAR(20),

customer_segment VARCHAR(20),

transaction_type VARCHAR(20),

payment_channel VARCHAR(30),

transaction_amount DECIMAL(12,2),

balance_after_transaction DECIMAL(12,2),

loan_status VARCHAR(20),

credit_score INT,

occupation VARCHAR(40)
);
INSERT INTO bank_transactions
(transaction_date, customer_id, customer_name, gender, age, city, state, branch_name, account_number, account_type, customer_segment, transaction_type, payment_channel, transaction_amount, balance_after_transaction, loan_status, credit_score, occupation)
VALUES
('2026-01-05',1001,'Rahul Sharma','Male',28,'Hyderabad','Telangana','Madhapur Branch','1000000001','Savings','Regular','Deposit','UPI',15000.00,65000.00,'No Loan',750,'Software Engineer'),

('2026-01-08',1002,'Priya Reddy','Female',32,'Vijayawada','Andhra Pradesh','Benz Circle Branch','1000000002','Current','Premium','Withdrawal','ATM',5000.00,45000.00,'Active',720,'Doctor'),

('2026-01-10',1003,'Amit Kumar','Male',40,'Bengaluru','Karnataka','MG Road Branch','1000000003','Savings','Regular','Transfer','Net Banking',12000.00,98000.00,'Closed',780,'Manager'),

('2026-01-15',1004,'Sneha Patel','Female',26,'Ahmedabad','Gujarat','Navrangpura Branch','1000000004','Savings','Regular','Deposit','Cash',8000.00,38000.00,'No Loan',710,'Teacher'),

('2026-01-18',1005,'Rohan Singh','Male',35,'Mumbai','Maharashtra','Andheri Branch','1000000005','Current','Premium','Withdrawal','Debit Card',3000.00,72000.00,'Active',760,'Business'),

('2026-01-20',1006,'Kavya Nair','Female',29,'Kochi','Kerala','MG Road Branch','1000000006','Savings','Regular','Deposit','UPI',10000.00,56000.00,'No Loan',740,'Nurse'),

('2026-01-22',1007,'Arjun Rao','Male',31,'Chennai','Tamil Nadu','T Nagar Branch','1000000007','Savings','Premium','Transfer','Mobile Banking',20000.00,85000.00,'Closed',790,'Architect'),

('2026-01-25',1008,'Pooja Verma','Female',27,'Pune','Maharashtra','Shivaji Nagar Branch','1000000008','Current','Regular','Deposit','Cheque',7000.00,42000.00,'Active',705,'Accountant'),

('2026-01-27',1009,'Vikram Joshi','Male',45,'Jaipur','Rajasthan','MI Road Branch','1000000009','Savings','Premium','Withdrawal','ATM',4000.00,66000.00,'No Loan',735,'Professor'),

('2026-01-30',1010,'Anjali Gupta','Female',30,'Delhi','Delhi','Connaught Place Branch','1000000010','Savings','Regular','Transfer','Net Banking',18000.00,92000.00,'Active',770,'Lawyer');


select * from bank_transactions;
select customer_name from bank_transactions;
select transaction_type from bank_transactions;
select * from bank_transactions
where transaction_type='deposit';
select * from bank_transactions
where transaction_type='withdrawal';
select *
 from bank_transactions
where transaction_amount >50000;
select customer_name from bank_transactions
where city='delhi';
select *
from bank_transactions
where account_type='savings';
select* 
from bank_transactions
where account_type='current';
select * from bank_transactions
where gender='female';
select * from bank_transactions
where age>60;
select * from bank_transactions
where payment_channel='UPI';
select * from bank_transactions
where payment_channel='ATM';
select * from bank_transactions
where payment_channel='Cheque';
select * from bank_transactions
where payment_channel='Net Banking';
select * from bank_transactions
where month(transaction_date )=1;
select * from bank_transactions
order by transaction_amount desc;
select distinct city from bank_transactions;
select distinct branch_name from bank_transactions;
select count(*) from bank_transactions;
select payment_channel ,count(*) from bank_transactions
group by payment_channel;
select sum(transaction_amount) as total_bank_business
from bank_transactions;
select  sum(transaction_amount) as total_deposits
from bank_transactions;
select  sum(transaction_amount) as total_withdrawals
from bank_transactions;
select  avg(transaction_amount) as average_transactions
from bank_transactions;
select  max(transaction_amount) as highest_transactions
from bank_transactions;
select  min(transaction_amount) as lowest_transactions
from bank_transactions;
select branch_name,  sum(transaction_amount) as total_transactions
from bank_transactions
group by branch_name;
select city,sum(transaction_amount) as total_transactions
 from bank_transactions
 group by city;
 select state,sum(transaction_amount) as total_transactions
 from bank_transactions
 group by state;
 select account_type,sum(transaction_amount) as total_transactions
 from bank_transactions
 group by account_type;
 select customer_segment ,sum(transaction_amount) as total_transactions
 from bank_transactions
 group by customer_segment;
 select gender ,sum(transaction_amount) as total_transactions
 from bank_transactions
 group by gender;
 select occupation ,sum(transaction_amount) as total_transactions
 from bank_transactions
 group by occupation;
 select avg(balance_after_transaction) as average_balance
 from bank_transactions;
select avg(credit_score) as average_credit_score
from bank_transactions;
select max(balance_after_transaction) as maximum_balance
 from bank_transactions;
select min(balance_after_transaction) as minimum_balance
 from bank_transactions;
 select 
 year(transaction_date) as transaction_year,
 month(transaction_date) as transaction_month,
 sum(transaction_amount) as total_amount
 from bank_transactions
 group by  year(transaction_date), month(transaction_date)
 order by total_amount;
 
  select 
 year(transaction_date) as transaction_year,
 quarter(transaction_date) as transaction_quarter,
 sum(transaction_amount) as total_amount
 from bank_transactions
 group by  year(transaction_date), quarter(transaction_date)
 order by total_amount;
select 
 year(transaction_date) as transaction_year,
 sum(transaction_amount) as total_amount
 from bank_transactions
 group by  year(transaction_date)
 order by total_amount;
 
 
 select customer_name ,sum(transaction_amount) as total_amount
 from bank_transactions
 group by customer_name
 order by total_amount desc
 limit 10;
 select customer_id ,count(*) as total_transactions
 from bank_transactions
 group by customer_id
 order by total_transactions desc
 limit 5;
 select customer_id,sum(balance_after_transaction) as balance_business
 from bank_transactions
 group by customer_id
 order by balance_business >50000;
 select customer_id ,min(credit_score) as low_credit_score
 from bank_transactions
 group by customer_id
 order by low_credit_score asc
 limit 1;
 select customer_id from bank_transactions
 where age>=60;
 select customer_id from bank_transactions
 where age<=25;
 select customer_id from bank_transactions
 where customer_segment='premium';
 select customer_id
 from bank_transactions
 where account_type='salary';
 select customer_id
 from bank_transactions
 where account_type='business';
 select avg(age) as average_customer_age
 from bank_transactions;
 select case
 when age<=30 then 'young(<=30)'
 when age between 31 and 59 then 'middle aged (31-59)'
 else 'senior citizen (>=60)'
 end as age_group,
count (customer_id) as total_customers
from bank_transactions
group by age_group;
 select case
 when age<=30 then 'young(<=30)'
 when age between 31 and 59 then 'middle aged (31-59)'
 else 'senior citizen (>=60)'
 end as age_group,
count(customer_id) as total_customers
from bank_transactions
group by age_group;
select city,count(customer_id) as customer_count
from bank_transactions
group by city;
select state,count(customer_id) as customer_count
from bank_transactions
group by state;
select customer_segment, count(customer_id) as total_customers
from bank_transactions
group by customer_segment
order by total_customers desc;
select occupation, count(customer_id) as total_customers
from bank_transactions
group by occupation
order by total_customers ;
select payment_channel, count(customer_id) as total_customers
from bank_transactions
group by payment_channel
having count(case when payment_channel!='UPI' then 1 end)=0;
select payment_channel, count(customer_id) as total_customers
from bank_transactions
group by payment_channel
having count(case when payment_channel!='ATM' then 1 end)=0;
select payment_channel, count(customer_id) as total_customers
from bank_transactions
group by payment_channel
having count(case when payment_channel!='Net Banking' then 1 end)=0;
select customer_id,balance_after_transaction
from bank_transactions
order by balance_after_transaction desc
limit 5;


 select branch_name,sum(transaction_amount) as total_amount
 from bank_transactions
 group by branch_name
 order by total_amount desc
 limit 1;
 select branch_name,sum(transaction_amount) as total_amount
 from bank_transactions
 group by branch_name
 order by total_amount asc
 limit 1;
 select branch_name, sum(transaction_amount) as total_deposits
 from bank_transactions
 where transaction_type='Deposit'
 group by  branch_name
 order by total_deposits desc
 limit 1;
 select branch_name, sum(transaction_amount) as total_withdrawal
 from bank_transactions
 where transaction_type='Withdrawal'
 group by  branch_name
 order by total_withdrawal desc
 limit 1;
 
 select branch_name,avg(transaction_amount) as average_transaction
 from bank_transactions
 group by branch_name;
  select branch_name,count(customer_id) as total_customers
 from bank_transactions
 group by branch_name;
 select branch_name,avg(balance_after_transaction) as avg_balance
 from bank_transactions
 group by branch_name;
 select branch_name,avg(credit_score) as avg_credit_score
 from bank_transactions
 group by branch_name;
 select branch_name,count(customer_id) as premium_customers
 from bank_transactions
 where customer_segment='premium'
 group by branch_name;
 select branch_name,sum(transaction_amount) as business_growth
 from bank_transactions
 group by branch_name;
 select branch_name, count(*) as cash_transaction
 from bank_transactions
 where payment_channel='cash'
 group by branch_name;
 select branch_name, count(*) as Digital_transactions
 from bank_transactions
 where payment_channel='Digital'
 group by branch_name;
 select branch_name,customer_segment, count(*) as total_customers
 from bank_transactions
 group by branch_name,customer_segment;
 select branch_name,gender, count(*) as total_customers
 from bank_transactions
 group by branch_name,gender;
 select branch_name,occupation, count(*) as total_customers
 from bank_transactions
 group by branch_name,occupation;
 select * from bank_transactions;
 select *
 from bank_transactions
 where transaction_amount>10000;
 
select *
 from bank_transactions
 where transaction_type='Deposit'
 and payment_channel='Cash'
 and transaction_amount>5000;
 select *
 from bank_transactions
 where transaction_type='withdrawal'
 and payment_channel='Cash'
 and transaction_amount>10000;
 select customer_name,count(*) as total_transaction 
 from bank_transactions
 where transaction_amount>10000
 group by customer_name
 having count(*)>1;
 select *
 from bank_transactions
 where balance_after_transaction <40000;
  select *
 from bank_transactions
 where credit_score <750;
 select * from bank_transactions
 where dayofweek(transaction_date) in (1,7);
 select * from bank_transactions
 where transaction_type='withdrawal'
 and transaction_amount <10000;
 select * from bank_transactions
 where transaction_type='Deposit'
 and transaction_amount >10000;
 select customer_id,
 transaction_amount,count(*) as
 repeated_count
 from bank_transactions
 group by customer_id,
 transaction_amount
 having count(*) >1;
 select customer_id,count(*) as
 atm_withdrawals
 from bank_transactions
 where payment_channel='ATM'
 and transaction_type='Withdrawal'
 group by customer_id
 having count(*) >2;
 select customer_id,count(*) as
 UPI_PAYMENTS
 from bank_transactions
 where payment_channel='UPI'
 group by customer_id
 having count(*)>2;
 select branch_name,count(*) as
 high_risk_customers
 from bank_transactions
 where credit_score<710
 group by branch_name;
 select * from bank_transactions
 where loan_status='no';
 select * from bank_transactions
 where credit_score<710 
 or loan_status='no';
 
 select
 count(customer_id) from bank_transactions;
 select
 count(transaction_amount) as total_transaction
 from bank_transactions;
 select
 sum(transaction_amount) as total_business
 from bank_transactions;
  select
 sum(transaction_amount) as total_deposits
 from bank_transactions
 where transaction_type='Deposit';
 select
 sum(transaction_amount) as total_withdrawals
 from bank_transactions
 where transaction_type='Withdrawal';
 select avg(transaction_amount) as average_transaction_amount
 from bank_transactions;
 select
 avg(balance_after_transaction) as average_balance
 from bank_transactions;
 select
 max(transaction_amount) as highest_transaction
 from bank_transactions;
 select branch_name,sum(transaction_amount) as total_business
 from bank_transactions
 group by branch_name
 order by total_business desc
 limit 1;
 select customer_id,sum(transaction_amount) as total_transaction_volume
 from bank_transactions
 group by customer_id
 order by total_transaction_volume desc
 limit 1;
 
 
 
 
 
 

 
 
 
 
 
 