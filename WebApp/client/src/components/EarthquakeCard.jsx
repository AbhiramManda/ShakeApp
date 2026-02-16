import React from 'react';
import { useNavigate } from 'react-router-dom';
import './EarthquakeCard.css';

const EarthquakeCard = ({ earthquake }) => {
  const navigate = useNavigate();

  const handleClick = () => {
    navigate(`/earthquake/${earthquake.id}`);
  };

  const formatDate = (timestamp) => {
    const date = new Date(timestamp);
    return date.toLocaleDateString('en-US', {
      month: 'short',
      day: 'numeric',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    });
  };

  const magnitude = earthquake.properties?.mag || 0;
  const place = earthquake.properties?.place || 'Unknown location';
  const time = earthquake.properties?.time || Date.now();

  return (
    <div className="earthquake-card" onClick={handleClick}>
      <div className="magnitude-badge">
        {magnitude.toFixed(1)}
      </div>
      <div className="card-content">
        <h3 className="card-place">{place}</h3>
        <p className="card-time">{formatDate(time)}</p>
      </div>
      <div className="card-arrow">→</div>
    </div>
  );
};

export default EarthquakeCard;
