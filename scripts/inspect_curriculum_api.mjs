import { execSync } from 'child_process';

const psqlEnv = { ...process.env, PGPASSWORD: '123456' };
const res = execSync(
  `psql -U postgres -d rafiq_ai -f scripts/query_english.sql`,
  { env: psqlEnv, encoding: 'utf-8' }
);
console.log(res);
