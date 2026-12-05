from flask import Flask, request, jsonify
from flask_cors import CORS
import mysql.connector

app = Flask(__name__)
CORS(app)


def get_db_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="rinto123",
        database="employee_management"
    )


@app.route("/")
def home():
    return "Employee Management System Backend Running"


# GET EMPLOYEES
@app.route("/employees", methods=["GET"])
def get_employees():
    conn = get_db_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM employees")
    employees = cursor.fetchall()

    cursor.close()
    conn.close()

    return jsonify(employees)


# ADD EMPLOYEE
@app.route("/employees", methods=["POST"])
def add_employee():
    data = request.json

    conn = get_db_connection()
    cursor = conn.cursor()

    sql = """
        INSERT INTO employees
        (first_name, last_name, email, department_id, hire_date, salary)
        VALUES (%s, %s, %s, %s, %s, %s)
    """

    values = (
        data["first_name"],
        data["last_name"],
        data["email"],
        data["department_id"],
        data["hire_date"],
        data["salary"]
    )

    cursor.execute(sql, values)
    conn.commit()

    cursor.close()
    conn.close()

    return jsonify({"message": "Employee added successfully"})


# EDIT EMPLOYEE
@app.route("/employees/<int:employee_id>", methods=["PUT"])
def update_employee(employee_id):
    data = request.json

    conn = get_db_connection()
    cursor = conn.cursor()

    sql = """
        UPDATE employees
        SET first_name=%s,
            last_name=%s,
            email=%s,
            department_id=%s,
            hire_date=%s,
            salary=%s
        WHERE employee_id=%s
    """

    values = (
        data["first_name"],
        data["last_name"],
        data["email"],
        data["department_id"],
        data["hire_date"],
        data["salary"],
        employee_id
    )

    cursor.execute(sql, values)
    conn.commit()

    cursor.close()
    conn.close()

    return jsonify({"message": "Employee updated successfully"})


# DELETE EMPLOYEE
@app.route("/employees/<int:employee_id>", methods=["DELETE"])
def delete_employee(employee_id):
    conn = get_db_connection()
    cursor = conn.cursor()

    cursor.execute(
        "DELETE FROM employees WHERE employee_id=%s",
        (employee_id,)
    )

    conn.commit()

    cursor.close()
    conn.close()

    return jsonify({"message": "Employee deleted successfully"})


if __name__ == "__main__":
    app.run(debug=True)