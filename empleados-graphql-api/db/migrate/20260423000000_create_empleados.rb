class CreateEmpleados < ActiveRecord::Migration[7.1]
  def change
    create_table :empleados do |t|
      t.string  :nombre,        null: false
      t.string  :apellido,      null: false
      t.string  :ci,            null: false
      t.string  :cargo,         null: false
      t.string  :departamento,  null: false
      t.date    :fecha_ingreso, null: false
      t.decimal :salario,       precision: 10, scale: 2, null: false
      t.boolean :activo,        default: true

      t.timestamps
    end

    add_index :empleados, :ci, unique: true
  end
end
