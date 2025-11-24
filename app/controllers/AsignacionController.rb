class AsignacionEventosController < ApplicationController
  before_action :set_asignacion, only: [:edit, :update, :destroy]

  def index
    @asignaciones = AsignacionEvento.includes(:evento, :empleado).all

    # --- Búsqueda ---
    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @asignaciones = @asignaciones.where(
        "rol ILIKE ? OR tarea ILIKE ? OR estado ILIKE ?",
        search_term, search_term, search_term
      )
    end

    # --- Paginación ---
    @asignaciones = @asignaciones.page(params[:page]).per(10)
  end

  def new
    @asignacion = AsignacionEvento.new
  end

  def create
    @asignacion = AsignacionEvento.new(asignacion_params)
    if @asignacion.save
      redirect_to asignacion_eventos_path, notice: "Asignación creada correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @asignacion.update(asignacion_params)
      redirect_to asignacion_eventos_path, notice: "Asignación actualizada correctamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @asignacion.destroy
    redirect_to asignacion_eventos_path, notice: "Asignación eliminada correctamente."
  end

  private

  def set_asignacion
    @asignacion = AsignacionEvento.find(params[:id])
  end

  def asignacion_params
    params.require(:asignacion_evento).permit(
      :evento_id,
      :empleado_id,
      :rol,
      :tarea,
      :estado
    )
  end
end
