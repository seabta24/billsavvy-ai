# Development Setup Guide

This guide walks you through setting up BillSavvy AI for local development.

## Prerequisites

Before starting, ensure you have:
- **Node.js 18+** (Download from nodejs.org)
- **PostgreSQL 12+** (Download from postgresql.org)
- **Git** (Download from git-scm.com)
- **npm** or **yarn** package manager
- A code editor (VS Code recommended)

## Step-by-Step Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd billsavvy-ai
```

### 2. Configure Environment Variables

```bash
# Copy the example env file
cp .env.example .env.local

# Edit .env.local with your local configuration
# Use a text editor to open and modify:
# - DATABASE_URL: Point to your local PostgreSQL
# - JWT_SECRET: Use any strong random string for dev
# Other keys are optional for local development
```

#### Local .env.local Example
```
NODE_ENV=development
PORT=5000
DATABASE_URL="postgresql://postgres:password@localhost:5432/billsavvy_dev"
JWT_SECRET="dev-secret-change-this"
FRONTEND_URL="http://localhost:5173"
```

### 3. Create PostgreSQL Database

```bash
# Using psql
psql -U postgres -h localhost

# In psql shell:
CREATE DATABASE billsavvy_dev;
CREATE USER billsavvy_user WITH PASSWORD 'billsavvy_password';
ALTER ROLE billsavvy_user WITH CREATEDB;
GRANT ALL PRIVILEGES ON DATABASE billsavvy_dev TO billsavvy_user;
\q
```

Or use a GUI tool like pgAdmin.

### 4. Setup Backend

```bash
cd apps/backend

# Install dependencies
npm install

# Setup database schema
npx prisma db push

# Seed database with sample data
npm run db:seed

# You should see:
# ✅ Database seeded successfully!
# Demo account:
#   Email: demo@billsavvy.ai
#   Password: password123
```

### 5. Setup Frontend

```bash
cd apps/frontend

# Install dependencies
npm install

# Install Tailwind dependencies
npm install -D tailwindcss postcss autoprefixer @tailwindcss/forms
```

### 6. Start Development Servers

#### Terminal 1 - Backend
```bash
cd apps/backend
npm run dev

# You should see:
# ╔════════════════════════════════════════════╗
# ║     🧠 BillSavvy AI Backend Started        ║
# ║     Server running on port 5000            ║
# ║     Environment: development               ║
# ╚════════════════════════════════════════════╝
```

#### Terminal 2 - Frontend
```bash
cd apps/frontend
npm run dev

# You should see:
# VITE v5.x.x  ready in xxx ms
# ➜  Local:   http://localhost:5173/
```

### 7. Access the Application

Open your browser to: **http://localhost:5173**

**Demo Account:**
- Email: `demo@billsavvy.ai`
- Password: `password123`

## Development Workflow

### Useful Commands

#### Backend
```bash
cd apps/backend

# Start dev server with hot reload
npm run dev

# Build for production
npm run build

# View database in GUI
npx prisma studio

# Create new migration
npx prisma migrate dev --name feature_name

# Run tests
npm run test

# Linting
npm run lint
```

#### Frontend
```bash
cd apps/frontend

# Start dev server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Linting
npm run lint
```

### Database Management

```bash
# View current schema
cd apps/backend
npx prisma studio

# Reset database (CAREFUL!)
npx prisma migrate reset

# View schema
cat database/schema.prisma

# Generate Prisma client
npx prisma generate
```

## Troubleshooting

### Issue: Database Connection Failed
```
Error: Can't reach database server at `localhost`

Solution:
1. Check PostgreSQL is running: psql -U postgres
2. Verify DATABASE_URL in .env.local
3. Create database: createdb billsavvy_dev
```

### Issue: Port Already in Use
```
Error: listen EADDRINUSE: address already in use :::5000

Solution:
# Kill process on port 5000
lsof -ti:5000 | xargs kill -9

# Or use different port
PORT=5001 npm run dev
```

### Issue: Module Not Found
```
Error: Cannot find module 'typescript'

Solution:
npm install
# Or reinstall all dependencies
rm -rf node_modules package-lock.json
npm install
```

### Issue: Prisma Client Out of Sync
```
Error: Prisma Client is out of sync with your schema

Solution:
npx prisma generate
```

## Git Workflow

```bash
# Create a feature branch
git checkout -b feature/your-feature-name

# Make changes and commit
git add .
git commit -m "feat: describe your changes"

# Push to remote
git push origin feature/your-feature-name

# Create pull request on GitHub
```

## Code Style

- **TypeScript** - Use strict mode
- **Prettier** - Auto-format on save (recommended for VS Code)
- **ESLint** - Check with `npm run lint`

## VS Code Extensions (Recommended)

- **ES7+ React/Redux/React-Native snippets**
- **Prisma**
- **Thunder Client** (for API testing)
- **PostgreSQL**
- **Tailwind CSS IntelliSense**

## Next Steps

1. **Explore the codebase:**
   - Check out `apps/backend/src/modules` for feature structure
   - Look at `apps/frontend/src/pages` for UI components

2. **Create your first feature:**
   - Create a new module in backend
   - Add corresponding API routes
   - Create frontend pages/components

3. **Test the API:**
   - Use Thunder Client or Postman
   - Import collection from docs/api.postman.json (if available)

4. **Read the main README:**
   - Understand project structure
   - Learn about tech stack
   - Review API endpoints

## Getting Help

- Check existing issues on GitHub
- Review code comments
- Read TypeScript/React documentation
- Ask in team Slack/Discord

## Production Deployment

When ready to deploy:
1. Follow `docs/DEPLOYMENT.md`
2. Set up environment on production server
3. Configure Stripe keys
4. Setup CI/CD pipeline
5. Deploy to Railway/Vercel/AWS

Happy coding! 🚀
