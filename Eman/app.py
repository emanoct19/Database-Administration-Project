
from flask import Flask, render_template_string
import sqlite3

app = Flask(__name__)

DATABASE = "college.db"


def create_database():
    conn = sqlite3.connect(DATABASE)
    cursor = conn.cursor()

    # Create LECTURER table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS LECTURER (
            Lecturer_ID INTEGER PRIMARY KEY,
            First_Name TEXT,
            Last_Name TEXT,
            Email TEXT,
            Phone_Number TEXT,
            Qualification TEXT,
            Department_ID INTEGER
        )
    """)

    # Create COURSE table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS COURSE (
            Course_ID INTEGER PRIMARY KEY,
            Course_Name TEXT,
            Course_Code TEXT,
            Credit_Hours INTEGER,
            Semester TEXT,
            Department_ID INTEGER,
            Lecturer_ID INTEGER,
            FOREIGN KEY (Lecturer_ID)
            REFERENCES LECTURER(Lecturer_ID)
        )
    """)

    # Insert lecturer records
    cursor.executemany("""
        INSERT OR IGNORE INTO LECTURER VALUES (?, ?, ?, ?, ?, ?, ?)
    """, [
        (101, "Ahmed", "Al Balushi", "ahmed@college.edu.om", "92123456", "PhD Computer Science", 1),
        (102, "Sara", "Al Hinai", "sara@college.edu.om", "92123457", "MSc Information Technology", 1),
        (103, "Fatma", "Al Lawati", "fatma@college.edu.om", "92123458", "PhD Business Administration", 2),
        (104, "Khalid", "Al Riyami", "khalid@college.edu.om", "92123459", "MSc Engineering", 3),
        (105, "Maryam", "Al Farsi", "maryam@college.edu.om", "92123460", "MSc Computer Science", 1)
    ])

    # Insert course records
    cursor.executemany("""
        INSERT OR IGNORE INTO COURSE VALUES (?, ?, ?, ?, ?, ?, ?)
    """, [
        (201, "Database Systems", "COMP 20079", 15, "Semester 1", 1, 101),
        (202, "Web Development", "COMP 10017", 15, "Semester 1", 1, 102),
        (203, "Programming", "COMP 10002", 15, "Semester 2", 1, 105),
        (204, "Information Security", "COMP 20043", 15, "Semester 2", 1, 104),
        (205, "Business Management", "COMP 20075", 15, "Semester 1", 2, 103)
    ])

    # Create a view excluding sensitive lecturer information
    cursor.execute("""
        CREATE VIEW IF NOT EXISTS COURSE_LECTURER_VIEW AS
        SELECT
            c.Course_ID,
            c.Course_Name,
            c.Course_Code,
            c.Credit_Hours,
            c.Semester,
            l.Lecturer_ID,
            l.First_Name || ' ' || l.Last_Name AS Lecturer_Name,
            l.Qualification
        FROM COURSE c
        JOIN LECTURER l
        ON c.Lecturer_ID = l.Lecturer_ID
    """)

    conn.commit()
    conn.close()


@app.route("/")
def home():
    conn = sqlite3.connect(DATABASE)
    conn.row_factory = sqlite3.Row
    cursor = conn.cursor()

    # Display lecturer records
    lecturers = cursor.execute(
        "SELECT * FROM LECTURER"
    ).fetchall()

    # Display course records
    courses = cursor.execute(
        "SELECT * FROM COURSE"
    ).fetchall()

    # Display view results
    view_results = cursor.execute(
        "SELECT * FROM COURSE_LECTURER_VIEW ORDER BY COURSE_ID"
    ).fetchall()

    conn.close()

    return render_template_string("""
    <html>
    <head>
        <title>College Database Administration</title>
        <style>
            body {
                font-family: Arial;
                margin: 30px;
                background-color: #f4f4f4;
            }
            h1, h2 {
                color: #243b55;
            }
            table {
                border-collapse: collapse;
                width: 100%;
                background: white;
                margin-bottom: 30px;
            }
            th, td {
                border: 1px solid #ccc;
                padding: 10px;
                text-align: left;
            }
            th {
                background-color: #243b55;
                color: white;
            }
        </style>
    </head>
    <body>

        <h1>College Database Administration System</h1>

        <h2>LECTURER Table Records</h2>
        <table>
            <tr>
                {% for column in lecturers[0].keys() %}
                    <th>{{ column }}</th>
                {% endfor %}
            </tr>
            {% for row in lecturers %}
                <tr>
                    {% for value in row %}
                        <td>{{ value }}</td>
                    {% endfor %}
                </tr>
            {% endfor %}
        </table>

        <h2>COURSE Table Records</h2>
        <table>
            <tr>
                {% for column in courses[0].keys() %}
                    <th>{{ column }}</th>
                {% endfor %}
            </tr>
            {% for row in courses %}
                <tr>
                    {% for value in row %}
                        <td>{{ value }}</td>
                    {% endfor %}
                </tr>
            {% endfor %}
        </table>

        <h2>COURSE_LECTURER_VIEW Results</h2>
        <p>This view excludes lecturers' email addresses and phone numbers.</p>
        <table>
            <tr>
                {% for column in view_results[0].keys() %}
                    <th>{{ column }}</th>
                {% endfor %}
            </tr>
            {% for row in view_results %}
                <tr>
                    {% for value in row %}
                        <td>{{ value }}</td>
                    {% endfor %}
                </tr>
            {% endfor %}
        </table>

    </body>
    </html>
    """, lecturers=lecturers, courses=courses,
       view_results=view_results)


if __name__ == "__main__":
    create_database()
    app.run(debug=True)
