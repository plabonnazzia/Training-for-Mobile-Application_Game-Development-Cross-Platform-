const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');

function hashPassword(password, salt = crypto.randomBytes(16).toString('hex')) {
  const hash = crypto.scryptSync(password, salt, 64).toString('hex');
  return `${salt}:${hash}`;
}

function verifyPassword(password, storedHash) {
  const [salt, keyHex] = String(storedHash).split(':');
  if (!salt || !keyHex) return false;
  const keyBuf = Buffer.from(keyHex, 'hex');
  const derivedBuf = crypto.scryptSync(password, salt, 64);
  if (keyBuf.length !== derivedBuf.length) return false;
  return crypto.timingSafeEqual(keyBuf, derivedBuf);
}

class JsonStore {
  constructor(seedPath, runtimePath) {
    this.seedPath = seedPath;
    this.runtimePath = runtimePath;
    this.ensureRuntimeFile();
  }

  ensureRuntimeFile() {
    if (!fs.existsSync(this.runtimePath)) {
      fs.mkdirSync(path.dirname(this.runtimePath), { recursive: true });
      fs.copyFileSync(this.seedPath, this.runtimePath);
    }
  }

  read() {
    this.ensureRuntimeFile();
    return JSON.parse(fs.readFileSync(this.runtimePath, 'utf8'));
  }

  write(data) {
    fs.mkdirSync(path.dirname(this.runtimePath), { recursive: true });
    fs.writeFileSync(this.runtimePath, JSON.stringify(data, null, 2), 'utf8');
  }
}

module.exports = {
  JsonStore,
  hashPassword,
  verifyPassword,
};
