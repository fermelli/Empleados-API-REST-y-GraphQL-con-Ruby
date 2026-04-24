module Mutations
  class CrearEmpleado < Mutations::BaseMutation
    argument :input, Types::EmpleadoInputType, required: true

    field :empleado, Types::EmpleadoType, null: true
    field :errors,   [String],            null: false

    def resolve(input:)
      empleado = Empleado.new(input.to_h)
      if empleado.save
        { empleado: empleado, errors: [] }
      else
        { empleado: nil, errors: empleado.errors.full_messages }
      end
    end
  end
end
