USE library;

INSERT INTO author (author_id, name, country) VALUES
(1,'Naguib Mahfouz','Egypt'),
(2,'Taha Hussein','Egypt'),
(3,'Agatha Christie','UK'),
(4,'George Orwell','UK'),
(5,'Gabriel Garcia Marquez','Colombia'),
(6,'Haruki Murakami','Japan');

INSERT INTO publisher (publisher_id, name, country) VALUES
(1,'Dar El Shorouk','Egypt'),
(2,'Penguin Books','UK'),
(3,'HarperCollins','USA'),
(4,'Vintage Books','USA');

INSERT INTO category (category_id, name) VALUES
(1,'Novel'),(2,'Mystery'),(3,'History');

INSERT INTO book (book_id, title, price, publish_year, author_id, publisher_id, category_id) VALUES
(1,'Palace Walk',95.00,1956,1,1,1),
(2,'The Days',60.00,1929,2,1,3),
(3,'Murder on the Orient Express',80.00,1934,3,2,2),
(4,'And Then There Were None',70.00,1939,3,2,2),
(5,'1984',55.00,1949,4,2,1),
(6,'Animal Farm',40.00,1945,4,2,1),
(7,'One Hundred Years of Solitude',150.00,1967,5,3,1),
(8,'Kafka on the Shore',110.00,2002,6,4,1),
(9,'Children of Gebelawi',65.00,1959,1,1,1),
(10,'Egyptian Chronicles',200.00,2010,2,1,3);

INSERT INTO member (member_id, name, email, join_date) VALUES
(1,'Ahmed Hassan','ahmed@example.com','2024-01-10'),
(2,'Sara Ali','sara@example.com','2024-02-15'),
(3,'Omar Khaled','omar@example.com','2024-03-20'),
(4,'Mona Adel','mona@example.com','2024-05-05'),
(5,'Youssef Samir','youssef@example.com','2024-06-18'),
(6,'Laila Tarek','laila@example.com','2024-09-01');

INSERT INTO loan (loan_id, book_id, member_id, loan_date, return_date) VALUES
(1,1,1,'2025-01-05','2025-01-19'),
(2,2,1,'2025-01-20','2025-02-03'),
(3,3,1,'2025-02-10','2025-02-24'),
(4,5,1,'2025-03-01',NULL),
(5,3,2,'2025-01-12','2025-01-26'),
(6,7,2,'2025-02-01','2025-02-15'),
(7,8,2,'2025-03-05',NULL),
(8,1,3,'2025-02-02','2025-02-16'),
(9,7,3,'2025-03-10','2025-03-24'),
(10,4,4,'2025-02-20','2025-03-06'),
(11,5,4,'2025-03-15',NULL),
(12,9,5,'2025-03-18','2025-04-01');

INSERT INTO review (review_id, book_id, member_id, rating, review_date) VALUES
(1,1,1,5,'2025-02-01'),
(2,1,3,3,'2025-03-01'),
(3,3,1,4,'2025-03-02'),
(4,3,2,5,'2025-02-10'),
(5,5,1,5,'2025-03-20'),
(6,5,4,4,'2025-03-25'),
(7,7,2,5,'2025-02-20'),
(8,8,2,3,'2025-03-12'),
(9,4,4,2,'2025-03-10'),
(10,2,1,3,'2025-02-08'),
(11,9,5,4,'2025-04-03');
