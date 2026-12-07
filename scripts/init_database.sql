/*
==================================================================================================================
CREATE Database and Schemas
==================================================================================================================
Script Purpose : 
      This Scirpt Creates the new Database "DataWarehouse" after checking if it already exits
      If the database exists , it is dropped and recreated. Addtionally, the script sets up three schemas
      in the DataWarehouse database: 'bronze' , 'silver' , 'gold'.

Warning :
      Running this Script will drop the entire database called ' DataWarehouse ' if it exists already.
      All data will be permanently deleted. 
      Ensure proper Backup of datas before running this Script.
*/

USE master;
GO

/* DROP DATABASE IF IT ALREADY EXISTS */

IF EXISTS(SELECT 1 FROM SYS.DATABASES WHERE name = 'DataWarehouse')
BEGIN
   ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
   DROP DATABASE DataWarehouse;
END;
GO

/* Create the database ' DataWarehouse'*/
CREATE DATABASE DataWarehouse;
Select * from sys.databases;

use DataWarehouse;

/* create Schemas for the project */
create schema bronze;
GO

create schema silver;
GO

create schema gold;
GO

select * from sys.schemas;

