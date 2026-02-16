import axios from 'axios';

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:3001/api';

const earthquakeService = {
  // Get list of earthquakes
  getEarthquakes: async (limit = 20) => {
    try {
      const response = await axios.get(`${API_BASE_URL}/earthquakes`, {
        params: { limit }
      });
      return response.data;
    } catch (error) {
      console.error('Error fetching earthquakes:', error);
      throw error;
    }
  },

  // Get single earthquake by ID
  getEarthquakeById: async (id) => {
    try {
      const response = await axios.get(`${API_BASE_URL}/earthquakes/${id}`);
      return response.data;
    } catch (error) {
      console.error('Error fetching earthquake:', error);
      throw error;
    }
  }
};

export default earthquakeService;
