# Avance Computación II — Chinook (SQLite)

Repositorio de prueba Computación II sobre el análisis de la base de datos relacional **Chinook** (`Chinook_Sqlite.sqlite`) usando **DBeaver Community**.

## Contenido
- `erd.png`: diagrama entidad-relación exportado desde DBeaver.
- `sql/consultas.sql`: consultas SQL de exploración, agrupación (`GROUP BY` / `HAVING`), cruces (`JOIN`), `CTE` y función de ventana (`RANK()`).

## Consultas incluidas
1. Conteo total de pistas (`Track`) y clientes (`Customer`).
2. Países con más de 5 clientes.
3. Álbumes con artista, género y cantidad de pistas.
4. Ranking de países por facturación total usando CTE y `RANK()`.