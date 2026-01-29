#!/bin/bash

# BillSavvy AI - Development Helper Script
# Usage: ./scripts/setup.sh

set -e

echo "🚀 BillSavvy AI - Setup Script"
echo "================================"

# Check Node version
echo "✓ Checking Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js 18+"
    exit 1
fi
NODE_VERSION=$(node -v)
echo "  Found: $NODE_VERSION"

# Check PostgreSQL
echo "✓ Checking PostgreSQL..."
if ! command -v psql &> /dev/null; then
    echo "⚠️  PostgreSQL not found. Please install PostgreSQL 12+"
    echo "  Install from: https://www.postgresql.org/download/"
fi

# Install backend
echo "✓ Installing backend dependencies..."
cd apps/backend
npm install
cd ../..

# Install frontend
echo "✓ Installing frontend dependencies..."
cd apps/frontend
npm install
cd ../..

# Setup database
echo "✓ Setting up database..."
echo "  Make sure PostgreSQL is running!"
echo "  Default: localhost:5432"
echo ""
echo "  Creating database (requires postgres user):"
echo "  psql -U postgres -c 'CREATE DATABASE billsavvy_dev;'"
echo ""
read -p "Have you created the billsavvy_dev database? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    cd apps/backend
    npx prisma db push
    npm run db:seed
    echo "✅ Database setup complete"
    cd ../..
else
    echo "⚠️  Skipping database setup"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 Next steps:"
echo "  1. Copy .env.example to .env.local"
echo "  2. Update DATABASE_URL in .env.local"
echo "  3. Start backend: cd apps/backend && npm run dev"
echo "  4. Start frontend: cd apps/frontend && npm run dev"
echo "  5. Open http://localhost:5173"
echo ""
echo "Demo account:"
echo "  Email: demo@billsavvy.ai"
echo "  Password: password123"
