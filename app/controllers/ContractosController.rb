class ContratosController < ApplicationController
  before_action :set_contrato, only: [:edit, :update, :destroy]

  def index
    @contratos = Contrato.includes(:evento).all
  end

  def new
    @contrato = Contrato.new
    @eventos = Evento.all
  end

  def create
    @contrato = Contrato.new(contrato_params)
    if @contrato.save
      redirect_to contratos_path, notice: "Contrato agregado exitosamente."
    else
      @eventos = Evento.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @eventos = Evento.all
  end

  def update
    if @contrato.update(contrato_params)
      redirect_to contratos_path, notice: "Contrato actualizado correctamente."
    else
      @eventos = Evento.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @contrato.destroy
    redirect_to contratos_path, notice: "Contrato eliminado exitosamente."
  end

  private

  def set_contrato
    @contrato = Contrato.find(params[:id])
  end

  def contrato_params
    params.require(:contrato).permit(
      :numero_contrato,
      :evento_id,
      :monto,
      :estado
    )
  end
end
