CREATE TABLE CATEGORIA (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE -- nombre obligatorio y �nico
);

CREATE TABLE CLIENTES (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL -- nombre obligatorio
);

CREATE TABLE PRODUCTOS (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL, -- categor�a obligatoria
    nombre VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria) ON DELETE RESTRICT -- no borrar si hay productos
);

CREATE TABLE PEDIDOS (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL, -- cliente obligatorio
    FOREIGN KEY (id_cliente) REFERENCES CLIENTES(id_cliente)
);

CREATE TABLE LINEAS_PEDIDO (
    id_linea_pedidos INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0), -- cantidad mayor que 0
    FOREIGN KEY (id_pedido) REFERENCES PEDIDOS(id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES PRODUCTOS(id_producto)
);

-- Tabla Resena

CREATE TABLE RESENA (
    id_resena INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    puntuacion INT NOT NULL CHECK (puntuacion BETWEEN 1 AND 5), -- de 1 a 5
    comentario TEXT, -- opcional
    fecha_publicacion DATE NOT NULL,
    UNIQUE (id_cliente, id_producto), -- una rese�a por cliente y producto
    FOREIGN KEY (id_cliente) REFERENCES CLIENTES(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES PRODUCTOS(id_producto) ON DELETE CASCADE -- borra rese�as si se borra el producto
);

INSERT INTO CATEGORIA (nombre) VALUES ('Perif�ricos'), ('Monitores');
INSERT INTO CLIENTES (nombre) VALUES ('Ana'), ('Luis');
INSERT INTO PRODUCTOS (id_categoria, nombre) VALUES (1, 'Rat�n'), (2, 'Monitor');
INSERT INTO PEDIDOS (id_cliente) VALUES (1);
INSERT INTO LINEAS_PEDIDO (id_pedido, id_producto, cantidad) VALUES (1, 1, 2);
INSERT INTO RESENA (id_cliente, id_producto, puntuacion, comentario, fecha_publicacion)
VALUES (1, 1, 5, 'Bien', '2026-12-16');
