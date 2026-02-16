const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const earthquakeRoutes = require('./routes/earthquakeRoutes');

// Load environment variables
dotenv.config();

const app = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Routes
app.use('/api/earthquakes', earthquakeRoutes);

// Health check endpoint
app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', message: 'Earthquake API is running' });
});

// Root endpoint
app.get('/', (req, res) => {
  res.json({ 
    message: 'Earthquake API Server',
    version: '1.0.0',
    endpoints: {
      health: '/api/health',
      earthquakes: '/api/earthquakes',
      earthquakeById: '/api/earthquakes/:id'
    }
  });
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error('Error:', err);
  res.status(err.status || 500).json({
    error: {
      message: err.message || 'Internal Server Error',
      status: err.status || 500
    }
  });
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({
    error: {
      message: 'Route not found',
      status: 404
    }
  });
});

// Start server
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
  console.log(`Health check: http://localhost:${PORT}/api/health`);
});

module.exports = app;
