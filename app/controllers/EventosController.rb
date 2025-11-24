class EventosController < ApplicationController
  before_action :set_evento, only: [:edit, :update, :destroy]

  def index
  @eventos = Evento.includes(:cliente)

  if params[:search].present?
    search_term = "%#{params[:search]}%"
    @eventos = @eventos.where(
      "nombre ILIKE ? OR tipo_evento ILIKE ? OR direccion ILIKE ?",
      search_term, search_term, search_term
    )
  end

  @eventos = @eventos.page(params[:page]).per(10)
end


  def new
    @evento = Eventos.new
    @clientes = Cliente.all
  end

  def create
    @evento = Eventos.new(evento_params)
    if @evento.save
      redirect_to eventos_path, notice: "Evento creado correctamente."
    else
      @clientes = Cliente.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @clientes = Cliente.all
  end

  def update
    if @evento.update(evento_params)
      redirect_to eventos_path, notice: "Evento actualizado correctamente."
    else
      @clientes = Cliente.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @evento.destroy
    redirect_to eventos_path, notice: "Evento eliminado correctamente."
  end

  private

  def set_evento
    @evento = Event.find(params[:id])
  end

  def evento_params
    params.require(:evento).permit(
      :cliente_id,
      :nombre,
      :tipo_evento,
      :fecha_inicio,
      :fecha_fin,
      :direccion,
      :estado,
      :descripcion
    )
  end
end
