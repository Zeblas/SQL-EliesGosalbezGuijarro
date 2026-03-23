/* 1. Crea la tabla Clientes*/
CREATE TABLE Clientes (
    id INT PRIMARY KEY, /*'id' como entero y llave primaria para identificar unívocamente al cliente.*/
    nombre VARCHAR(100) /*'nombre' como cadena de texto con un límite de caracteres (buena práctica).*/
);

/*2. Inserta un cliente específico*/
INSERT INTO Clientes (id, nombre) 
VALUES (1, 'John'); 
/*INSERT INTO: Especificamos la tabla de destino.*/
/* VALUES: Asignamos el valor 1 al id y 'John' al nombre.*/

/*3. Actualiza el nombre del cliente*/
UPDATE Clientes 
SET nombre = 'John Doe' /*Definimos el nuevo valor completo.*/
WHERE id = 1;           /*Filtramos por el ID para asegurar que solo modificamos a John.*/

/*4. Elimina el cliente con id=1*/
DELETE FROM Clientes 
WHERE id = 1; /*Borra el registro específico. Importante: si hay pedidos asociados, podría dar error de integridad.*/

/*5. Lee todos los clientes*/
SELECT * FROM Clientes; /*Consulta general para verificar el estado de la tabla.*/

/*6. Crear la tabla Pedidos*/
CREATE TABLE Pedidos (
    id INT PRIMARY KEY,
    cliente_id INT
);

/*7. Inserta un pedido*/
INSERT INTO Pedidos (id, cliente_id) VALUES (1, 1); /*Registra el pedido vinculándolo al cliente 1.*/

/*8. Actualiza el cliente_id del pedido*/
UPDATE Pedidos 
SET cliente_id = 2 /*Cambiamos la asignación del pedido al cliente con id 2.*/
WHERE id = 1;

/*9. Elimina el pedido*/
DELETE FROM Pedidos WHERE id = 1;

/*10. Lee todos los pedidos*/
SELECT * FROM Pedidos;

/*11-15. Gestión de Productos*/
CREATE TABLE Productos (
    id INT PRIMARY KEY,
    nombre VARCHAR(100)
);
INSERT INTO Productos (id, nombre) VALUES (1, 'Camisa');
UPDATE Productos SET nombre = 'Pantalón' WHERE id = 1;
DELETE FROM Productos WHERE id = 1;
SELECT * FROM Productos;

/*16. Crear la tabla DetallesPedido (Tabla intermedia)*/
CREATE TABLE DetallesPedido (
    pedido_id INT,
    producto_id INT
);

/*17. Insertar detalle*/
INSERT INTO DetallesPedido (pedido_id, producto_id) VALUES (1, 1);

/*18. Actualizar producto en el detalle*/
UPDATE DetallesPedido 
SET producto_id = 2 
WHERE pedido_id = 1;

/*19. Eliminar el detalle*/
DELETE FROM DetallesPedido WHERE pedido_id = 1;

/*20. Lee todos los detalles*/
SELECT * FROM DetallesPedido;

/*21. Clientes y sus pedidos (INNER JOIN)
- Solo muestra clientes que han realizado al menos un pedido.*/
SELECT Clientes.nombre, Pedidos.id AS pedido_id
FROM Clientes
INNER JOIN Pedidos ON Clientes.id = Pedidos.cliente_id;

/*22. Clientes y sus pedidos (LEFT JOIN)
- Muestra TODOS los clientes de la base de datos, aunque no hayan comprado nada.*/
SELECT Clientes.nombre, Pedidos.id AS pedido_id
FROM Clientes
LEFT JOIN Pedidos ON Clientes.id = Pedidos.cliente_id;

/*23. Productos y sus detalles (INNER JOIN)
- Muestra solo los productos que están incluidos en algún pedido actual.*/
SELECT Productos.nombre, DetallesPedido.pedido_id
FROM Productos
INNER JOIN DetallesPedido ON Productos.id = DetallesPedido.producto_id;

/*24. Productos y sus detalles (LEFT JOIN)
- Muestra el catálogo completo de productos y, si existen, los pedidos donde aparecen.*/
SELECT Productos.nombre, DetallesPedido.pedido_id
FROM Productos
LEFT JOIN DetallesPedido ON Productos.id = DetallesPedido.producto_id;

/* 25. Crea una nueva columna llamada "telefono" de tipo cadena de texto en la tabla "Clientes".*/
ALTER TABLE Clientes 
ADD COLUMN telefono VARCHAR(255); 
/* Explicación: 'ALTER TABLE' modifica la estructura; 'ADD COLUMN' inserta el nuevo campo.*/

/* 26. Modifica la columna "telefono" en la tabla "Clientes" para cambiar su tipo de datos a entero.*/
ALTER TABLE Clientes 
ALTER COLUMN telefono TYPE INTEGER USING (telefono::integer);
/* Explicación: Cambiamos la naturaleza del dato. 'USING' realiza la conversión de texto a número.*/

/*27. Elimina la columna "telefono" de la tabla "Clientes".*/
ALTER TABLE Clientes 
DROP COLUMN telefono;
/* Explicación: 'DROP COLUMN' borra físicamente la columna y libera el espacio en disco.*/

/*28. Cambia el nombre de la tabla "Clientes" a "Usuarios".*/
ALTER TABLE Clientes 
RENAME TO Usuarios;
/* Explicación: Cambiamos el nombre del objeto en el esquema sin afectar los datos internos.*/

/*29. Cambia el nombre de la columna "nombre" en la tabla "Usuarios" a "nombre_completo".*/
ALTER TABLE Usuarios 
RENAME COLUMN nombre TO nombre_completo;
/* Explicación: Renombramos el atributo para que sea más descriptivo según estándares de Data Analytics.*/

/*30. Agrega una restricción de clave primaria a la columna "id" en la tabla "Usuarios".*/
ALTER TABLE Usuarios 
ADD PRIMARY KEY (id);
/* Explicación: Garantiza que no haya duplicados ni nulos en 'id', blindando la integridad de la tabla.*/