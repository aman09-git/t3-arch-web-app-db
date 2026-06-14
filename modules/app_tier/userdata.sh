#!/bin/bash

set -e

apt update -y

apt install -y \
python3 \
python3-pip \
python3-venv \
mysql-client

mkdir -p /opt/flask-app

python3 -m venv /opt/flask-app/venv

source /opt/flask-app/venv/bin/activate

pip install --upgrade pip

pip install flask pymysql cryptography

cat <<EOF > /opt/flask-app/database.py
import pymysql

def get_connection():

    return pymysql.connect(
        host="${rds_endpoint}",
        user="${db_username}",
        password="${db_password}",
        database="${db_name}",
        cursorclass=pymysql.cursors.DictCursor
    )
EOF

cat <<EOF > /opt/flask-app/app.py
from flask import Flask, request, jsonify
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
        (data["name"], data["email"])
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
EOF

nohup /opt/flask-app/venv/bin/python \
/opt/flask-app/app.py \
> /var/log/flask.log 2>&1 &