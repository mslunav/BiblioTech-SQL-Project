-- Clase 3

-- ======================================
-- ENTREGA WEEK 3 — BiblioTech
-- Nombre: [Mariangela Luna]  |  Fecha: [6/24/2026]
-- ======================================

/* 
DROP DATABASE IF EXISTS library;
CREATE DATABASE library;
USE library;

SELECT DATABASE();
*/

-- 2.1 Create Categories

/*
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT);
    */

/*
INSERT INTO categories (name, description) VALUES
    ('Fiction',    'Novels and fiction stories'),
    ('Science',    'Scientific and technical books'),
    ('History',    'History books and biographies'),
    ('Children',   'Literature for children'),
    ('Technology', 'Programming, development, AI');
    */
    
-- 2.2 Create authors

/*
CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    country VARCHAR(50),
    birth_date DATE,
    biography TEXT);
    */

/*
INSERT INTO authors (name, country, birth_date) VALUES
    ('Gabriel García Márquez', 'Colombia',       '1927-03-06'),   -- 1
    ('Isabel Allende',         'Chile',          '1942-08-02'),   -- 2
    ('Stephen Hawking',        'United Kingdom', '1942-01-08'),   -- 3
    ('J.K. Rowling',           'United Kingdom', '1965-07-31'),   -- 4
    ('Yuval Noah Harari',      'Israel',         '1976-02-24'),   -- 5
    ('Roald Dahl',             'United Kingdom', '1916-09-13'),   -- 6
    ('Andrew S. Tanenbaum',    'United States',  '1944-03-16'),   -- 7
    ('Ian Goodfellow',         'United States',  '1985-01-01'),   -- 8
    ('Yoshua Bengio',          'Canada',         '1964-03-05'),   -- 9
    ('Eric Matthes',           'United States',  '1970-01-01'),   -- 10
    ('Joshua Bloch',           'United States',  '1961-08-28');   -- 11
    */
    
-- 2.3 Create Books with Foreign Key on categories

/*
CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(250) NOT NULL,
    category_id INT,
    publication_year INT,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_books_category
        FOREIGN KEY (category_id) REFERENCES categories(id)
        ON DELETE SET NULL,

    CONSTRAINT chk_year  CHECK (publication_year BETWEEN 1450 AND 2100),
    CONSTRAINT chk_price CHECK (price > 0),
    CONSTRAINT chk_stock CHECK (stock >= 0)
    );
*/

/*
INSERT INTO books (isbn, title, category_id, publication_year, price, stock) VALUES
    -- Fiction (cat 1)
    ('978-0307474728', 'One Hundred Years of Solitude',            1, 1967, 18.99, 5),
    ('978-0142437247', 'The House of the Spirits',                 1, 1982, 16.50, 3),
    ('978-0439708180', 'Harry Potter and the Philosopher''s Stone', 1, 1997, 22.99, 8),

    -- Science (cat 2)
    ('978-0553380163', 'A Brief History of Time',                  2, 1988, 15.99, 4),
    ('978-0062316097', 'Sapiens: A Brief History of Humankind',    2, 2011, 24.99, 6),
    ('978-0062464310', 'Homo Deus',                                2, 2015, 26.50, 4),

    -- History (cat 3)
    ('978-0062315007', '21 Lessons for the 21st Century',          3, 2018, 20.99, 5),

    -- Children (cat 4)
    ('978-0142410318', 'Matilda',                                  4, 1988, 12.99, 10),
    ('978-0142410387', 'Charlie and the Chocolate Factory',        4, 1964, 14.50, 7),
    ('978-0141365534', 'The BFG',                                  4, 1982, 13.99, 6),

    -- Technology (cat 5)
    ('978-0132126953', 'Modern Operating Systems',                 5, 2007, 89.99, 3),
    ('978-0262035613', 'Deep Learning',                            5, 2016, 75.00, 2),
    ('978-0135957059', 'Computer Networks',                        5, 2010, 95.50, 2),
    ('978-1593279288', 'Python Crash Course',                      5, 2019, 39.99, 8),
    ('978-0134685991', 'Effective Java',                           5, 2017, 54.99, 4);
    */
    
-- 2.4 Create Users

/*
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    membership_type ENUM('basic', 'premium', 'vip') DEFAULT 'basic',
    is_active BOOLEAN DEFAULT TRUE,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
*/

/*
INSERT INTO users (email, name, phone, membership_type) VALUES
    ('alice.garcia@email.com',     'Alice Garcia',     '555-0001', 'premium'),   -- 1
    ('charles.lopez@email.com',    'Charles Lopez',    '555-0002', 'basic'),     -- 2
    ('mary.torres@email.com',      'Mary Torres',      '555-0003', 'vip'),       -- 3
    ('john.perez@email.com',       'John Perez',        NULL,      'basic'),     -- 4
    ('lucy.martinez@email.com',    'Lucy Martinez',    '555-0005', 'premium'),   -- 5
    ('sophie.rodriguez@email.com', 'Sophie Rodriguez', '555-0006', 'basic'),     -- 6
    ('david.fernandez@email.com',  'David Fernandez',   NULL,      'basic');     -- 7
    */
    
-- 2.5 Loans (with 2 FKs and RESTRICT)

/*
CREATE TABLE loans (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE,
    fine DECIMAL(10,2) DEFAULT 0.00,
    notes TEXT,

    CONSTRAINT fk_loans_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_loans_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_fine CHECK (fine >= 0),
    CONSTRAINT chk_return_date CHECK (
        return_date IS NULL OR
        return_date >= loan_date
    )
);
*/

-- Verify fase 2

/*
SELECT
    (SELECT COUNT(*) FROM categories) AS categories,
    (SELECT COUNT(*) FROM authors)    AS authors,
    (SELECT COUNT(*) FROM books)      AS books,
    (SELECT COUNT(*) FROM users)      AS users;
*/

-- Phase 3
-- Step 1 - Create junction table

 /*
 CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    author_order INT DEFAULT 1,   -- 1 = autor principal, 2 = co-autor, etc.

    PRIMARY KEY (book_id, author_id),

    CONSTRAINT fk_ba_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_ba_author
        FOREIGN KEY (author_id) REFERENCES authors(id)
        ON DELETE CASCADE
);
*/

-- Step 2 - Insert 16 rows into the book–author relationship table

/*
INSERT INTO book_authors (book_id, author_id, author_order) VALUES
    (1,  1, 1),   -- One Hundred Years → García Márquez
    (2,  2, 1),   -- The House of the Spirits → Allende
    (3,  4, 1),   -- Harry Potter → Rowling
    (4,  3, 1),   -- A Brief History → Hawking
    (5,  5, 1),   -- Sapiens → Harari
    (6,  5, 1),   -- Homo Deus → Harari
    (7,  5, 1),   -- 21 Lessons → Harari
    (8,  6, 1),   -- Matilda → Dahl
    (9,  6, 1),   -- Charlie → Dahl
    (10, 6, 1),   -- The BFG → Dahl
    (11, 7, 1),   -- Modern Operating Systems → Tanenbaum
    (12, 8, 1),   -- Deep Learning → Goodfellow (autor principal)
    (12, 9, 2),   -- Deep Learning → Bengio (co-autor)   ← ¡un libro, dos autores!
    (13, 7, 1),   -- Computer Networks → Tanenbaum
    (14, 10, 1),  -- Python Crash Course → Matthes
    (15, 11, 1);  -- Effective Java → Bloch
    */
    
-- Step 3 - Check the N:M relationship

/*
SELECT b.title, COUNT(*) AS num_authors
FROM book_authors ba
JOIN books b ON ba.book_id = b.id
GROUP BY ba.book_id, b.title
HAVING COUNT(*) > 1;
*/

-- Phase 4 - Insert loans

/*
INSERT INTO loans
    (user_id, book_id, loan_date, due_date, return_date, fine)
VALUES
    -- Returned (historical records, fine already calculated — rate: $2.50 per day late)
    (1, 1, '2024-01-01', '2024-01-15', '2024-01-14',  0.00),    -- Alice, returned on time
    (2, 3, '2024-01-05', '2024-01-19', '2024-01-25', 15.00),    -- Charles, 6 days late × 2.50
    (3, 5, '2024-01-08', '2024-01-22', '2024-01-20',  0.00),    -- Mary, returned early
    (1, 8, '2024-01-10', '2024-01-24', '2024-01-23',  0.00),    -- Alice, on time
    (4, 9, '2024-01-12', '2024-01-26', '2024-02-05', 25.00),    -- John, 10 days late × 2.50

    -- Active loans (return_date = NULL; dates relative to TODAY)
    (1,  4, DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL  6 DAY), NULL, 0.00),  -- Alice, 6 days overdue
    (5,  5, DATE_SUB(CURDATE(), INTERVAL 12 DAY), DATE_ADD(CURDATE(), INTERVAL  2 DAY), NULL, 0.00),  -- Lucy, up to date
    (6, 10, DATE_SUB(CURDATE(), INTERVAL  9 DAY), DATE_ADD(CURDATE(), INTERVAL  5 DAY), NULL, 0.00),  -- Sophie, up to date
    (7, 14, DATE_SUB(CURDATE(), INTERVAL  6 DAY), DATE_ADD(CURDATE(), INTERVAL  8 DAY), NULL, 0.00),  -- David, up to date
    (2, 11, DATE_SUB(CURDATE(), INTERVAL  4 DAY), DATE_ADD(CURDATE(), INTERVAL 10 DAY), NULL, 0.00);  -- Charles, up to date
    */
    
    -- 5.1 - Technology books with their authors

/*
    SELECT
    b.title,
    a.name AS author,
    b.price,
    b.stock
FROM books b
JOIN categories   c  ON b.category_id = c.id
JOIN book_authors ba ON b.id = ba.book_id
JOIN authors      a  ON ba.author_id = a.id
WHERE c.name = 'Technology'
ORDER BY b.title, ba.author_order;
*/

-- 5.2 - Users with active loans

/*
SELECT
    u.name AS user,
    b.title AS book,
    l.due_date,
    DATEDIFF(CURDATE(), l.due_date) AS days_late
FROM users u
JOIN loans l ON u.id = l.user_id
JOIN books b ON l.book_id = b.id
WHERE l.return_date IS NULL
ORDER BY l.due_date;
*/

-- 5.3 - Top 5 books by number of loans

/*
SELECT
    b.title,
    a.name AS author,
    COUNT(l.id) AS times_borrowed
FROM books b
LEFT JOIN loans        l  ON b.id = l.book_id
LEFT JOIN book_authors ba ON b.id = ba.book_id AND ba.author_order = 1
LEFT JOIN authors      a  ON ba.author_id = a.id
GROUP BY b.id, b.title, a.name
ORDER BY times_borrowed DESC, b.title
LIMIT 5;
*/

-- 5.4 - Total fines by user

/*
SELECT
    u.name AS user,
    COUNT(l.id) AS num_loans,
    SUM(l.fine) AS total_fines
FROM users u
LEFT JOIN loans l ON u.id = l.user_id
GROUP BY u.id, u.name
HAVING total_fines > 0
ORDER BY total_fines DESC;
*/

-- 6.1 - Register a loan

-- Step 1 - Open the transaction and check stock availability
/*
START TRANSACTION;

SELECT id, title, stock FROM books WHERE id = 12 AND stock > 0;
*/

-- Step 2 - Update stock

/*
UPDATE books SET stock = stock - 1 WHERE id = 12;
*/

-- Step 3 - Insert the loan record

/*
INSERT INTO loans
    (user_id, book_id, loan_date, due_date)
VALUES
    (3, 12, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY));
*/

-- Step 4 - Verify both operations before commit

/*
SELECT id, title, stock FROM books WHERE id = 12;
SELECT * FROM loans WHERE id = LAST_INSERT_ID();
*/

/*
SELECT id, title, stock FROM books WHERE id = 12 AND stock > 0;
*/

-- Step 5 - Commit the operation

/*
COMMIT;
*/

-- 6.2 - Process a return and apply a fine
-- Step 1 - Start the transaction and calculate the fine

/* 
START TRANSACTION;

SET @days_late = (
    SELECT DATEDIFF(CURDATE(), due_date)
    FROM loans WHERE id = 6
);
SET @fine = GREATEST(0, @days_late * 2.50);
*/

-- Step 2 - Update loan status to returned and apply fine

/*
UPDATE loans
SET return_date = CURDATE(),
    fine = @fine
WHERE id = 6;
*/

-- Step 3 - Return the item to stock

/*
UPDATE books
SET stock = stock + 1
WHERE id = (SELECT book_id FROM loans WHERE id = 6);
*/

-- Step 4 - Verify and commit

/*
SELECT id, return_date, fine FROM loans WHERE id = 6;

COMMIT;
*/

-- Phase 7 - Test referential integrity without data loss

-- 7.1 ON DELETE SET NULL (in books.category_id)

/*
START TRANSACTION;

-- Before: book 7 has category_id = 3
SELECT id, title, category_id FROM books WHERE id = 7;

-- Delete the category (id is a PK → Safe Updates does not complain)
DELETE FROM categories WHERE id = 3;

-- After: the book does NOT disappear, it only keeps category_id = NULL
SELECT id, title, category_id FROM books WHERE id = 7;

ROLLBACK;  -- undo: the "History" category and the book are restored intact
*/

-- 7.2 ON DELETE RESTRICT
-- Try to delete Alice (id = 1), who has loans → RESTRICT prevents it.

/*
DELETE FROM users WHERE id = 1;
*/

/*
START TRANSACTION;

SET SQL_SAFE_UPDATES = 0;            -- user_id is NOT a PK/UNIQUE → Safe Updates would block it (Error 1175)
DELETE FROM loans WHERE user_id = 1;
SET SQL_SAFE_UPDATES = 1;            -- turn safe updates back on immediately

DELETE FROM users WHERE id = 1;      -- now it WORKS (Alice has no dependent records anymore)

ROLLBACK;  -- undo everything: Alice and her loans are restored intact

SELECT name FROM users WHERE id = 1;  -- Alice is still there
*/

-- 7.3 - CHECK constraint rejecting invalid values

-- Year outside the allowed range (1450–2100)
/*
INSERT INTO books (isbn, title, publication_year, price)
VALUES ('978-0000000001', 'Medieval manuscript', 1200, 29.99);
*/
-- ❌ Error 3819: Check constraint 'chk_year' is violated.

-- Negative price
/*
INSERT INTO books (isbn, title, publication_year, price)
VALUES ('978-0000000002', 'Free book', 2020, -10.00);
*/
-- ❌ Error 3819: Check constraint 'chk_price' is violated.



