import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import earthquakeService from '../services/earthquakeService';
import EarthquakeCard from '../components/EarthquakeCard';
import LoadingSpinner from '../components/LoadingSpinner';
import './EarthquakeList.css';

const EarthquakeList = () => {
  const [earthquakes, setEarthquakes] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    loadEarthquakes();
  }, []);

  const loadEarthquakes = async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await earthquakeService.getEarthquakes(20);
      setEarthquakes(data.features || []);
    } catch (err) {
      setError('Failed to load earthquakes. Please try again later.');
      console.error('Error loading earthquakes:', err);
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return <LoadingSpinner />;
  }

  if (error) {
    return (
      <div className="error-container">
        <p className="error-message">{error}</p>
        <button onClick={loadEarthquakes} className="retry-button">
          Retry
        </button>
      </div>
    );
  }

  return (
    <div className="earthquake-list">
      <h2 className="list-title">Recent Earthquakes</h2>
      {earthquakes.length === 0 ? (
        <p className="no-data">No earthquakes found.</p>
      ) : (
        <div className="earthquake-grid">
          {earthquakes.map((earthquake) => (
            <EarthquakeCard key={earthquake.id} earthquake={earthquake} />
          ))}
        </div>
      )}
    </div>
  );
};

export default EarthquakeList;
