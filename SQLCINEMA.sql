--------------------------EJERCICIOS CINEMA

-- 1. Mostrar el nombre de todas las películas.
SELECT *
FROM PELICULAS

-- 2. Mostrar las distintas calificaciones de edad que existen.
SELECT DISTINCT CalificacionEdad
FROM PELICULAS
WHERE CalificacionEdad IS NOT NULL

-- 3. Mostrar todas las películas que no han sido calificadas.
SELECT *
FROM PELICULAS
WHERE CalificacionEdad IS NULL

-- 4. Mostrar todas las salas que no proyectan películas.
SELECT *
FROM SALAS
WHERE Pelicula IS NULL

-- 5. Mostrar la información de todas las salas,
-- y si se proyecta alguna película en la sala, 
-- mostrar también la información de la película.
SELECT *
FROM SALAS LEFT JOIN PELICULAS
ON SALAS.Pelicula = PELICULAS.Codigo

-- 6. Mostrar la información de todas las películas, 
-- y si se proyectan en alguna sala. 
-- mostrar también la información de la sala.
SELECT PELICULAS.*, SALAS.*
FROM PELICULAS RIGHT JOIN SALAS
ON SALAS.Pelicula = PELICULAS.Codigo

-- 7. Mostrar los nombres de las películas que no se proyectan en ninguna sala.
SELECT *
FROM PELICULAS LEFT JOIN SALAS
ON SALAS.Pelicula = PELICULAS.Codigo
WHERE SALAS.Pelicula IS NULL

-- 8. Añadir una nueva película “Uno, dos, tres” para mayores de 7 años.
INSERT INTO PELICULAS (Nombre, CalificacionEdad)
VALUES ('Uno, dos, tres', 7)

-- 9. Marcar todas las películas sin calificación como calificadas 
-- “No recomendadas para menores de 13 años.”


-- 10.Eliminar todas las salas que proyectan películas para todos los públicos.
