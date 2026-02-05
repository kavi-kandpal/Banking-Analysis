--here i use view which is cte common table  expression 
create view k as 
select * from bank_customer_analysis limit 5

--first we change the name genderid to gender then 
--here we alter the table and change the data type of the gender and convert the values into gender 
-- because there is given that we have where gender_id is 1 belonges to male and 2 belonges to female 
ALTER TABLE bank_customer_analysis
ALTER COLUMN gender TYPE VARCHAR(10);
update bank_customer_analysis set gender=case when gender='1' then 'male'  when gender='2' then 'female' end
--here first we convert the brid to banking relationship
--same here we are converting the brid to relationship and here also given that
--1 belonges to retails and 2 belonges to institutional 3 belonges to private bank and 4 belonges to commercial bank 

alter table bank_customer_analysis rename brid to banking_relationship
alter table bank_customer_analysis alter column banking_relationship type  varchar(50)
update bank_customer_analysis set banking_relationship=case when  banking_relationship='1' then 'retails'
 when  banking_relationship='2' then 'institutional'
  when  banking_relationship='3' then 'private_bank'
   when  banking_relationship='4' then 'commercial_bank' end 
select * from k
DROP VIEW k;

-- same for the iaid into investment advisior so we have name there 
-- 1	Victor Dean
-- 2	Jeremy Porter
-- 3	Ernest Knight
-- 4	Eric Shaw
-- 5	Kevin Kim
-- 6	Victor Rogers
-- 7	Eugene Cunningham
-- 8	Joe Carroll
-- 9	Steve Sanchez
-- 10	Lawrence Sanchez
-- 11	Peter Castillo
-- 12	Victor Gutierrez
-- 13	Daniel Carroll
-- 14	Carl Anderson
-- 15	Nicholas Ward
-- 16	Fred Bryant
-- 17	Ryan Taylor
-- 18	Sean Vasquez
-- 19	Nicholas Morrison
-- 20	Jack Phillips
-- 21	Juan Ramirez
-- 22	Gregory Boyd


alter table bank_customer_analysis alter column iaid type varchar(50)
alter table bank_customer_analysis rename  advisors to advisor 
UPDATE bank_customer_analysis
SET advisors = CASE advisors
    WHEN '1' THEN 'Victor Dean'
    WHEN '2' THEN 'Jeremy Porter'
    WHEN '3' THEN 'Ernest Knight'
    WHEN '4' THEN 'Eric Shaw'
    WHEN '5' THEN 'Kevin Kim'
    WHEN '6' THEN 'Victor Rogers'
    WHEN '7' THEN 'Eugene Cunningham'
    WHEN '8' THEN 'Joe Carroll'
    WHEN '9' THEN 'Steve Sanchez'
    WHEN '10' THEN 'Lawrence Sanchez'
    WHEN '11' THEN 'Peter Castillo'
    WHEN '12' THEN 'Victor Gutierrez'
    WHEN '13' THEN 'Daniel Carroll'
    WHEN '14' THEN 'Carl Anderson'
    WHEN '15' THEN 'Nicholas Ward'
    WHEN '16' THEN 'Fred Bryant'
    WHEN '17' THEN 'Ryan Taylor'
    WHEN '18' THEN 'Sean Vasquez'
    WHEN '19' THEN 'Nicholas Morrison'
    WHEN '20' THEN 'Jack Phillips'
    WHEN '21' THEN 'Juan Ramirez'
    WHEN '22' THEN 'Gregory Boyd'
END






























   