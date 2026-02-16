# Quick Start Guide

## 🚀 Get Started - Choose Your Method

### Method 1: Docker (Easiest) 🐳

**One command to rule them all:**

```bash
cd WebApp
docker-compose up -d
```

That's it! The app will be available at `http://localhost:3000`

**Useful Docker commands:**
```bash
# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Restart services
docker-compose restart

# Development mode with hot reload
docker-compose -f docker-compose.dev.yml up
```

**Or use the Makefile:**
```bash
make up      # Start services
make logs    # View logs
make down    # Stop services
make dev     # Development mode
make help    # See all commands
```

### Method 2: Manual Setup

#### Step 1: Install Dependencies

**Backend:**
```bash
cd WebApp/server
npm install
```

**Frontend:**
```bash
cd WebApp/client
npm install
```

#### Step 2: Start the Backend Server

```bash
cd WebApp/server
npm start
# or for development with auto-reload:
npm run dev
```

Server will run on: `http://localhost:3001`

#### Step 3: Start the Frontend Client

Open a **new terminal**:

```bash
cd WebApp/client
npm start
```

Client will run on: `http://localhost:3000` (opens automatically)

## ✅ That's It!

The app should now be running. You'll see:
- **Homepage**: List of recent earthquakes
- **Click any earthquake**: View detailed information
- **Back button**: Return to the list

## 🧪 Test the API

You can test the backend API directly:

```bash
# Health check
curl http://localhost:3001/api/health

# Get earthquakes
curl http://localhost:3001/api/earthquakes?limit=5
```

## 📱 Features

✅ Same UI and features as mobile apps  
✅ Responsive design  
✅ Real-time earthquake data  
✅ Detailed earthquake information  
✅ Loading states and error handling  

## 🐛 Troubleshooting

**Port already in use?**
- Change `PORT` in `server/.env` (default: 3001)
- React uses port 3000 by default

**Can't connect to API?**
- Make sure backend server is running
- Check internet connection
- Verify USGS API is accessible

**Dependencies not installing?**
- Make sure you have Node.js installed (`node --version`)
- Try deleting `node_modules` and `package-lock.json`, then `npm install` again
