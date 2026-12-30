-- Create an empty database: sqlite3 blog.db < schema.sql
-- Then set FLASK_SECRET_KEY to a long random value before starting the app.
CREATE TABLE users (id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, username TEXT NOT NULL, hash TEXT NOT NULL);
CREATE UNIQUE INDEX username ON users (username);
CREATE TABLE blogs (id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, user_name TEXT NOT NULL, title TEXT, subtitle TEXT, body TEXT, timestamp DATETIME DEFAULT CURRENT_TIMESTAMP, img_url TEXT);
