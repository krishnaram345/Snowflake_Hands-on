Use role sysadmin;

use schema snowflake_sample_data.tpch_sf1000;

alter warehouse compute_wh suspend; -- this will give error if warehouse already in suspended -- Don
alter warehouse set auto_resume=false; -- This will drive when to resume our Warehouse.

--Medata DataCache examples:

select count(*) from customer;

--context functions

select current_timestamp();

select current_user();

--object description

describe table customer;

--show tables

show tables;

--system functions

select system$clustering_information('lineitem',('l_orderkey'))

--- Running queries against suspended warehouse will give the error.
select * from customer;

--output Warehouse 'COMPUTE_WH' is suspended. Use 'alter warehouse COMPUTE_WH resume;' command if you need to use it again.

-- RESULT CACHE(24 Cache)

-- RESUME OUR WAREHOUSE

ALTER WAREHOUSE COMPUTE_WH RESUME IF SUSPENDED;
ALTER WAREHOUSE SET AUTO_RESUME=TRUE;

SELECT C_CUSTKEY,C_NAME,C_ADDRESS,C_PHONE,C_NATIONKEY FROM CUSTOMER LIMIT 1000000;

--Exact Same version of the query.
SELECT C_CUSTKEY,C_NAME,C_ADDRESS,C_PHONE,C_NATIONKEY FROM CUSTOMER LIMIT 1000000;


--Syntatically different
SELECT C_CUSTKEY,C_NAME,C_ADDRESS,C_NATIONKEY,C_PHONE FROM CUSTOMER LIMIT 1000000;

--include functions evaluated at execution time.
SELECT C_CUSTKEY,C_NAME,C_ADDRESS,C_NATIONKEY,C_PHONE,current_timestamp() FROM CUSTOMER LIMIT 1000000;

use role accountadmin;

alter account set use_cached_result= false;

SELECT C_CUSTKEY,C_NAME,C_ADDRESS,C_PHONE,C_NATIONKEY FROM CUSTOMER LIMIT 1000000;

--Virtual warehouse local storage

select o_orderkey,o_custkey,o_orderstatus,o_totalprice,o_orderdate
from orders
where o_orderdate > date('1997-09-19')
order by o_orderdate
limit 1000;



select o_orderkey,o_custkey,o_orderstatus,o_totalprice,o_orderdate
from orders
where o_orderdate > date('1997-09-19')
order by o_orderdate
limit 1000;

--Additional column

select o_orderkey,o_custkey,o_orderstatus,o_totalprice,o_orderdate,o_clerk,o_orderpriority
from orders
where o_orderdate > date('1997-09-19')
order by o_orderdate
limit 1000;

alter warehouse compute_wh suspend;
alter warehouse compute_wh resume;

-- Here cache will be purged

select o_orderkey,o_custkey,o_orderstatus,o_totalprice,o_orderdate
from orders
where o_orderdate > date('1997-09-19')
order by o_orderdate
limit 1000;






  
