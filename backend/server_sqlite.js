/*
Optional Node.js server using SQLite.
How to use:
1. Install dependencies: npm install
2. Start server: node server_sqlite.js
3. Frontend will POST to /api/register and /api/login
*/

const express = require('express');
const sqlite3 = require('sqlite3');
const bcrypt = require('bcryptjs');
const bodyParser = require('body-parser');
const cors = require('cors');
const path = require('path');

const app = express();
const DB_FILE = path.join(__dirname, 'users.db');

// Middleware
app.use(cors());           // allow frontend on another port
app.use(bodyParser.json()); // parse JSON body

// Connect to SQLite
const db = new sqlite3.Database(DB_FILE, (err) => {
  if (err) console.error('Database connection error:', err.message);
  else console.log('Connected to SQLite database.');
});

// Ensure users table exists
db.run(`CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  fullname TEXT,
  email TEXT UNIQUE,
  password_hash TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
)`);

// Register endpoint
app.post('/api/register', (req, res) => {
  const { fullname, email, password } = req.body || {};
  if (!email || !password) return res.status(400).json({ message: 'Email and password required' });

  const hash = bcrypt.hashSync(password, 10);
  const stmt = db.prepare('INSERT INTO users (fullname,email,password_hash) VALUES (?, ?, ?)');
  stmt.run(fullname || null, email, hash, function(err) {
    if (err) {
      if (err.message.includes('UNIQUE')) return res.status(409).json({ message: 'Email already registered' });
      console.error(err);
      return res.status(500).json({ message: 'Database error' });
    }
    res.json({ message: 'Registered OK', id: this.lastID });
  });
  stmt.finalize();
});

// Login endpoint
app.post('/api/login', (req, res) => {
  const { email, password } = req.body || {};
  if (!email || !password) return res.status(400).json({ message: 'Email and password required' });

  db.get('SELECT id,fullname,email,password_hash FROM users WHERE email = ?', [email], (err, row) => {
    if (err) { console.error(err); return res.status(500).json({ message: 'DB error' }); }
    if (!row) return res.status(401).json({ message: 'Invalid credentials' });

    const ok = bcrypt.compareSync(password, row.password_hash);
    if (!ok) return res.status(401).json({ message: 'Invalid credentials' });

    res.json({ message: 'Login OK', user: { id: row.id, fullname: row.fullname, email: row.email } });
  });
});

// Start backend server
const PORT = 3000;
app.listen(PORT, '127.0.0.1', () => console.log(`Optional SQLite server running on port ${PORT}`));
