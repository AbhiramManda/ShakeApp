// Database configuration
// This file can be used for future database integration (MongoDB, PostgreSQL, etc.)

const dbConfig = {
  // Example MongoDB configuration
  // mongodb: {
  //   uri: process.env.MONGODB_URI || 'mongodb://localhost:27017/earthquakeapp',
  //   options: {
  //     useNewUrlParser: true,
  //     useUnifiedTopology: true
  //   }
  // },
  
  // Example PostgreSQL configuration
  // postgres: {
  //   host: process.env.DB_HOST || 'localhost',
  //   port: process.env.DB_PORT || 5432,
  //   database: process.env.DB_NAME || 'earthquakeapp',
  //   user: process.env.DB_USER || 'postgres',
  //   password: process.env.DB_PASSWORD || 'password'
  // }
};

module.exports = dbConfig;
