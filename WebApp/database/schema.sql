-- Earthquake App Database Schema
-- This is a placeholder schema for future database integration

-- Create earthquakes table (if using PostgreSQL)
CREATE TABLE IF NOT EXISTS earthquakes (
    id VARCHAR(255) PRIMARY KEY,
    magnitude DECIMAL(5, 2),
    place TEXT,
    time BIGINT,
    updated BIGINT,
    url TEXT,
    detail TEXT,
    title TEXT,
    longitude DECIMAL(10, 6),
    latitude DECIMAL(10, 6),
    depth DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index on time for faster queries
CREATE INDEX IF NOT EXISTS idx_earthquakes_time ON earthquakes(time DESC);

-- Create index on magnitude for filtering
CREATE INDEX IF NOT EXISTS idx_earthquakes_magnitude ON earthquakes(magnitude DESC);

-- Create index on location (latitude, longitude) for geospatial queries
CREATE INDEX IF NOT EXISTS idx_earthquakes_location ON earthquakes(latitude, longitude);

-- Example query to get recent earthquakes
-- SELECT * FROM earthquakes ORDER BY time DESC LIMIT 20;

-- Example query to get earthquake by ID
-- SELECT * FROM earthquakes WHERE id = ?;
