module Mutations
  class ReactivarEmpleado < Mutations::BaseMutation
    argument :id, ID, required: true

    field :empleado, Types::EmpleadoType, null: true
    field :errors,   [String],            null: false

    def resolve(id:)
      empleado = Empleado.find_by(id: id)
      return { empleado: nil, errors: ['Empleado no encontrado'] } unless empleado
      return { empleado: nil, errors: ['El empleado ya está activo'] } if empleado.activo?

      empleado.update!(activo: true)
      { empleado: empleado, errors: [] }
    end
  end
end
