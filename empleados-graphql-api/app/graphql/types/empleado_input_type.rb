module Types
  class EmpleadoInputType < Types::BaseInputObject
    argument :nombre,        String,                      required: true
    argument :apellido,      String,                      required: true
    argument :ci,            String,                      required: true
    argument :cargo,         String,                      required: true
    argument :departamento,  String,                      required: true
    argument :fecha_ingreso, GraphQL::Types::ISO8601Date, required: true
    argument :salario,       Float,                       required: true
  end
end
