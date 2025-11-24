class EmpleadosController < ApplicationController
  before_action :set_empleado, only: [:edit, :update, :destroy]

  def index
    @empleados = Empleado.all

    # --- Búsqueda ---
    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @empleados = @empleados.where(
        "nombre ILIKE ? OR correo ILIKE ? OR cargo ILIKE ?",
        search_term, search_term, search_term
      )
    end

    # --- Paginación ---
    @empleados = @empleados.page(params[:page]).per(10)
  end

  def new
    @empleado = Empleado.new
  end

  def create
    @empleado = Empleado.new(empleado_params)
    if @empleado.save
      redirect_to empleados_path, notice: "Empleado creado exitosamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @empleado.update(empleado_params)
      redirect_to empleados_path, notice: "Empleado actualizado correctamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @empleado.destroy
    redirect_to empleados_path, notice: "Empleado eliminado correctamente."
  end

  private

  def set_empleado
    @empleado = Empleado.find(params[:id])
  end

  def empleado_params
    params.require(:empleado).permit(
      :nombre_completo,
      :cargo,
      :telefono,
      :correo,
      :activo
    )
  end
end
