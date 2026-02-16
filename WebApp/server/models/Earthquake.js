// Earthquake model schema
// This can be used for database operations if needed in the future

class Earthquake {
  constructor(data) {
    this.id = data.id;
    this.properties = data.properties || {};
    this.geometry = data.geometry || {};
  }

  // Get formatted magnitude
  getMagnitude() {
    return this.properties.mag || 0;
  }

  // Get formatted place
  getPlace() {
    return this.properties.place || 'Unknown location';
  }

  // Get formatted time
  getTime() {
    return this.properties.time || Date.now();
  }

  // Get coordinates
  getCoordinates() {
    const coords = this.geometry.coordinates || [];
    return {
      longitude: coords[0] || 0,
      latitude: coords[1] || 0,
      depth: coords[2] || 0
    };
  }

  // Convert to JSON
  toJSON() {
    return {
      id: this.id,
      properties: this.properties,
      geometry: this.geometry
    };
  }
}

module.exports = Earthquake;
