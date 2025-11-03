Here’s a clean and well-structured **`README.md`** file for your 3-tier Docker Compose project 👇

# 🐳 Multi-Container App — Nginx + Flask + MySQL

This project demonstrates a **3-tier Docker architecture** with:

> **Nginx (frontend)** → **Flask (backend)** → **MySQL (database)**

It’s a simple yet complete stack that showcases how containers can work together in a microservices-like environment.

---

## 🧩 **Architecture Overview**

| Service       | Purpose                                | Image                 |
| ------------- | -------------------------------------- | --------------------- |
| **nginx**     | Serves static content (proxy to Flask) | nginx:alpine          |
| **flask-app** | Backend API (Python Flask)             | Built from Dockerfile |
| **mysql**     | Database                               | mysql:5.7             |

Project directory:
`/opt/multiapp`

---

## ⚙️ **Setup Instructions**

### 1️⃣ Navigate to the project directory

```bash
cd /opt/multiapp
```

---

### 2️⃣ Create the Flask App

```bash
sudo mkdir flask-app
cd flask-app
```

#### Create `app.py`

```bash
sudo vi app.py
```

Paste:

```python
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
```

---

### 3️⃣ Add Dependencies

Create `requirements.txt`:

```bash
sudo vi requirements.txt
```

Add:

```
Flask
mysql-connector-python
```

---

### 4️⃣ Create a Flask Dockerfile

```bash
sudo vi Dockerfile
```

Paste:

```dockerfile
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

CMD ["python", "app.py"]
```

---

### 5️⃣ Create `docker-compose.yml`

Go back to the main directory:

```bash
cd /opt/multiapp
```

Create and edit:

```bash
sudo vi docker-compose.yml
```

Paste:

```yaml
version: '3.8'

services:
  web:
    image: nginx:alpine
    container_name: web_service
    ports:
      - "8085:80"
    depends_on:
      - flask
    networks:
      - appnet
    restart: always

  flask:
    build: ./flask-app
    container_name: flask_service
    ports:
      - "5000:5000"
    depends_on:
      - db
    networks:
      - appnet
    restart: always

  db:
    image: mysql:5.7
    container_name: db_service
    environment:
      MYSQL_DATABASE: myapp
      MYSQL_USER: appuser
      MYSQL_PASSWORD: password123
      MYSQL_ROOT_PASSWORD: rootpass
    volumes:
      - db_data:/var/lib/mysql
    networks:
      - appnet
    restart: always

networks:
  appnet:
    driver: bridge

volumes:
  db_data:
```

---

### 6️⃣ Build and Start the Stack

```bash
sudo docker compose up -d --build
```

---

### 7️⃣ Verify Containers

```bash
sudo docker ps
```

Expected output:

```
flask_service   python:3.11-slim   0.0.0.0:5000->5000/tcp
web_service     nginx:alpine       0.0.0.0:8085->80/tcp
db_service      mysql:5.7
```

---

### 8️⃣ Test the Flask Connection

```bash
curl http://localhost:5000
```

Expected response:

```
✅ Flask connected to MySQL! Databases: ['information_schema', 'myapp']
```

---

## ✅ **Summary**

You now have a **fully functional 3-tier Docker Compose setup**:

| Component | Port | Role        |
| --------- | ---- | ----------- |
| **Nginx** | 8085 | Frontend    |
| **Flask** | 5000 | Backend API |
| **MySQL** | 3306 | Database    |

---

## 🚀 **Next Steps**

Would you like to enhance this setup by:

* Configuring **Nginx as a reverse proxy** (to route requests from port `8085` → Flask `5000`)?
* Adding **persistent storage** and **environment variable management** for production use?

---

## 🧠 **Tech Stack**

* **Python 3.11 (Flask)**
* **MySQL 5.7**
* **Nginx Alpine**
* **Docker Compose v3.8**

---

## 📁 **Project Structure**

```
/opt/multiapp
├── docker-compose.yml
├── flask-app/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
```

---

## 🧰 **Useful Commands**

| Action           | Command                             |
| ---------------- | ----------------------------------- |
| Start containers | `sudo docker compose up -d`         |
| Stop containers  | `sudo docker compose down`          |
| Rebuild app      | `sudo docker compose up -d --build` |
| View logs        | `sudo docker compose logs -f flask` |

