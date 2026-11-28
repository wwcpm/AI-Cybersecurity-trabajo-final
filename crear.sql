PRAGMA foreign_keys=ON;
DROP TABLE IF EXISTS eventos;
DROP TABLE IF EXISTS activos;
CREATE TABLE activos (activo_id INTEGER PRIMARY KEY, tipo TEXT NOT NULL, criticidad INTEGER NOT NULL CHECK(criticidad BETWEEN 1 AND 5), expuesto INTEGER NOT NULL CHECK(expuesto IN (0,1)));
CREATE TABLE eventos (evento_id INTEGER PRIMARY KEY, activo_id INTEGER NOT NULL REFERENCES activos(activo_id), intentos_fallidos INTEGER NOT NULL, conexiones INTEGER NOT NULL, bytes_kb REAL NOT NULL, hora INTEGER NOT NULL CHECK(hora BETWEEN 0 AND 23), malicioso INTEGER NOT NULL CHECK(malicioso IN (0,1)));
CREATE INDEX idx_eventos_activo ON eventos(activo_id);
