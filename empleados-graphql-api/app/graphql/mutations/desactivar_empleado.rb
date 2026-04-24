module Mutations
  class DesactivarEmpleado < Mutations::BaseMutation
    argument :id, ID, required: true

    field :empleado, Types::EmpleadoType, null: true
    field :errors,   [String],            null: false

    def resolve(id:)
      empleado = Empleado.find_by(id: id)
      return { empleado: nil, errors: ['Empleado no encontrado'] } unless empleado

      empleado.update!(activo: false)
      { empleado: empleado, errors: [] }
    end
  end
end
