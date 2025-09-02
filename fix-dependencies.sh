#!/bin/bash

echo "🧹 Cleaning npm cache..."
npm cache clean --force

echo "🗑️  Removing node_modules and package-lock.json..."
rm -rf node_modules package-lock.json

echo "📦 Installing dependencies..."
npm install --legacy-peer-deps

echo "✅ Dependencies fixed! You can now build Docker images."
echo ""
echo "To build Docker images:"
echo "  Development: docker build -f Dockerfile.dev -t boi-dekho-client:dev ."
echo "  Production: docker build -t boi-dekho-client ."
echo "  Or use Docker Compose: docker-compose --profile dev up --build" 