require('dotenv').config();
const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const cookieParser = require('cookie-parser');
const rateLimit = require('express-rate-limit');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const crypto = require('crypto');
const Razorpay = require('razorpay');
const { PrismaClient } = require('@prisma/client');

const prisma = new PrismaClient();
const app = express();

app.use(helmet());
app.use(cors({ origin: process.env.CLIENT_ORIGIN || true, credentials: true }));
app.use(express.json());
app.use(cookieParser());
app.use(rateLimit({ windowMs: 15 * 60 * 1000, max: 200 }));

const razorpay = process.env.RAZORPAY_KEY_ID
  ? new Razorpay({ key_id: process.env.RAZORPAY_KEY_ID, key_secret: process.env.RAZORPAY_KEY_SECRET })
  : null;

const auth = (req, res, next) => {
  const token = req.cookies.trp_token;
  if (!token) return res.status(401).json({ error: 'Authentication required' });
  try {
    req.user = jwt.verify(token, process.env.JWT_SECRET);
    next();
  } catch {
    res.status(401).json({ error: 'Invalid or expired token' });
  }
};

const adminOnly = (req, res, next) => {
  if (req.user?.role !== 'ADMIN') return res.status(403).json({ error: 'Admin access required' });
  next();
};

app.get('/api/health', (_, res) => res.json({ status: 'ok', brand: 'The Royal Plate' }));

app.get('/api/products', async (req, res) => {
  const products = await prisma.product.findMany({ include: { category: true, images: true } });
  res.json(products);
});

app.post('/api/auth/register', async (req, res) => {
  const { name, email, password, phone } = req.body;
  if (!name || !email || !password) return res.status(400).json({ error: 'Missing required fields' });
  const passwordHash = await bcrypt.hash(password, 12);
  const user = await prisma.user.create({ data: { name, email, passwordHash, phone } });
  const token = jwt.sign({ id: user.id, role: user.role }, process.env.JWT_SECRET, { expiresIn: '7d' });
  res.cookie('trp_token', token, { httpOnly: true, sameSite: 'lax', secure: process.env.NODE_ENV === 'production' });
  res.json({ id: user.id, name: user.name, email: user.email, role: user.role });
});

app.post('/api/auth/login', async (req, res) => {
  const { email, password } = req.body;
  const user = await prisma.user.findUnique({ where: { email } });
  if (!user || !(await bcrypt.compare(password, user.passwordHash))) {
    return res.status(401).json({ error: 'Invalid credentials' });
  }
  const token = jwt.sign({ id: user.id, role: user.role }, process.env.JWT_SECRET, { expiresIn: '7d' });
  res.cookie('trp_token', token, { httpOnly: true, sameSite: 'lax', secure: process.env.NODE_ENV === 'production' });
  res.json({ id: user.id, name: user.name, email: user.email, role: user.role });
});

app.post('/api/payments/create-order', async (req, res) => {
  const { amountInINR } = req.body;
  if (!razorpay) {
    return res.json({ simulated: true, id: 'order_sim_' + Date.now(), amount: amountInINR * 100, currency: 'INR' });
  }
  const order = await razorpay.orders.create({ amount: amountInINR * 100, currency: 'INR' });
  res.json(order);
});

app.post('/api/payments/verify', (req, res) => {
  const { razorpay_order_id, razorpay_payment_id, razorpay_signature } = req.body;
  if (!process.env.RAZORPAY_KEY_SECRET) return res.json({ verified: true, simulated: true });
  const expected = crypto
    .createHmac('sha256', process.env.RAZORPAY_KEY_SECRET)
    .update(`${razorpay_order_id}|${razorpay_payment_id}`)
    .digest('hex');
  res.json({ verified: expected === razorpay_signature });
});

app.post('/api/reservations', async (req, res) => {
  const { name, email, phone, date, timeSlot, guests, seating, notes } = req.body;
  const existingCount = await prisma.reservation.count({ where: { date, timeSlot, seating } });
  if (existingCount >= 6) {
    return res.status(409).json({ error: 'Selected slot is fully booked. Please choose another time.' });
  }
  const refCode = 'TRP-RES-' + Math.floor(1000 + Math.random() * 9000);
  const reservation = await prisma.reservation.create({
    data: { refCode, name, email, phone, date, timeSlot, guests: Number(guests), seating, notes }
  });
  res.status(201).json(reservation);
});

app.get('/api/admin/overview', auth, adminOnly, async (_, res) => {
  const [orders, reservations, customers, products] = await Promise.all([
    prisma.order.count(),
    prisma.reservation.count(),
    prisma.user.count({ where: { role: 'CUSTOMER' } }),
    prisma.product.count()
  ]);
  res.json({ orders, reservations, customers, products });
});

const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`The Royal Plate API running on port ${PORT}`));
