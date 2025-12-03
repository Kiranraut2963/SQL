-- triggers is a set of sql statements that automatiucallly executated is response to specific event on perticular table--
-- triggers can be executed before and after an insert , update ,delete operation
--  triggers are usefull for maintaining ,integrity ,enforcing businees rules ,audating and automating processes in a database

-- types
-- before trigger ,after trigger

-- *** CURRSOR
-- in mysql cursor is a database object used to retrive data row by row from a result set 
-- it provide a mechanism to perform operations on individual rows when the query retrives multiple rows 
-- ** freatures of cursor
-- cursors are used to in stored procedures ,functions or triggers when row by row processing is needed 
-- a cursor must be declaired and opened to retrive data
-- it must be explicitly closed after its use 

-- **steps to use a cursor
-- 1:declare cursor to define the result set
-- 2: open the cursor to initialize and prepare to  fetch rows
-- 3: fetch  rows from cursor into variables 
-- 4:perform operations using the fetch data 
-- 5: close the cursor after processing all rows 

-- SYNTAX for cursor
-- DECLARE CURSORNAME	  cursor for query;
-- open  CURSORNAME;
-- FETCH cursorname into variable;
-- close cursroname;

















