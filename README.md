# THE ROYAL PLATE — Restaurant Website

The GitHub Pages homepage redirects to the full restaurant website at [`restaurant.html`](restaurant.html), a fine-dining restaurant demo brand in Ahmedabad, Gujarat.

## Folder Structure
- `index.html` — Redirects visitors to the restaurant site.
- `restaurant.html` — Complete standalone frontend with Palazzo-style animations, 22 dishes, menu filtering, cart drawer, simulated Razorpay checkout, table reservations, customer account, and Admin Dashboard.
- `package.json` — Node.js/Express & Prisma dependencies.
- `prisma/schema.prisma` — PostgreSQL schema (14 entities).
- `server/index.js` — Express REST API with JWT HTTP-only cookies & Razorpay Test Mode verification.
- `download-images.sh` — Script to download all 22 dish photos, hero image, and chef portraits into `public/images/`.

## Quick Start
### 1. Frontend Only
Open `index.html` to enter the restaurant site, or open `restaurant.html` directly in any web browser — no build step needed.

### 2. Backend & Database
```bash
npm install
cp .env.example .env
npm run prisma:generate
npm run prisma:migrate
npm run dev
```

### 3. Download Local Image Assets (Optional)
```bash
chmod +x download-images.sh
./download-images.sh
```