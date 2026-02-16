const usgsService = require('../services/usgsService');

const earthquakeController = {
  // Get list of earthquakes
  getEarthquakes: async (req, res, next) => {
    try {
      const limit = parseInt(req.query.limit) || 20;
      const earthquakes = await usgsService.fetchEarthquakes(limit);
      res.json(earthquakes);
    } catch (error) {
      console.error('Error in getEarthquakes:', error);
      next(error);
    }
  },

  // Get single earthquake by ID
  getEarthquakeById: async (req, res, next) => {
    try {
      const { id } = req.params;
      const earthquake = await usgsService.fetchEarthquakeById(id);
      
      if (!earthquake) {
        return res.status(404).json({
          error: {
            message: 'Earthquake not found',
            status: 404
          }
        });
      }
      
      res.json(earthquake);
    } catch (error) {
      console.error('Error in getEarthquakeById:', error);
      next(error);
    }
  }
};

module.exports = earthquakeController;
