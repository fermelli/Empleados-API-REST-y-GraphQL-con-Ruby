module Types
  class EmpleadoUpdateInputType < Types::BaseInputObject
    argument :nombre,       String, required: false
    argument :apellido,     String, required: false
    argument :cargo,        String, required: false
    argument :departamento, String, required: false
    argument :salario,      Float,  required: false
  end
end
