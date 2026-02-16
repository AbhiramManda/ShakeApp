import React, { useState, useEffect } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import earthquakeService from '../services/earthquakeService';
import LoadingSpinner from '../components/LoadingSpinner';
import './EarthquakeDetail.css';

const EarthquakeDetail = () => {
  const { id } = useParams();
  const navigate = useNavigate();
  const [earthquake, setEarthquake] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    loadEarthquake();
  }, [id]);

  const loadEarthquake = async () => {
    try {
      setLoading(true);
      setError(null);
      const data = await earthquakeService.getEarthquakeById(id);
      setEarthquake(data);
    } catch (err) {
      setError('Failed to load earthquake details. Please try again later.');
      console.error('Error loading earthquake:', err);
    } finally {
      setLoading(false);
    }
  };

  const formatDate = (timestamp) => {
    const date = new Date(timestamp);
    return date.toLocaleDateString('en-US', {
      month: 'long',
      day: 'numeric',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
      second: '2-digit'
    });
  };

  if (loading) {
    return <LoadingSpinner />;
  }

  if (error) {
    return (
      <div className="error-container">
        <p className="error-message">{error}</p>
        <button onClick={() => navigate('/')} className="back-button">
          Back to List
        </button>
      </div>
    );
  }

  if (!earthquake) {
    return (
      <div className="error-container">
        <p className="error-message">Earthquake not found.</p>
        <button onClick={() => navigate('/')} className="back-button">
          Back to List
        </button>
      </div>
    );
  }

  const properties = earthquake.properties || {};
  const geometry = earthquake.geometry || {};
  const magnitude = properties.mag || 0;
  const place = properties.place || 'Unknown location';
  const time = properties.time || Date.now();
  const url = properties.url || '';
  const latitude = geometry.coordinates?.[1] || 0;
  const longitude = geometry.coordinates?.[0] || 0;
  const depth = geometry.coordinates?.[2] || 0;

  return (
    <div className="earthquake-detail">
      <button onClick={() => navigate('/')} className="back-button">
        ← Back to List
      </button>

      <div className="detail-card magnitude-card">
        <div className="card-label">Magnitude</div>
        <div className="card-value magnitude-value">{magnitude.toFixed(2)}</div>
      </div>

      <div className="detail-card">
        <div className="card-label">Location</div>
        <div className="card-value">{place}</div>
      </div>

      <div className="detail-card">
        <div className="card-label">Time</div>
        <div className="card-value">{formatDate(time)}</div>
      </div>

      <div className="detail-card">
        <div className="card-label">Coordinates</div>
        <div className="card-value">
          Lat: {latitude.toFixed(4)}, Long: {longitude.toFixed(4)}
        </div>
      </div>

      <div className="detail-card">
        <div className="card-label">Depth</div>
        <div className="card-value">{depth.toFixed(2)} km</div>
      </div>

      {url && (
        <div className="detail-card">
          <div className="card-label">More Information</div>
          <div className="card-value">
            <a href={url} target="_blank" rel="noopener noreferrer" className="info-link">
              {url}
            </a>
          </div>
        </div>
      )}
    </div>
  );
};

export default EarthquakeDetail;
