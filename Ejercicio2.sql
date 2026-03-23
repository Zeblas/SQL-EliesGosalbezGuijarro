/*1. Crea una base de datos llamada "MiBaseDeDatos".*/
CREATE DATABASE MiBaseDeDatos; 
/* CREATE DATABASE: Es el comando para generar un nuevo contenedor lógico donde vivirán nuestras tablas.*/

/*2. Crea una tabla llamada "Usuarios" con las columnas: "id" (entero, clave primaria), "nombre" (texto) y "edad" (entero).*/
CREATE TABLE Usuarios (
    id INT PRIMARY KEY, -- 'id' será un número entero y la Llave Primaria (no se puede repetir).
    nombre TEXT,        -- 'nombre' almacenará cadenas de caracteres (texto).
    edad INT            -- 'edad' almacenará números enteros.
);

/*3. Inserta dos registros en la tabla "Usuarios".*/
INSERT INTO Usuarios (id, nombre, edad) 
VALUES (1, 'Ana', 28); 
/*INSERT INTO: Indica en qué tabla y columnas queremos meter datos.*/
/*VALUES: Define los valores específicos para ese registro (id 1, nombre Ana, edad 28).*/

/*4. Actualiza la edad de un usuario en la tabla "Usuarios".*/
INSERT INTO Usuarios (id, nombre, edad) 
VALUES (2, 'Carlos', 35); 
/*Insertamos un segundo registro con un ID diferente para mantener la integridad.*/
UPDATE Usuarios
SET edad = 36      /*SET: Define el nuevo valor que queremos asignar a la columna.*/
WHERE id = 2;      /*WHERE: ¡Vital! Filtra para que solo se actualice Carlos. Sin esto, todos tendrían 36 años.*/

/*5. Elimina un usuario de la tabla "Usuarios".*/
DELETE FROM Usuarios 
WHERE id = 1; 
/*DELETE FROM: Indica la tabla de la que queremos borrar.*/
/*WHERE id = 1: Especifica que solo queremos eliminar el registro de 'Ana'.*/

/*6. Crea una tabla llamada "Ciudades" con las columnas: "id" (entero, clave primaria), "nombre" (texto) y "pais" (texto)*/
CREATE TABLE Ciudades (
    id INT PRIMARY KEY, /*Identificador único de la ciudad.*/
    nombre TEXT,        /*Nombre de la ciudad (ej. Madrid).*/
    pais TEXT           /*País al que pertenece (ej. España).*/
);

/*7.  Inserta al menos tres registros en la tabla "Ciudades".*/
INSERT INTO Ciudades (id, nombre, pais) VALUES (1, 'Madrid', 'España');
INSERT INTO Ciudades (id, nombre, pais) VALUES (2, 'Ciudad de México', 'México');
INSERT INTO Ciudades (id, nombre, pais) VALUES (3, 'Buenos Aires', 'Argentina');

/*8. Crea una foreign key en la tabla "Usuarios" que se relacione con la columna "id" de la tabla "Ciudades".*
-- Primero: Añadimos la columna que guardará la relación.*/
ALTER TABLE Usuarios ADD COLUMN ciudad_id INT;

/*Segundo: Definimos que esa columna es una clave externa (Foreign Key).*/
ALTER TABLE Usuarios 
ADD CONSTRAINT fk_ciudad 
FOREIGN KEY (ciudad_id) REFERENCES Ciudades(id);
/*Esto asegura que no puedas poner un 'ciudad_id' que no exista en la tabla Ciudades.

-- 9. Realiza una consulta que muestre los nombres de los usuarios junto con el  nombre de su ciudad y país (utiliza un LEFT JOIN).*/
SELECT Usuarios.nombre, Ciudades.nombre AS ciudad, Ciudades.pais
FROM Usuarios
LEFT JOIN Ciudades ON Usuarios.ciudad_id = Ciudades.id;
/*LEFT JOIN: Mantiene la tabla de la izquierda (Usuarios) íntegra.
-- ON: Es la condición de unión (donde los IDs coincidan).*/

/*10. Realiza una consulta que muestre solo los usuarios que tienen una ciudad asociada (utiliza un INNER JOIN)*/
SELECT Usuarios.nombre, Ciudades.nombre AS ciudad, Ciudades.pais
FROM Usuarios
INNER JOIN Ciudades ON Usuarios.ciudad_id = Ciudades.id;
/*INNER JOIN: Cruza ambas tablas y solo muestra las coincidencias exactas.*/