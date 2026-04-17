# Client Backend — PHP / XAMPP Version

This is the original project converted to use **PHP** as the backend instead of Node.js/Express, so it runs on **XAMPP** with no Node server required.

---

## Folder Structure

```
xampp-php-backend/
├── api/                  ← PHP backend (goes into htdocs)
│   ├── index.php         ← All API routes (register, login, logout, me, demo, ping)
│   └── .htaccess         ← URL rewriting (routes /api/* → index.php)
├── client/               ← React frontend (unchanged design)
├── shared/               ← Shared TypeScript types
├── public/
├── vite.config.ts        ← Dev server with proxy to XAMPP
├── package.json
└── ...
```

---

## Setup Instructions

### Step 1 — Copy the PHP API to XAMPP

1. Open your XAMPP `htdocs` folder (usually `C:\xampp\htdocs\`).
2. Copy the **`api/`** folder into `htdocs`:
   ```
   C:\xampp\htdocs\api\
   ```
3. Make sure Apache is running in the XAMPP Control Panel.
4. Test the API: open `http://localhost/api/ping` — you should see `{"message":"ping pong"}`.

### Step 2 — Enable mod_rewrite (if not already enabled)

1. In XAMPP Control Panel → Apache → Config → `httpd.conf`
2. Find and uncomment this line (remove the `#`):
   ```
   LoadModule rewrite_module modules/mod_rewrite.so
   ```
3. Also find the `<Directory "C:/xampp/htdocs">` block and change `AllowOverride None` to:
   ```
   AllowOverride All
   ```
4. Restart Apache.

### Step 3 — Run the React Frontend (Development)

```bash
npm install
npm run dev
```

The Vite dev server runs on `http://localhost:5173` and automatically proxies all `/api/*` requests to XAMPP (`http://localhost/api`).

### Step 4 — Production Build (Optional)

```bash
npm run build
```

Copy the contents of the generated `dist/` folder into `C:\xampp\htdocs\` alongside the `api/` folder. Then the whole app runs at `http://localhost/`.

---

## API Endpoints

| Method | Endpoint        | Description              |
|--------|-----------------|--------------------------|
| GET    | /api/ping       | Health check             |
| GET    | /api/demo       | Demo message             |
| POST   | /api/register   | Register a new user      |
| POST   | /api/login      | Login and get a session  |
| POST   | /api/logout     | Clear the session cookie |
| GET    | /api/me         | Get current user info    |

---

## Demo Credentials

```
Email:    demo@example.com
Password: password123
```

---

## Notes

- User data is stored in PHP's `$_SESSION`. It resets when the PHP session expires or Apache restarts. For a persistent database, connect PHP to MySQL using XAMPP's built-in phpMyAdmin.
- The frontend design, components, and pages are **completely unchanged**.
