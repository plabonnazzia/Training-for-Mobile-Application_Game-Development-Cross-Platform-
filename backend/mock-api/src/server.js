const path = require('node:path');
const crypto = require('node:crypto');
const express = require('express');
const { JsonStore, hashPassword, verifyPassword } = require('./store');

function createApp(options = {}) {
  const seedPath =
    options.seedPath || path.join(__dirname, '..', 'data', 'seed.json');
  const runtimePath =
    options.runtimePath ||
    process.env.DATA_FILE ||
    path.join(__dirname, '..', 'data', 'runtime.json');
  const tokenTtlSeconds = options.tokenTtlSeconds || 3600;

  const store = new JsonStore(seedPath, runtimePath);
  const tokens = new Map(); // token -> { userId, email, expiresAt }

  const app = express();
  app.use(express.json());

  // Enable CORS so Flutter Web builds can call this local API directly.
  app.use((req, res, next) => {
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader(
      'Access-Control-Allow-Methods',
      'GET, POST, PATCH, DELETE, OPTIONS'
    );
    res.setHeader(
      'Access-Control-Allow-Headers',
      'Content-Type, Authorization'
    );
    if (req.method === 'OPTIONS') {
      return res.sendStatus(204);
    }
    return next();
  });

  function extractUser(req) {
    const authHeader = req.headers.authorization || '';
    const token = authHeader.startsWith('Bearer ')
      ? authHeader.slice(7).trim()
      : '';
    if (!token) return null;
    const session = tokens.get(token);
    if (!session) return null;
    if (Date.now() > session.expiresAt) {
      tokens.delete(token);
      return null;
    }
    return session;
  }

  function requireAuth(req, res, next) {
    const user = extractUser(req);
    if (!user) {
      return res.status(401).json({ error: 'Unauthorized or expired token.' });
    }
    req.user = user;
    return next();
  }

  app.get('/health', (_req, res) => {
    res.json({ ok: true });
  });

  app.post('/auth/signup', (req, res) => {
    const email = String(req.body?.email || '').trim().toLowerCase();
    const password = String(req.body?.password || '');
    if (!email.includes('@') || password.length < 6) {
      return res
        .status(400)
        .json({ error: 'Valid email and password (min 6 chars) required.' });
    }

    const db = store.read();
    if (db.users.some((u) => u.email === email)) {
      return res.status(409).json({ error: 'Email already registered.' });
    }

    const user = {
      id: `u-${crypto.randomUUID()}`,
      email,
      passwordHash: hashPassword(password),
    };
    db.users.push(user);
    store.write(db);

    const token = crypto.randomBytes(24).toString('hex');
    tokens.set(token, {
      userId: user.id,
      email: user.email,
      expiresAt: Date.now() + tokenTtlSeconds * 1000,
    });

    return res.status(201).json({
      token,
      userId: user.id,
      email: user.email,
      expiresIn: tokenTtlSeconds,
    });
  });

  app.post('/auth/login', (req, res) => {
    const email = String(req.body?.email || '').trim().toLowerCase();
    const password = String(req.body?.password || '');
    const db = store.read();
    const user = db.users.find((u) => u.email === email);
    if (!user || !verifyPassword(password, user.passwordHash)) {
      return res.status(401).json({ error: 'Invalid email or password.' });
    }

    const token = crypto.randomBytes(24).toString('hex');
    tokens.set(token, {
      userId: user.id,
      email: user.email,
      expiresAt: Date.now() + tokenTtlSeconds * 1000,
    });

    return res.json({
      token,
      userId: user.id,
      email: user.email,
      expiresIn: tokenTtlSeconds,
    });
  });

  app.get('/products', (req, res) => {
    const session = extractUser(req);
    const db = store.read();
    let list = db.products;
    if (req.query.filterByUser === 'true' && session) {
      list = list.filter((p) => p.ownerId === session.userId);
    }

    const mapped = list.map((p) => ({
      id: p.id,
      title: p.title,
      description: p.description,
      price: p.price,
      imageUrl: p.imageUrl,
      ownerId: p.ownerId,
      isFavorite: session
        ? Boolean(p.favoritesByUser?.[session.userId])
        : false,
    }));

    return res.json(mapped);
  });

  app.post('/products', requireAuth, (req, res) => {
    const { title, description, price, imageUrl } = req.body || {};
    if (!title || !description || typeof price !== 'number' || price <= 0) {
      return res.status(400).json({ error: 'Invalid product payload.' });
    }
    const db = store.read();
    const created = {
      id: `p-${crypto.randomUUID().slice(0, 8)}`,
      title: String(title).trim(),
      description: String(description).trim(),
      price,
      imageUrl: String(imageUrl || '').trim(),
      ownerId: req.user.userId,
      favoritesByUser: {},
    };
    db.products.push(created);
    store.write(db);
    return res.status(201).json({
      id: created.id,
      title: created.title,
      description: created.description,
      price: created.price,
      imageUrl: created.imageUrl,
      ownerId: created.ownerId,
      isFavorite: false,
    });
  });

  app.patch('/products/:id', requireAuth, (req, res) => {
    const db = store.read();
    const idx = db.products.findIndex((p) => p.id === req.params.id);
    if (idx === -1) {
      return res.status(404).json({ error: 'Product not found.' });
    }
    const product = db.products[idx];

    if (typeof req.body?.isFavorite === 'boolean' && Object.keys(req.body).length === 1) {
      product.favoritesByUser = product.favoritesByUser || {};
      product.favoritesByUser[req.user.userId] = req.body.isFavorite;
      store.write(db);
      return res.json({
        id: product.id,
        isFavorite: req.body.isFavorite,
      });
    }

    if (product.ownerId !== req.user.userId) {
      return res.status(403).json({ error: 'Cannot edit another user product.' });
    }

    const nextTitle = req.body?.title ?? product.title;
    const nextDescription = req.body?.description ?? product.description;
    const nextPrice = req.body?.price ?? product.price;
    const nextImageUrl = req.body?.imageUrl ?? product.imageUrl;

    db.products[idx] = {
      ...product,
      title: String(nextTitle).trim(),
      description: String(nextDescription).trim(),
      price: Number(nextPrice),
      imageUrl: String(nextImageUrl).trim(),
    };
    store.write(db);
    const updated = db.products[idx];
    return res.json({
      id: updated.id,
      title: updated.title,
      description: updated.description,
      price: updated.price,
      imageUrl: updated.imageUrl,
      ownerId: updated.ownerId,
      isFavorite: Boolean(updated.favoritesByUser?.[req.user.userId]),
    });
  });

  app.delete('/products/:id', requireAuth, (req, res) => {
    const db = store.read();
    const product = db.products.find((p) => p.id === req.params.id);
    if (!product) {
      return res.status(404).json({ error: 'Product not found.' });
    }
    if (product.ownerId !== req.user.userId) {
      return res.status(403).json({ error: 'Cannot delete another user product.' });
    }
    db.products = db.products.filter((p) => p.id !== req.params.id);
    store.write(db);
    return res.sendStatus(204);
  });

  app.get('/orders', requireAuth, (req, res) => {
    const db = store.read();
    const userOrders = db.orders.filter((o) => o.userId === req.user.userId);
    return res.json(userOrders);
  });

  app.post('/orders', requireAuth, (req, res) => {
    const { amount, products } = req.body || {};
    if (typeof amount !== 'number' || !Array.isArray(products) || products.length === 0) {
      return res.status(400).json({ error: 'Valid order amount and products required.' });
    }
    const db = store.read();
    const created = {
      id: `ord-${crypto.randomUUID().slice(0, 8)}`,
      amount,
      products,
      dateTime: new Date().toISOString(),
      userId: req.user.userId,
    };
    db.orders.unshift(created);
    store.write(db);
    return res.status(201).json(created);
  });

  return app;
}

if (require.main === module) {
  const port = Number(process.env.PORT || 3000);
  const app = createApp();
  app.listen(port, '0.0.0.0', () => {
    console.log(`Dokan mock-api listening on http://0.0.0.0:${port}`);
  });
}

module.exports = { createApp };
