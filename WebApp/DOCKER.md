# Docker Guide for Earthquake Web App

This guide explains how to run the Earthquake Web App using Docker.

## Prerequisites

- Docker (version 20.10 or higher)
- Docker Compose (version 2.0 or higher)

## Quick Start

### Production Mode

Run the entire application with a single command:

```bash
docker-compose up -d
```

This will:
- Build both frontend and backend images
- Start both containers
- Make the app available at `http://localhost:3000`

### Development Mode

For development with hot reload:

```bash
docker-compose -f docker-compose.dev.yml up
```

## Available Services

### Backend API
- **URL**: `http://localhost:3001`
- **Health Check**: `http://localhost:3001/api/health`
- **API Docs**: `http://localhost:3001/`

### Frontend App
- **URL**: `http://localhost:3000`
- **Health Check**: `http://localhost:3000/health`

## Docker Commands

### Build Images

```bash
# Build all services
docker-compose build

# Build specific service
docker-compose build backend
docker-compose build frontend
```

### Start Services

```bash
# Start in detached mode (background)
docker-compose up -d

# Start with logs visible
docker-compose up

# Start specific service
docker-compose up backend
```

### Stop Services

```bash
# Stop all services
docker-compose down

# Stop and remove volumes
docker-compose down -v
```

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
```

### Restart Services

```bash
# Restart all services
docker-compose restart

# Restart specific service
docker-compose restart backend
```

### Check Status

```bash
# View running containers
docker-compose ps

# View container health
docker ps
```

## Individual Container Management

### Build Individual Images

```bash
# Backend
cd server
docker build -t earthquake-backend .

# Frontend
cd client
docker build -t earthquake-frontend .
```

### Run Individual Containers

```bash
# Backend
docker run -d -p 3001:3001 --name earthquake-backend earthquake-backend

# Frontend
docker run -d -p 3000:80 --name earthquake-frontend earthquake-frontend
```

## Environment Variables

### Backend Environment Variables

Create a `.env` file in the `server` directory or set environment variables:

```env
PORT=3001
NODE_ENV=production
```

### Frontend Environment Variables

Set via docker-compose.yml or environment:

```env
REACT_APP_API_URL=http://localhost:3001/api
```

## Troubleshooting

### Port Already in Use

If ports 3000 or 3001 are already in use, modify `docker-compose.yml`:

```yaml
ports:
  - "3002:3001"  # Change host port
```

### Container Won't Start

1. Check logs:
   ```bash
   docker-compose logs backend
   docker-compose logs frontend
   ```

2. Rebuild images:
   ```bash
   docker-compose build --no-cache
   ```

3. Remove old containers:
   ```bash
   docker-compose down
   docker system prune -f
   ```

### Network Issues

If containers can't communicate:

```bash
# Recreate network
docker network prune
docker-compose up -d
```

### Permission Issues (Linux)

If you encounter permission issues:

```bash
# Add your user to docker group
sudo usermod -aG docker $USER
# Log out and log back in
```

## Development Workflow

### With Hot Reload

1. Start development containers:
   ```bash
   docker-compose -f docker-compose.dev.yml up
   ```

2. Make changes to code (files are mounted as volumes)

3. Changes will automatically reload

### Without Docker (Local Development)

For faster development, you can run services locally:

```bash
# Terminal 1 - Backend
cd server
npm install
npm run dev

# Terminal 2 - Frontend
cd client
npm install
npm start
```

## Production Deployment

### Build for Production

```bash
# Build optimized images
docker-compose -f docker-compose.yml build

# Tag for registry (optional)
docker tag earthquake-backend your-registry/earthquake-backend:latest
docker tag earthquake-frontend your-registry/earthquake-frontend:latest
```

### Push to Registry

```bash
docker push your-registry/earthquake-backend:latest
docker push your-registry/earthquake-frontend:latest
```

### Deploy

```bash
# On production server
docker-compose pull
docker-compose up -d
```

## Health Checks

Both services include health checks:

- **Backend**: Checks `/api/health` endpoint
- **Frontend**: Checks `/health` endpoint

View health status:

```bash
docker ps  # Shows health status
docker inspect <container-name> | grep Health
```

## Resource Limits

To set resource limits, modify `docker-compose.yml`:

```yaml
services:
  backend:
    deploy:
      resources:
        limits:
          cpus: '0.5'
          memory: 512M
        reservations:
          cpus: '0.25'
          memory: 256M
```

## Cleanup

Remove all containers, networks, and volumes:

```bash
# Stop and remove containers
docker-compose down -v

# Remove unused images
docker image prune -a

# Full cleanup (careful!)
docker system prune -a --volumes
```

## Best Practices

1. **Use .dockerignore**: Reduces build context size
2. **Multi-stage builds**: Frontend uses multi-stage for smaller images
3. **Health checks**: Monitor container health
4. **Environment variables**: Use .env files for configuration
5. **Volume mounts**: Use volumes for development, not production
6. **Resource limits**: Set appropriate limits for production

## Additional Resources

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Node.js Docker Best Practices](https://github.com/nodejs/docker-node/blob/main/docs/BestPractices.md)
