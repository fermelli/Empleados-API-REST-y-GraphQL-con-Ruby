module Types
  class MutationType < Types::BaseObject
    field :crear_empleado,      mutation: Mutations::CrearEmpleado
    field :actualizar_empleado, mutation: Mutations::ActualizarEmpleado
    field :desactivar_empleado, mutation: Mutations::DesactivarEmpleado
    field :reactivar_empleado,  mutation: Mutations::ReactivarEmpleado
  end
end
