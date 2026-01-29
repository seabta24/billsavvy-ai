# 🎯 BillSavvy AI - Visual Guide & Flowcharts

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                        User's Browser                            │
│                    (http://localhost:5173)                       │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │          React Frontend (Vite + Tailwind)               │  │
│  │  ┌────────────┐  ┌────────────┐  ┌─────────────────┐   │  │
│  │  │  Landing   │  │  Login /   │  │     Dashboard   │   │  │
│  │  │   Page     │  │  Register  │  │  ┌───────────┐  │   │  │
│  │  └────────────┘  └────────────┘  │  │ Bills Tab │  │   │  │
│  │                                   │  │ Negot Tab │  │   │  │
│  │                                   │  │ Settings  │  │   │  │
│  │                                   │  └───────────┘  │   │  │
│  │  Zustand Store (Auth + Bills)     │                 │   │  │
│  └──────────────────────────────────────────────────────────┘  │
│              ↓ Axios HTTP Client with JWT                       │
└─────────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────────┐
│              Express.js API Server (localhost:5000)             │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Routes & Controllers                                    │  │
│  │  ┌─────────────┐ ┌─────────────┐ ┌──────────────────┐  │  │
│  │  │   /auth     │ │   /users    │ │    /bills        │  │  │
│  │  │ - register  │ │ - me        │ │ - list           │  │  │
│  │  │ - login     │ │ - profile   │ │ - upload         │  │  │
│  │  │ - refresh   │ │             │ │ - delete         │  │  │
│  │  └─────────────┘ └─────────────┘ └──────────────────┘  │  │
│  │                                                          │  │
│  │  ┌──────────────────┐  ┌──────────────────────────┐   │  │
│  │  │ /negotiations    │  │ /payments                │   │  │
│  │  │ - create         │  │ - calculate fee          │   │  │
│  │  │ - approve        │  │ - charge success fee     │   │  │
│  │  │ - list           │  │ - history                │   │  │
│  │  └──────────────────┘  └──────────────────────────┘   │  │
│  │                                                          │  │
│  │  Middleware: Auth, Error Handling, Validation         │  │
│  └──────────────────────────────────────────────────────────┘  │
│                            ↓                                    │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  Services & Business Logic                              │  │
│  │  ┌──────────────────┐  ┌──────────────────────────────┐ │  │
│  │  │ Analysis Service │  │ Negotiation Engine          │ │  │
│  │  │ - Compare prices │  │ - Generate messages         │ │  │
│  │  │ - Detect issues  │  │ - Select strategy           │ │  │
│  │  │ - Calc savings   │  │ - Track history             │ │  │
│  │  └──────────────────┘  └──────────────────────────────┘ │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────────┐
│         PostgreSQL Database + Prisma ORM                        │
│  ┌────────┐ ┌─────┐ ┌──────────┐ ┌──────────────────────────┐ │
│  │ Users  │ │Bills│ │Analysis  │ │ Negotiations & Messages │ │
│  │        │ │     │ │          │ │                        │ │
│  │- auth  │ │- amt│ │- savings │ │ - strategy             │ │
│  │- sub   │ │- due│ │- leverage│ │ - status               │ │
│  │- email │ │- prov│ │- issues │ │ - messages             │ │
│  │- pwd   │ │- cat│ │          │ │ - results              │ │
│  └────────┘ └─────┘ └──────────┘ └──────────────────────────┘ │
│                                                                 │
│  ┌──────────────┐ ┌────────────┐ ┌──────────────────────────┐ │
│  │ Payments     │ │ Providers  │ │ Audit Log               │ │
│  │              │ │            │ │                        │ │
│  │- amount      │ │- name      │ │ - action               │ │
│  │- type        │ │- category  │ │ - user                 │ │
│  │- status      │ │- avg price │ │ - timestamp            │ │
│  │- stripe id   │ │            │ │ - changes              │ │
│  └──────────────┘ └────────────┘ └──────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔄 User Journey Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                       User Journey                              │
│                                                                 │
│  START                                                          │
│    ↓                                                            │
│  ┌─────────────────┐                                           │
│  │  Landing Page   │                                           │
│  └────────┬────────┘                                           │
│           ↓                                                     │
│  ┌────────────────────────────┐                               │
│  │ New User?  ← Yes → Register │ ← Existing?  ← Yes → Login  │
│  └────────┬───────────────────┘                               │
│           ↓                                                     │
│  ┌──────────────────────────────────────────────────────────┐ │
│  │  Dashboard (After Login)                                 │ │
│  │                                                          │ │
│  │  1. Upload Bill                                         │ │
│  │     ↓                                                    │ │
│  │  2. AI Analysis                                         │ │
│  │     ├─ Market price comparison                          │ │
│  │     ├─ Overpricing detection                            │ │
│  │     └─ Savings calculation                              │ │
│  │     ↓                                                    │ │
│  │  3. User Reviews Analysis                               │ │
│  │     ↓                                                    │ │
│  │  4. Create Negotiation (with approval)                  │ │
│  │     ├─ Select strategy                                  │ │
│  │     ├─ Review AI message                                │ │
│  │     └─ Approve or customize                             │ │
│  │     ↓                                                    │ │
│  │  5. Negotiation In Progress                             │ │
│  │     ├─ Message sent to provider                         │ │
│  │     ├─ Track status                                     │ │
│  │     └─ Receive response                                 │ │
│  │     ↓                                                    │ │
│  │  6. Confirm Savings                                     │ │
│  │     ├─ Calculate success fee (25-35%)                   │ │
│  │     ├─ User confirms                                    │ │
│  │     └─ Charge success fee                               │ │
│  │     ↓                                                    │ │
│  │  7. View Dashboard with Savings                         │ │
│  │                                                          │ │
│  └──────────────────────────────────────────────────────────┘ │
│                                                                 │
│  (Can upload more bills and repeat from step 1)               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔐 Authentication Flow

```
┌──────────────────────────────────────────────────────────────┐
│              Authentication Flow                             │
│                                                              │
│  REGISTRATION:                                              │
│                                                              │
│  User inputs ──→ [Email, Password, Name]                   │
│      ↓                                                       │
│  Validate ──→ Zod Schema (email, password length)           │
│      ↓                                                       │
│  Check existing? ──→ Query database                         │
│      ↓                                                       │
│  Hash password ──→ bcrypt (10 rounds)                       │
│      ↓                                                       │
│  Store user ──→ PostgreSQL                                  │
│      ↓                                                       │
│  Generate JWT ──→ Sign with JWT_SECRET                      │
│      ↓                                                       │
│  Return token ──→ Store in localStorage                     │
│      ↓                                                       │
│  Redirect ──→ Dashboard                                     │
│                                                              │
│  ──────────────────────────────────────────────────────────  │
│                                                              │
│  LOGIN:                                                      │
│                                                              │
│  User inputs ──→ [Email, Password]                          │
│      ↓                                                       │
│  Find user ──→ Query by email                               │
│      ↓                                                       │
│  Compare password ──→ bcrypt.compare()                      │
│      ↓                                                       │
│  Match? ──→ No? → Error                                     │
│      ↓ Yes                                                   │
│  Generate JWT ──→ Sign with expiry (7 days)                │
│      ↓                                                       │
│  Return token ──→ Store in localStorage                     │
│      ↓                                                       │
│  Redirect ──→ Dashboard                                     │
│                                                              │
│  ──────────────────────────────────────────────────────────  │
│                                                              │
│  TOKEN REFRESH:                                             │
│                                                              │
│  Expired? ──→ Send old token to /auth/refresh               │
│      ↓                                                       │
│  Decode ──→ Extract userId (even if expired)                │
│      ↓                                                       │
│  Generate new ──→ New token (7 days)                        │
│      ↓                                                       │
│  Return ──→ Update localStorage                             │
│      ↓                                                       │
│  Continue ──→ API calls with new token                      │
│                                                              │
│  ──────────────────────────────────────────────────────────  │
│                                                              │
│  PROTECTED ROUTES:                                          │
│                                                              │
│  API request ──→ Headers: { Authorization: Bearer TOKEN }   │
│      ↓                                                       │
│  Middleware ──→ Extract token                               │
│      ↓                                                       │
│  Verify ──→ jwt.verify(token, JWT_SECRET)                   │
│      ↓                                                       │
│  Valid? ──→ No? → 401 Unauthorized                          │
│      ↓ Yes                                                   │
│  Extract userId ──→ Attach to request                       │
│      ↓                                                       │
│  Next ──→ Handler processes request                         │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 📊 Bill Analysis Flowchart

```
┌──────────────────────────────────────────────────────────────┐
│              Bill Analysis Process                           │
│                                                              │
│  Bill Uploaded                                              │
│      ↓                                                       │
│  Extract Data (OCR ready):                                  │
│  - Provider name                                            │
│  - Amount                                                   │
│  - Billing cycle                                            │
│  - Due date                                                 │
│      ↓                                                       │
│  Query Historical Data:                                     │
│  - User's previous bills from same provider                 │
│  - Calculate user's average                                 │
│      ↓                                                       │
│  Query Market Data:                                         │
│  - Provider's avg market price                              │
│  - Provider negotiation tendency                            │
│      ↓                                                       │
│  Calculate Metrics:                                         │
│  ┌────────────────────────────────────────┐                │
│  │ Overpricing % = (current - market) / market             │
│  │ Leverage = high/medium/low based on %                    │
│  │ Potential savings = current - market                     │
│  │ Confidence = 0.65 - 0.85 (ML score)                     │
│  └────────────────────────────────────────┘                │
│      ↓                                                       │
│  Detect Issues:                                             │
│  - above_market_price (> 15%)                               │
│  - significant_price_increase (> 20%)                       │
│  - suspicious_fees                                          │
│      ↓                                                       │
│  Recommend Strategies:                                      │
│  - competitor_pricing (if > 10% above market)               │
│  - loyalty_leverage (if price increased from history)       │
│  - direct_request (if provider willing)                     │
│      ↓                                                       │
│  Store Analysis:                                            │
│  BillAnalysis record created                                │
│      ↓                                                       │
│  Present to User:                                           │
│  Dashboard shows analysis with:                             │
│  - Current vs market vs history                             │
│  - Leverage scoring                                         │
│  - Potential savings                                        │
│  - Recommended strategies                                   │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 💬 Negotiation Strategy Selector

```
┌──────────────────────────────────────────────────────────────┐
│          Negotiation Strategy Selection                      │
│                                                              │
│  Four Available Strategies:                                 │
│                                                              │
│  1. COMPETITOR PRICING                                      │
│     When: Price > 10-15% above market                       │
│     Message: "Other providers offer better rates"           │
│     Tone: Direct, fact-based                                │
│     Success: Medium-High (provider can match)               │
│                                                              │
│  2. LOYALTY LEVERAGE                                        │
│     When: Long-term customer with good history              │
│     Message: "I've been with you for X years"               │
│     Tone: Emotional, partnership focus                      │
│     Success: Medium (appeals to retention)                  │
│                                                              │
│  3. CANCELLATION THREAT                                     │
│     When: Customer approved and highly motivated             │
│     Message: "I need to switch if rates don't improve"      │
│     Tone: Firm but professional                             │
│     Success: High (serious incentive to keep)               │
│                                                              │
│  4. DIRECT REQUEST                                          │
│     When: Willing provider or simple negotiation             │
│     Message: "Can we discuss bringing down my rate?"        │
│     Tone: Polite, straightforward                           │
│     Success: Low-Medium (depends on provider)               │
│                                                              │
│  ──────────────────────────────────────────────────────────  │
│                                                              │
│  AI generates message based on:                             │
│  - Selected strategy                                         │
│  - Bill amount                                              │
│  - Market price                                             │
│  - User history                                             │
│  - Provider info                                            │
│                                                              │
│  User reviews and approves before sending                    │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 💰 Success Fee Model

```
┌──────────────────────────────────────────────────────────────┐
│            Success Fee Calculation Flow                      │
│                                                              │
│  Original Bill: $100/month                                  │
│      ↓                                                       │
│  Negotiation Successful!                                    │
│      ↓                                                       │
│  New Bill: $80/month                                        │
│      ↓                                                       │
│  User saves: $20/month = $240/year                          │
│      ↓                                                       │
│  Success Fee (30%):                                         │
│  ┌─────────────────────────────────────┐                    │
│  │ Fee = $20 × 30% = $6/month          │                    │
│  │ Annual = $6 × 12 = $72/year         │                    │
│  │                                      │                    │
│  │ User Net: $20 - $6 = $14/month      │                    │
│  │ User Annual: $20 - $6 = $228/year   │                    │
│  └─────────────────────────────────────┘                    │
│      ↓                                                       │
│  Charge Model:                                              │
│  - Only charge AFTER savings confirmed                      │
│  - Range: 25-35% (configurable)                             │
│  - Transparent to user                                      │
│  - One-time charge per negotiation                          │
│      ↓                                                       │
│  Payment Flow:                                              │
│  1. Negotiation succeeds                                    │
│  2. User confirms new amount                                │
│  3. System calculates fee                                   │
│  4. Charge via Stripe                                       │
│  5. Log payment                                             │
│                                                              │
│  Advantages:                                                │
│  ✓ Aligned incentives (we win when user wins)               │
│  ✓ Fair pricing (proportional to value)                     │
│  ✓ Transparent (calculated upfront)                         │
│  ✓ Ethical (no fee if no savings)                           │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 📁 Data Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│ USER ACTIONS → DATA FLOW → DATABASE STORAGE                │
│                                                             │
│                                                             │
│ 1. User Signs Up                                           │
│    User ──POST register──> Auth Handler ──create──> User  │
│                                                 table      │
│                                                             │
│ 2. User Logs In                                            │
│    User ──POST login──> Auth Handler ──query──> User      │
│                    ──bcrypt.compare──> Generate JWT        │
│                                                             │
│ 3. Upload Bill                                             │
│    Bill ──POST──> Bill Handler ──save──> Bill table       │
│         ──trigger──> Analysis Service ──analyze──>        │
│                                        BillAnalysis       │
│                                        table               │
│                                                             │
│ 4. View Analysis                                           │
│    GET ──> Bill Handler ──join──> Bill + Analysis         │
│                      ──return──> Dashboard displays       │
│                                                             │
│ 5. Create Negotiation                                      │
│    POST ──> Negotiation Handler ──save──> Negotiation    │
│                              ──generate message──>         │
│                              NegotiationMessage           │
│                                                             │
│ 6. Approve Negotiation                                     │
│    POST approve ──> Update status ──save──> Message sent  │
│                            ──log──> AuditLog             │
│                                                             │
│ 7. Receive Response                                        │
│    Provider response ──> Create message ──save──>         │
│                         NegotiationMessage                 │
│                                                             │
│ 8. Confirm Savings                                         │
│    User input ──> NegotiationResult ──save──>            │
│                        ──calculate fee──>                  │
│                        ──charge via Stripe──> Payment      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 📱 Frontend Component Structure

```
                    <App>
                      │
        ┌─────────────┼─────────────┐
        │             │             │
       <BrowserRouter>            │
        │      │                   │
        ├─ <Routes>                │
        │      │                   │
        │  ┌───┴─────────────────┐ │
        │  │   Landing Page      │ │
        │  │   Login Page        │ │
        │  │   Register Page     │ │
        │  │   ProtectedRoute    │ │
        │  │   └─ Dashboard      │ │
        │  │      ├─ Overview    │ │
        │  │      ├─ Bills Tab   │ │
        │  │      ├─ Negotiation │ │
        │  │      └─ Settings    │ │
        │  └─────────────────────┘ │
        │                           │
        │    Zustand Stores:        │
        │    - authStore            │
        │    - billsStore           │
        │                           │
        │    Services:              │
        │    - apiClient            │
        │    - store hooks          │
        │                           │
        └─ styles (Tailwind CSS)    │
                                    │
```

---

## 🎯 Key Decision Points

```
User Flow Decision Tree:

User Visits Site
    ├─ Has Account?
    │   ├─ Yes → Login → Dashboard
    │   └─ No → Register → Dashboard
    │
Dashboard
    ├─ Premium?
    │   ├─ Yes → Unlimited uploads
    │   └─ No → Limited features
    │
Upload Bill
    ├─ OCR Parse Success?
    │   ├─ Yes → Analyze
    │   └─ No → Manual entry
    │
Analysis Result
    ├─ Good Opportunity (Leverage = high)?
    │   ├─ Yes → Recommend negotiation
    │   └─ No → Archive for later
    │
Create Negotiation
    ├─ Provider Willing?
    │   ├─ Yes → Use friendly tone
    │   └─ No → Use cancellation threat
    │
Send Message
    ├─ Provider Responds?
    │   ├─ Yes → Follow up
    │   └─ No → Wait or escalate
    │
Success?
    ├─ Yes → Charge Fee → Update savings
    └─ No → Log as failed attempt
```

---

This visual guide helps you understand the complete flow of the BillSavvy AI system!
