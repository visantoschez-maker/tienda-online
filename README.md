# Diseño ER
## Autores
-Albar Astilleros Camacho

-David García Sánchez

-Víctor Santos Sánchez
## Diagrama ER
```mermaid
---
title: Esquema de la Tienda Online
---
erDiagram
    CATEGORIA ||--o{ PRODUCTOS : tiene
    CLIENTES ||--o{ RESENA : escribe
    PRODUCTOS ||--o{ RESENA : recibe
    CATEGORIA {
        int id_categoria PK
        string nombre
    }
    PRODUCTOS {
        int id_producto PK
        int id_categoria FK
    }
    CLIENTES {
        int id_cliente PK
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
