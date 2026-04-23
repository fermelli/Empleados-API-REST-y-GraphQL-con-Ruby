# Empleados REST API

API RESTful para gestión de empleados construida con Ruby on Rails 7, MongoDB y documentación Swagger interactiva.

**Stack:** Ruby 3.3 · Rails 7.1 (API mode) · Mongoid 9 · MongoDB 7 · rswag (Swagger UI)

---

## Requisitos

- Docker
- Docker Compose

---

## Levantar el proyecto

```bash
docker compose up --build
```

La primera vez tarda ~5 minutos mientras descarga las imágenes y ejecuta `bundle install`.

| Servicio   | URL                             |
| ---------- | ------------------------------- |
| API REST   | http://localhost:3001/empleados |
| Swagger UI | http://localhost:3001/api-docs  |
| MongoDB    | localhost:27017                 |

---

## Endpoints

| Método | Ruta                         | Código | Descripción                      |
| ------ | ---------------------------- | ------ | -------------------------------- |
| GET    | `/empleados`                 | 200    | Lista empleados activos          |
| GET    | `/empleados?departamento=TI` | 200    | Filtra por departamento          |
| GET    | `/empleados/:id`             | 200    | Obtiene un empleado por ID       |
| POST   | `/empleados`                 | 201    | Crea un empleado                 |
| PUT    | `/empleados/:id`             | 200    | Actualiza un empleado            |
| DELETE | `/empleados/:id`             | 204    | Baja lógica (activo: false)      |
| PATCH  | `/empleados/:id/reactivar`   | 200    | Reactiva un empleado desactivado |

---

## Modelo de datos

| Campo           | Tipo       | Descripción                          |
| --------------- | ---------- | ------------------------------------ |
| `id`            | ObjectId   | ID generado por MongoDB              |
| `nombre`        | String     | Requerido                            |
| `apellido`      | String     | Requerido                            |
| `ci`            | String     | Requerido, único                     |
| `cargo`         | String     | Requerido                            |
| `departamento`  | String     | Requerido                            |
| `fecha_ingreso` | Date       | Requerido, no puede ser fecha futura |
| `salario`       | BigDecimal | Requerido, mayor a 0                 |
| `activo`        | Boolean    | Default: true                        |
| `created_at`    | DateTime   | Automático                           |
| `updated_at`    | DateTime   | Automático                           |

---

## Ejemplos de uso

### Crear empleado

```bash
curl -X POST http://localhost:3001/empleados \
  -H "Content-Type: application/json" \
  -d '{
    "empleado": {
      "nombre": "Maria",
      "apellido": "Flores",
      "ci": "4521789",
      "cargo": "Desarrolladora Senior",
      "departamento": "TI",
      "fecha_ingreso": "2023-03-15",
      "salario": 8500.0
    }
  }'
```

**Respuesta 201:**

```json
{
  "id": "65f1a2b3c4d5e6f7a8b9c0d1",
  "nombre": "Maria",
  "apellido": "Flores",
  "ci": "4521789",
  "cargo": "Desarrolladora Senior",
  "departamento": "TI",
  "fecha_ingreso": "2023-03-15",
  "salario": 8500.0,
  "activo": true,
  "created_at": "2026-04-23T14:30:00Z",
  "updated_at": "2026-04-23T14:30:00Z"
}
```

### Error de validación (422)

```json
{
  "errors": {
    "salario": ["debe ser mayor a 0"],
    "ci": ["ya está en uso"]
  }
}
```

### Baja lógica

```bash
curl -X DELETE http://localhost:3001/empleados/<id>
# 204 No Content — el documento permanece en MongoDB con activo: false
```

### Reactivar empleado

```bash
curl -X PATCH http://localhost:3001/empleados/<id>/reactivar
```

---

## Comandos útiles

```bash
# Ver logs de la API
docker compose logs -f api

# Acceder al shell del contenedor
docker compose exec api bash

# Crear índices en MongoDB manualmente
docker compose exec api bundle exec rake db:mongoid:create_indexes

# Detener y eliminar contenedores
docker compose down

# Detener y eliminar contenedores + volúmenes (borra datos)
docker compose down -v
```
