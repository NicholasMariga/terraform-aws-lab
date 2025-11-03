from flask import Flask
import mysql.connector

app = Flask(__name__)

@app.route('/')
def hello():
    try:
        conn = mysql.connector.connect(
            host="db_service",        # service name from docker-compose.yml
            user="appuser",
            password="password123",
            database="myapp"
        )
        cursor = conn.cursor()
        cursor.execute("SHOW DATABASES;")
        dbs = [db[0] for db in cursor.fetchall()]
        conn.close()
        return f"✅ Flask connected to MySQL! Databases: {dbs}"
    except Exception as e:
        return f"❌ Connection failed: {e}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
