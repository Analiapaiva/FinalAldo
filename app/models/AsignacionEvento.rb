class AsignacionEvento < ApplicationRecord
  belongs_to :evento
  belongs_to :empleado


  enum estado: {
    planificada: "Planificada",
    en_proceso: "En Proceso",
    finalizada: "Finalizada"
  }


  validates :rol, presence: { message: "no puede estar en blanco" }
  validates :estado, presence: { message: "no puede estar en blanco" }

  validates :estado, inclusion: {
    in: ['Planificada', 'En Proceso', 'Finalizada'],
    message: "%{value} no es un estado válido"
  }

  validates :empleado_id, uniqueness: {
    scope: :evento_id,
    message: "ya está asignado a este evento"
  }
end
