const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { createApp } = require('../src/server');

async function startTestServer() {
  const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), 'dokan-api-'));
  const runtimePath = path.join(tmpDir, 'runtime.json');
  const app = createApp({ runtimePath });
  const server = app.listen(0, '127.0.0.1');
  await new Promise((resolve) => server.once('listening', resolve));
  const { port } = server.address();
  return {
    baseUrl: `http://127.0.0.1:${port}`,
    close: async () => {
      server.close();
      fs.rmSync(tmpDir, { recursive: true, force: true });
    },
  };
}

test('signup, login, product CRUD, favorite toggle, and orders smoke test', async () => {
  const srv = await startTestServer();
  try {
    // 1. Seeded products load without auth
    const listRes = await fetch(`${srv.baseUrl}/products`);
    assert.equal(listRes.status, 200);
    const seedProducts = await listRes.json();
    assert.equal(seedProducts.length, 4);

    // 2. Protected route rejects unauthenticated requests
    const unauthPost = await fetch(`${srv.baseUrl}/products`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ title: 'Test', description: 'Desc', price: 100 }),
    });
    assert.equal(unauthPost.status, 401);

    // 3. Signup & Login
    const signupRes = await fetch(`${srv.baseUrl}/auth/signup`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: 'user@example.com', password: 'secret123' }),
    });
    assert.equal(signupRes.status, 201);
    const signupBody = await signupRes.json();
    assert.ok(signupBody.token);

    const loginRes = await fetch(`${srv.baseUrl}/auth/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: 'user@example.com', password: 'secret123' }),
    });
    assert.equal(loginRes.status, 200);
    const { token } = await loginRes.json();

    // 4. Create, patch, toggle favorite, and delete product
    const createRes = await fetch(`${srv.baseUrl}/products`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({
        title: 'Clay Cup',
        description: 'Handmade clay cup from Rajshahi.',
        price: 320,
        imageUrl: 'https://picsum.photos/seed/cup/400/300',
      }),
    });
    assert.equal(createRes.status, 201);
    const created = await createRes.json();

    const favRes = await fetch(`${srv.baseUrl}/products/${created.id}`, {
      method: 'PATCH',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({ isFavorite: true }),
    });
    assert.equal(favRes.status, 200);
    assert.equal((await favRes.json()).isFavorite, true);

    const patchRes = await fetch(`${srv.baseUrl}/products/${created.id}`, {
      method: 'PATCH',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({ price: 350 }),
    });
    assert.equal(patchRes.status, 200);
    assert.equal((await patchRes.json()).price, 350);

    // 5. Place and fetch user order
    const orderRes = await fetch(`${srv.baseUrl}/orders`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({
        amount: 350,
        products: [{ id: 'c1', productId: created.id, title: 'Clay Cup', quantity: 1, price: 350 }],
      }),
    });
    assert.equal(orderRes.status, 201);

    const ordersGet = await fetch(`${srv.baseUrl}/orders`, {
      headers: { Authorization: `Bearer ${token}` },
    });
    assert.equal(ordersGet.status, 200);
    assert.equal((await ordersGet.json()).length, 1);

    const deleteRes = await fetch(`${srv.baseUrl}/products/${created.id}`, {
      method: 'DELETE',
      headers: { Authorization: `Bearer ${token}` },
    });
    assert.equal(deleteRes.status, 204);
  } finally {
    await srv.close();
  }
});
