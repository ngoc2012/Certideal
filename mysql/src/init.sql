-- Check if the database exists
-- USE INFORMATION_SCHEMA;
-- SELECT SCHEMA_NAME
-- FROM SCHEMATA
-- WHERE SCHEMA_NAME = 'hefa_db';

-- -- If the database doesn't exist, create it
-- DROP DATABASE IF EXISTS hefa_db;
-- CREATE DATABASE IF NOT EXISTS hefa_db;

-- -- Use the newly created database
-- USE hefa_db;

CREATE DATABASE IF NOT EXISTS prestashop CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;


-- -- protection INT CHECK(protection IN (0, 1, 2)),
-- CREATE TABLE Sheet (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     title VARCHAR(255),
--     description VARCHAR(255),
--     owner VARCHAR(255),
--     protection INT,
--     searchable BOOLEAN,
--     exe_times INT,
--     comments INT,
--     evaluations INT,
--     star FLOAT,
--     created_date DATETIME,
--     mod_date DATETIME
-- );