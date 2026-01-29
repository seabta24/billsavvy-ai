# API Documentation - BillSavvy AI

Complete REST API reference for BillSavvy AI backend.

## Base URL

```
http://localhost:5000/api
```

## Authentication

All protected endpoints require JWT token in Authorization header:

```
Authorization: Bearer <your-jwt-token>
```

Tokens expire in 7 days. Use refresh endpoint to get new token.

---

## Auth Endpoints

### Register New User

```
POST /auth/register
```

**Request:**
```json
{
  "email": "user@example.com",
  "password": "securepassword123",
  "firstName": "John",
  "lastName": "Doe"
}
```

**Response:** (201 Created)
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe"
  },
  "token": "eyJhbGciOiJIUzI1NiIs..."
}
```

---

### Login

```
POST /auth/login
```

**Request:**
```json
{
  "email": "user@example.com",
  "password": "securepassword123"
}
```

**Response:** (200 OK)
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "subscriptionStatus": "free"
  },
  "token": "eyJhbGciOiJIUzI1NiIs..."
}
```

---

### Refresh Token

```
POST /auth/refresh
```

**Request:**
```json
{
  "token": "old-expired-or-valid-token"
}
```

**Response:** (200 OK)
```json
{
  "token": "new-valid-token"
}
```

---

## User Endpoints

All require authentication.

### Get Current User Profile

```
GET /users/me
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "id": "uuid",
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Doe",
  "phone": "+1234567890",
  "subscriptionStatus": "premium",
  "subscriptionStartDate": "2026-01-28T00:00:00Z",
  "subscriptionEndDate": "2026-02-28T00:00:00Z",
  "createdAt": "2026-01-01T00:00:00Z"
}
```

---

### Update User Profile

```
PUT /users/me
Authorization: Bearer <token>
```

**Request:**
```json
{
  "firstName": "John",
  "lastName": "Smith",
  "phone": "+1234567890"
}
```

**Response:** (200 OK)
```json
{
  "id": "uuid",
  "email": "user@example.com",
  "firstName": "John",
  "lastName": "Smith",
  "phone": "+1234567890",
  "subscriptionStatus": "premium"
}
```

---

### Get Subscription Status

```
GET /users/subscription
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "subscriptionStatus": "premium",
  "subscriptionStartDate": "2026-01-28T00:00:00Z",
  "subscriptionEndDate": "2026-02-28T00:00:00Z",
  "stripeCustomerId": "cus_xxx",
  "stripePriceId": "price_xxx"
}
```

---

### Cancel Subscription

```
POST /users/cancel-subscription
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "message": "Subscription cancelled",
  "status": "cancelled"
}
```

---

## Bills Endpoints

All require authentication.

### List User's Bills

```
GET /bills
Authorization: Bearer <token>
```

**Query Parameters:**
- `status` (optional): pending, processing, complete
- `provider` (optional): Provider name filter

**Response:** (200 OK)
```json
[
  {
    "id": "uuid",
    "userId": "uuid",
    "fileName": "electric_bill.pdf",
    "fileUrl": "https://...",
    "providerName": "Electric City",
    "providerCategory": "electric",
    "amount": 145.50,
    "billingCycle": "monthly",
    "dueDate": "2026-02-15T00:00:00Z",
    "analysisStatus": "complete",
    "createdAt": "2026-01-28T00:00:00Z",
    "analysis": {
      "id": "uuid",
      "currentPrice": 145.50,
      "avgMarketPrice": 120,
      "overpricePercentage": 21.25,
      "negotiationLeverage": "high",
      "potentialSavings": 25.50,
      "confidence": 0.85
    }
  }
]
```

---

### Get Bill Details

```
GET /bills/:id
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "id": "uuid",
  "providerName": "Electric City",
  "amount": 145.50,
  "analysis": { ... },
  "negotiations": [
    {
      "id": "uuid",
      "status": "in_progress",
      "strategy": "competitor_pricing",
      "monthlySavings": 20
    }
  ]
}
```

---

### Upload New Bill

```
POST /bills
Authorization: Bearer <token>
Content-Type: application/json
```

**Request:**
```json
{
  "fileName": "electric_bill_jan.pdf",
  "fileUrl": "https://s3.../electric_bill_jan.pdf",
  "providerName": "Electric City",
  "providerCategory": "electric",
  "amount": 145.50,
  "billingCycle": "monthly",
  "dueDate": "2026-02-15",
  "contractTerms": "12-month contract"
}
```

**Response:** (201 Created)
```json
{
  "id": "uuid",
  "userId": "uuid",
  "providerName": "Electric City",
  "amount": 145.50,
  "analysisStatus": "pending"
}
```

---

### Delete Bill

```
DELETE /bills/:id
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "message": "Bill deleted successfully"
}
```

---

## Negotiations Endpoints

All require authentication.

### List Negotiations

```
GET /negotiations
Authorization: Bearer <token>
```

**Query Parameters:**
- `status` (optional): initiated, in_progress, completed, failed
- `billId` (optional): Filter by bill ID

**Response:** (200 OK)
```json
[
  {
    "id": "uuid",
    "userId": "uuid",
    "billId": "uuid",
    "strategy": "competitor_pricing",
    "status": "in_progress",
    "approvalStatus": "approved",
    "originalPrice": 145.50,
    "monthlySavings": 25.50,
    "createdAt": "2026-01-28T00:00:00Z"
  }
]
```

---

### Get Negotiation Details

```
GET /negotiations/:id
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "id": "uuid",
  "userId": "uuid",
  "billId": "uuid",
  "strategy": "competitor_pricing",
  "status": "in_progress",
  "approvalStatus": "approved",
  "originalPrice": 145.50,
  "negotiatedPrice": 120,
  "monthlySavings": 25.50,
  "messages": [
    {
      "id": "uuid",
      "role": "ai_generated",
      "content": "Dear provider...",
      "messageType": "initial_offer",
      "deliveryStatus": "sent",
      "sentAt": "2026-01-28T10:00:00Z"
    }
  ],
  "results": {
    "outcome": "success",
    "finalPrice": 120,
    "userConfirmed": true
  }
}
```

---

### Create Negotiation (Pending Approval)

```
POST /negotiations
Authorization: Bearer <token>
```

**Request:**
```json
{
  "billId": "uuid",
  "strategy": "competitor_pricing",
  "contactMethod": "email"
}
```

**Response:** (201 Created)
```json
{
  "id": "uuid",
  "billId": "uuid",
  "strategy": "competitor_pricing",
  "status": "initiated",
  "approvalStatus": "pending",
  "pendingApproval": true,
  "draftMessage": "Dear provider, I noticed your rates are 20% above market..."
}
```

---

### Approve Negotiation & Send

```
POST /negotiations/:id/approve
Authorization: Bearer <token>
```

**Request (Optional):**
```json
{
  "customMessage": "Dear provider, I would like to discuss my bill..."
}
```

**Response:** (200 OK)
```json
{
  "message": "Negotiation approved and sent to provider",
  "status": "in_progress"
}
```

---

### Reject Negotiation

```
POST /negotiations/:id/reject
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "message": "Negotiation rejected"
}
```

---

## Payments Endpoints

All require authentication.

### Get Payment History

```
GET /payments/history
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
[
  {
    "id": "uuid",
    "userId": "uuid",
    "stripePaymentId": "pi_xxx",
    "amount": 4.99,
    "currency": "USD",
    "paymentType": "subscription",
    "status": "completed",
    "createdAt": "2026-01-28T00:00:00Z",
    "completedAt": "2026-01-28T00:00:00Z"
  }
]
```

---

### Get Subscription Portal URL

```
GET /payments/subscription-portal
Authorization: Bearer <token>
```

**Response:** (200 OK)
```json
{
  "portalUrl": "https://billing.stripe.com/account?customer=cus_xxx"
}
```

---

### Calculate Success Fee

```
POST /payments/calculate-fee
Authorization: Bearer <token>
```

**Request:**
```json
{
  "monthlySavings": 25.50,
  "yearlySavings": 306
}
```

**Response:** (200 OK)
```json
{
  "monthlySavings": 25.50,
  "yearlySavings": 306,
  "successFeePercent": 30,
  "successFeeAmount": 7.65,
  "userNetSavings": 17.85
}
```

---

### Charge Success Fee

```
POST /payments/charge-success-fee
Authorization: Bearer <token>
```

**Request:**
```json
{
  "negotiationId": "uuid",
  "amount": 7.65
}
```

**Response:** (200 OK)
```json
{
  "message": "Success fee charged",
  "payment": {
    "id": "uuid",
    "amount": 7.65,
    "status": "completed"
  }
}
```

---

## Error Responses

All errors follow this format:

```json
{
  "error": "Error message here",
  "details": "Additional details (optional)",
  "timestamp": "2026-01-28T10:00:00Z"
}
```

### HTTP Status Codes

| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request - Invalid input |
| 401 | Unauthorized - Missing/invalid token |
| 404 | Not Found - Resource doesn't exist |
| 500 | Server Error |

### Common Errors

**Invalid credentials:**
```json
{
  "error": "Invalid email or password"
}
```

**Missing token:**
```json
{
  "error": "Missing or invalid authorization header"
}
```

**Validation error:**
```json
{
  "error": "Validation error",
  "details": [
    {
      "message": "String must contain at least 8 character(s)",
      "path": ["password"]
    }
  ]
}
```

---

## Rate Limiting

Currently no rate limiting. Recommended for production:
- 100 requests per minute per IP
- 1000 requests per hour per user
- 10 concurrent connections

---

## Testing Endpoints

Use tools like:
- **Thunder Client** (VS Code extension)
- **Postman** (Desktop/Web)
- **curl** (Command line)

### Example: Login with curl

```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"demo@billsavvy.ai","password":"password123"}'
```

### Example: Get profile with curl

```bash
curl -X GET http://localhost:5000/api/users/me \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

## Webhooks (Future)

- `negotiation.started`
- `negotiation.completed`
- `negotiation.succeeded`
- `payment.completed`
- `subscription.started`
- `subscription.cancelled`

---

## Support

For API issues:
1. Check error message and HTTP status
2. Verify token is valid and not expired
3. Check request format matches documentation
4. Review server logs for details
5. Create GitHub issue with example request

