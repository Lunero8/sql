-- Overview:
    -- Data types, Primary and Foreign Keys, Constraints, CREATE, INSERT, UPDATE, DELETE, ALTER, DROP

-- Data Types:
    -- Boolean      : True or False
    -- Character    : char, varchar, and text
    -- Numeric      : integer and floating-point number
    -- Temporal     : date, time, timestamp, and interval

    -- UUID         : Universally Unique Identifiers
    -- Array        : Stores an array of string, numbers, etc
    -- JSON
    -- Hstore key-value pair
    -- Special types such as network address and geometric data

    -- SERIAL       : In PostgreSQL, a sequence is a special kind of database object that generates a sequence of integers. A sequence is often used as the primary key column in a table. If row is later removed, the column with the SERIAL data type will not adjust. For example- 1,2,3,5,6,7 : You know row 4 was removed at some point

    -- Limitation of data types: https://www.postgresql.org/docs/current/datatype.html

-- Primary and Foreign Keys:
    -- A primary key is a column or a group of columns used to identify a row uniquely in a table.
    -- A foreign key is a feild or group of feilds in a table that uniquely identifies a row in another table.
    -- A foreign key is defined in a table that references to the primary key of the other table.
    -- The table that contains the foreign key is called referencing table or child table.
    -- And the table to which the foreign key references is called referenced table or parent table.
    -- A table can have multiple foreign keys depending on its relationships with other tables.

-- Constraints:
    -- Constraints are the rules enforced on data columns on table
    -- These are used to prevent invalid data from being entered into the database
    -- This ensures the accuracy and reliability of the data in the database

    -- Two main categories:
    -- Column Constraints   : Constraints the data in a cloumn to adhere to certain conditions.
    -- Table Constraints    : Applied to the entire table rather than to an individual column.

    -- The most constraints used:
    -- NOT NULL : Ensure that a column cannot have NULL value.
    -- UNIQUE   : Ensure that all values in a column are different.
    -- PRIMARY Key  : Uniquely identifies each row/record in a database table.
    -- FOREIGN Key  : Constraints data based on columns in other tables.
    -- CHECK Constraint : Ensures that all values in a column satisfy certain conditions.
    -- EXCLUSION Constraint : Ensures that if any two rows are compared on the specified column or expression using the specified operator, not all of these comparisons will return TRUE.

-- CREATE:
    -- Full General Syntax:
    CREATE TABLE table_name (
        column_name TYPE column_constraint,
        column_name TYPE column_constraint,
        table_constraint table_constraint
    ) INHERITS existing_table_name;

    CREATE TABLE player (
        player_id SERIAL PRIMARY KEY,
        age SMALLINT NOT NULL
    );

    CREATE TABLE account(
        user_id SERIAL PRIMARY KEY,
        user_name VARCHAR(50) UNIQUE NOT NULL,
        password VARCHAR(50) NOT NULL,
        email VARCHAR(250) UNIQUE NOT NULL,
        created_on TIMESTAMP NOT NULL,
        last_login TIMESTAMP
    );

    CREATE TABLE job(
	    job_id SERIAL PRIMARY KEY,
	    job_name VARCHAR(200) UNIQUE NOT NULL
    );

    CREATE TABLE account_job(
	    user_id INTEGER REFERENCES account(user_id),
	    job_id INTEGER REFERENCES job(job_id),
	    hire_date TIMESTAMP
    );

-- INSERT:
    -- INSERT allows to add in rows to a table.
    -- General Syntax:
    INSERT INTO tables(column1, column2, ...)
    VALUES (value1, value2, ...), (value1, value2, ...), ... ;

    -- Syntax for inserting values from another table:
    INSERT INTO tables(column1, column2, ...)
    SELECT column1, column2, ...
    FROM another_table
    WHERE condition;

    INSERT INTO account (user_name, password, email, created_on)
    VALUES ('Jose', 'password', 'jose@gmail.com', CURRENT_TIMESTAMP);

    INSERT INTO account (user_name, password, email, created_on)
    VALUES ('Alice', 'password', 'alice@gmail.com', CURRENT_TIMESTAMP);

    INSERT INTO job(job_name)
    VALUES ('Software Engineer');

    INSERT INTO job(job_name)
    VALUES ('Web Developer'),('App Developer');

    INSERT INTO account_job(user_id, job_id, hire_date)
    VALUES (1,1,CURRENT_TIMESTAMP);

-- UPDATE:
    -- The UPDATE keyword allows for the changing of values of the columns in a table.

    -- General Syntax:
    UPDATE tables
    SET column1 = value1, column2 = value2, ...
    WHERE condition;

    UPDATE account
    SET last_login = CURRENT_TIMESTAMP
    WHERE last_login IS NULL;

    UPDATE account
    SET last_login = CURRENT_TIMESTAMP;

    -- SET based on another column
    UPDATE account
    SET last_login = created_on;

    -- Using another table's values (UPDATE join)
    UPDATE tableA
    SET original_column = tableB.new_column
    FROM tableB
    WHERE tableA.id = tableB.id;

    -- Return affected rows
    UPDATE account
    SET last_login = created_on
    RETURNING account_id, last_login;

    UPDATE account_job
    SET hire_date = account.created_on
    FROM account
    WHERE account_job.user_id = account.user_id
    RETURNING *;

-- DELETE:
    -- We can use the DELETE clause to remove rows from a table
    -- Example:
    DELETE FROM tables
    WHERE row_id = 1;

    -- We can delete rows based on their presence in other tables
    DELETE FROM tableA
    USING tableB
    WHERE tableA.id = tableB.id;

    -- Delete all rows from a table
    DELETE FROM tables;

    DELETE FROM job
    WHERE job_name = 'App Developer'
    RETURNING *;

-- ALTER:
    -- ALTER clause allows for changes to an existing table structure, such as-
    -- Adding, dropping, or renaming columns
    -- Changing a column's data type
    -- Set DEFAULT values for a column
    -- Add CHECK constraints
    -- Rename table

    -- General Syntax:
    ALTER TABLE table_name action;

    -- Adding columns
    ALTER TABLE table_name
    ADD COLUMN new_column TYPE;

    -- Removing columns
    ALTER TABLE table_name
    DROP COLUMN column_name;

    -- ALTER Constraints
    ALTER TABLE table_name
    ALTER COLUMN column_name
    SET DEFAULT value;

    ALTER TABLE table_name
    ALTER COLUMN column_name
    DROP DEFAULT;

    ALTER TABLE table_name
    ALTER COLUMN column_name
    SET NOT NULL;

    ALTER TABLE table_name
    ALTER COLUMN column_name
    DROP NOT NULL;

    ALTER TABLE table_name
    ALTER COLUMN column_name
    ADD CONSTRAINT constraint_name;

    -- Rename table
    ALTER TABLE information 
    RENAME TO new_info;

    -- Rename column
    ALTER TABLE new_info
    RENAME COLUMN person TO new_name;

    -- Remove constraint (NOT NULL)
    ALTER TABLE new_info
    ALTER COLUMN new_name DROP NOT NULL;

    -- Documentation: https://www.postgresql.org/docs/current/sql-altertable.html

-- DROP:
    -- DROP allows for the complete removal of a column in a table                     

    -- General Syntax:
    ALTER TABLE table_name
    DROP COLUMN column_name;

    -- Remove all dependencies
    ALTER TABLE table_naem
    DROP COLUMN column_name CASCADE;

    -- Check for existence to avoid error
    ALTER TABLE table_name
    DROP COLUMN IF EXISTS column_name;

    -- Drop multiple column
    ALTER TABLE table_name
    DROP COLUMN column_one,
    DROP COLUMN column_two;

    ALTER TABLE new_info
    DROP COLUMN new_name;
    
    ALTER TABLE new_info
    DROP COLUMN IF EXISTS new_name;