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