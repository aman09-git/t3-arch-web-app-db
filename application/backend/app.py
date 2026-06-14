from flask import Flask, request, jsonify, send_from_directory
from database import get_connection

app = Flask(__name__)

@app.route("/")
def home():
    return "Flask App Running"

@app.route("/health")
def health():
    return "OK", 200

@app.route("/employee", methods=["POST"])
def add_employee():

    data = request.get_json()

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        INSERT INTO employees(name,email)
        VALUES(%s,%s)
        """,
        (
            data["name"],
            data["email"]
        )
    )

    conn.commit()

    cursor.close()
    conn.close()

    return jsonify({
        "message": "Employee Added"
    })

@app.route("/employees")
def get_employees():

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        SELECT id,name,email,created_at
        FROM employees
        ORDER BY id DESC
        """
    )

    employees = cursor.fetchall()

    cursor.close()
    conn.close()

    return jsonify(employees)

if __name__ == "__main__":
    app.run(
        host="0.0.0.0",
        port=5000
    )