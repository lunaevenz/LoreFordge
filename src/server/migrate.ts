import { execSync } from 'child_process';
import fs from 'fs';
import path from 'path';

const SCHEMA_PATH = path.join(__dirname, 'schema.sql');
const SEED_PATH = path.join(__dirname, 'seed.sql');

function runSqlFile(filePath: string) {
  console.log(`Running SQL file: ${filePath}`);
  const sql = fs.readFileSync(filePath, 'utf8');
  
  // Split by semicolon followed by a newline to handle multiple statements
  // Note: This is a simple split and might fail if semicolons are used inside strings
  // but for our controlled schema/seed files, it should be fine.
  const statements = sql
    .split(';')
    .map(s => s.trim())
    .filter(s => s.length > 0);

  for (const statement of statements) {
    try {
      console.log(`Executing: ${statement.substring(0, 50)}...`);
      // Escape double quotes for the shell command
      const escapedStatement = statement.replace(/"/g, '\\"');
      execSync(`team-db "${escapedStatement}"`, { stdio: 'inherit' });
    } catch (error) {
      console.error(`Error executing statement: ${statement}`);
      console.error(error);
      process.exit(1);
    }
  }
}

async function main() {
  const args = process.argv.slice(2);
  const shouldSeed = args.includes('--seed');

  try {
    runSqlFile(SCHEMA_PATH);
    
    if (shouldSeed) {
      runSqlFile(SEED_PATH);
    }
    
    console.log('Migration completed successfully!');
  } catch (error) {
    console.error('Migration failed:', error);
    process.exit(1);
  }
}

main();
