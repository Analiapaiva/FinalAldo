class ReportesController < ApplicationController
  def index
    # --- Datos generales ---
    @total_clientes = Cliente.count
    @total_eventos = Evento.count
    @total_contratos = Contrato.count
    @total_empleados = Empleado.count
    @total_asignaciones = AsignacionEvento.count


    @contratos_activos = Contrato.where(estado: 'Activo').count
    @eventos_finalizados = Evento.where(estado: 'Finalizada').count rescue 0

  
    @empleados_asignados = AsignacionEvento.select(:empleado_id).distinct.count
    @empleados_no_asignados = @total_empleados - @empleados_asignados
  end
end
