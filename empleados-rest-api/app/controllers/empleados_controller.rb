class EmpleadosController < ApplicationController
  before_action :set_empleado, only: [:show, :update, :destroy, :reactivar]

  # GET /empleados
  # GET /empleados?departamento=TI
  def index
    empleados = Empleado.activos
    empleados = empleados.where(departamento: params[:departamento]) if params[:departamento].present?
    render json: empleados.map { |e| serialize(e) }
  end

  # GET /empleados/:id
  def show
    render json: serialize(@empleado)
  end

  # POST /empleados
  def create
    empleado = Empleado.new(empleado_params)
    if empleado.save
      render json: serialize(empleado), status: :created
    else
      render json: { errors: empleado.errors.as_json }, status: :unprocessable_entity
    end
  end

  # PUT /empleados/:id
  def update
    if @empleado.update(empleado_params)
      render json: serialize(@empleado)
    else
      render json: { errors: @empleado.errors.as_json }, status: :unprocessable_entity
    end
  end

  # DELETE /empleados/:id — baja lógica
  def destroy
    @empleado.update!(activo: false)
    head :no_content
  end

  # PATCH /empleados/:id/reactivar
  def reactivar
    if @empleado.activo?
      render json: { error: 'El empleado ya está activo' }, status: :unprocessable_entity
      return
    end
    @empleado.update!(activo: true)
    render json: serialize(@empleado)
  end

  private

  def set_empleado
    @empleado = Empleado.find(params[:id])
    render json: { error: 'Empleado no encontrado' }, status: :not_found unless @empleado
  end

  def empleado_params
    params.require(:empleado).permit(
      :nombre, :apellido, :ci, :cargo,
      :departamento, :fecha_ingreso, :salario, :activo
    )
  end

  def serialize(e)
    {
      id:            e.id.to_s,
      nombre:        e.nombre,
      apellido:      e.apellido,
      ci:            e.ci,
      cargo:         e.cargo,
      departamento:  e.departamento,
      fecha_ingreso: e.fecha_ingreso&.iso8601,
      salario:       e.salario&.to_f,
      activo:        e.activo,
      created_at:    e.created_at&.iso8601,
      updated_at:    e.updated_at&.iso8601
    }
  end
end
