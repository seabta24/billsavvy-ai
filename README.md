# BillSavvy AI 🧠

An AI-powered bill negotiation application that automatically analyzes your bills and negotiates better rates with service providers on your behalf.

## Features

- 📄 **Bill Upload & OCR** - Upload bills in PDF, image, or text format
- 🤖 **AI Analysis** - Detect overpricing and market opportunities
- 💬 **Auto Negotiations** - AI generates and sends negotiation messages
- 💰 **Success Fee Model** - We only get paid when you save money (25-35%)
- 📊 **Real-time Tracking** - Monitor negotiations in your dashboard
- 🔐 **Secure & Encrypted** - Your data is protected and private
- 💳 **Stripe Integration** - $2/month premium subscription
- 📱 **Mobile-First** - Fully responsive design

## Tech Stack

### Frontend
- **React 18** - Modern UI library
- **Vite** - Fast build tool
- **Tailwind CSS** - Utility-first styling
- **Zustand** - State management
- **TypeScript** - Type safety

### Backend
- **Node.js + Express** - REST API
- **TypeScript** - Type safety
- **PostgreSQL** - Database
- **Prisma ORM** - Database client
- **JWT** - Authentication
- **OpenAI API** - LLM for negotiations

### Infrastructure
- **Docker** - Containerization
- **Railway/Vercel** - Deployment

## Project Structure

```
billsavvy-ai/
├── apps/
│   ├── frontend/              # React + Vite application
│   │   ├── src/
│   │   │   ├── components/   # Reusable UI components
│   │   │   ├── pages/        # Page components
│   │   │   ├── services/     # API client & state stores
│   │   │   ├── auth/         # Auth utilities
│   │   │   ├── App.tsx       # Main app component
│   │   │   └── index.css     # Tailwind styles
│   │   ├── vite.config.ts
│   │   ├── tailwind.config.js
│   │   └── package.json
│   │
│   └── backend/               # Express API server
│       ├── src/
│       │   ├── modules/       # Feature modules
│       │   │   ├── auth/      # Authentication logic
│       │   │   ├── users/     # User management
│       │   │   ├── bills/     # Bill management
│       │   │   ├── negotiations/ # Negotiation engine
│       │   │   ├── payments/  # Payment handling
│       │   │   └── ai/        # AI services
│       │   ├── middleware/    # Express middleware
│       │   ├── utils/         # Utility functions
│       │   └── index.ts       # Server entry point
│       ├── tsconfig.json
│       └── package.json
│
├── database/
│   └── schema.prisma          # Database schema
│
├── .env.example               # Environment template
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

- Node.js 18+
- PostgreSQL 12+
- npm or yarn

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd billsavvy-ai
   ```

2. **Setup environment variables**
   ```bash
   cp .env.example .env.local
   # Edit .env.local with your configuration
   ```

3. **Install backend dependencies**
   ```bash
   cd apps/backend
   npm install
   ```

4. **Install frontend dependencies**
   ```bash
   cd apps/frontend
   npm install
   ```

5. **Setup database**
   ```bash
   cd apps/backend
   npx prisma db push
   npx prisma db seed
   ```

### Running the Application

#### Start the backend server
```bash
cd apps/backend
npm run dev
# Server runs on http://localhost:5000
```

#### Start the frontend dev server (in another terminal)
```bash
cd apps/frontend
npm run dev
# Frontend runs on http://localhost:5173
```

#### Open your browser
Navigate to `http://localhost:5173`

## API Documentation

### Authentication Endpoints

```
POST   /api/auth/register      - Register new user
POST   /api/auth/login         - Login with credentials
POST   /api/auth/refresh       - Refresh JWT token
```

### User Endpoints

```
GET    /api/users/me           - Get current user profile
PUT    /api/users/me           - Update user profile
GET    /api/users/subscription - Get subscription status
POST   /api/users/cancel-subscription - Cancel premium
```

### Bills Endpoints

```
GET    /api/bills              - List user's bills
GET    /api/bills/:id          - Get bill details
POST   /api/bills              - Upload new bill
DELETE /api/bills/:id          - Delete bill
```

### Negotiations Endpoints

```
GET    /api/negotiations       - List negotiations
GET    /api/negotiations/:id   - Get negotiation details
POST   /api/negotiations       - Create negotiation (needs approval)
POST   /api/negotiations/:id/approve - User approves & sends
POST   /api/negotiations/:id/reject  - User rejects
```

### Payments Endpoints

```
GET    /api/payments/history        - Payment history
GET    /api/payments/subscription-portal - Stripe portal URL
POST   /api/payments/subscribe      - Create subscription
POST   /api/payments/calculate-fee  - Calculate success fee
POST   /api/payments/charge-success-fee - Charge fee
```

## Key Features Explained

### Bill Analysis
- Compares user's bill against market average
- Calculates potential savings
- Identifies overpricing (>15% above market)
- Determines negotiation leverage

### Negotiation Strategies
- **Competitor Pricing**: "Other providers offer better rates"
- **Loyalty Leverage**: "I've been with you for X years"
- **Cancellation Threat**: "I'm considering switching"
- **Direct Request**: Simple rate reduction request

### Success Fee Model
- Only charge after confirmed savings
- 25-35% of monthly savings
- Transparent pricing
- User must approve negotiations before execution

### Security
- JWT authentication with refresh tokens
- Password hashing with bcrypt
- CORS protection
- Type-safe TypeScript throughout
- Encrypted sensitive data

## Database Schema

Key models:
- **User** - Account with subscription info
- **Bill** - Uploaded bills with OCR-parsed data
- **BillAnalysis** - AI analysis results
- **Negotiation** - Negotiation request & status
- **NegotiationMessage** - Message history
- **NegotiationResult** - Outcomes & savings
- **Payment** - Stripe transactions
- **Provider** - Market data & negotiation info
- **AuditLog** - Compliance & audit trail

## Development

### Building for Production

#### Frontend
```bash
cd apps/frontend
npm run build
# Output in apps/frontend/dist
```

#### Backend
```bash
cd apps/backend
npm run build
# Output in apps/backend/dist
```

### Testing

```bash
# Run tests
npm run test

# Run with coverage
npm run test:coverage
```

### Code Quality

```bash
# Linting
npm run lint

# Type checking
npm run type-check
```

## Environment Variables

See `.env.example` for all available options:

### Essential
- `DATABASE_URL` - PostgreSQL connection string
- `JWT_SECRET` - Secret for signing tokens
- `STRIPE_SECRET_KEY` - Stripe API key
- `OPENAI_API_KEY` - OpenAI API key

### Optional
- `AWS_S3_BUCKET` - For file uploads
- `SENDGRID_API_KEY` - For emails
- `GOOGLE_APPLICATION_CREDENTIALS` - For OCR

## Deployment

### Docker

```bash
docker build -t billsavvy-backend ./apps/backend
docker run -p 5000:5000 --env-file .env billsavvy-backend
```

### Railway.app

1. Connect GitHub repo
2. Create PostgreSQL plugin
3. Set environment variables
4. Deploy

### Vercel (Frontend only)

```bash
vercel deploy
```

## Next Steps / TODOs

- [ ] Integrate OpenAI API for real LLM negotiations
- [ ] AWS S3 integration for bill uploads
- [ ] Google OCR API for PDF parsing
- [ ] Email notifications (SendGrid)
- [ ] Stripe webhook handling
- [ ] Provider contact database
- [ ] Voice negotiation support (Twilio)
- [ ] Email parsing for bill imports
- [ ] Mobile app (React Native)
- [ ] Dark mode UI
- [ ] Advanced analytics dashboard
- [ ] Bulk bill upload
- [ ] API rate limiting
- [ ] Unit & integration tests

## Security Considerations

- Never commit `.env` files
- Rotate JWT secrets regularly
- Use HTTPS in production
- Enable CORS only for your domain
- Hash passwords with bcrypt (min 10 rounds)
- Validate all user inputs
- Rate limit authentication endpoints
- Log security events
- Use encrypted database connections
- Regular security audits

## Support

For issues, questions, or contributions:
1. Check existing issues on GitHub
2. Create a new issue with details
3. Submit a pull request with improvements

## License

MIT

## Roadmap

### Version 1.0 (Current)
- ✅ Core bill management
- ✅ AI analysis
- ✅ Authentication
- ✅ Manual negotiations

### Version 1.1
- Auto-sending of negotiations
- Email notifications
- Stripe integration
- Provider database expansion

### Version 2.0
- Voice negotiation support
- Mobile app
- Advanced analytics
- Multi-provider automation

---

**Built with ❤️ for smarter bill management**
