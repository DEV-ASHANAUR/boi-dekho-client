# Docker Setup for Boi Dekho Client

This project includes Docker configuration for both development and production environments.

## Files Created

- `Dockerfile` - Production build with nginx
- `Dockerfile.dev` - Development build with hot reloading
- `docker-compose.yml` - Multi-service configuration
- `nginx.conf` - Nginx configuration for production
- `.dockerignore` - Optimizes build context

## Quick Start

### Development Mode

```bash
# Start development server with hot reloading
docker-compose --profile dev up --build

# Access at: http://localhost:3000
```

### Production Mode

```bash
# Start production server on port 80
docker-compose --profile prod up --build

# Access at: http://localhost

# Or use custom port 8080
docker-compose --profile prod-custom up --build

# Access at: http://localhost:8080
```

## Commands

### Build and Run

```bash
# Build production image
docker build -t boi-dekho-client .

# Run production container
docker run -p 80:80 boi-dekho-client

# Build development image
docker build -f Dockerfile.dev -t boi-dekho-client:dev .

# Run development container
docker run -p 3000:3000 -v $(pwd):/app boi-dekho-client:dev
```

### Docker Compose

```bash
# Start all services
docker-compose up

# Start specific profile
docker-compose --profile prod up

# Start in background
docker-compose --profile prod up -d

# Stop services
docker-compose down

# View logs
docker-compose logs -f

# Rebuild and start
docker-compose --profile prod up --build
```

## Features

### Production Build

- Multi-stage build for optimized image size
- Nginx server for static file serving
- Gzip compression enabled
- Security headers configured
- React Router support
- Static asset caching

### Development Build

- Hot reloading enabled
- Volume mounting for live code changes
- All dependencies installed
- Development server on port 3000

### Nginx Configuration

- Optimized for React SPA
- Proper routing support
- Security headers
- Gzip compression
- Static asset caching
- Health check endpoint

## Environment Variables

The application will use the following environment variables:

- `NODE_ENV` - Set to 'development' or 'production'

## Ports

- **Development**: 3000
- **Production**: 80 (default) or 8080 (custom)

## Troubleshooting

### Port Already in Use

If port 80 is already in use, use the custom port profile:

```bash
docker-compose --profile prod-custom up --build
```

### Permission Issues

If you get permission errors on port 80, use a higher port:

```bash
docker-compose --profile prod-custom up --build
```

### Build Issues

Clear Docker cache if you encounter build problems:

```bash
docker system prune -a
docker-compose --profile prod up --build --no-cache
```

## Production Deployment

For production deployment, consider:

1. Using a reverse proxy (nginx, traefik)
2. Setting up SSL/TLS certificates
3. Configuring environment variables
4. Setting up monitoring and logging
5. Using Docker volumes for persistent data if needed
