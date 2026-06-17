import fs from 'fs';
const sql = fs.readFileSync('src/server/schema.sql', 'utf8');
const statements = sql
  .split(/;\s*$/m)
  .map(s => s.trim())
  .filter(s => s.length > 0 && !s.startsWith('--'));

statements.forEach((s, i) => {
  console.log(`Statement ${i}: ${s.substring(0, 50)}...`);
});
