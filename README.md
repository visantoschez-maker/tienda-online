# Ejercicio RA6 Diseño ER
## Autores
- Albar Astilleros Camacho
- David García Sánchez
- Víctor Santos Sánchez

## Descripción del proyecto
Este proyecto consiste en la ampliación de una base de datos de una tienda online, cuyo objetivo es mejorar la organización y gestión de los productos, así como incorporar nuevas funcionalidades que permitan enriquecer la experiencia de compra de los clientes.

La base de datos contempla las entidades principales CLIENTES, PRODUCTOS, PEDIDOS y LINEAS_PEDIDO, encargadas de gestionar la información de los compradores, el catálogo de productos y las compras realizadas.

Como ampliación del modelo inicial, se incorporan dos nuevas entidades:

CATEGORIA: permite clasificar los productos en diferentes grupos, como periféricos, monitores o almacenamiento. Cada producto pertenece a una única categoría, mientras que una categoría puede contener varios productos.

RESENA: permite a los clientes publicar valoraciones sobre los productos mediante una puntuación del 1 al 5, un comentario opcional y una fecha de publicación. Se establece una restricción para impedir que un mismo cliente publique más de una reseña sobre un mismo producto.
También se incorporan datos de ejemplo para comprobar el funcionamiento de la base de datos y se desarrollan tres prototipos de interfaz utilizando HTML y CSS: un listado de productos, un listado de clientes y un listado de pedidos con sus correspondientes líneas de pedido.

## Diagrama ER
```mermaid
---
title: Esquema de la Tienda Online
---
erDiagram
    CLIENTES ||--o{ PEDIDOS : realiza
    PEDIDOS ||--|{ LINEAS_PEDIDO : contiene
    PRODUCTOS ||--o{ LINEAS_PEDIDO : aparece
    CATEGORIA ||--o{ PRODUCTOS : tiene
    CLIENTES ||--o{ RESENA : escribe
    PRODUCTOS ||--o{ RESENA : recibe

    CLIENTES {
        int id_cliente PK
    }

    PEDIDOS {
        int id_pedido PK
        int id_cliente FK
    }

    LINEAS_PEDIDO {
        int id_linea PK
        int id_pedido FK
        int id_producto FK
    }

    PRODUCTOS {
        int id_producto PK
        int id_categoria FK
    }

    CATEGORIA {
        int id_categoria PK
        string nombre
    }

    RESENA {
        int id_resena PK
        int id_cliente FK
        int id_producto FK
        int puntuacion
        string comentario
        date fecha_publicacion
    }
```
## Preguntas adicionales
### 1.-¿Por qué es mejor modelar CATEGORIA como una entidad separada y no como un simple campo de texto en PRODUCTOS? Indica una ventaja y un inconveniente.
Es mejor modelar CATEGORIA como una entidad separada ya que nos permite organizar los productos y reutilizar las categorías sin repetir el nombre en cada producto.
- Ventaja: evita duplicar información y facilita modificar los nombres de las categorías.
- Inconveniente: requiere crear otra tabla y relacionarla mediante una clave foránea.

### 2.-Explica con tus palabras qué significa la cardinalidad N:1 entre PRODUCTOS y CATEGORIA. ¿Cómo se implementa en SQL?
Significa que muchos productos pueden pertenecer a una misma categoría, pero cada producto pertenece a una sola categoría.

En SQL lo implementamos con una clave foranea:
```
id_categoria INT,
FOREIGN KEY (id_categoria)
REFERENCES CATEGORIA(id_categoria)
```
### 3.-¿Qué diferencia hay entre ON DELETE RESTRICT y ON DELETE NO ACTION? ¿Cuál usarías en la relación producto-categoría y por qué?
Ambas opciones impiden borrar una categoría si tiene productos asociados. Pero RESTRICT verifica la integridad referencial de forma estricta e inmediata, mientras que con NO ACTION el borrado puede comprobarse al final de la sentencia o diferirse hasta el final de la transacción. De esta manera con RESTRICT si hay hijos asociados, falla al momento y con NO ACTION tenemos margen para reasignar o limpiar hijos dentro de la misma transacción antes del COMMIT.

Usaríamos ON DELETE RESTRICT porque expresa claramente que no se puede eliminar una categoría mientras tenga productos asociados.

### 4.-¿Por qué la tabla RESENA necesita una restricción UNIQUE sobre la pareja cliente-producto? ¿Qué ocurriría si no la tuviera?
Para impedir que un mismo cliente publique varias reseñas del mismo producto.

Si no existiera esta restricción, un cliente podría crear varias reseñas para un único producto, generando duplicados.

### 5.-¿Cómo se implementa en SQL la regla de que la puntuación debe estar entre 1 y 5? ¿Qué error debería producir un INSERT con puntuación 0 o 6?
Mediante una restricción CHECK: 
```
CHECK (puntuacion BETWEEN 1 AND 5)
```
Si se intenta insertar una puntuación de 0 o 6, la base de datos rechazará la operación y producirá un error por incumplimiento de la restricción.

### 6.-¿Qué implica ON DELETE CASCADE en la relación entre PRODUCTOS y RESENA? ¿Qué riesgo tiene esta política?
Significa que, al eliminar un producto, también se eliminan automáticamente todas sus reseñas.

El riesgo que corremos es que podemos perder información de las reseñas si se elimina un producto por error.

### 7.-¿Por qué se considera RESENA una entidad asociativa entre CLIENTES y PRODUCTOS? ¿Qué atributos propios tiene?
Porque relaciona las entidades CLIENTES y PRODUCTOS, permitiendo almacenar qué cliente ha valorado qué producto.

Sus atributos propios son:
- id_resena: identificador.
- puntuacion: valoración de 1 a 5.
- comentario: opinión opcional.
- fecha_publicacion: fecha de la reseña.

### 8.-¿Por qué se propone usar Docker en esta práctica? Cita al menos dos ventajas frente a instalar MySQL directamente.
Porque permite ejecutar MySQL/MariaDB en un contenedor sin instalarlo directamente en el sistema, facilitando así eliminar y recrear el entorno de trabajo.

Como ventajas encontramos la facilidad de instalación, que nos permite evitar configuraciones manuales complejas y la portabilidad, que permite utilizar la misma configuración en diferentes equipos.

### 9.-¿Qué ocurre con los datos de la base de datos al ejecutar docker compose down? ¿Cómo podrías conservarlos si fuera necesario?
Al ejecutar docker compose down se detienen y eliminan los contenedores creados, pero los datos almacenados en volúmenes normalmente se conservan.

Para conservar los datos, se puede utilizar un volumen de Docker y declararlo en el archivo docker-compose.yml.

### 10.-Propón tres operaciones SQL que deberían fallar por las restricciones del modelo: una sobre categorías, una sobre reseñas duplicadas y una sobre puntuación inválida.
- A. Eliminar una categoría que tiene productos asociados:

```
DELETE FROM CATEGORIA
WHERE id_categoria = 1;
````
Fallará por la restricción ON DELETE RESTRICT.

- B. Insertar una reseña duplicada:

```
INSERT INTO RESENA
(id_cliente, id_producto, puntuacion)
VALUES (1, 1, 5);
```

Fallará si ese cliente ya tiene una reseña del mismo producto.

- C. Insertar una puntuación inválida:
```
INSERT INTO RESENA
(id_cliente, id_producto, puntuacion)
VALUES (2, 1, 6);
```

Fallará porque la puntuación debe estar entre 1 y 5.

### 11.-¿Qué consulta SQL usarías para listar los productos junto con el nombre de su categoría? Escribe una idea aproximada.
Utilizaríamos un INNER JOIN para relacionar PRODUCTOS y CATEGORIA:
```
SELECT PRODUCTOS.*, CATEGORIA.nombre
FROM PRODUCTOS
INNER JOIN CATEGORIA
ON PRODUCTOS.id_categoria = CATEGORIA.id_categoria;
```
### 12.-¿Qué consulta SQL usarías para listar los pedidos con sus líneas de pedido? Indica las tablas que relacionarías.
Relacionaría las tablas PEDIDOS, LINEAS_PEDIDO y PRODUCTOS:

```
SELECT *
FROM PEDIDOS
INNER JOIN LINEAS_PEDIDO
ON PEDIDOS.id_pedido = LINEAS_PEDIDO.id_pedido
INNER JOIN PRODUCTOS
ON LINEAS_PEDIDO.id_producto = PRODUCTOS.id_producto;
```
### 13.-¿Qué diferencia hay entre el prototipo HTML/CSS/JS y una aplicación real conectada a la base de datos? ¿Cómo conectarías el prototipo a MySQL/MariaDB?
El prototipo HTML/CSS/JS muestra la apariencia y permite visualizar e interactuar con datos de ejemplo, pero no está conectado a una base de datos, mientras que una aplicación real obtiene y guarda información directamente en MySQL/MariaDB.

Para conectarlo:
1. Mantendríamos HTML, CSS y JavaScript para la interfaz.
2. Crearíamos un backend con PHP.
3. PHP se conectaría a MySQL/MariaDB mediante PDO o MySQLi.
4. JavaScript podría realizar peticiones al backend para mostrar o actualizar los datos.

## Herramientas
Para la realización de esta tarea hemos utilizado distintas herramientas como son:

· Diccionario de W3School de HTML: https://www.w3schools.com/html/

· Diccionario de W3School de CSS: https://www.w3schools.com/css/

· Uso de la Inteligencia Artificial para resolver problemas de HTML, CSS y SQL.
