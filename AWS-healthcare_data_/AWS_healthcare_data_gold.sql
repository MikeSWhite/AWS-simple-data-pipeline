 CREATE SCHEMA healthcare_data_gold;
 
 CREATE TABLE dim_location (
 hospital_name VARCHAR(255),
 address VARCHAR(255),
 city VARCHAR(255),
 state CHAR(50),
 zip_code VARCHAR(255),
 county_name VARCHAR(255)
 ); 
 
 INSERT INTO dim_location (hospital_name, address, city, state, zip_code, county_name)
 SELECT Hospital_Name, Address, City, State, ZIP_Code, County_Name
 FROM healthcare_data_gold.aws_healthcaredata_silver;
 
 
SELECT * 
FROM dim_location;

CREATE TABLE dim_facility (
provider_id INT,
hospital_type VARCHAR(255),
hospital_ownership VARCHAR(255),
emergency_services  CHAR(50),
hospital_name VARCHAR(255)
);

 INSERT INTO dim_facility (provider_id, hospital_type, hospital_ownership, emergency_services, hospital_name)
 SELECT provider_id, hospital_type, hospital_ownership, emergency_services, hospital_name
 FROM healthcare_data_gold.aws_healthcaredata_silver;
 
 SELECT * 
FROM dim_facility;

SELECT * 
FROM dim_location;

Select *
FROM dim_location AS l
JOIN dim_facility AS f
ON l.hospital_name = f.hospital_name
GROUP BY state;

SELECT
	f.provider_id,
    l.hospital_name,
    l.address,
    l.state,
    f.hospital_ownership,
    f.hospital_type,
    f.emergency_services
FROM
    dim_location AS l
JOIN
    dim_facility AS f ON l.hospital_name = f.hospital_name
WHERE 
	emergency_services = 'TRUE';
    
  CREATE VIEW emergency_locations AS  
    SELECT
	f.provider_id,
    l.hospital_name,
    l.address,
    l.state,
    f.hospital_ownership,
    f.hospital_type,
    f.emergency_services
FROM
    dim_location AS l
JOIN
    dim_facility AS f ON l.hospital_name = f.hospital_name
WHERE 
	emergency_services = 'TRUE';
