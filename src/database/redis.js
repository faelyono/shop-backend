let redis = null;

if (process.env.REDIS_URL) {
  const Redis = require('ioredis');
  redis = new Redis(process.env.REDIS_URL);
  redis.on('error', (err) => {
    console.warn('Redis connection error (non-fatal):', err.message);
  });
} else {
  // Stub: no Redis available — cache ops become no-ops
  redis = {
    get: async () => null,
    set: async () => null,
    del: async () => null,
    setex: async () => null,
  };
  console.log('Redis not configured — caching disabled');
}

module.exports = redis;
