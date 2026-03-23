/*1. Crea una tabla llamada "Pedidos" con las columnas: "id" (entero, clave  primaria), "id_usuario" (entero, clave foránea de la tabla "Usuarios") y  "id_producto" (entero, clave foránea de la tabla "Productos").*/
CREATE TABLE Pedidos (
    id INT PRIMARY KEY,         /*Identificador único del pedido.*/
    id_usuario INT,             /* FK: ¿Quién compró?*/
    id_producto INT,            /*FK: ¿Qué compró?*/
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id),
    FOREIGN KEY (id_producto) REFERENCES Productos(id)
);
/*Nota: Esta estructura permite que un usuario tenga muchos productos y un producto sea comprado por muchos usuarios.*/

/*2. Inserta al menos tres registros en la tabla "Pedidos" que relacionen usuarios con productos.*/
INSERT INTO Pedidos (id, id_usuario, id_producto) VALUES (1, 2, 1); /*Carlos compró una Laptop.*/
INSERT INTO Pedidos (id, id_usuario, id_producto) VALUES (2, 2, 2); /* Carlos también compró un Ratón.*/
INSERT INTO Pedidos (id, id_usuario, id_producto) VALUES (3, 3, 3); /*El usuario 3 compró un Monitor.*/

/*3. Realiza una consulta que muestre los nombres de los usuarios y los nombres de los productos que han comprado, incluidos aquellos que no han realizado ningún pedido (utiliza LEFT JOIN y COALESCE).*/
SELECT 
    Usuarios.nombre AS cliente, 
    COALESCE(Productos.nombre, 'Sin pedidos') AS producto_comprado 
FROM Usuarios
LEFT JOIN Pedidos ON Usuarios.id = Pedidos.id_usuario
LEFT JOIN Productos ON Pedidos.id_producto = Productos.id;

/*COALESCE: Es una función que evalúa el primer valor (Productos.nombre), y si es NULL, pone el segundo valor ('Sin pedidos'). */

/*4. Realiza una consulta que muestre los nombres de los usuarios que han realizado un pedido, pero también los que no han realizado ningún pedido (utiliza LEFT JOIN).*/
SELECT 
    Usuarios.nombre, 
    Pedidos.id AS numero_pedido
FROM Usuarios
LEFT JOIN Pedidos ON Usuarios.id = Pedidos.id_usuario;
/*El LEFT JOIN asegura que todos los usuarios salgan en la foto, tengan o no un registro en la tabla de Pedidos.*/

/*5. Agrega una nueva columna llamada "cantidad" a la tabla "Pedidos" y actualiza los registros existentes con un valor (utiliza ALTER TABLE y UPDATE)
- Paso A: Agregar la columna*/
ALTER TABLE Pedidos 
ADD COLUMN cantidad INT;

/*Paso B: Actualizar los registros existentes
- Puedes actualizarlos uno a uno o todos de golpe si es una carga inicial.*/
UPDATE Pedidos SET cantidad = 1 WHERE id = 1;
UPDATE Pedidos SET cantidad = 2 WHERE id = 2;
UPDATE Pedidos SET cantidad = 1 WHERE id = 3;

/*Siempre define un valor por defecto o actualiza los NULLs inmediatamente después de un ALTER TABLE para evitar errores en cálculos matemáticos.*/

