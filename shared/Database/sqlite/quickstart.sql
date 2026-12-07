PRAGMA foreign_keys = ON;
CREATE TABLE customers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    status TEXT NOT NULL,
    total_cents INTEGER NOT NULL
);
INSERT INTO customers (id, name) VALUES (1, 'Amina'), (2, 'Ravi');
INSERT INTO orders (id, customer_id, status, total_cents) VALUES
    (1, 1, 'Paid', 2550),
    (2, 2, 'Pending', 1800),
    (3, 1, 'Paid', 4250);
