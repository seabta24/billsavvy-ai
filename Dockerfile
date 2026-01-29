# Backend
FROM node:18-alpine AS backend-builder

WORKDIR /app/backend
COPY apps/backend/package*.json ./
RUN npm ci

COPY apps/backend/tsconfig.json ./
COPY apps/backend/src ./src
RUN npm run build

# Frontend
FROM node:18-alpine AS frontend-builder

WORKDIR /app/frontend
COPY apps/frontend/package*.json ./
RUN npm ci

COPY apps/frontend/tsconfig*.json ./
COPY apps/frontend/vite.config.ts ./
COPY apps/frontend/tailwind.config.js ./
COPY apps/frontend/postcss.config.js ./
COPY apps/frontend/src ./src
COPY apps/frontend/index.html ./
COPY database ../database

RUN npm run build

# Final image
FROM node:18-alpine

WORKDIR /app

# Install dumb-init for proper signal handling
RUN apk add --no-cache dumb-init

# Copy backend
COPY --from=backend-builder /app/backend/dist ./backend/dist
COPY --from=backend-builder /app/backend/node_modules ./backend/node_modules
COPY --from=backend-builder /app/backend/package*.json ./backend/
COPY database ./database

# Copy frontend build
COPY --from=frontend-builder /app/frontend/dist ./frontend/dist

# Copy Prisma
COPY apps/backend/node_modules/.prisma ./backend/node_modules/.prisma

ENV NODE_ENV=production
EXPOSE 5000

ENTRYPOINT ["/usr/sbin/dumb-init", "--"]
CMD ["node", "backend/dist/index.js"]
