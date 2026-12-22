import sqlite3
con = sqlite3.connect("mec.db")

print("1. All students:")
for r in con.execute("SELECT student_id, first_name, last_name, programme_id FROM student"):
    print(r)

print("\n2. Safe view (no sensitive data):")
for r in con.execute("SELECT * FROM v_student_results"):
    print(r)

print("\n3. Students scoring above 80:")
for r in con.execute("SELECT student_name, exam_type, marks_obtained FROM v_student_results WHERE marks_obtained > 80"):
    print(r)

print("\n4. Number of results per grade:")
for r in con.execute("SELECT grade, COUNT(*) FROM exam_result GROUP BY grade"):
    print(r)

con.close()