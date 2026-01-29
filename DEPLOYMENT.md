# Deployment Guide

Guide for deploying BillSavvy AI to production.

## Deployment Options

Choose one of the following:

## Option 1: Railway.app (Recommended for Beginners)

### Setup

1. **Create Railway Account**
   - Go to railway.app
   - Sign up with GitHub account
   - Authorize the app

2. **Create New Project**
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Authorize GitHub access
   - Select billsavvy-ai repository

3. **Add Database**
   - In Railway dashboard, click "Add Service"
   - Select "PostgreSQL"
   - Railway automatically links to your app

4. **Configure Environment Variables**
   ```
   NODE_ENV=production
   PORT=5000
   JWT_SECRET=<generate-random-string>
   STRIPE_SECRET_KEY=<your-stripe-key>
   OPENAI_API_KEY=<your-openai-key>
   FRONTEND_URL=https://your-domain.com
   ```

5. **Deploy**
   - Railway automatically deploys on git push
   - Watch deployment logs in dashboard

### Cost
- Starter: Free tier with 500 hours/month
- Pro: Pay-as-you-go (~$5-20/month for small apps)

---

## Option 2: Vercel (Frontend) + Railway/Heroku (Backend)

### Frontend on Vercel

```bash
# Install Vercel CLI
npm install -g vercel

# Deploy frontend
cd apps/frontend
vercel

# Follow prompts, select Framework = Vite
# Update .env with backend URL after deployment
```

### Backend on Railway/Heroku

Follow Railway setup above or:

```bash
# Using Heroku
cd apps/backend
heroku create billsavvy-api
heroku addons:create heroku-postgresql:hobby-dev
git push heroku main
```

---

## Option 3: Docker + AWS/DigitalOcean

### Prerequisites
- Docker installed
- AWS or DigitalOcean account
- Domain name (optional)

### Build Docker Image

```bash
# Build image
docker build -t billsavvy:latest .

# Test locally
docker-compose up -d

# Verify at http://localhost:5000
```

### Push to Registry

```bash
# Login to Docker Hub
docker login

# Tag image
docker tag billsavvy:latest your-username/billsavvy:latest

# Push
docker push your-username/billsavvy:latest
```

### Deploy to AWS ECS

1. Create ECR repository
2. Push image to ECR
3. Create ECS cluster
4. Create task definition
5. Create service and load balancer
6. Configure RDS PostgreSQL
7. Update security groups

### Deploy to DigitalOcean App Platform

1. Connect GitHub repository
2. Configure build command
3. Set environment variables
4. Create PostgreSQL database
5. Deploy

---

## Environment Variables for Production

```bash
# Server
NODE_ENV=production
PORT=5000

# Database - use production PostgreSQL (managed service)
DATABASE_URL="postgresql://user:password@prod-db-host:5432/billsavvy"

# Auth - generate strong random string
JWT_SECRET="<64-char-random-string>"

# Frontend
FRONTEND_URL="https://yourdomain.com"

# Stripe
STRIPE_SECRET_KEY="sk_live_..."
STRIPE_PUBLISHABLE_KEY="pk_live_..."
STRIPE_WEBHOOK_SECRET="whsec_..."

# OpenAI
OPENAI_API_KEY="sk-..."
OPENAI_MODEL="gpt-3.5-turbo"

# AWS S3 (for bill uploads)
AWS_REGION="us-east-1"
AWS_ACCESS_KEY_ID="..."
AWS_SECRET_ACCESS_KEY="..."
AWS_S3_BUCKET="billsavvy-prod"

# SendGrid (for emails)
SENDGRID_API_KEY="SG...."
EMAIL_FROM="noreply@billsavvy.ai"
```

## Database Migration

```bash
# Connect to production database
DATABASE_URL="your-prod-db-url" npx prisma migrate deploy

# Or push schema
DATABASE_URL="your-prod-db-url" npx prisma db push

# Seed initial data (optional)
DATABASE_URL="your-prod-db-url" npm run db:seed
```

## SSL Certificate

### Using Railway/Vercel
- Automatically provides free SSL with Railway domain
- Can add custom domain with free SSL

### Using Custom Domain
- Use Let's Encrypt (free)
- Railway/Vercel handle automatically
- Or purchase SSL certificate from provider

## Monitoring & Logging

### Railway
- Built-in monitoring dashboard
- View logs in real-time
- Set up alerts

### CloudWatch (AWS)
```bash
# View logs
aws logs tail /ecs/billsavvy --follow
```

### Sentry (Error Tracking)
```typescript
// Add to backend
import * as Sentry from "@sentry/node";

Sentry.init({
  dsn: process.env.SENTRY_DSN,
});
```

## Backup Strategy

### Database Backups
- Railway: Automatic daily backups
- AWS RDS: Automated backups (7 days retention)
- Manual: `pg_dump` to S3

```bash
# Manual backup
pg_dump $DATABASE_URL > backup.sql

# Restore
psql $DATABASE_URL < backup.sql
```

### File Backups
- Use S3 versioning
- Enable cross-region replication
- Regular exports

## Performance Optimization

### Database
- Add indexes to frequently queried fields
- Use connection pooling
- Monitor slow queries

### API
```typescript
// Enable compression
import compression from 'compression';
app.use(compression());

// Cache headers
app.use((req, res, next) => {
  res.set('Cache-Control', 'public, max-age=3600');
  next();
});
```

### Frontend
- Enable code splitting
- Lazy load routes
- Optimize images
- Use CDN for static files

## Security Checklist

- [ ] Environment variables secured
- [ ] CORS configured properly
- [ ] HTTPS enforced
- [ ] Rate limiting enabled
- [ ] Input validation on all endpoints
- [ ] SQL injection prevention (Prisma ORM)
- [ ] XSS protection headers
- [ ] CSRF tokens for forms
- [ ] Regular security audits
- [ ] Backup & disaster recovery plan
- [ ] Monitoring & alerting configured
- [ ] Log retention policy set

## CI/CD Pipeline

### GitHub Actions Example

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: 18
      
      - name: Install dependencies
        run: npm ci
      
      - name: Run tests
        run: npm test
      
      - name: Build
        run: npm run build
      
      - name: Deploy
        run: |
          # Deploy script
          vercel --prod
```

## Scaling Considerations

### As User Base Grows

1. **Database**
   - Upgrade PostgreSQL instance
   - Add read replicas
   - Consider sharding strategy

2. **API**
   - Load balance across instances
   - Cache frequently accessed data
   - Implement queue system (Bull/RabbitMQ)

3. **Frontend**
   - Use CDN globally
   - Optimize bundle size
   - Implement service workers

4. **Background Jobs**
   - Use job queue for negotiations
   - Schedule periodic tasks
   - Process emails asynchronously

## Troubleshooting Deployments

### Build Fails
```bash
# Check buildpack
railway logs --service=build

# Clear cache
# Redeploy from Railway dashboard
```

### Database Connection Error
```bash
# Verify connection string
echo $DATABASE_URL

# Check security group/firewall rules
# Ensure IP whitelist is configured
```

### Memory Issues
```bash
# Increase memory allocation
# Monitor via top/ps commands

# Optimize Node app
NODE_OPTIONS="--max-old-space-size=512"
```

### High Latency
```bash
# Check database response time
# Monitor API endpoints
# Review slow queries: pg_stat_statements
```

## Rollback Plan

```bash
# If deployment fails
git revert <commit-hash>
git push origin main

# Railway will auto-redeploy
# Or manually trigger deployment

# Database rollback
pg_restore -d $DATABASE_URL < backup.sql
```

## Support & Monitoring

- **Railway Logs**: Dashboard → Logs tab
- **Error Tracking**: Integrate Sentry
- **Uptime Monitoring**: Use UptimeRobot
- **Performance**: Use New Relic/DataDog

## Next Steps

1. Choose deployment platform
2. Set up CI/CD pipeline
3. Configure backups
4. Setup monitoring
5. Document runbooks
6. Regular security audits

---

**Remember**: Always test deployments in staging before production! 🚀
