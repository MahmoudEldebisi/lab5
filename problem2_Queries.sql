USE library;

-- F2.1
SELECT title, price, (SELECT AVG(price) FROM book) AS avg_price
FROM book_details
WHERE price > (SELECT AVG(price) FROM book)
ORDER BY price DESC;

-- F2.2
-- (a)
SELECT b.book_id, b.title
FROM book b
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.book_id = b.book_id);
-- F2.2
-- (b)
SELECT m.member_id, m.name
FROM member m
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.member_id = m.member_id);
-- F2.2 check (LEFT JOIN, Lab 4)
SELECT b.book_id, b.title FROM book b LEFT JOIN loan l ON l.book_id = b.book_id WHERE l.loan_id IS NULL;
SELECT m.member_id, m.name FROM member m LEFT JOIN loan l ON l.member_id = m.member_id WHERE l.loan_id IS NULL;

-- F2.3
-- (a)
SELECT bd.category_name, bd.title, bd.price
FROM book_details bd
WHERE bd.price = (SELECT MAX(x.price) FROM book_details x WHERE x.category_id = bd.category_id)
ORDER BY bd.category_name;
-- F2.3
-- (b)
SELECT bd.category_name, bd.title, bd.price
FROM book_details bd
WHERE bd.price > (SELECT AVG(x.price) FROM book_details x WHERE x.category_id = bd.category_id)
ORDER BY bd.category_name, bd.price DESC;

-- F2.4
-- (a) average loans per member
SELECT AVG(t.cnt) AS avg_loans_per_member
FROM (SELECT COUNT(l.loan_id) AS cnt
      FROM member m LEFT JOIN loan l ON l.member_id = m.member_id
      GROUP BY m.member_id) t;
-- F2.4
-- (a) members above the average
SELECT m.member_id, m.name, COUNT(l.loan_id) AS loans
FROM member m JOIN loan l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (SELECT AVG(t.cnt)
                           FROM (SELECT COUNT(l2.loan_id) AS cnt
                                 FROM member m2 LEFT JOIN loan l2 ON l2.member_id = m2.member_id
                                 GROUP BY m2.member_id) t)
ORDER BY loans DESC;
-- F2.4
-- (b)
SELECT a.author_id, a.name
FROM author a
WHERE EXISTS (SELECT * FROM book b JOIN loan l ON l.book_id = b.book_id
              WHERE b.author_id = a.author_id);

-- F2.5
-- (a)
SELECT b.book_id, b.title,
       COUNT(r.review_id) AS reviews,
       ROUND(COALESCE(AVG(r.rating), 0), 2) AS avg_rating,
       CASE WHEN COUNT(r.review_id) = 0 THEN 'No review'
            WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
            WHEN AVG(r.rating) >= 3.5 THEN 'Good'
            ELSE 'Fair' END AS label
FROM book b LEFT JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY avg_rating DESC;
-- F2.5
-- (b)
SELECT b.book_id, b.title, ROUND(AVG(r.rating), 2) AS avg_rating
FROM book b JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM review)
ORDER BY avg_rating DESC;

-- F2.6
-- (a)
SELECT country FROM author UNION SELECT country FROM publisher ORDER BY country;
-- F2.6
-- (b)
SELECT country FROM author INTERSECT SELECT country FROM publisher ORDER BY country;
-- F2.6
-- (c)
SELECT country FROM author EXCEPT SELECT country FROM publisher ORDER BY country;
-- F2.6
-- (d)
SELECT name, 'Author' AS type FROM author
UNION
SELECT name, 'Member' AS type FROM member
ORDER BY name;
