# BillSavvy AI - Quick Reference

## 🎯 Start Here

### First Time Setup (5 mins)
```bash
# 1. Copy environment file
cp .env.example .env.local

# 2. Update database URL in .env.local
# Default PostgreSQL: postgresql://postgres:password@localhost:5432/billsavvy_dev

# 3. Install & setup (from project root)
cd apps/backend && npm install && npx prisma db push && npm run db:seed && cd ../..
cd apps/frontend && npm install && cd ../..

# 4. Start servers (2 terminals)
cd apps/backend && npm run dev     # Terminal 1
cd apps/frontend && npm run dev    # Terminal 2

# 5. Open browser
# http://localhost:5173
```

### Demo Account
- **Email**: demo@billsavvy.ai
- **Password**: password123

---

## 📁 File Structure

| Path | Purpose |
|------|---------|
| `apps/backend/src` | Backend API code |
| `apps/backend/src/modules` | Feature modules (auth, bills, etc) |
| `apps/frontend/src` | React application code |
| `apps/frontend/src/pages` | Page components |
| `database/schema.prisma` | Database schema |
| `README.md` | Main documentation |
| `SETUP.md` | Detailed setup guide |
| `API_DOCS.md` | API reference |
| `DEPLOYMENT.md` | Deployment guide |
| `.env.example` | Environment template |

---

## 🔧 Common Commands

### Backend
```bash
cd apps/backend

# Development
npm run dev              # Start dev server
npm run build           # Build for production
npm start               # Run production build

# Database
npx prisma studio      # Open database GUI
npx prisma db push     # Sync schema to DB
npm run db:seed        # Seed with demo data

# Testing
npm run test           # Run tests
npm run lint          # Lint code
```

### Frontend
```bash
cd apps/frontend

# Development
npm run dev            # Start dev server
npm run build          # Build for production
npm run preview        # Preview build

# Quality
npm run lint          # Lint code
```

### Both
```bash
# Install all dependencies
cd apps/backend && npm install && cd ..
cd ../frontend && npm install && cd ../..

# Docker
docker-compose up     # Start all services
```

---

## 🚀 API Endpoints Summary

| Method | Endpoint | Auth | Purpose |
|--------|----------|------|---------|
| POST | `/auth/register` | ❌ | Register new user |
| POST | `/auth/login` | ❌ | Login user |
| POST | `/auth/refresh` | ❌ | Refresh token |
| GET | `/users/me` | ✅ | Get profile |
| PUT | `/users/me` | ✅ | Update profile |
| GET | `/bills` | ✅ | List bills |
| POST | `/bills` | ✅ | Upload bill |
| GET | `/negotiations` | ✅ | List negotiations |
| POST | `/negotiations` | ✅ | Create negotiation |
| POST | `/negotiations/:id/approve` | ✅ | Approve & send |
| GET | `/payments/history` | ✅ | Payment history |

**Full API docs**: See `API_DOCS.md`

---

## 🗄️ Database Models

- **User** - Account with subscription
- **Bill** - Uploaded bill with OCR data
- **BillAnalysis** - AI analysis results
- **Negotiation** - Negotiation request
- **NegotiationMessage** - Message history
- **NegotiationResult** - Outcome & savings
- **Payment** - Stripe transaction
- **Provider** - Provider info & market data
- **AuditLog** - Audit trail

---

## 🔐 Authentication

All protected endpoints need:
```
Authorization: Bearer <jwt-token>
```

Token obtained from login/register endpoints. Expires in 7 days.

---

## 🐛 Troubleshooting

| Issue | Solution |
|-------|----------|
| Port 5000 in use | `lsof -ti:5000 \| xargs kill -9` |
| Database connection failed | Check DATABASE_URL, ensure PostgreSQL running |
| Module not found | `npm install` in backend & frontend |
| Prisma out of sync | `npx prisma generate` |

More help: See `SETUP.md`

---

## 📝 Development Notes

### Frontend Architecture
- **Pages**: Landing, Login, Register, Dashboard
- **State**: Zustand stores (auth, bills)
- **API**: Axios client with auth interceptor
- **Styling**: Tailwind CSS with custom utilities
- **Routing**: React Router v6

### Backend Architecture
- **Modules**: Auth, Users, Bills, Negotiations, Payments, AI
- **Middleware**: Auth, Error handling
- **Database**: Prisma ORM with PostgreSQL
- **Validation**: Zod schemas
- **Security**: JWT, bcrypt, CORS

### Key Features
1. **Bill Analysis** - Detects overpricing
2. **AI Negotiations** - Template-based messages
3. **User Approval** - AI never acts alone
4. **Success Fees** - Only charge after savings
5. **Audit Trail** - Full event logging

---

## 📦 Tech Stack at a Glance

| Layer | Tech |
|-------|------|
| Frontend | React 18, Vite, Tailwind, TypeScript |
| Backend | Node, Express, TypeScript |
| Database | PostgreSQL, Prisma ORM |
| Auth | JWT + bcrypt |
| API | REST with Axios |
| State | Zustand |
| Deployment | Docker, Railway, Vercel |

---

## 🚀 Deployment Checklist

- [ ] Set production environment variables
- [ ] Configure PostgreSQL (managed service)
- [ ] Update CORS origins
- [ ] Generate strong JWT_SECRET
- [ ] Configure Stripe keys
- [ ] Setup S3 bucket (optional)
- [ ] Enable HTTPS
- [ ] Setup monitoring (Sentry)
- [ ] Configure backups
- [ ] Setup CI/CD pipeline

See `DEPLOYMENT.md` for details.

---

## 📞 Support Resources

- **Setup Issues**: See `SETUP.md`
- **API Questions**: See `API_DOCS.md`
- **Deployment Help**: See `DEPLOYMENT.md`
- **General Info**: See `README.md`
- **Feature Status**: See `FEATURES.md`

---

## 🔗 Useful Links

- [React Docs](https://react.dev)
- [Express Docs](https://expressjs.com)
- [Prisma Docs](https://www.prisma.io/docs)
- [Tailwind Docs](https://tailwindcss.com/docs)
- [TypeScript Docs](https://www.typescriptlang.org/docs)
- [Zustand Docs](https://github.com/pmndrs/zustand)

---

## 💡 Tips for Success

1. **Read the code** - Comments explain key concepts
2. **Use TypeScript** - Catch errors early
3. **Check CORS** - If frontend can't reach backend
4. **Use Prisma Studio** - Explore database
5. **Read error messages** - They're usually helpful
6. **Start with demo account** - Understand the flow
7. **Test API endpoints** - Use Thunder Client
8. **Check .env file** - Especially DATABASE_URL

---

## ✨ What's Included

✅ Full authentication system  
✅ Bill management pipeline  
✅ AI analysis engine  
✅ Negotiation framework  
✅ Payment integration  
✅ Beautiful responsive UI  
✅ Type-safe TypeScript  
✅ Clean architecture  
✅ Comprehensive docs  
✅ Docker ready  
✅ Deployment guides  
✅ Demo data  

---

**You have everything needed to build and deploy a production bill negotiation AI app!** 🚀

Start with `SETUP.md` if you haven't already.
