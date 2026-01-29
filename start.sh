#!/bin/bash

# BillSavvy AI - Quick Start Script
# Starts both backend and frontend in development mode

echo "🚀 Starting BillSavvy AI..."
echo ""

# Check if required directories exist
if [ ! -d "apps/backend" ] || [ ! -d "apps/frontend" ]; then
    echo "❌ Directory structure not found!"
    echo "Please run this script from the project root directory."
    exit 1
fi

# Check if dependencies are installed
if [ ! -d "apps/backend/node_modules" ]; then
    echo "📦 Installing backend dependencies..."
    cd apps/backend && npm install && cd ../..
fi

if [ ! -d "apps/frontend/node_modules" ]; then
    echo "📦 Installing frontend dependencies..."
    cd apps/frontend && npm install && cd ../..
fi

echo ""
echo "✅ Starting development servers..."
echo ""
echo "📍 Backend will run on http://localhost:5000"
echo "📍 Frontend will run on http://localhost:5173"
echo ""
echo "Press Ctrl+C to stop servers"
echo ""

# Start backend in background
cd apps/backend
echo "🔄 Starting backend server..."
npm run dev &
BACKEND_PID=$!
cd ../..

# Start frontend in background
cd apps/frontend
echo "🔄 Starting frontend server..."
npm run dev &
FRONTEND_PID=$!
cd ../..

# Keep script running and handle Ctrl+C
trap "kill $BACKEND_PID $FRONTEND_PID" EXIT

# Wait for background processes
wait
