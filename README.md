# FOSSBilling

Local Docker setup for FOSSBilling `0.7.2`.

## Stack

- `web`: Nginx on `http://localhost:8080`
- `app`: PHP-FPM 8.3
- `db`: MariaDB 10.11
- `rabbitmq`: AMQP + UI (`http://localhost:15672`)

## Prerequisites

Docker Desktop (Win/Mac) or Docker Engine (Linux) running on your machine.

## 1) Clone and configure

```bash
git clone https://github.com/LucasLeonte/FOSSBilling.git
cd FOSSBilling
```

- Create `.env` in **project root** and copy credentials from Teams.
- Create `config.php` in **`src`** folder and copy file from Teams.

## 2) Build and start services

From **project root**, run:

```bash
docker compose up -d --build
docker compose ps
```

- You should see 4 services running: web, app, db, rabbitmq.
- **Wait until app container has finished installing dependencies** (check logs with `docker compose logs -f app`).
- Open `http://localhost:8080`.

## 3) Create admin user

- Open `http://localhost:8080/admin` in your browser.
- Create an admin account with your email and password.

If you see the following message above the dashboard, you can safely ignore it:

```
Danger! Cron was never executed, please ensure you have configured the cronjob or else scheduled tasks within FOSSBilling will not behave correctly.
```

## Daily workflow

```bash
docker compose up -d
docker compose logs -f app
docker compose down
```
