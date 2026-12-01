import { mkdir, writeFile } from 'node:fs/promises';
const values = {
  production: true,
  apiUrl: process.env.API_URL || 'https://api.example.com',
  supabaseUrl: process.env.SUPABASE_URL || '',
  supabaseAnonKey: process.env.SUPABASE_ANON_KEY || ''
};
await mkdir('src/environments', { recursive: true });
await writeFile('src/environments/environment.prod.ts',
  `// Generated at build time. This file contains browser-visible values only.\nexport const environment = ${JSON.stringify(values, null, 2)} as const;\n`);
console.log('Production environment file generated.');
