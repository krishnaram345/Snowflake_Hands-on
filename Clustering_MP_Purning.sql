use role sysadmin;
use database snowflake_sample_data;
use schema tpcds_sf100tcl;

--Cluster_by will give the table had cluster keys.

show tables;

select "name","database_name","schema_name","cluster_by" from table(result_scan(last_query_id()));

--Output Look for cluster_by column value, if it empty then table is not cluster.


--To know the cluster infromationuse the below system function by passing the Table name.
--If you pass Table doen't have cluster_key then it will raise an error.
select system$clustering_information('CATALOG_SALES');


-- Check the Natural clustering information by passing the one or more column.

select system$clustering_information('CATALOG_SALES','(CS_LIST_PRICE)');

-- Querying large table and well clustered Tables 9.2TB table contains 145Billion rows.

select CS_SOLD_DATE_SK,CS_SOLD_TIME_SK,CS_ITEM_SK,CS_ORDER_NUMBER FROM CATALOG_SALES
WHERE CS_SOLD_DATE_SK=2451092 AND CS_ITEM_SK=140947;

--- How to apply cluster key

--CREATE TABLE SAMPLE_TABLE (Col1 Number, Col2 String,Col3 Date) cluter by (Col3)
--ALTER TABLE SAMPLE_TABLE CLUSTER BY (Col1)


--- Automatic Clustering serveless feature cost monitoring.


use role accountadmin;
use database snowflake;
use schema account_usage;

select

database_name,table_name,schema_name,
credits_used,
start_time,
end_time,
num_bytes_reclustered
from automatic_clustering_history;
