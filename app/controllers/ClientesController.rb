class ClientesController < ApplicationController
  before_action :set_cliente, only: [:edit, :update, :destroy]

  def index
    @clientes = Cliente.all

    #Busqueda por nombre, correo o dirección

    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @clientes = @clientes.where(
        "nombre ILIKE ? OR correo ILIKE ? OR direccion ILIKE ?",
        search_term, search_term, search_term
      )
    end

    #paginación y ordenamiento
    @clientes = @clientes.order(:nombre).page(params[:page]).per(10)
  end


  def new
    @cliente = Cliente.new
  end

  def create
    @cliente = Cliente.new(cliente_params)
    if @cliente.save
      redirect_to clientes_path, notice: 'Cliente agregado exitosamente.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    
  end

  def update
    if @cliente.update(cliente_params)
      redirect_to clientes_path, notice: 'Cliente actualizado correctamente.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cliente.destroy
    redirect_to clientes_path, notice: 'Cliente eliminado exitosamente.'
  end

  private

  def set_cliente
    @cliente = Cliente.find(params[:id])
  end

    def cliente_params
      params.require(:cliente).permit(
        :nombre,
        :tipo_cliente,
        :telefono,
        :correo,
        :direccion
      )
    end
end
