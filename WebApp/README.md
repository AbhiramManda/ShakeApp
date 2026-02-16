# Earthquake Web App

A full-stack web application for viewing real-time earthquake data, built with React (frontend) and Node.js/Express (backend).

## Features

- 📱 **Real-time Earthquake Data**: Fetches latest earthquake data from USGS API
- 📋 **Earthquake List**: View recent earthquakes with magnitude, location, and time
- 🔍 **Detailed View**: Click on any earthquake to see comprehensive details
- 🎨 **Modern UI**: Clean, responsive design matching mobile app aesthetics
- ⚡ **Fast Performance**: Optimized API calls and efficient rendering

## Project Structure

```
WebApp/
├── client/                 # React Frontend
│   ├── package.json
│   ├── public/
│   └── src/
│       ├── components/     # Reusable components
│       ├── pages/          # Page components
│       ├── services/       # API service layer
│       └── App.jsx         # Main app component
│
├── server/                 # Express Backend
│   ├── package.json
│   ├── server.js          # Server entry point
│   ├── routes/            # API routes
│   ├── controllers/       # Request handlers
│   ├── services/          # Business logic
│   ├── models/            # Data models
│   └── config/            # Configuration files
│
├── database/              # Database schema
│   └── schema.sql
│
└── README.md
```

## Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- Internet connection (for USGS API)

## Installation

### 1. Install Server Dependencies

```bash
cd server
npm install
```

### 2. Install Client Dependencies

```bash
cd ../client
npm install
```

## Running the Application

### Option 1: Using Docker (Recommended)

#### Quick Start with Docker

```bash
# Production mode
docker-compose up -d

# Development mode with hot reload
docker-compose -f docker-compose.dev.yml up
```

The app will be available at `http://localhost:3000`

For more Docker commands, see [DOCKER.md](./DOCKER.md) or use the Makefile:

```bash
make help      # Show all available commands
make up        # Start in production
make dev       # Start in development
make logs      # View logs
make down      # Stop services
```

### Option 2: Manual Setup

#### Development Mode

**Start the Backend Server:**

```bash
cd server
npm install
npm run dev
```

The server will start on `http://localhost:3001`

**Start the Frontend Client:**

In a new terminal:

```bash
cd client
npm install
npm start
```

The client will start on `http://localhost:3000` and automatically open in your browser.

#### Production Mode

**Build the Frontend:**

```bash
cd client
npm install
npm run build
```

This creates an optimized production build in the `build` folder.

**Start Production Server:**

```bash
cd server
npm install
npm start
```

## API Endpoints

### Health Check
```
GET /api/health
```

### Get Earthquakes
```
GET /api/earthquakes?limit=20
```

**Query Parameters:**
- `limit` (optional): Number of earthquakes to return (default: 20)

### Get Earthquake by ID
```
GET /api/earthquakes/:id
```

## Environment Variables

Create a `.env` file in the `server` directory:

```env
PORT=3001
NODE_ENV=development
```

## Features Matching Mobile Apps

✅ List view with earthquake cards  
✅ Detail view with comprehensive information  
✅ Magnitude display with visual badges  
✅ Location and time information  
✅ Coordinates and depth display  
✅ Links to USGS for more information  
✅ Loading states and error handling  
✅ Responsive design for all screen sizes  

## Technology Stack

### Frontend
- **React 18**: UI library
- **React Router**: Navigation
- **Axios**: HTTP client
- **CSS3**: Styling

### Backend
- **Node.js**: Runtime environment
- **Express**: Web framework
- **Axios**: HTTP client for USGS API
- **CORS**: Cross-origin resource sharing

## Development

### Project Scripts

#### Client
- `npm start`: Start development server
- `npm build`: Build for production
- `npm test`: Run tests

#### Server
- `npm start`: Start production server
- `npm run dev`: Start development server with nodemon

## Troubleshooting

### Port Already in Use
If port 3000 or 3001 is already in use:
- Change port in `client/package.json` (for React)
- Change `PORT` in `server/.env` (for Express)

### API Connection Issues
- Verify internet connection
- Check USGS API status: https://earthquake.usgs.gov/fdsnws/event/1/query?format=geojson&limit=1
- Check server logs for error messages

### CORS Errors
- Ensure backend server is running
- Check CORS configuration in `server.js`

## Future Enhancements

- [ ] Add database for caching earthquake data
- [ ] Implement search and filter functionality
- [ ] Add map visualization
- [ ] Add push notifications for significant earthquakes
- [ ] Implement user preferences
- [ ] Add offline support with service workers

## License

This project is part of the Earthquake App suite.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
