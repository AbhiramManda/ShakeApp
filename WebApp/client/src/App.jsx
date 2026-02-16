import React from 'react';
import { BrowserRouter as Router, Routes, Route } from 'react-router-dom';
import './App.css';
import EarthquakeList from './pages/EarthquakeList';
import EarthquakeDetail from './pages/EarthquakeDetail';

function App() {
  return (
    <Router>
      <div className="App">
        <header className="app-header">
          <h1>Earthquake App</h1>
        </header>
        <main className="app-main">
          <Routes>
            <Route path="/" element={<EarthquakeList />} />
            <Route path="/earthquake/:id" element={<EarthquakeDetail />} />
          </Routes>
        </main>
      </div>
    </Router>
  );
}

export default App;
