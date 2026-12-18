-- HealthTrack DB - Queries en clase M2L2 --
INSERT INTO foodtrucks(foodtruck_id, name, cuisine_type, city)
VALUES (3, 'M&M Pizzas', 'italiana', 'Paris'),
	   (4, 'KFC', 'americana', 'Nueva York'),
	   (5, 'La Cipolla', 'italiana', 'Florenica');

INSERT INTO locations(location_id, location_date, zone, foodtruck_id)
VALUES (1, '1997-01-15', 'norte', 1),
	   (2, '2000-01-03', 'sur', 1),
	   (3, '2020-08-26', 'Angel de la Independencia', 2),
	   (4, '1970-05-20', 'Cerca de la Torre Eiffel', 3);

-- Cuidad al hacer DELETE puesto que no nos pide confirmación antes de eliminar
DELETE FROM locations
WHERE foodtruck_id = 10;

SELECT *
FROM foodtrucks;

SELECT *
FROM locations
ORDER BY location_date ASC;

-- Cuidado al hacer drop, se elimina la tabla entera
DROP TABLE locations;

-- Permite modificar el esqueleto de una tabla
ALTER TABLE locations 
ADD COLUMN estatus VARCHAR(20);

UPDATE locations
SET estatus = 'activo'
WHERE location_id = 2;

SELECT zone AS "Zona", location_date AS "Fecha de ignauración", estatus
FROM locations
WHERE estatus = 'activo' AND location_date > '1990-01-01';

SELECT name, city
FROM foodtrucks;

SELECT DISTINCT foodtruck_id, estatus
FROM locations;

INSERT INTO foodtrucks (foodtruck_id, name, cuisine_type, city) VALUES
(6,  'Taco Rodante',       'Mexicana',      'Ciudad de México'),
(7,  'Seoul Street Bites', 'Coreana',       'Seúl'),
(8,  'Pasta Mobile',       'Italiana',      'Roma'),
(9,  'Curry Wheels',       'India',         'Mumbai'),
(10, 'Sushi on Wheels',    'Japonesa',      'Tokio'),
(11, 'Le Camion Crêpes',   'Francesa',      'París'),
(12, 'Braai Express',      'Sudafricana',   'Ciudad del Cabo'),
(13, 'Arepa Ruta',         'Venezolana',    'Bogotá'),
(14, 'Kangaroo Grill',     'Australiana',   'Sídney'),
(15, 'Shawarma Nomad',     'Libanesa',      'Beirut');