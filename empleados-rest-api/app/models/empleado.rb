class Empleado
  include Mongoid::Document
  include Mongoid::Timestamps

  store_in collection: 'empleados'

  field :nombre,        type: String
  field :apellido,      type: String
  field :ci,            type: String
  field :cargo,         type: String
  field :departamento,  type: String
  field :fecha_ingreso, type: Date
  field :salario,       type: BigDecimal
  field :activo,        type: Boolean, default: true

  index({ ci: 1 }, { unique: true, name: 'ci_unique_idx' })

  scope :activos, -> { where(activo: true) }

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
