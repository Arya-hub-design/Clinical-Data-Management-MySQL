CREATE DATABASE clinical_trial_db;
USE clinical_trial_db;


CREATE TABLE studies (
study_id INT PRIMARY KEY,
study_name VARCHAR (20),
drug_name VARCHAR (20),
study_phase VARCHAR (30),
therapeutic_area VARCHAR (30),
start_date DATE,
study_status VARCHAR(50)
);

SELECT*FROM studies;

INSERT INTO studies VALUES
(101,'diabetes clinical trial','Drug A','Phase III','diabetes','2026-01-15','ongoing'),
(102,'hypertension clinical trial','Drug B','Phase II','Cardiology','2026-03-10','ongoing'),
(103,'Cancer clinical trial','Drug C','Phase III','Oncology','2026-05-20','Completed');

Alter TABLE studies
MODIFY column study_name VARCHAR (100);

SELECT * FROM studies WHERE study_id = 102;

CREATE TABLE sites(
site_id INT PRIMARY KEY,
study_id INT,
hospital_name VARCHAR (50),
city VARCHAR (50),
Investigator_name VARCHAR(50)
);

INSERT INTO sites VALUES
(1, 101,'ABC hospital', 'Pune', 'Dr.Sharma'),
(2, 101,'XYZ hospital', 'Mumbai', 'Dr.Patil'),
(3, 102,'City hospital', 'Pune', 'Dr.Mehta'),
(4, 103,'Global hospital', 'Delhi', 'Dr.Verma'),
(5, 103,'Care hospital', 'Mumbai', 'Dr.Joshi');

SELECT* FROM sites;

#INNER JOIN 
SELECT
studies.study_id,
studies.study_name,
sites.hospital_name,
sites.city
FROM studies
INNER JOIN sites
ON studies.study_id = sites.study_id;

#LEFT JOIN
SELECT
studies.study_id,
studies.study_name,
sites.hospital_name
FROM studies
INNER JOIN sites
ON studies.study_id = sites.study_id;

#RIGHT JOIN
SELECT
studies.study_id,
studies.study_name,
sites.site_id,
sites.hospital_name
FROM studies
RIGHT JOIN sites
ON studies.study_id = sites.study_id;

#FULL OUTER JOIN
SELECT
studies.study_id,
studies.study_name,
sites.site_id,
sites.hospital_name
FROM studies
INNER JOIN sites
ON studies.study_id = sites.study_id
UNION
SELECT
studies.study_id,
studies.study_name,
sites.site_id,
sites.hospital_name
FROM studies
RIGHT JOIN sites
ON studies.study_id = sites.study_id;



