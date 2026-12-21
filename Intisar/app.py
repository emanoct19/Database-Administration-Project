
from flask import Flask, jsonify
import sqlite3

app = Flask(__name__)

def create_database():
    conn = sqlite3.connect("mec.db")
    cursor = conn.cursor()

    cursor.execute("PRAGMA foreign_keys = ON")

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS DEPARTMENT (
            Department_ID INTEGER PRIMARY KEY,
            Department_Name TEXT,
            Department_Location TEXT,
            HOD_Name TEXT,
            Contact_Number TEXT
        )
    """)

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS PROGRAMME (
            Programme_ID INTEGER PRIMARY KEY,
            Programme_Name TEXT,
            Degree_Level TEXT,
            Duration INTEGER,
            Department_ID INTEGER,
            FOREIGN KEY (Department_ID)
            REFERENCES DEPARTMENT(Department_ID)
        )
    """)

    departments = [
        (101, "Computing", "Block A", "Ahmed Ali", "+968 24000001"),
        (102, "Engineering", "Block B", "Fatma Said", "+968 24000002"),
        (103, "Business", "Block C", "Mohammed Salim", "+968 24000003")
    ]

    programmes = [
        (201, "Computer Science", "Bachelor", 4, 101),
        (202, "Cyber Security", "Bachelor", 4, 101),
        (203, "Civil Engineering", "Bachelor", 4, 102),
        (204, "Mechanical Engineering", "Bachelor", 4, 102),
        (205, "Business Management", "Bachelor", 4, 103)
    ]

    cursor.executemany(
        "INSERT OR IGNORE INTO DEPARTMENT VALUES (?, ?, ?, ?, ?)",
        departments
    )

    cursor.executemany(
        "INSERT OR IGNORE INTO PROGRAMME VALUES (?, ?, ?, ?, ?)",
        programmes
    )

    cursor.execute("""
        CREATE VIEW IF NOT EXISTS MEC_DEPARTMENT_VIEW AS
        SELECT Department_ID, Department_Name, Department_Location
        FROM DEPARTMENT
    """)

    conn.commit()
    conn.close()

    print("Database created successfully.")
    print("DEPARTMENT and PROGRAMME tables created.")
    print("Sample records inserted.")
    print("Simple view created successfully.")

@app.route("/")
def department_view():
    conn = sqlite3.connect("mec.db")
    conn.row_factory = sqlite3.Row
    cursor = conn.cursor()

    cursor.execute("SELECT * FROM MEC_DEPARTMENT_VIEW")
    records = cursor.fetchall()

    conn.close()

    return jsonify([dict(row) for row in records])

if __name__ == "__main__":
    create_database()
    app.run()
