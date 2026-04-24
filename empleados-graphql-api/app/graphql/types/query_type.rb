module Types
  class QueryType < Types::BaseObject
    field :empleados, [Types::EmpleadoType], null: false,
          description: 'Lista empleados activos. Filtro opcional por departamento.' do
      argument :departamento, String, required: false
    end

    field :empleado, Types::EmpleadoType, null: true,
          description: 'Obtiene un empleado por ID. Retorna null si no existe.' do
      argument :id, ID, required: true
    end

    field :empleados_por_cargo, [Types::EmpleadoType], null: false,
          description: 'Filtra empleados activos por cargo exacto.' do
      argument :cargo, String, required: true
    end

    def empleados(departamento: nil)
      scope = Empleado.where(activo: true)
      scope = scope.where(departamento: departamento) if departamento.present?
      scope
    end

    def empleado(id:)
      Empleado.find_by(id: id)
    end

    def empleados_por_cargo(cargo:)
      Empleado.where(activo: true, cargo: cargo)
    end
  end
end
