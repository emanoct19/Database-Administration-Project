# app.py - Middle East College: STUDENT and EXAM_RESULT (Flask + SQLite)
import sqlite3
from flask import Flask, jsonify

app = Flask(__name__)
DB = "mec.db"

def get_db():
    con = sqlite3.connect(DB)
    con.row_factory = sqlite3.Row
    return con

def init_db():
    con = get_db()
    cur = con.cursor()

    # 1. Create two tables
    cur.executescript("""
    CREATE TABLE IF NOT EXISTS student (
        student_id     INTEGER PRIMARY KEY,
        first_name     TEXT NOT NULL,
        last_name      TEXT NOT NULL,
        gender         TEXT,
        date_of_birth  TEXT,
        email          TEXT UNIQUE,
        phone_number   TEXT,
        address        TEXT,
        admission_date TEXT,
        programme_id   INTEGER
    );

    CREATE TABLE IF NOT EXISTS exam_result (
        result_id       INTEGER PRIMARY KEY,
        student_id      INTEGER NOT NULL,
        registration_id INTEGER,
        exam_type       TEXT,
        exam_date       TEXT,
        total_marks     INTEGER,
        marks_obtained  REAL,
        grade           TEXT,
        FOREIGN KEY (student_id) REFERENCES student(student_id)
    );
    """)

    # 2. Insert records (only if the table is empty)
    if cur.execute("SELECT COUNT(*) FROM student").fetchone()[0] == 0:
        cur.executemany("INSERT INTO student VALUES (?,?,?,?,?,?,?,?,?,?)", [
            (1001,'Aisha','Al Balushi','F','2004-03-12','aisha.b@mec.edu.om','91234501','Muscat','2023-09-01',10),
            (1002,'Salim','Al Harthi','M','2003-07-25','salim.h@mec.edu.om','92345602','Seeb','2023-09-01',10),
            (1003,'Fatma','Al Rashdi','F','2004-01-03','fatma.r@mec.edu.om','93456703','Barka','2023-09-01',20),
            (1004,'Khalid','Al Said','M','2003-11-18','khalid.s@mec.edu.om','94567804','Muscat','2022-09-01',20),
            (1005,'Maryam','Al Kindi','F','2004-05-09','maryam.k@mec.edu.om','95678905','Bawshar','2023-09-01',10),
            (1006,'Hamad','Al Amri','M','2003-08-30','hamad.a@mec.edu.om','96789006','Seeb','2022-09-01',30),
            (1007,'Noor','Al Lawati','F','2004-02-21','noor.l@mec.edu.om','97890107','Muttrah','2023-09-01',30),
            (1008,'Yousuf','Al Mamari','M','2003-10-14','yousuf.m@mec.edu.om','98901208','Rusayl','2022-09-01',10),
        ])
        cur.executemany("INSERT INTO exam_result VALUES (?,?,?,?,?,?,?,?)", [
            (9001,1001,5001,'Midterm','2023-10-20',100,78.5,'B+'),
            (9002,1002,5002,'Midterm','2023-10-20',100,88,'A'),
            (9003,1003,5003,'Midterm','2023-10-21',100,65,'C+'),
            (9004,1004,5004,'Final','2023-01-15',100,72,'B'),
            (9005,1005,5005,'Final','2024-01-18',100,91.5,'A'),
            (9006,1006,5006,'Final','2023-01-16',100,55,'D'),
            (9007,1007,5007,'Midterm','2023-10-22',100,82,'B+'),
            (9008,1008,5008,'Final','2023-01-17',100,69,'C+'),
            (9009,1001,5001,'Final','2024-01-18',100,84,'B+'),
            (9010,1002,5002,'Final','2024-01-18',100,90,'A'),
        ])

    # 3. Simple view: shows only required info, excludes sensitive data
    cur.execute("DROP VIEW IF EXISTS v_student_results")
    cur.execute("""
    CREATE VIEW v_student_results AS
    SELECT s.student_id,
           s.first_name || ' ' || s.last_name AS student_name,
           e.exam_type,
           e.marks_obtained,
           e.grade
    FROM student s
    JOIN exam_result e ON e.student_id = s.student_id
    """)
    con.commit()
    con.close()

def rows(query):
    con = get_db()
    data = [dict(r) for r in con.execute(query).fetchall()]
    con.close()
    return jsonify(data)

@app.route("/")
def home():
    return ("<h2>MEC Student Results</h2>"
            "<a href='/students'>Students (table)</a><br>"
            "<a href='/results'>Exam results (table)</a><br>"
            "<a href='/view'>Safe view (no sensitive data)</a>")

@app.route("/students")
def students():
    return rows("SELECT * FROM student")

@app.route("/results")
def results():
    return rows("SELECT * FROM exam_result")

@app.route("/view")
def view():
    return rows("SELECT * FROM v_student_results")

if __name__ == "__main__":
    init_db()
    app.run(debug=True)