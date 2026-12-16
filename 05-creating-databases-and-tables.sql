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