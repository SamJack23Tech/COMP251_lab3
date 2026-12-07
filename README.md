# Lab 3 - SQL Practice in MySQL Workbench
This lab will meet the following objectives:

1.  Write SQL commands to create database objects such as tables, indexes, and views as well as commands to define access rights to those database objects.

2.  Write SQL commands to insert, update, delete, and retrieve data within the database tables.

## Instructions
For this lab, you will practice writing SQL commands that create tables, insert, delete, update and retrieve data.  Using the ER model below, you will re-create the model in MySQL workbench and insert the data found in the provided text files of this repository.  

![alt text](https://instructorc.github.io/site/slides/database/images/general/table_view.PNG)

You will record your relationships within this readme file.  When writing down the relationships, make sure to adhere to the following bullet points below.


## Requirements

### Deliverable 1 - Data Definition Language (5 Points)
1 Recreate the database schema identified above.  You can do this one of two ways.  You can use the Modeling tool in Workbench or you can write the SQL commands to create the database and related tables.  Whether you create the database schema using the database modeling tool in MySQL workbench or you create via command line, you will need to provide the commands used to create the database and related tables.  You can include those commands within the file you will use for deliverable 2.  
  1. Make sure all of the relationships are properly configured
  2. Make sure the primary key is specified and auto increments for both the **CLIENT** and **POLICY** table
  3. Make sure all columns in the database are marked as NOT NULL
  4. Enforce that the relationship between **CLIENT** and **POLICY** are strong and enforce cascading if either a **CLIENT** or **POLICY** is deleted.
  5. Include the SQL commands used for creating the database and tables into the file you will use for deliverable 2.


### Deliverable 2 - Data Manipulation Language (10 Points)
Create a file called **lab3.sql** and add the following queries into the file.  You will need to take a screenshot of the rendered output for each command and place a screenshot of your output beneath the example output provided.  Make sure to place a SQL comment above each command identifying the query.  In order to make changes to the data, you may need to change the SQL Editor settings.  You can do this by navigating to EDIT -> SQL Editor -> and unchecking Safe Updates.  It is advised to restart MySQL Workbench after changing this setting.
<br>First, write the SQL commands to insert data into each of the tables. Your insert statements should also be included in the lab3.sql file.  **The data files are listed in the repository for this lab**
1.  Write the SQL command to list all clients and all the columns pertaining to a client.  The intended output is below.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/1.PNG" width="350" alt="output query 1"/>
2.  Write the SQL command to change client Chris Isaac to Chris Pearson.  No output for this command

3.  Write the SQL command to display all policies that have a policy type of 'Home'.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/3.PNG" width="300" alt="output query 3"/>
4.  Write the SQL command to display all columns for policies that have yearly terms
<img src="https://instructorc.github.io/site/slides/database/images/lab3/4.PNG" width="300" alt="output query 4"/>
5.  Write the SQL command that displays the client name, address, and age sorted by age in descending order in the figure below
<img src="https://instructorc.github.io/site/slides/database/images/lab3/5.PNG" width="300" alt="output query 5"/>
6.  Write the SQL command that calculates the average age of all clients
<img src="https://instructorc.github.io/site/slides/database/images/lab3/6.PNG" width="90" alt="output query 6"/>
7.  Write the SQL command that lists the name and age of clients who are between the ages of 22 and 40
<img src="https://instructorc.github.io/site/slides/database/images/lab3/7.PNG" width="180" alt="output query 7"/>
8.  Write the SQL command that lists all home policies that have a policy limit less than or equal to $250,000.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/8.PNG" width="270" alt="output query 8"/>
9.  Write the SQL  command that lists the client's name and address for all addresses that contain 'Featherstone' and order by age in ascending order.
<img src="https://instructorc.github.io/site/slides/database/images/lab3/9.PNG" width="200" alt="output query 9"/>
10.  Write the SQL command that lists the name, address, and age of clients who are age 35 and above and whose address contains the number 8
<img src="https://instructorc.github.io/site/slides/database/images/lab3/10.PNG" width="300" alt="output query 10"/>
11.  Write the SQL command that returns the total # of policies offered
<img src="https://instructorc.github.io/site/slides/database/images/lab3/11.PNG" width="80" alt="output query 11"/>
12.  Write the SQL command that returns the policy type and the total count of policies by type
<img src="https://instructorc.github.io/site/slides/database/images/lab3/12.PNG" width="170" alt="output query 12"/>
13.  Write the SQL command that returns the youngest and oldest client
<img src="https://instructorc.github.io/site/slides/database/images/lab3/13.PNG" width="170" alt="output query 13"/>
14.  Write the SQL command that lists all clients that have a home insurance policy
<img src="https://instructorc.github.io/site/slides/database/images/lab3/14.PNG" width="450" alt="output query 14"/>
15.  Write the SQL command that lists all of the instances of a policy where the client ID is equal to #2
<img src="https://instructorc.github.io/site/slides/database/images/lab3/15.PNG" width="450" alt="output query 15"/>

### Extra Credit (2 Points)
List all clients along with their respective policies.<br>
<img src="https://instructorc.github.io/site/slides/database/images/lab3/ec.PNG" width="550" alt="output query Extra credit"/>



## Submission Guidelines

For this lab, you will submit 2 items to the repository that has been assigned to you.  The two items that you will need to submit are listed below: 
1. The README.MD file that includes screenshots of the result grid window for each SQL query
   1. Include the image beneath the output image I provide

2. The **lab3.sql** file.  The lab3.sql file should be uploaded to your repository

Once you have completed both of the items above, you will need to submit the link to your repository for lab3 prior to the due date and time listed.  Make sure you receive an email confirmation notifying you that the assignment has been submitted.


## Lab Resources
- [W3 Schools SQL tutorial](https://www.w3schools.com/sql/)
- [Make a ReadMe file Web-based Editor](https://www.makeareadme.com/)


);

SHOW CREATE TABLE POLICY_LIST;

INSERT INTO CLIENT 
(clientID, client_name, client_address, client_age)
VALUES
(1, 'James Clark',  '1001 Plymouth Ave',38),                
(2, 'Leah Nicole',  '2401 Chicago Ave. #212', 36),
(3, 'Silas Alexander',  '5012 Humboldt Lane', 22),
(4, 'Noah Charles', '501 College Ave.', 25),
(5, 'Chris Isaac',  '228 e, 149th st.', 37),
(6, 'Noah Charles', '501 College Ave.', 25),
(7, 'Brittney Owens',   '321 Thursday Ave.', 42),
(8, 'Kurt Douglas', '123 Mt. Glenwood', 58),
(9, 'Areta Farries',    '789 Touy Ave.', 62),
(10,    'Jessica Daniel',   '698 Featherstone', 47),
(11,    'Gary Moore',   '698 Featherstone', 48),
(12,    'Elnora Daniel',    '698 Featherstone', 61),
(13,    'Daniel Moore', '698 Featherstone', 22),
(14,    'Cheryl Pearson',   '228 e, 149th st.', 67);

SELECT * FROM CLIENT;

INSERT INTO policy 
(policyID, policyType,  policyTerm, policyLimits)
VALUES
(1, 'Home', 'yearly', '$100,000'),
(2, 'Home', 'yearly', '$250,000'),
(3, 'Home', 'yearly', '$500,000'),
(4, 'Home', 'yearly', '$1,000,000'),
(5, 'Home', '6-month','$100,000'),
(6, 'Home', '6-month','$250,000'),
(7, 'Home', '6-month','$500,000'),
(8, 'Home', '6-month', '$1,000,000'),
(9, 'Car', 'yearly', '$60,000'),
(10, 'Car', 'yearly', '$120,000'),
(11, 'Car',  '6-month', '$60,000'),
(12, 'Car', '6-month', '$120,000');

Select * from Policy;

INSERT INTO policy_list
(CLIENT_clientID, POLICY_policyID)
VALUES
(2, '1'),
(9, '1'),
(13,'1'),
(2, '4'),
(5, '4'),
(8, '5'),
(14, '6'),
(11,'7'),
(1, '8'),
(3, '8'),
(7, '9'),
(1, '10'),
(3, '10'),
(7, '10'),
(10, '10'),
(6, '11'),
(4, '12');

SELECT * FROM policy_list;

SELECT * FROM CLIENT;

UPDATE CLIENT 
SET client_name = 'Chris Pearson'
WHERE clientID = 5;

SELECT * from policy
WHERE policytype = 'Home';

select * from policy
WHERE PolicyTerm = 'yearly';

SELECT client_name,  client_address,  client_age
from Client
ORDER BY client_age DESC;

SELECT AVG(client_age)
from client;

select Client_name, CLient_age
from CLient 
Where Client_age between 22 and 40;

SELECT CLient_name, client_address
From client
Where client_address LIKE '%Featherstone%'
ORDER BY client_age ASC;

SELECT client_name, client_address, client_age
FROM client
Where client_age >=35 
And client_address LIKE '%8%';

SELECT COUNT(*) AS 'Total Count' 
FROM policy;

SELECT PolicyType, COUNT(*) 'As Count_OF_Polices'
from policy
GROUP By policyType;

SELECT Min(client_age) AS Youngest_CLient , 
Max(client_age) AS Oldest_CLient 
From client;

SELECT client.ClientID, client_name, client_address 
From client
JOIN policy_list
ON client.clientID = policy_list.client_clientID
JOIN policy
ON Policy_list.Policy_PolicyID = Policy.PolicyID
where policytype = 'Home';

SELECT client.ClientID, client_name, client_address 
From client
JOIN policy_list
ON client.clientID = policy_list.client_clientID
JOIN policy
ON Policy_list.Policy_PolicyID = Policy.PolicyID
Where client.ClientID = 2;



1.	  
<img width="975" height="583" alt="image" src="https://github.com/user-attachments/assets/fb29c34b-0bec-45ea-ac19-5606797646cc" />


3.<img width="975" height="475" alt="image" src="https://github.com/user-attachments/assets/ee038d4d-6922-47ed-8d8f-203c0b1ea061" />

 
4.<img width="975" height="302" alt="image" src="https://github.com/user-attachments/assets/d97b0bd0-2be2-410a-a285-e836661ed12f" />

 

5.<img width="880" height="603" alt="image" src="https://github.com/user-attachments/assets/fc33fa44-5f5e-4622-9c83-7032b364e2c2" />


6.<img width="347" height="172" alt="image" src="https://github.com/user-attachments/assets/558c6590-76c0-4d1d-9bc5-8bf0c2b4e619" />

 
7.<img width="627" height="556" alt="image" src="https://github.com/user-attachments/assets/81d70c5a-05db-4d36-a086-8f1a008f93af" />

 
8.
 <img width="975" height="463" alt="image" src="https://github.com/user-attachments/assets/818ff050-b139-45e9-bc6b-10ef61147ea8" />


9.<img width="655" height="338" alt="image" src="https://github.com/user-attachments/assets/3fe1e72e-c4ed-4614-bd04-f6414f4e3dda" />

 

10. <img width="894" height="402" alt="image" src="https://github.com/user-attachments/assets/d68d1e4a-f17c-4b64-b6ce-703c9cfe384f" />


11.<img width="263" height="273" alt="image" src="https://github.com/user-attachments/assets/5c3a19d6-3b3f-43c4-bb8a-8afdb7819da2" />

 
12.<img width="781" height="217" alt="image" src="https://github.com/user-attachments/assets/8617ee59-c82a-4fa3-a2ae-040cefae214b" />



13.<img width="619" height="317" alt="image" src="https://github.com/user-attachments/assets/9ff147c6-ae52-4f38-a67a-5282afbbdb26" />


14.<img width="916" height="653" alt="image" src="https://github.com/user-attachments/assets/c84ba9ae-1294-4b07-8fd3-e6edacb2e8f7" />
 
15.<img width="936" height="223" alt="image" src="https://github.com/user-attachments/assets/6c8fafcb-3be6-436b-a221-66354f66fb5b" />


 







 


