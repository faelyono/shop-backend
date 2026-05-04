const { Pool } = require('pg');
const fs = require('fs');

// Usage: node seed-railway.js <DATABASE_URL>
const DATABASE_URL = process.argv[2];

if (!DATABASE_URL) {
  console.error('Usage: node seed-railway.js <DATABASE_URL>');
  console.error('Example: node seed-railway.js "postgresql://postgres:PASSWORD@tramway.proxy.rlwy.net:31844/railway"');
  process.exit(1);
}

const pool = new Pool({
  connectionString: DATABASE_URL,
  ssl: { rejectUnauthorized: false },
});

const seedSQL = fs.readFileSync('./seed.sql', 'utf8');

async function run() {
  try {
    console.log('Connecting to Railway PostgreSQL...');
    await pool.query(seedSQL);
    console.log('✅ Database seeded successfully!');
    console.log('   - 3 users (alice, bob, charlie)');
    console.log('   - 4 items (Laptop, Mouse, Keyboard, Monitor)');
    console.log('   - 4 transactions');
  } catch (err) {
    console.error('❌ Error:', err.message);
  } finally {
    await pool.end();
  }
}

run();
