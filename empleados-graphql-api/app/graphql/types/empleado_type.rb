module Types
  class EmpleadoType < Types::BaseObject
    field :id,            ID,                              null: false
    field :nombre,        String,                          null: false
    field :apellido,      String,                          null: false
    field :ci,            String,                          null: false
    field :cargo,         String,                          null: false
    field :departamento,  String,                          null: false
    field :fecha_ingreso, GraphQL::Types::ISO8601Date,     null: false
    field :salario,       Float,                           null: false
    field :activo,        Boolean,                         null: false
    field :created_at,    GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at,    GraphQL::Types::ISO8601DateTime, null: false
  end
end
