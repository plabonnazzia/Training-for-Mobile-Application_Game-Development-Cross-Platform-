# Dokan Mock API (`backend/mock-api`)

A lightweight local Node.js + Express JSON-file backend supporting **C1 (`apps/01-shop-app`)** for Days 43–47.

> **Security Notice — NOT production security:**
> Tokens are held in an in-memory `Map` with simple expirations, and data is stored in a local JSON file (`data/runtime.json`). Do **not** deploy this service as-is to production.

## Features
- CORS enabled (`Access-Control-Allow-Origin: *`) so Flutter Web builds can connect locally.
- JSON-file storage seeded from `data/seed.json` into git-ignored `data/runtime.json`.
- Passwords hashed with Node's built-in `crypto.scryptSync` + per-user random salt and verified with `crypto.timingSafeEqual`.
- Endpoints:
  - `GET /health`
  - `POST /auth/signup`, `POST /auth/login`
  - `GET /products` (supports `?filterByUser=true`), `POST /products`, `PATCH /products/:id`, `DELETE /products/:id`
  - `GET /orders`, `POST /orders`

## How To Run

```bash
cd backend/mock-api
npm install
npm start
```

Run the `node:test` smoke test:
```bash
npm test
```
