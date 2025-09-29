# Project — Frontend + Optional SQLite Server

What I added:
1. `frontend/` - simple static frontend:
   - `index.html`, `register.html`, `login.html`, `styles.css`
   - Darker color theme (you asked to change colours — made them darker & higher contrast)

2. `server_sqlite.js` - optional Node.js server that stores registrations in a free local SQLite database (`users.db`).
   - Endpoints:
     - `POST /api/register`  — body: { fullname, email, password }
     - `POST /api/login`     — body: { email, password }

How to use (two options):

A) Use your existing backend (recommended since you said you love your backend):
 - Put the `frontend/` folder into your project's public/static directory or serve it however you already serve static files.
 - The frontend expects APIs at `/api/register` and `/api/login`. If your backend uses different paths, update the fetch URLs in `register.html` and `login.html`.

B) Use the included optional local server (quick test, free DB):
 1. Install Node (>=14).
 2. In the project root, run:
    ```
    npm install
    node server_sqlite.js
    ```
 3. Open http://localhost:3000 in your browser and test register/login. The SQLite file `users.db` will be created in the project folder.

Notes:
- Passwords are hashed with bcryptjs (safe for demo).
- This optional server is for local testing only. For production use, wire your real backend and secure it properly (HTTPS, rate limit, validation).
- I did not change your backend files. I added frontend assets and an optional standalone server.

If you'd like, I can:
- Make the frontend integrate directly with a specific backend language (PHP, Python, Node, etc.) if you tell me which backend you have.
- Add email verification, better form validation, or sessions/JWT for login persistence.

