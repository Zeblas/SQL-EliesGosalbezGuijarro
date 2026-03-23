/* 1. Crear la tabla Clientes */
CREATE TABLE Clientes (
    id INT PRIMARY KEY, /* Define 'id' como entero y llave única que identifica cada fila.*/
    nombre TEXT,        /* Define 'nombre' como una columna de tipo texto.*/
    email TEXT          /* Define 'email' como una columna de tipo texto.*/
);

/* 2. Insertar un nuevo cliente */
INSERT INTO Clientes (id, nombre, email) 
VALUES (1, 'Juan', 'juan@example.com'); /* Inserta los valores específicos en sus respectivas columnas.*/

/* 3. Actualizar el email del cliente */
UPDATE Clientes 
SET email = 'juan@gmail.com' /*Cambia el valor de la columna email.*/
WHERE id = 1;                /*Filtra para que solo afecte al usuario con id 1.*/

/*4. Eliminar el cliente*/
DELETE FROM Clientes 
WHERE id = 1; /*Borra el registro cuyo id sea igual a 1.*/

/*5. Crear la tabla Pedidos con clave externa*/
CREATE TABLE Pedidos (
    id INT PRIMARY KEY,      /*Identificador único del pedido.*/
    cliente_id INT,          /*Columna que almacenará el ID del cliente que hizo la compra.*/
    producto TEXT,           /*Nombre o descripción del producto.*/
    cantidad INT,            /* Número de unidades.*/
    FOREIGN KEY (cliente_id) REFERENCES Clientes(id) /*Establece la relación: este ID debe existir en la tabla Clientes.*/
);

/*6. Insertar un nuevo pedido*/
/*Nota: Para que esto funcione, el cliente_id 1 debe existir en la tabla Clientes.*/
INSERT INTO Pedidos (id, cliente_id, producto, cantidad) 
VALUES (1, 1, 'Camiseta', 2); /*Registra el pedido asignándolo al cliente 1.*/

/*7. Actualizar la cantidad del pedido*/
UPDATE Pedidos 
SET cantidad = 3 /*Cambia el valor de la columna cantidad.*/
WHERE id = 1;    /*Asegura que solo se modifique el pedido con id 1.*/

/* 8. Eliminar el pedido*/
DELETE FROM Pedidos 
WHERE id = 1; /*Remueve el registro del pedido id 1 de la tabla.*/

/*9. Crear la tabla Productos*/
CREATE TABLE Productos (
    id INT PRIMARY KEY, /*Identificador único del producto.*/
    nombre TEXT,        /*Nombre comercial del producto.*/
    precio DECIMAL      /*Valor numérico con decimales para precisión financiera.*/
);

/*10. Insertar varios productos*/
INSERT INTO Productos (id, nombre, precio) VALUES 
(1, 'Laptop', 1200.00), /*Producto de alto valor.*/
(2, 'Ratón', 25.50),    /* Producto de bajo valor.*/
(3, 'Monitor', 150.00), /* Producto de valor medio.*/
(4, 'Teclado', 45.00);  /*Otro producto para pruebas.*/

/*11. Consultar todos los clientes*/
SELECT * FROM Clientes; /* El asterisco indica que queremos ver todas las columnas de la tabla.*/

/* 12. Consultar pedidos con nombres de clientes (JOIN)*/
SELECT Pedidos.*, Clientes.nombre /*Selecciona todo de pedidos y solo el nombre de la tabla clientes.*/
FROM Pedidos 
JOIN Clientes ON Pedidos.cliente_id = Clientes.id; /*Une ambas tablas donde los IDs coincidan.*/

/* 13. Productos con precio mayor a $50*/
SELECT * FROM Productos 
WHERE precio > 50; /* Filtra registros basándose en una condición numérica.*/

/* 14. Pedidos con cantidad mayor o igual a 5*/
SELECT * FROM Pedidos 
WHERE cantidad >= 5; /*Filtra registros basándose en el volumen de compra.*/

/* 15. Clientes cuyo nombre empiece con "A"*/
SELECT * FROM Clientes 
WHERE nombre LIKE 'A%'; /*El operador LIKE con '%' busca patrones que inicien con la letra indicada.*/

/*16. Total de pedidos por cliente*/
SELECT Clientes.nombre, COUNT(Pedidos.id) AS total_pedidos /*Cuenta cuántos IDs de pedidos hay por grupo.*/
FROM Clientes
LEFT JOIN Pedidos ON Clientes.id = Pedidos.cliente_id /*LEFT JOIN para incluir clientes que aún no tienen pedidos.*/
GROUP BY Clientes.nombre; /*Agrupa los resultados por el nombre del cliente.*/

/*17. Cantidad total vendida por producto*/
SELECT producto, SUM(cantidad) AS cantidad_total -- Suma los valores de la columna cantidad.*/
FROM Pedidos
GROUP BY producto; -- Agrupa para saber cuánto se ha vendido de cada item.*/

/*18. Agregar columna "fecha" a Pedidos*/
ALTER TABLE Pedidos 
ADD COLUMN fecha DATE; /*Modifica la estructura de la tabla existente para añadir un nuevo campo de tipo fecha.*/

/*19. Agregar clave externa a Pedidos referenciando a Productos*/
/*Nota: Para que sea efectivo, 'producto' en Pedidos debería ser del mismo tipo que 'nombre' en Productos.*/
ALTER TABLE Pedidos 
ADD CONSTRAINT fk_producto /*Crea una restricción formal de integridad.*/
FOREIGN KEY (producto) REFERENCES Productos(nombre); /*Vincula la columna producto con el nombre en la tabla Productos.*/

/*20. Consulta final: Clientes, Productos y Cantidades*/
SELECT Clientes.nombre AS cliente, Productos.nombre AS producto, Pedidos.cantidad
FROM Pedidos
JOIN Clientes ON Pedidos.cliente_id = Clientes.id   /*Une pedidos con sus respectivos clientes.*/
JOIN Productos ON Pedidos.producto = Productos.nombre; /*Une pedidos con la info de la tabla productos.*/