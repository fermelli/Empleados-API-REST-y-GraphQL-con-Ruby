module Mutations
  class ActualizarEmpleado < Mutations::BaseMutation
    argument :id,    ID,                            required: true
    argument :input, Types::EmpleadoUpdateInputType, required: true

    field :empleado, Types::EmpleadoType, null: true
    field :errors,   [String],            null: false

    def resolve(id:, input:)
      empleado = Empleado.find_by(id: id)
      return { empleado: nil, errors: ['Empleado no encontrado'] } unless empleado

      attrs = input.to_h.compact
      if empleado.update(attrs)
        { empleado: empleado, errors: [] }
      else
        { empleado: nil, errors: empleado.errors.full_messages }
      end
    end
  end
end
