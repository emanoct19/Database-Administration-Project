
from flask import Flask, render_template_string
import sqlite3

app = Flask(__name__)
DATABASE = "mec.db"

def get_db_connection():
    connection = sqlite3.connect(DATABASE)
    connection.row_factory = sqlite3.Row
    return connection

@app.route("/")
def home():
    connection = get_db_connection()

    try:
        students = connection.execute(
            "SELECT * FROM student"
        ).fetchall()

        return render_template_string("""
        <!DOCTYPE html>
        <html>
        <head>
            <title>MEC Registration System</title>
        </head>
        <body>
            <h1>Middle East College</h1>
            <h2>Student Registration System</h2>

            <h3>Student Records</h3>
            <table border="1" cellpadding="8">
                <tr>
                    {% if students %}
                        {% for column in students[0].keys() %}
                            <th>{{ column }}</th>
                        {% endfor %}
                    {% endif %}
                </tr>

                {% for student in students %}
                <tr>
                    {% for value in student %}
                        <td>{{ value }}</td>
                    {% endfor %}
                </tr>
                {% endfor %}
            </table>
        </body>
        </html>
        """, students=students)

    finally:
        connection.close()

@app.route("/registrations")
def registrations():
    connection = get_db_connection()

    try:
        records = connection.execute(
            "SELECT * FROM public_registration"
        ).fetchall()

        return render_template_string("""
        <h1>Registration Records</h1>
        {% for record in records %}
            <p>{{ record }}</p>
        {% endfor %}
        """, records=records)

    finally:
        connection.close()

if __name__ == "__main__":
    app.run(debug=True)
