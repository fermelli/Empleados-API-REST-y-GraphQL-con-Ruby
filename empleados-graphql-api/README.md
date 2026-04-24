# Empleados GraphQL API

API GraphQL para gestión de empleados construida con Ruby on Rails 7, MySQL y graphql-ruby.

**Stack:** Ruby 3.3 · Rails 7.1 (API mode) · graphql-ruby 2.3 · MySQL 8 · Puma

---

## Requisitos

- Docker
- Docker Compose

---

## Levantar el proyecto

```bash
docker compose up --build
```

| Servicio      | URL                               |
|---------------|-----------------------------------|
| GraphQL API   | http://localhost:3002/graphql     |
| GraphiQL IDE  | http://localhost:3002/graphiql    |
| MySQL         | localhost:3306                    |

---

## Schema GraphQL

### Queries

| Query               | Argumentos                    | Descripción                            |
|---------------------|-------------------------------|----------------------------------------|
| `empleados`         | `departamento: String`        | Lista empleados activos                |
| `empleado`          | `id: ID!`                     | Obtiene un empleado por ID             |
| `empleadosPorCargo` | `cargo: String!`              | Filtra empleados activos por cargo     |

### Mutations

| Mutation             | Argumentos                              | Descripción                       |
|----------------------|-----------------------------------------|-----------------------------------|
| `crearEmpleado`      | `input: EmpleadoInput!`                 | Crea un empleado                  |
| `actualizarEmpleado` | `id: ID!`, `input: EmpleadoUpdateInput` | Actualiza campos de un empleado   |
| `desactivarEmpleado` | `id: ID!`                               | Baja lógica (activo: false)       |
| `reactivarEmpleado`  | `id: ID!`                               | Reactiva un empleado desactivado  |

---

## Ejemplos de uso

### Crear empleado

```graphql
mutation {
  crearEmpleado(input: {
    nombre: "Maria"
    apellido: "Flores"
    ci: "4521789"
    cargo: "Desarrolladora Senior"
    departamento: "TI"
    fechaIngreso: "2023-03-15"
    salario: 8500.00
  }) {
    empleado { id nombre activo }
    errors
  }
}
```

### Listar empleados con campos específicos

```graphql
query {
  empleados(departamento: "TI") {
    id
    nombre
    apellido
    salario
  }
}
```

### Error de validación

```json
{
  "data": {
    "crearEmpleado": {
      "empleado": null,
      "errors": ["Ci ya está en uso", "Salario debe ser mayor a 0"]
    }
  }
}
```

### Baja lógica

```graphql
mutation {
  desactivarEmpleado(id: "1") {
    empleado { id activo }
    errors
  }
}
```

---

## Comandos útiles

```bash
# Ver logs de la API
docker compose logs -f api

# Acceder al shell del contenedor
docker compose exec api bash

# Correr migraciones manualmente
docker compose exec api bundle exec rake db:migrate

# Detener y eliminar contenedores
docker compose down

# Detener y eliminar contenedores + volúmenes (borra datos)
docker compose down -v
```
