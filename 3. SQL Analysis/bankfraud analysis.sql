---1.ingesting the whole table
 select * 
 from `workspace`.`default`.`the_bank_transaction_fraud_detection`; 
 ---table successfully ingested

 ---2.counting the number of rows in the table
 select count(*) as total_rows
 from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
 ---there are 200 000 rows in my data

 ---3. checking the number of clients using their unique IDs
select count(distinct Customer_ID) as number_of_clients
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---the bank has 200 000 clients

---4. checking the types of genders we have
select distinct Gender
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---we have 2 types of gender, namely; male and female

---5. checking the youngest and the oldest clients the bank has using age
select min(Age) as youngest_client,
       max(Age) as oldest_client
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---the bank's youngest client is 17 and the oldest is 70 years old

 ---6. checking the number of states our banks are located in
 select count(distinct State) as total_states
 from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---our banks are located in 34 different states

---7. checking the number of cities our banks are located in
select count(distinct City ) total_cities
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---our banks are located in 145 cities

---8. checking the number of branches our bank has
select count(distinct Bank_Branch) as number_of_branches
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---our bank has 145 branches acrosss 145 cities and 34 states

---9. checking the different products our bank offers
select distinct Account_Type as products_offered
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---our bank offers 3 products namely; savings, business, checking

---10. calculating the total amount of money made on transactions in Rands
select sum(Transaction_Amount) total_amount_in_Rands
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---total amount of transactions was R9 907 603 110.84004, rounded off R9 907 603 110.84

---11. checking the types of transactions made
select distinct Transaction_Type
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---there are 5 types of transaction, namely; withdrawal, bill payment, credit,debit,transfer

---12. checking the merchant category
select distinct Merchant_Category
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---the transactions were made through 6 merchant category

---13. calculating the highest and lowest account balance the clients have
select min(Account_Balance) as lowest_balance,
       max(Account_Balance) as highest_balance
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
--- the highest account balance the clients have is R99 999.95 and the lowest R5000.82

---14. checking the number of devices our transacation are accessible on
select count(distinct Transaction_Device) as no_of_accessible_devices
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---transactions were accessed through 20 different devices

---15. checking the types of devices for used for these transactions
select distinct Device_Type
from `workspace`.`default`.`the_bank_transaction_fraud_detection`;
---four different types pf devices were used, namely; POS,Desktop,Mobile,ATM

---16. checking the number of clients by gender
select Gender,
       count(Gender)
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
group by Gender;
---the bank has 100452 male and 99548 female clients

---17. Checking the highest account balance by gender
select Gender,
       max(Account_Balance) as highest_balance
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
group by Gender
order by highest_balance desc;

---18. checking the fraud detection using case
select Is_Fraud,
case

   when Is_Fraud = 1 then 'Yes'
   when Is_Fraud = 0 then 'No'
end as Fraud_Status

from `workspace`.`default`.`the_bank_transaction_fraud_detection`;

---18. checking fraud detection by gender
select Gender,
      count(Is_Fraud)
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Gender;
---5081 male and 5007 female clients are implicated in fraud transactions

---19. Checking the top 3 fraud by state
select
     State,
    count(*) AS Fraud_Count
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by State
order by Fraud_Count DESC
limit 3;
---Lakshadweep, Tamil Nadu and Uttarakhand are the top 3 states with fraudulent transactions

---19. Checking the top 5 fraud detection by City
select
     City,
    count(*) AS Fraud_Count
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by City
order by Fraud_Count DESC
limit 5;
--- Chandigarh, Kavaratti, Udaipur, Silvassa and Daman are the top 5 cities with fraudulent transactions

---20. counting total fraud vs non-fraud transactions
select 
    case 
        when Is_Fraud = 1 then 'Fraud'
        else 'Not Fraud'
    end as Fraud_Status,
    count(*) as total_transactions
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
group by Fraud_Status;
---the majority of the transactions are non fraudulent


---21. calculating total money lost to fraud in Rands
select 
    round(sum(Transaction_Amount), 2) as total_fraud_amount_in_Rands
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1;
---total fraud amount is R497 115 709.84

––
---22. checking fraud count and total loss by Account_Type (Savings, Business, Checking)
select 
    Account_Type,
    count(*) as fraud_count,
    round(sum(Transaction_Amount), 2) as fraud_amount_in_Rands
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Account_Type
order by fraud_count desc;
---the bank lost more in the business account, followed by checking, then with savings being the last

---23. checking which Transaction_Type has the most fraud
select 
    Transaction_Type,
    count(*) as fraud_count,
    round(avg(Transaction_Amount), 2) as avg_fraud_amount_in_Rands
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Transaction_Type
order by fraud_count desc;

---24. checking fraud count across the 6 Merchant_Category values
select 
    Merchant_Category,
    count(*) as fraud_count,
    round(sum(Transaction_Amount), 2) as fraud_amount_in_Rands
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Merchant_Category
order by fraud_count desc;

---25. checking which Device_Type is used most for fraud (POS, Desktop, Mobile, ATM)
select 
    Device_Type,
    count(*) as fraud_count
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Device_Type
order by fraud_count desc;
---desktop is the most used device for fraud

---26. grouping fraud cases by simple Age Groups
select 
    case 
        when Age <= 25 then 'Young (17-25)'
        when Age <= 50 then 'Adult (26-50)'
        else 'Senior (51-70)'
    end as Age_Group,
    count(*) as fraud_count
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Age_Group
order by fraud_count desc;
---age 26-50 has the highest transaction fraud detection

---27. checking top 5 Bank_Branch locations with the most fraud
select 
    Bank_Branch,
    City,
    count(*) as fraud_count
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
group by Bank_Branch, City
order by fraud_count desc
limit 5;

---28. comparing the average transaction amount for Fraud vs Not Fraud
select 
    case 
        when Is_Fraud = 1 then 'Fraud'
        else 'Not Fraud'
    end as Fraud_Status,
    round(avg(Transaction_Amount), 2) as avg_transaction_in_Rands,
    round(avg(Account_Balance), 2) as avg_balance_in_Rands
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
group by Fraud_Status;

---29. finding fraud transactions where the client spent more than their Account_Balance
select 
    Customer_ID,
    Transaction_ID,
    Account_Balance,
    Transaction_Amount,
    Transaction_Description
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
  and Transaction_Amount > Account_Balance
order by Transaction_Amount desc
limit 20;

---30. checking the top 10 highest individual fraud transactions in Rands
select 
    Transaction_ID,
    Gender,
    Age,
    City,
    Merchant_Category,
    Device_Type,
    Transaction_Amount
from `workspace`.`default`.`the_bank_transaction_fraud_detection`
where Is_Fraud = 1
order by Transaction_Amount desc
limit 10;

---31. combining all original columns (1-19) and new calculated columns (20-30) into one table
create or replace table `workspace`.`default`.`bank_fraud_final` as
select 
    *,

    --- Readable Fraud label (from Queries 18, 20, & 28)
    case 
        when Is_Fraud = 1 then 'Fraud'
        else 'Not Fraud'
    end as Fraud_Status,

    --- Simple Age Group categories (from Query 26)
    case 
        when Age <= 25 then 'Young (17-25)'
        when Age <= 50 then 'Adult (26-50)'
        else 'Senior (51-70)'
    end as Age_Group,

    --- Transaction Size categories in Rands
    case 
        when Transaction_Amount < 10000 then 'Small'
        when Transaction_Amount <= 50000 then 'Medium (R10k - R50k)'
        else 'Large (> R50k)'
    end as Transaction_Size,

    --- Flagging if the transaction was more than their Account Balance (from Query 29)
    case 
        when Transaction_Amount > Account_Balance then 'Yes'
        else 'No'
    end as Exceeded_Balance,

    --- Calculating remaining balance after the transaction in Rands
    round(Account_Balance - Transaction_Amount, 2) as Remaining_Balance

from `workspace`.`default`.`the_bank_transaction_fraud_detection`;

---32. viewing the complete combined table ready for download
select * 
from `workspace`.`default`.`bank_fraud_final`;
