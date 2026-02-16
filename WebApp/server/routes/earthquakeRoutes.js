const express = require('express');
const router = express.Router();
const earthquakeController = require('../controllers/earthquakeController');

// Get list of earthquakes
router.get('/', earthquakeController.getEarthquakes);

// Get single earthquake by ID
router.get('/:id', earthquakeController.getEarthquakeById);

module.exports = router;
