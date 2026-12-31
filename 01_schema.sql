-- E-COMMERCE FUNNEL: schema + load. Works on SQLite; types noted for MySQL/PostgreSQL in comments.
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id   INTEGER PRIMARY KEY,
    device    TEXT NOT NULL,      -- mobile / desktop / tablet
    channel   TEXT NOT NULL,      -- organic / paid_search / email / social
    category  TEXT NOT NULL       -- first category browsed
);

CREATE TABLE events (
    event_id    INTEGER PRIMARY KEY,   -- AUTO_INCREMENT (MySQL) / SERIAL (Postgres)
    user_id     INTEGER NOT NULL REFERENCES users(user_id),
    event_type  TEXT NOT NULL CHECK (event_type IN ('view','add_to_cart','purchase')),
    event_time  TEXT NOT NULL          -- TIMESTAMP in MySQL/Postgres
);
CREATE INDEX idx_events_user ON events(user_id);
CREATE INDEX idx_events_type ON events(event_type);
