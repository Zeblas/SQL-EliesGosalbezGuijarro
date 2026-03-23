/*1. Crea una tabla llamada "Productos" con las columnas: "id" (entero, clave primaria), "nombre" (texto) y "precio" (numérico).*/
CREATE TABLE Productos (
    id INT PRIMARY KEY,    /*Identificador único e irrepetible del producto.*/
    nombre TEXT,           /*Descripción o nombre comercial.*/
    precio DECIMAL(10,2)   /*Tipo numérico con 2 decimales para precisión monetaria.*/
);

/*2. Inserta al menos cinco registros en la tabla "Productos".*/
INSERT INTO Productos (id, nombre, precio) VALUES 
(1, 'Smartphone', 599.99),
(2, 'Auriculares Bluetooth', 89.50),
(3, 'Teclado Mecánico', 120.00),
(4, 'Monitor 4K', 350.75),
(5, 'Ratón Ergonómico', 45.00);
/*Poblamos el catálogo con diversos rangos de precio para futuros análisis.*/

/*3. Actualiza el precio de un producto en la tabla "Productos".*/
UPDATE Productos 
SET precio = 550.00 
WHERE id = 1; 
/*Aplicamos un descuento al Smartphone (id 1) filtrando por su clave primaria.*/

/*4. Elimina un producto de la tabla "Productos".*/
DELETE FROM Productos 
WHERE id = 5; 
/*Explicación: Eliminamos el Ratón (id 5). Nota: Si este producto estuviera en un pedido, la restricción de clave foránea podría impedir el borrado para proteger la integridad.*/

/*5. Realiza una consulta que muestre los nombres de los usuarios junto con los nombres de los productos que han comprado.*/
SELECT 
    Usuarios.nombre_completo AS cliente, 
    Productos.nombre AS producto
FROM Usuarios
INNER JOIN Pedidos ON Usuarios.id = Pedidos.id_usuario
INNER JOIN Productos ON Pedidos.id_producto = Productos.id;
/*Este es un JOIN de 3 tablas. Conectamos Usuarios con Pedidos, y luego Pedidos con Productos para llegar al nombre del artículo comprado.*/