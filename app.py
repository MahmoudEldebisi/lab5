import os
import mysql.connector
from flask import Flask, render_template, abort

app = Flask(__name__)

DB = dict(
    host=os.getenv("DB_HOST", "localhost"),
    user=os.getenv("DB_USER", "root"),
    password=os.getenv("DB_PASSWORD", ""),
    database="library",
)

# Every page = title + one or more (subtitle, SQL)
PAGES = {
    "f2_1": ("F2.1 Above the average", [
        ("Books above the average price", """
SELECT title, price, (SELECT AVG(price) FROM book) AS avg_price
FROM book_details
WHERE price > (SELECT AVG(price) FROM book)
ORDER BY price DESC""")]),
    "f2_2": ("F2.2 Never borrowed", [
        ("Books never borrowed", """
SELECT b.book_id, b.title FROM book b
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.book_id = b.book_id)"""),
        ("Members who never borrowed", """
SELECT m.member_id, m.name FROM member m
WHERE NOT EXISTS (SELECT * FROM loan l WHERE l.member_id = m.member_id)""")]),
    "f2_3": ("F2.3 Best of the category", [
        ("Most expensive book of each category", """
SELECT bd.category_name, bd.title, bd.price FROM book_details bd
WHERE bd.price = (SELECT MAX(x.price) FROM book_details x WHERE x.category_id = bd.category_id)
ORDER BY bd.category_name"""),
        ("Books above the average of their category", """
SELECT bd.category_name, bd.title, bd.price FROM book_details bd
WHERE bd.price > (SELECT AVG(x.price) FROM book_details x WHERE x.category_id = bd.category_id)
ORDER BY bd.category_name, bd.price DESC""")]),
    "f2_4": ("F2.4 Active members", [
        ("Average loans per member", """
SELECT AVG(t.cnt) AS avg_loans_per_member
FROM (SELECT COUNT(l.loan_id) AS cnt FROM member m
      LEFT JOIN loan l ON l.member_id = m.member_id GROUP BY m.member_id) t"""),
        ("Members above the average", """
SELECT m.member_id, m.name, COUNT(l.loan_id) AS loans
FROM member m JOIN loan l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (SELECT AVG(t.cnt)
    FROM (SELECT COUNT(l2.loan_id) AS cnt FROM member m2
          LEFT JOIN loan l2 ON l2.member_id = m2.member_id GROUP BY m2.member_id) t)
ORDER BY loans DESC"""),
        ("Authors with a borrowed book", """
SELECT a.author_id, a.name FROM author a
WHERE EXISTS (SELECT * FROM book b JOIN loan l ON l.book_id = b.book_id
              WHERE b.author_id = a.author_id)""")]),
    "f2_5": ("F2.5 Reviews", [
        ("Books with reviews and label", """
SELECT b.book_id, b.title, COUNT(r.review_id) AS reviews,
       ROUND(COALESCE(AVG(r.rating), 0), 2) AS avg_rating,
       CASE WHEN COUNT(r.review_id) = 0 THEN 'No review'
            WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
            WHEN AVG(r.rating) >= 3.5 THEN 'Good'
            ELSE 'Fair' END AS label
FROM book b LEFT JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title ORDER BY avg_rating DESC"""),
        ("Books above the average of all ratings", """
SELECT b.book_id, b.title, ROUND(AVG(r.rating), 2) AS avg_rating
FROM book b JOIN review r ON r.book_id = b.book_id
GROUP BY b.book_id, b.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM review)
ORDER BY avg_rating DESC""")]),
    "f2_6": ("F2.6 Countries and people", [
        ("Countries of authors and publishers",
         "SELECT country FROM author UNION SELECT country FROM publisher ORDER BY country"),
        ("Countries with both",
         "SELECT country FROM author INTERSECT SELECT country FROM publisher ORDER BY country"),
        ("Countries with an author but no publisher",
         "SELECT country FROM author EXCEPT SELECT country FROM publisher ORDER BY country"),
        ("Authors and members", """
SELECT name, 'Author' AS type FROM author
UNION SELECT name, 'Member' AS type FROM member ORDER BY name""")]),
}


def run(sql):
    conn = mysql.connector.connect(**DB)
    cur = conn.cursor()
    cur.execute(sql)
    cols = [c[0] for c in cur.description]
    rows = cur.fetchall()
    cur.close()
    conn.close()
    return cols, rows


@app.route("/")
def index():
    return render_template("index.html", pages=PAGES)


@app.route("/<key>")
def page(key):
    if key not in PAGES:
        abort(404)
    title, queries = PAGES[key]
    results = [(sub, *run(sql)) for sub, sql in queries]
    return render_template("page.html", title=title, results=results)


if __name__ == "__main__":
    app.run(debug=True)
