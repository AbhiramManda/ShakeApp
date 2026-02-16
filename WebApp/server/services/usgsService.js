const axios = require('axios');

const USGS_BASE_URL = 'https://earthquake.usgs.gov/fdsnws/event/1';

const usgsService = {
  // Fetch list of earthquakes
  fetchEarthquakes: async (limit = 20) => {
    try {
      const response = await axios.get(`${USGS_BASE_URL}/query`, {
        params: {
          format: 'geojson',
          limit: limit,
          orderby: 'time'
        },
        timeout: 10000
      });
      
      return response.data;
    } catch (error) {
      console.error('Error fetching earthquakes from USGS:', error.message);
      throw new Error('Failed to fetch earthquakes from USGS API');
    }
  },

  // Fetch single earthquake by ID
  fetchEarthquakeById: async (id) => {
    try {
      // First, fetch recent earthquakes and find the one with matching ID
      const response = await axios.get(`${USGS_BASE_URL}/query`, {
        params: {
          format: 'geojson',
          limit: 100, // Increase limit to have better chance of finding the ID
          orderby: 'time'
        },
        timeout: 10000
      });
      
      const earthquakes = response.data.features || [];
      const earthquake = earthquakes.find(eq => eq.id === id);
      
      return earthquake || null;
    } catch (error) {
      console.error('Error fetching earthquake by ID from USGS:', error.message);
      throw new Error('Failed to fetch earthquake from USGS API');
    }
  }
};

module.exports = usgsService;
