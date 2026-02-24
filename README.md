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

- Create `.env` in project root and copy credentials from Teams.
- Create `config.php` in `src` folder and copy file from Teams.

## 2) Build and start services

From project root, run:

```bash
docker compose up -d --build
docker compose ps
```

- You should see 4 services running: web, app, db, rabbitmq.
- Open `http://localhost:8080`.

## 3) Initialize database (first run only)

If DB is empty (errors like `session doesn't exist` or `extension doesn't exist`), import schema + seed data.

### Option A (if `src/install/sql` exists)

```powershell
Get-Content .\src\install\sql\structure.sql | docker compose exec -T db mariadb -u billing_user -pbilling_password fossbilling
Get-Content .\src\install\sql\content.sql   | docker compose exec -T db mariadb -u billing_user -pbilling_password fossbilling
```

### Option B (if installer SQL is missing in repo)

```powershell
Invoke-WebRequest https://github.com/FOSSBilling/FOSSBilling/releases/download/0.7.2/FOSSBilling.zip -OutFile .\FOSSBilling-0.7.2.zip
Expand-Archive .\FOSSBilling-0.7.2.zip -DestinationPath .\_upstream -Force
Get-Content .\_upstream\FOSSBilling\install\sql\structure.sql | docker compose exec -T db mariadb -u billing_user -pbilling_password fossbilling
Get-Content .\_upstream\FOSSBilling\install\sql\content.sql   | docker compose exec -T db mariadb -u billing_user -pbilling_password fossbilling
```

Then restart app:

```bash
docker compose restart app
```

## 4) Verify installation

```bash
docker compose exec -T db mariadb -u billing_user -pbilling_password fossbilling -e "SHOW TABLES;"
```

You should see many tables (`admin`, `client`, `invoice`, `session`, `extension`, ...).

## Common issues

- `Access denied for user 'billing_user'`
    - Ensure `.env` and `compose.yml` credentials match.
    - Regrant permissions:
        ```bash
        docker compose exec -T db mariadb -u root -proot_password -e "GRANT ALL PRIVILEGES ON fossbilling.* TO 'billing_user'@'%'; FLUSH PRIVILEGES;"
        ```

- Re-login on every page
    - For local dev, set `perform_session_fingerprinting` to `false` in `src/config.php`.
    - Restart app after changes.

- `403 /library/Api/API.js`
    - Ensure Nginx config includes explicit allow for `/library/Api/API.js`.
    - Restart web container: `docker compose restart web`.

## Daily workflow

```bash
docker compose up -d
docker compose logs -f app
docker compose down
```
