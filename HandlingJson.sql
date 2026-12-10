--set context

USE ROLE SYSADMIN;
USE DATABASE FILMS_DB;
USE SCHEMA FILMS_SCHEMA;


CREATE OR REPLACE FILE FORMAT JSON_FILE_FORMAT
TYPE='JSON',
FILE_EXTENSION=NULL,
DATE_FORMAT='AUTO',
TIMESTAMP_FORMAT='AUTO',
BINARY_FORMAT='HEX',
TRIM_SPACE=FALSE,
NULL_IF='',
COMPRESSION='AUTO',
ENABLE_OCTAL=FALSE,
ALLOW_DUPLICATE=FALSE,
STRIP_OUTER_ARRAY=TRUE,
STRIP_NULL_VALUES=FALSE,
IGNORE_UTF8_ERRORS=FALSE,
REPLACE_INVALID_CHARACTERS=FALSE,
SKIP_BYTE_ORDER_MARK=TRUE;                                                                                                                                                                                                                                                                                                                                                                           --- EXECUTE BELOW COMMANDS IN SNOWSQL

USE ROLE SYSADMIN;
USE DATABASE FILMS_DB;
USE SCHEMA FILMS_SCHEMA;

--PUT file://C:\snowflake\films.json @FILMS_STAGE auto_compress=false;

CREATE OR REPLACE TABLE FILMS_ELT(
JSON_VARIANT VARIANT
);

COPY INTO FILMS_ELT 
FROM @FILMS_STAGE/films.json
FILE_FORMAT=JSON_FILE_FORMAT
FORCE=TRUE;

SELECT * FROM FILMS_ELT;

TRUNCATE TABLE FILMS_ELT;

--Query semi-structure data type

SELECT 
json_variant:id as id,
json_variant:title as title,
json_variant:release_date as release_date,
json_variant:release_date::date as release_date_dd_cast,
to_date(json_variant:release_date) as release_date_func_cast,
json_variant:actors as actors,
json_variant:actors[0] as first_actor,
json_variant:ratings as ratings,
json_variant:ratings.imdb_rating as imdb_rating
from 
films_elt
where release_date >= date('2000-01-01');

--Query semi-structured data type-case sensitivity

SELECT
json_variant:id as id,
json_variant:Title as title,
json_variant:release_date::date as release_date,
json_variant:actors[0] as first_actor,
json_variant:RATINGS.imdb_rating as IMDB_rating
from FILMS_ELT;

-- If we obserb TITLE and IMDB_RATING values is displayed as null , since these are case sensitive.

--Query semi-structured data type with bracket notation

SELECT
json_variant['id'] as id,
json_variant['title'] as title,
json_variant['release_date']::date as release_date,
json_variant['actors'][0] as first_actor,
json_variant['ratings']['imdb_rating'] as IMDB_rating
from FILMS_ELT
where release_date >= date('2000-01-01');

--Tip This is similar to access the how python dictionary


--Flatten Table function

Select json_variant:title, json_variant:ratings from FILMS_ELT limit 1;

select * from table(flatten(input=> select json_variant:ratings from films_elt limit 1));

select value from table(flatten(input => select json_variant:ratings from films_elt limit 1));

--lateral flatten

select 
json_variant:title,
json_variant:release_date::date,
L.value
from films_elt f,
lateral flatten(input => f.json_variant:ratings) L
Limit 2;


