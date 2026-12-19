const path = require('path');
const express = require('express');
const mysql = require('mysql2/promise');
const { recommend } = require('./recommend');

const PORT = process.env.PORT || 3000;

// Database settings come from environment variables (set in docker-compose.yml).
const pool = mysql.createPool({
  host: process.env.DB_HOST || '127.0.0.1',
  user: process.env.DB_USER || 'appuser',
  password: process.env.DB_PASSWORD || 'apppass',
  database: process.env.DB_NAME || 'restaurant_db',
  waitForConnections: true,
  connectionLimit: 5,
});

async function query(sql, params) {
  const [rows] = await pool.query(sql, params);
  return rows;
}

const app = express();
app.use(express.static(path.join(__dirname, 'public')));

// Health check used by Jenkins after deployment.
app.get('/api/health', async (req, res) => {
  try {
    await query('SELECT 1');
    res.json({ status: 'ok', database: 'connected' });
  } catch (err) {
    res.status(500).json({ status: 'error', database: 'disconnected' });
  }
});

// Example: GET /api/recommend?word=pizza
app.get('/api/recommend', async (req, res) => {
  try {
    const result = await recommend(query, req.query.word);
    res.status(result.found ? 200 : 404).json(result);
  } catch (err) {
    console.error(err);
    res.status(500).json({ found: false, message: 'Server error, please try again.' });
  }
});

app.listen(PORT, () => {
  console.log(`Restaurant recommender running on port ${PORT}`);
});
