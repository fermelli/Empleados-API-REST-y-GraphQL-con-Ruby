class Empleado < ApplicationRecord
  scope :activos, -> { where(activo: true) }

  after_initialize { self.activo = true if activo.nil? }

  validates :nombre, :apellido, :ci, :cargo, :departamento, :fecha_ingreso, :salario, presence: true
  validates :ci, uniqueness: true
  validates :salario, numericality: { greater_than: 0 }, allow_nil: true
  validate :fecha_no_futura

  private

  def fecha_no_futura
    return unless fecha_ingreso.present?
    errors.add(:fecha_ingreso, 'no puede ser una fecha futura') if fecha_ingreso > Date.today
  end
end
