## Command Injection Labs


The lab is designed for **security testing / CTF practice** and runs inside a Docker container.

---

## 📚 Author / Credits

**Author:** Yell Phone Naing  
Created for **security learning & CTF practice**.

Happy hacking! 🚩


## 📦 Requirements

Make sure you have the following installed on your system:

- **Git**
- **Docker** (Docker Engine 20+ recommended)

Verify:

```bash
git --version
docker --version
```

---

## 📥 Step 1: Clone the Lab from GitHub

```bash
git clone https://github.com/yellphonenaing/CommandInjectionLabs
cd CommandInjectionLabs
```

---

## 🧱 Step 2: Build the Docker Image

From inside the project directory:

```bash
docker build -t cmd-injection-lab .
```

If build is successful, you will see:

```
Successfully built <image_id>
Successfully tagged cmd-injection-lab:latest
```

---

## 🚀 Step 3: Run the Docker Container

```bash
docker run -d \
  -p 8081:80 \
  --name cmd-injection-lab \
  cmd-injection-lab
```

---

## 🌐 Step 4: Access the Lab

Open your browser and go to:

```
http://localhost:8081
```
