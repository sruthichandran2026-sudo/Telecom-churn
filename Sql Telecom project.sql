create schema Telecom;

use Telecom;

alter table telco_customer_churn_demographics 
rename to demographic;

alter table telco_customer_churn_location 
rename to location;

alter table telco_customer_churn_population 
rename to population;

alter table telco_customer_churn_services 
rename to services;

select * from customerchurn limit 5;
select * from demographic limit 5;
select * from location limit 5;
select * from population limit 5;
select * from services limit 5;

select count(*) from customerchurn;
select count(*) from demographic;
select count(*) from location;
select count(*) from population;
select count(*) from services;


SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN 'Customer ID' IS NULL THEN 1 ELSE 0 END) AS 'Customer ID',
    SUM(CASE WHEN 'Tenure' IS NULL THEN 1 ELSE 0 END) AS 'Tenure',
    SUM(CASE WHEN 'Contract' IS NULL THEN 1 ELSE 0 END) AS 'Contract',
    SUM(CASE WHEN 'Payment Method' IS NULL THEN 1 ELSE 0 END) AS 'Payment Method',
    SUM(CASE WHEN 'Monthly Charges' IS NULL THEN 1 ELSE 0 END) AS 'Monthly Charges',
    SUM(CASE WHEN 'Total Charges' IS NULL THEN 1 ELSE 0 END) AS 'Total Charges',
    SUM(CASE WHEN 'Churn' IS NULL THEN 1 ELSE 0 END) AS 'Churn'
FROM customerchurn;

SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN 'Customer ID' IS NULL THEN 1 ELSE 0 END) AS 'Customer ID',
    SUM(CASE WHEN 'Tenure' IS NULL THEN 1 ELSE 0 END) AS 'Tenure',
    SUM(CASE WHEN 'Contract' IS NULL THEN 1 ELSE 0 END) AS 'Contract',
    SUM(CASE WHEN 'Payment Method' IS NULL THEN 1 ELSE 0 END) AS 'Payment Method',
    SUM(CASE WHEN 'Monthly Charges' IS NULL THEN 1 ELSE 0 END) AS 'Monthly Charges',
    SUM(CASE WHEN 'Total Charges' IS NULL THEN 1 ELSE 0 END) AS 'Total Charges',
    SUM(CASE WHEN 'Churn' IS NULL THEN 1 ELSE 0 END) AS 'Churn'
FROM customerchurn;

SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN 'Customer ID' IS NULL THEN 1 ELSE 0 END) AS 'Customer ID',
    SUM(CASE WHEN 'Referred a Friend' IS NULL THEN 1 ELSE 0 END) AS 'Referred a Friend',
    SUM(CASE WHEN 'Number of Referrals' IS NULL THEN 1 ELSE 0 END) AS 'Number of Referrals',
    SUM(CASE WHEN 'Tenure in Months' IS NULL THEN 1 ELSE 0 END) AS 'Tenure in Months',
    SUM(CASE WHEN 'Offer' IS NULL THEN 1 ELSE 0 END) AS 'Offer',
    SUM(CASE WHEN 'Internet Type' IS NULL THEN 1 ELSE 0 END) AS 'Internet Type',
    SUM(CASE WHEN 'Contract' IS NULL THEN 1 ELSE 0 END) AS 'Contract',
    SUM(CASE WHEN 'Payment Method' IS NULL THEN 1 ELSE 0 END) AS 'Payment Method',
    SUM(CASE WHEN 'Monthly Charge' IS NULL THEN 1 ELSE 0 END) AS 'Monthly Charge',
    SUM(CASE WHEN 'Total Charges' IS NULL THEN 1 ELSE 0 END) AS 'Total Charges',
    SUM(CASE WHEN 'Total Revenue' IS NULL THEN 1 ELSE 0 END) AS 'Total Revenue'    
FROM services;

SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN 'Customer ID' IS NULL THEN 1 ELSE 0 END) AS 'Customer ID',
    SUM(CASE WHEN 'Gender' IS NULL THEN 1 ELSE 0 END) AS 'Gender',
    SUM(CASE WHEN 'Age' IS NULL THEN 1 ELSE 0 END) AS 'Age',
    SUM(CASE WHEN 'Senior Citizen' IS NULL THEN 1 ELSE 0 END) AS 'Senior Citizen',
    SUM(CASE WHEN 'Married' IS NULL THEN 1 ELSE 0 END) AS 'Married',
    SUM(CASE WHEN 'Dependents' IS NULL THEN 1 ELSE 0 END) AS 'Dependents'
FROM demographic;

SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN 'ID' IS NULL THEN 1 ELSE 0 END) AS 'ID',
    SUM(CASE WHEN 'Zip Code' IS NULL THEN 1 ELSE 0 END) AS 'Zip Code',
    SUM(CASE WHEN 'Population' IS NULL THEN 1 ELSE 0 END) AS 'Population'
FROM population;

create view Telecom_churn as
select
    c.`Customer ID`,
    c.`Tenure`,
    c.`Contract`,
    c.`Payment Method`,
    c.`Monthly Charges`,
    c.`Total Charges`,
    c.`Churn`,
    d.`Gender`,
    d.`Age`,
    d.`Senior Citizen`,
    d.`Married`,
    d.`Dependents`,
    l.`State`,
    l.`City`,
    l.`Zip Code`,
    p.`Population`, 
    s.`Referred a Friend`,
    s.`Number of Referrals`,
    s.`Tenure in Months`,
    s.`Offer`,
    s.`Internet Type`,
    s.`Total Revenue`
from customerchurn c
left join demographic d on c.`Customer ID` = d.`Customer ID`
left join location l  on c.`Customer ID` = l.`Customer ID`
left join population p on l.`Zip Code` = p.`Zip Code` 
left join services s on c.`Customer ID` = s.`Customer ID`;

# Total Customers

select count(*) as Total_Customers
from telecom_churn;

# Total Churned Customers

select count(*) as Churned_Customers
from telecom_churn
where Churn = 'Yes';

# Churn Rate Percentage

select 
    round(
        (sum(case when Churn='Yes' then 1 else 0 end) * 100.0) / count(*),
    2) as Churn_percentage
from telecom_churn;

# Churn by Contract Type

select 
    Contract,
    count(*) as Total_Customers,
    sum(case when Churn='Yes' then 1 else 0 end) as contract_type
from telecom_churn
group by Contract;

# Churn by Payment Method

select
    `Payment Method`,
    count(*) as Customers,
    sum(case when Churn='Yes' then 1 else 0 end) as Churned
from telecom_churn
group by `Payment Method`;

# Churn by Internet Type

select
    `Internet Type`,
    count(*) as Customers,
    sum(case when Churn='Yes' then 1 else 0 end) as Churned
from Telecom_churn
group by `Internet Type`;

# Churn by Senior Citizen

select
    `Senior Citizen`,
    count(*) as Customers,
    sum(case when Churn='Yes' then 1 else 0 end) as Churned
from Telecom_churn
group by `Senior Citizen`;

# Average Monthly Charges 

select
    Churn,
    round(avg(`Monthly Charges`),2) as Avg_Monthly_Charges
from Telecom_churn
group by Churn;

# Revenue Lost 

select
    round(sum(`Total Revenue`), 2) as revenue_lost
from telecom_churn
where churn = 'yes';

# Top 10 High Revenue Customers

select
    `customer ID`,
    `Total Revenue`
from telecom_churn
order by `Total Revenue` desc
limit 10;

# Churn by City

select
    city,
    count(*) as total_customers,
    sum(case when churn = 'yes' then 1 else 0 end) as churned
from telecom_churn
group by city
order by churned desc limit 10;

# Average Tenure 

select
    round(avg(tenure), 2) as avg_tenure_churned
from telecom_churn
where churn = 'yes';

# Customer Segmentation by Tenure

select
    case 
        when tenure < 12 then 'new customers'
        when tenure between 12 and 24 then 'medium term'
        else 'long term'
    end as customer_type,
    count(*) as total_customers,
    sum(case when churn = 'yes' then 1 else 0 end) as churned
from telecom_churn
group by customer_type;

# Charge Category Analysis

select
    case
        when `Monthly Charges` < 50 then 'low'
        when `Monthly Charges` between 50 and 80 then 'medium'
        else 'high'
    end as charge_category,
    count(*) as customers,
    sum(case when churn = 'yes' then 1 else 0 end) as churned
from telecom_churn
group by charge_category;

# Offer Impact on Churn

select
    offer,
    count(*) as customers,
    sum(case when churn = 'yes' then 1 else 0 end) as churned
from telecom_churn
group by offer
order by churned desc;

# Churn Analysis by Contract

with churn_summary as (
    select
        Contract,
        count(*) as total_customers,
        sum(case when churn = 'yes' then 1 else 0 end) as churned_customers
    from telecom_churn
	group by Contract
)
select *,
       round((churned_customers * 100.0) / total_customers, 2) as churn_rate
from churn_summary;

