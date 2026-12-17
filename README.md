# Ejercicio RA6 Diseño ER
## Autores
-Albar Astilleros Camacho

-David García Sánchez

-Víctor Santos Sánchez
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
## Herramientas
Para la realización de esta tarea hemos utilizado distintas herramientas como son:

· Diccionario de W3School de HTML: https://www.w3schools.com/html/

· Diccionario de W3School de CSS: https://www.w3schools.com/css/

· Uso de la Inteligencia Artificial para resolver problemas de HTML, CSS y SQL.
