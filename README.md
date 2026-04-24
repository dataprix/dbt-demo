# dbt Demo Project con DuckDB

Proyecto de demostración de [dbt (Data Build Tool)](https://www.getdbt.com/) con [DuckDB](https://duckdb.org/) como base de datos analítica. No necesita servidor de base de datos: todo funciona en local.

Acompaña al artículo **[dbt: Qué es y cómo funciona — Guía práctica en español](https://www.dataprix.com/blog-it/dataprix/dbt-data-build-tool-que-es-y-como-funciona-guia-practica-en-espanol)** publicado en Dataprix.

## Qué incluye

- **3 seeds** (CSV): clientes, productos y pedidos de una empresa ficticia
- **6 modelos dbt** organizados en 3 capas: staging → intermediate → marts
- **21 tests** de calidad de datos (unique, not_null, accepted_values)
- **Documentación auto-generada** con lineage graph interactivo
- **Docker** para arrancar todo con un solo comando

## Arquitectura de datos

```
seeds/                     models/staging/          models/intermediate/      models/marts/
┌──────────────┐          ┌────────────────┐       ┌──────────────────────┐  ┌──────────────┐
│raw_customers │ ───────► │ stg_customers  │ ──┬──►│                      │  │              │
└──────────────┘          └────────────────┘   │   │ int_orders_enriched  │─►│ fct_orders   │
┌──────────────┐          ┌────────────────┐   │   │                      │  │              │
│ raw_orders   │ ───────► │  stg_orders    │ ──┤   └──────────────────────┘  └──────────────┘
└──────────────┘          └────────────────┘   │              │
┌──────────────┐          ┌────────────────┐   │              │              ┌──────────────┐
│ raw_products │ ───────► │ stg_products   │ ──┘              └────────────► │dim_customers │
└──────────────┘          └────────────────┘                                 └──────────────┘
     CSV seed                  view                       view                    table
```

## Requisitos previos

**Opción A (Docker):** Solo necesitas [Docker Desktop](https://www.docker.com/products/docker-desktop/).

**Opción B (Local):** Python 3.9+ y pip.

## Arranque rápido

### Con Docker (recomendado)

```bash
git clone https://github.com/dataprix/dbt-demo.git
cd dbt-demo
docker-compose up --build
```

Espera a ver `=== Pipeline completado con exito ===` y abre **http://localhost:8080** para explorar los dbt Docs con el lineage graph interactivo.

Para parar: `Ctrl+C` y después `docker-compose down`.

### Sin Docker (local)

```bash
git clone https://github.com/dataprix/dbt-demo.git
cd dbt-demo
pip install -r requirements.txt
dbt deps
dbt seed
dbt run
dbt test
dbt docs generate
dbt docs serve
```

Se abre automáticamente **http://localhost:8080**.

> **Nota Windows:** Si dbt no encuentra el perfil, ejecuta primero:
> ```powershell
> $env:DBT_PROFILES_DIR = "."
> ```

## Comandos dbt disponibles

| Comando | Qué hace |
|---------|----------|
| `dbt deps` | Instala el paquete dbt_utils |
| `dbt seed` | Carga los 3 CSV como tablas en DuckDB |
| `dbt run` | Ejecuta los 6 modelos (4 views + 2 tables) |
| `dbt test` | Pasa los 21 tests de calidad |
| `dbt docs generate` | Genera documentación y catálogo |
| `dbt docs serve` | Levanta los docs en localhost:8080 |
| `dbt build` | Ejecuta seed + run + test en orden de dependencias |

## Estructura del proyecto

```
dbt-demo/
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── dbt_project.yml          # Configuración del proyecto
├── profiles.yml             # Conexión a DuckDB (ruta relativa)
├── packages.yml             # Dependencia: dbt_utils
├── seeds/
│   ├── raw_customers.csv    # 10 clientes (ES, MX, AR, CO, CL)
│   ├── raw_orders.csv       # 50 pedidos del año 2023
│   └── raw_products.csv     # 12 productos en 4 categorías
├── models/
│   ├── staging/             # Limpieza y normalización
│   │   ├── stg_customers.sql
│   │   ├── stg_orders.sql
│   │   ├── stg_products.sql
│   │   └── _staging_schema.yml
│   ├── intermediate/        # Enriquecimiento y joins
│   │   ├── int_orders_enriched.sql
│   │   └── _intermediate_schema.yml
│   └── marts/               # Tablas finales para consumo
│       ├── fct_orders.sql
│       ├── dim_customers.sql
│       └── _marts_schema.yml
├── macros/
│   └── generate_schema_name.sql
└── analyses/
    └── sales_summary.sql
```

## Dataset

Empresa ficticia de venta de equipamiento tecnológico y mobiliario de oficina:

- **10 clientes** de España, México, Argentina, Colombia y Chile
- **12 productos** en 4 categorías: Electrónica, Mobiliario, Accesorios e Iluminación
- **50 pedidos** de enero a octubre de 2023
- **3 estados**: completed, refunded, cancelled

## Stack tecnológico

- **[dbt-core](https://github.com/dbt-labs/dbt-core)** 1.8 — Framework de transformación de datos
- **[dbt-duckdb](https://github.com/duckdb/dbt-duckdb)** 1.8 — Adaptador DuckDB para dbt
- **[DuckDB](https://duckdb.org/)** — Base de datos analítica embebida (sin servidor)
- **[dbt_utils](https://hub.getdbt.com/dbt-labs/dbt_utils)** 1.2 — Macros y tests reutilizables

## Recursos

- [Artículo completo en Dataprix](https://www.dataprix.com/blog-it/dataprix/dbt-data-build-tool-que-es-y-como-funciona-guia-practica-en-espanol)
- [Documentación oficial de dbt](https://docs.getdbt.com/)
- [DuckDB — Documentación](https://duckdb.org/docs/)

## Licencia

MIT — Consulta el fichero [LICENSE](LICENSE) para más detalles.

---

Creado por [Dataprix](https://www.dataprix.com) — Portal de Business Intelligence, Big Data y software empresarial.
