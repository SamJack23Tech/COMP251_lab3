CREATE DATABASE IF Not Exists lab3; 
USE lab3;

CREATE TABLE IF NOT EXISTS CLIENT (
    ClientID INT NOT Null AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(55) NOT NULL,
    client_address VARCHAR(55) NOT NULL,
    client_age INT NOT NULL
);
SELECT * FROM client;

CREATE TABLE IF NOT EXISTS POLICY(
PolicyID INT Not Null Auto_INCREMENT PRIMARY KEY,
PolicyType VARCHAR(55) NOT NULL,
PolicyTerm VARCHAR(45)NOT NULL,
PolicyLimits VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS POLICY_LIST (
    CLIENT_ClientID INT Not Null , 
    POLICY_PolicyID INT Not Null ,  
    PRIMARY KEY (CLIENT_clientID, POLICY_PolicyID),
    FOREIGN KEY (CLIENT_clientID)
              REFERENCES CLIENT(ClientID) ON DELETE CASCADE,
              FOREIGN KEY (Policy_PolicyID)
             REFERENCES POLICY(PolicyID) ON DELETE CASCADE

);

SHOW CREATE TABLE POLICY_LIST;

INSERT INTO CLIENT 
(clientID, client_name,	client_address,	client_age)
VALUES
(1,	'James Clark',	'1001 Plymouth Ave',38),                
(2,	'Leah Nicole',	'2401 Chicago Ave. #212', 36),
(3,	'Silas Alexander',	'5012 Humboldt Lane', 22),
(4,	'Noah Charles',	'501 College Ave.',	25),
(5,	'Chris Isaac',	'228 e, 149th st.',	37),
(6,	'Noah Charles',	'501 College Ave.',	25),
(7,	'Brittney Owens',	'321 Thursday Ave.', 42),
(8,	'Kurt Douglas',	'123 Mt. Glenwood',	58),
(9,	'Areta Farries',	'789 Touy Ave.', 62),
(10,	'Jessica Daniel',	'698 Featherstone',	47),
(11,	'Gary Moore',	'698 Featherstone',	48),
(12,	'Elnora Daniel',	'698 Featherstone',	61),
(13,	'Daniel Moore',	'698 Featherstone',	22),
(14,	'Cheryl Pearson',	'228 e, 149th st.',	67);

SELECT * FROM CLIENT;
SELECT COUNT(*) FROM client;

INSERT INTO policy 
(policyID, policyType,	policyTerm, policyLimits)
VALUES
(1,	'Home',	'yearly', '$100,000'),
(2,	'Home',	'yearly', '$250,000'),
(3,	'Home',	'yearly', '$500,000'),
(4,	'Home',	'yearly', '$1,000,000'),
(5,	'Home',	'6-month','$100,000'),
(6,	'Home',	'6-month','$250,000'),
(7,	'Home',	'6-month','$500,000'),
(8,	'Home',	'6-month', '$1,000,000'),
(9,	'Car', 'yearly', '$60,000'),
(10, 'Car', 'yearly', '$120,000'),
(11, 'Car',  '6-month', '$60,000'),
(12, 'Car', '6-month', '$120,000');

Select * from Policy;

INSERT INTO policy_list
(CLIENT_clientID, POLICY_policyID)
VALUES
(2,	'1'),
(9,	'1'),
(13,'1'),
(2,	'4'),
(5,	'4'),
(8,	'5'),
(14, '6'),
(11,'7'),
(1,	'8'),
(3,	'8'),
(7,	'9'),
(1,	'10'),
(3,	'10'),
(7,	'10'),
(10, '10'),
(6,	'11'),
(4,	'12');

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
SELECT * FROM policy
WHERE PolicyType = 'Home' and PolicyLimits <= 250000;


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

