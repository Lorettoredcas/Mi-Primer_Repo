--Clausula FROM
Select * FROM Person.person

Select FirstName, LastName 
FROM Person.Person 

--ALIAS
SELECT 
FirstName AS PrimerNombre,
LastName AS Apellido
FROM Person.Person

--DISTINCT
SELECT DISTINCT 
LastName AS Apellido
FROM Person.Person 

--WHERE
SELECT *
FROM HumanResources.Employee 
WHERE NationalIDNumber = 295847284

SELECT *
FROM HumanResources.Employee 
WHERE MaritalStatus = 'S' AND Gender ='M'

SELECT *
FROM HumanResources.Employee 
WHERE MaritalStatus = 'S' OR Gender ='M'

SELECT *
FROM HumanResources.Employee 
WHERE (MaritalStatus = 'S' AND Gender ='M') OR OrganizationLevel = 1

SELECT *
FROM HumanResources.Employee
WHERE VacationHours > 95 

SELECT *
FROM HumanResources.Employee
WHERE VacationHours >= 60 AND VacationHours <=62  

SELECT *
FROM HumanResources.Employee
WHERE VacationHours BETWEEN 60 AND 62

SELECT *
FROM HumanResources.Employee
 WHERE NationalIDnumber = 295847284 OR
 WHERE NAtionalIDNumber = 245797967 OR 
 WHERE NationalIDnumber = 509647174 
 
 SELECT *
 FROM HumanResources.Employee 
 WHERE NationalIDNumber IN (295847284,245797967,509647174)
 
 SELECT *
 FROM HumanResources.Employee 
 WHERE NationalIDNumber NOT IN (295847284,245797967,509647174) 
 
  SELECT *
 FROM HumanResources.Employee 
 WHERE NAtionalIDNUmber = 295847284 AND
 WHERE NationalIDNumber = 245797967 AND 
 WHERE NationalIDNumber = 509647174

   SELECT *
 FROM HumanResources.Employee 
 WHERE BirthDate >= '1990-01-01' 
 
    SELECT *
 FROM HumanResources.Employee 
 WHERE JobTitle = 'Senior Tool Designer' 
 
     SELECT *
 FROM HumanResources.Employee 
 WHERE JobTitle LIKE 'Senior%' 
 
 --El primer caracter del apellido de las personas sea aA, B o C
 Select FirstName, LastName 
FROM Person.Person 
WHERE LastName LIKE '[ABC]%' 

 Select FirstName, LastName 
FROM Person.Person 
WHERE FirstName LIKE '_e_a%' 

--ORDER BY
 Select FirstName, LastName 
FROM Person.Person 
ORDER BY FirstName 

 Select FirstName, LastName 
FROM Person.Person 
ORDER BY FirstName DESC 

 Select FirstName, LastName 
FROM Person.Person 
ORDER BY FirstName DESC,
LastName

--TOP
SELECT TOP 12 *
FROM PErson.PErson 

SELECT TOP 12 
FirstName,
LastName 
FROM PErson.PErson 

--CASE

SELECT 
NationalIDNumber, 
JobTitle,
Gender,
CASE
WHEN Gender = 'M' THEN 'Masculino'
WHEN Gender = 'F' THEN 'Femenino'
Else 'otro'
END AS Genero
FROM HumanResources.Employee 

--NULLS
SELECT * 
FROM Person.Person 
WHERE MiddleNAme IS Null 

--NULLS
SELECT * 
FROM Person.Person 
WHERE MiddleNAme IS NOT Null 
