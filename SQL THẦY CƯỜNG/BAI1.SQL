CREATE TABLE books (
    BookID INT PRIMARY KEY,
    Title NVARCHAR(255),
    Author NVARCHAR(255),
    Price DECIMAL(10, 2),
    PublicationDate DATE
);

SELECT * FROM books;

SELECT Title, Author
FROM books
WHERE Price > 50;