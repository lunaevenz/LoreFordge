import express from 'express';
import cors from 'cors';
import { execSync } from 'child_process';
import path from 'path';

const app = express();
const port = Number(process.env.PORT) || 3000;

app.use(cors());
app.use(express.json());

// Proxy /api requests to here if needed, or serve from same port
app.get('/api/hello', (req, res) => {
  res.json({ message: 'Hello from the LoreForge Backend!' });
});

// Example database call using team-db
app.get('/api/tasks', (req, res) => {
  try {
    const output = execSync('team-db "SELECT * FROM tasks LIMIT 5"').toString();
    res.json(JSON.parse(output));
  } catch (error) {
    console.error('Database error:', error);
    res.status(500).json({ error: 'Failed to fetch tasks from shared database' });
  }
});

// Serve static files from the Vite build in production
if (process.env.NODE_ENV === 'production') {
  app.use(express.static(path.join(__dirname, '../../dist/client')));
  app.get('*', (req, res) => {
    res.sendFile(path.join(__dirname, '../../dist/client/index.html'));
  });
}

app.listen(port, '0.0.0.0', () => {
  console.log(`LoreForge server listening on port ${port}`);
});
